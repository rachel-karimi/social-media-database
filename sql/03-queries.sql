USE social_media_db;
-- Q01: Accounts with more than 2 followers (threshold adapted to demo dataset).
SELECT a.account_id, a.username, COUNT(f.follower_id) AS follower_count
FROM accounts a JOIN follows f ON f.following_id = a.account_id
GROUP BY a.account_id, a.username HAVING COUNT(f.follower_id) > 2
ORDER BY follower_count DESC, a.account_id;
-- Q02: Post count for every account, including zero.
SELECT a.account_id, a.username, COUNT(p.post_id) AS post_count
FROM accounts a LEFT JOIN posts p ON p.account_id = a.account_id
GROUP BY a.account_id, a.username ORDER BY post_count DESC, a.account_id;
-- Q03: Reported posts and reasons.
SELECT r.report_id, r.reported_post_id, p.content, r.reason, r.status, r.reported_at
FROM post_reports r JOIN posts p ON p.post_id = r.reported_post_id ORDER BY r.report_id;
-- Q04: Admin members of demo channel 1.
SELECT a.username, r.role_name, c.name AS channel_name
FROM channel_members cm JOIN accounts a ON a.account_id=cm.account_id
JOIN roles r ON r.role_id=cm.role_id JOIN channels c ON c.channel_id=cm.channel_id
WHERE c.channel_id=1 AND r.role_name='admin';
-- Q05: Active stories.
SELECT story_id, account_id, created_at, expires_at FROM stories
WHERE expires_at > CURRENT_TIMESTAMP AND created_at <= CURRENT_TIMESTAMP ORDER BY story_id;
-- Q06: Posts published by demo user 2 (may have multiple accounts).
SELECT p.post_id,p.content,p.created_at FROM posts p JOIN accounts a ON a.account_id=p.account_id
WHERE a.user_id=2 ORDER BY p.post_id;
-- Q07: Number of private messages between accounts 1 and 2.
SELECT COUNT(*) AS message_count FROM messages
WHERE (sender_id=1 AND receiver_id=2) OR (sender_id=2 AND receiver_id=1);
-- Q08: Poll posts and aggregate poll results.
SELECT p.post_id,p.content,pp.poll_options,pp.poll_results FROM posts p
JOIN poll_posts pp ON pp.post_id=p.post_id ORDER BY p.post_id;
-- Q09: Stories created by demo user 1.
SELECT s.story_id,s.created_at,s.expires_at FROM stories s
JOIN accounts a ON a.account_id=s.account_id WHERE a.user_id=1 ORDER BY s.story_id;
-- Q10: Account reports sent by each user, including zero.
SELECT u.user_id,u.full_name,COUNT(r.report_id) AS report_count FROM users u
LEFT JOIN accounts a ON a.user_id=u.user_id LEFT JOIN account_reports r ON r.reporter_id=a.account_id
GROUP BY u.user_id,u.full_name ORDER BY report_count DESC,u.user_id;
-- Q11: Rank accounts by follower count (window function).
WITH counts AS (
 SELECT a.account_id,a.username,COUNT(f.follower_id) AS follower_count FROM accounts a
 LEFT JOIN follows f ON f.following_id=a.account_id GROUP BY a.account_id,a.username
) SELECT *,DENSE_RANK() OVER (ORDER BY follower_count DESC) AS popularity_rank
FROM counts ORDER BY popularity_rank,account_id;
-- Q12: Accounts without posts.
SELECT a.account_id,a.username FROM accounts a LEFT JOIN posts p ON p.account_id=a.account_id
WHERE p.post_id IS NULL ORDER BY a.account_id;
-- Q13: Most used hashtags.
SELECT h.tag,COUNT(ph.post_id) AS post_count FROM hashtags h
LEFT JOIN post_hashtags ph ON ph.hashtag_id=h.hashtag_id GROUP BY h.hashtag_id,h.tag
ORDER BY post_count DESC,h.tag;
-- Q14: Posts by calendar month.
SELECT DATE_FORMAT(created_at,'%Y-%m') AS month,COUNT(*) AS post_count
FROM posts GROUP BY DATE_FORMAT(created_at,'%Y-%m') ORDER BY month;
-- Q15: Accounts with most received reports.
SELECT a.account_id,a.username,COUNT(r.report_id) AS received_reports FROM accounts a
LEFT JOIN account_reports r ON r.reported_account_id=a.account_id
GROUP BY a.account_id,a.username ORDER BY received_reports DESC,a.account_id;
-- Q16: Suggest accounts followed by accounts that demo account 1 already follows.
SELECT a.account_id,a.username,COUNT(DISTINCT f1.following_id) AS mutual_paths
FROM follows f1 JOIN follows f2 ON f2.follower_id=f1.following_id
JOIN accounts a ON a.account_id=f2.following_id
LEFT JOIN follows existing ON existing.follower_id=1 AND existing.following_id=a.account_id
WHERE f1.follower_id=1 AND a.account_id<>1 AND existing.follower_id IS NULL AND a.is_active=TRUE
GROUP BY a.account_id,a.username ORDER BY mutual_paths DESC,a.account_id;
-- Q17: Full-text search (requires 04-indexes.sql; run indexes before this file).
SELECT post_id,content,MATCH(content) AGAINST ('database' IN NATURAL LANGUAGE MODE) AS relevance
FROM posts WHERE MATCH(content) AGAINST ('database' IN NATURAL LANGUAGE MODE)
ORDER BY relevance DESC,post_id;
-- Q18: Compare recent and earlier activity per account.
SELECT a.account_id,a.username,
 SUM(CASE WHEN p.created_at >= CURRENT_TIMESTAMP - INTERVAL 30 DAY THEN 1 ELSE 0 END) AS recent_posts,
 SUM(CASE WHEN p.created_at < CURRENT_TIMESTAMP - INTERVAL 30 DAY THEN 1 ELSE 0 END) AS earlier_posts
FROM accounts a LEFT JOIN posts p ON p.account_id=a.account_id
GROUP BY a.account_id,a.username ORDER BY recent_posts DESC,a.account_id;
-- Q19: Search posts by hashtag and author location.
SELECT DISTINCT p.post_id,p.content,a.username,u.location FROM posts p
JOIN accounts a ON a.account_id=p.account_id JOIN users u ON u.user_id=a.user_id
JOIN post_hashtags ph ON ph.post_id=p.post_id JOIN hashtags h ON h.hashtag_id=ph.hashtag_id
WHERE h.tag='database' AND u.location='Demo City A' ORDER BY p.post_id;
-- Q20: Unread messages received by account 1.
SELECT message_id,sender_id,content,created_at FROM messages
WHERE receiver_id=1 AND is_read=FALSE ORDER BY created_at DESC,message_id;
