-- Non-destructive integrity checks. Expected: every result has violations = 0.
USE social_media_db;
SELECT 'duplicate_group_members' AS test_name, COUNT(*) AS violations FROM (
 SELECT group_id,account_id FROM group_members GROUP BY group_id,account_id HAVING COUNT(*)>1
) d;
SELECT 'duplicate_channel_members' AS test_name, COUNT(*) AS violations FROM (
 SELECT channel_id,account_id FROM channel_members GROUP BY channel_id,account_id HAVING COUNT(*)>1
) d;
SELECT 'self_follows' AS test_name,COUNT(*) AS violations FROM follows WHERE follower_id=following_id;
SELECT 'invalid_story_expiry' AS test_name,COUNT(*) AS violations FROM stories WHERE expires_at<=created_at;
SELECT 'missing_post_subtype' AS test_name,COUNT(*) AS violations FROM posts p
LEFT JOIN audio_posts a USING(post_id) LEFT JOIN media_posts m USING(post_id) LEFT JOIN poll_posts r USING(post_id)
WHERE (p.post_type='audio' AND a.post_id IS NULL) OR (p.post_type='media' AND m.post_id IS NULL) OR (p.post_type='poll' AND r.post_id IS NULL);
SELECT 'missing_story_subtype' AS test_name,COUNT(*) AS violations FROM stories s
LEFT JOIN text_stories t USING(story_id) LEFT JOIN audio_stories a USING(story_id) LEFT JOIN media_stories m USING(story_id) LEFT JOIN poll_stories p USING(story_id)
WHERE (s.story_type='text' AND t.story_id IS NULL) OR (s.story_type='audio' AND a.story_id IS NULL) OR (s.story_type='media' AND m.story_id IS NULL) OR (s.story_type='poll' AND p.story_id IS NULL);
