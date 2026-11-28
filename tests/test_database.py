"""Integration tests: run against a fresh, seeded MySQL database, not production."""
import re
from pathlib import Path
import mysql.connector
import pytest

SQL = Path(__file__).resolve().parents[1] / 'sql'

def scalar(db, query):
    db.execute(query)
    return db.fetchone()[0]

@pytest.mark.parametrize(('statement', 'errno'), [
    ("INSERT INTO accounts(user_id,username,email,password_hash) VALUES (1,'unique_test','demo01@example.invalid','demo')",1062),
    ("INSERT INTO posts(account_id,post_type,content) VALUES (99999,'text','invalid')",1452),
    ("INSERT INTO follows(follower_id,following_id) VALUES (1,1)",3819),
    ("INSERT INTO follows(follower_id,following_id) VALUES (2,1)",1062),
    ("INSERT INTO group_members(group_id,account_id,role_id) VALUES (1,1,1)",1062),
    ("INSERT INTO channel_members(channel_id,account_id,role_id) VALUES (1,1,1)",1062),
    ("INSERT INTO hashtags(tag) VALUES ('database')",1062),
    ("INSERT INTO media_posts(post_id,media_url) VALUES (1,'https://example.invalid/media')",1452),
    ("INSERT INTO stories(account_id,story_type,created_at,expires_at) VALUES (1,'text','2025-01-02','2025-01-01')",3819),
    ("INSERT INTO account_reports(reporter_id,reported_account_id,reason) VALUES (1,99999,'demo')",1452),
    ("INSERT INTO posts(account_id,post_type,content) VALUES (1,'unknown','invalid')",3819),
    ("INSERT INTO accounts(user_id,username,email,password_hash) VALUES (1,NULL,'test@example.invalid','demo')",1048),
])
def test_reject_invalid_data(db, statement, errno):
    with pytest.raises(mysql.connector.Error) as exc:
        db.execute(statement)
    assert exc.value.errno == errno

def test_insert_comment(db):
    db.execute("INSERT INTO comments(post_id,account_id,content) VALUES (1,2,'Test comment')")
    assert db.rowcount == 1

def test_delete_cascades_comments_and_tags(db):
    db.execute("INSERT INTO posts(account_id,post_type,content) VALUES (1,'text','Temporary')")
    post_id = db.lastrowid
    db.execute('INSERT INTO comments(post_id,account_id,content) VALUES (%s,2,%s)',(post_id,'Temp'))
    db.execute('INSERT INTO post_hashtags(post_id,hashtag_id) VALUES (%s,1)',(post_id,))
    db.execute('DELETE FROM posts WHERE post_id=%s',(post_id,))
    for table in ('comments','post_hashtags'):
        db.execute(f'SELECT COUNT(*) FROM {table} WHERE post_id=%s',(post_id,))
        assert db.fetchone()[0] == 0

def test_seed_counts(db):
    assert scalar(db,'SELECT COUNT(*) FROM accounts') == 8
    assert scalar(db,'SELECT COUNT(*) FROM posts') == 10
    assert scalar(db,'SELECT COUNT(*) FROM follows WHERE following_id=1') == 6
    assert scalar(db,'SELECT COUNT(*) FROM information_schema.tables WHERE table_schema=DATABASE() AND table_type="BASE TABLE"') == 23

def test_story_activity(db):
    # Use the original seed time as a fixed reference; remains valid after stories expire.
    db.execute('SELECT story_id FROM stories WHERE expires_at > (SELECT created_at + INTERVAL 1 HOUR FROM stories WHERE story_id=1) ORDER BY story_id')
    assert [r[0] for r in db.fetchall()] == [1,3,4]

def test_subtype_coverage(db):
    for kind, table in [('audio','audio_posts'),('media','media_posts'),('poll','poll_posts')]:
        assert scalar(db,f"SELECT COUNT(*) FROM posts p LEFT JOIN {table} s USING(post_id) WHERE p.post_type='{kind}' AND s.post_id IS NULL") == 0
    for kind in ('text','audio','media','poll'):
        assert scalar(db,f"SELECT COUNT(*) FROM stories p LEFT JOIN {kind}_stories s USING(story_id) WHERE p.story_type='{kind}' AND s.story_id IS NULL") == 0

def read_queries():
    raw = (SQL / '03-queries.sql').read_text(encoding='utf-8')
    for m in re.finditer(r'^-- (Q\d+):[^\n]*\n(.*?);', raw, re.M | re.S):
        yield pytest.param(m.group(2).strip(), m.group(1), id=m.group(1))

@pytest.mark.parametrize(('query','qid'),list(read_queries()))
def test_query_executes(db,query,qid):
    db.execute(query)
    rows = db.fetchall()
    assert db.description is not None
    expected_counts = {'Q02':8,'Q03':3,'Q04':1,'Q06':2,'Q07':1,'Q08':2,'Q09':1,'Q10':8,'Q11':8,'Q12':1,'Q13':5,'Q15':8,'Q16':1,'Q18':8,'Q20':1}
    if qid in expected_counts:
        assert len(rows) == expected_counts[qid]
    if qid == 'Q17':
        assert rows, 'Expected at least one database-related full-text match'
    if qid == 'Q07':
        assert rows[0][0] == 3
    if qid == 'Q12':
        assert rows[0][0] == 8
    if qid == 'Q16':
        assert rows[0][0] == 5

def test_persian_unicode_support(db):
    db.execute(
        "SELECT content FROM posts WHERE post_id = 8"
    )
    assert db.fetchone()[0] == "تمرین طراحی پایگاه داده"
