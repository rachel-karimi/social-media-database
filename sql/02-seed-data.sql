-- Fictional data only; password_hash values are deliberately non-authentic placeholders.

SET NAMES utf8mb4;

USE social_media_db;
START TRANSACTION;
INSERT INTO users (user_id, full_name, bio, location) VALUES
(1,'Demo User 01','Software and databases','Demo City A'),
(2,'Demo User 02','Data analysis','Demo City A'),
(3,'Demo User 03','Photography','Demo City B'),
(4,'Demo User 04','Music','Demo City B'),
(5,'Demo User 05','Software engineering','Demo City C'),
(6,'Demo User 06','Learning SQL','Demo City A'),
(7,'Demo User 07','Design','Demo City C'),
(8,'Demo User 08','Reading','Demo City B');
INSERT INTO accounts (account_id,user_id,username,email,password_hash) VALUES
(1,1,'demo01','demo01@example.invalid','DEMO_ONLY_NOT_A_HASH'),
(2,2,'demo02','demo02@example.invalid','DEMO_ONLY_NOT_A_HASH'),
(3,3,'demo03','demo03@example.invalid','DEMO_ONLY_NOT_A_HASH'),
(4,4,'demo04','demo04@example.invalid','DEMO_ONLY_NOT_A_HASH'),
(5,5,'demo05','demo05@example.invalid','DEMO_ONLY_NOT_A_HASH'),
(6,6,'demo06','demo06@example.invalid','DEMO_ONLY_NOT_A_HASH'),
(7,7,'demo07','demo07@example.invalid','DEMO_ONLY_NOT_A_HASH'),
(8,8,'demo08','demo08@example.invalid','DEMO_ONLY_NOT_A_HASH');
INSERT INTO posts (post_id,account_id,post_type,content,created_at) VALUES
(1,1,'text','Learning relational database design',CURRENT_TIMESTAMP - INTERVAL 2 DAY),
(2,1,'media','Database diagram example',CURRENT_TIMESTAMP - INTERVAL 1 DAY),
(3,2,'poll','Which SQL topic should we study next?',CURRENT_TIMESTAMP - INTERVAL 4 DAY),
(4,3,'media','A fictional travel photo',CURRENT_TIMESTAMP - INTERVAL 8 DAY),
(5,4,'audio','An audio demo',CURRENT_TIMESTAMP - INTERVAL 5 DAY),
(6,5,'text','Software engineering notes',CURRENT_TIMESTAMP - INTERVAL 35 DAY),
(7,5,'text','SQL joins and indexes',CURRENT_TIMESTAMP - INTERVAL 3 DAY),
(8,6,'text','تمرین طراحی پایگاه داده',CURRENT_TIMESTAMP - INTERVAL 1 DAY),
(9,2,'text','Database transaction example',CURRENT_TIMESTAMP - INTERVAL 40 DAY),
(10,7,'poll','Choose a design topic',CURRENT_TIMESTAMP - INTERVAL 2 DAY);
INSERT INTO media_posts (post_id,media_url,caption) VALUES
(2,'https://example.invalid/diagram.png','Illustrative only'),(4,'https://example.invalid/travel.png','Illustrative only');
INSERT INTO audio_posts (post_id,audio_url,caption) VALUES (5,'https://example.invalid/audio.mp3','Illustrative only');
INSERT INTO poll_posts (post_id,poll_options,poll_results) VALUES
(3,'["Joins","Indexes"]','{"Joins":3,"Indexes":2}'),(10,'["ERD","UI"]','{"ERD":2,"UI":1}');
INSERT INTO comments (comment_id,post_id,account_id,content) VALUES
(1,1,2,'Useful example.'),(2,1,6,'I am learning this too.'),(3,3,1,'Indexes next!'),(4,7,2,'Good notes.'),(5,8,1,'تمرین خوب');
INSERT INTO hashtags (hashtag_id,tag) VALUES (1,'sql'),(2,'database'),(3,'design'),(4,'music'),(5,'travel');
INSERT INTO post_hashtags (post_id,hashtag_id) VALUES (1,1),(1,2),(2,2),(2,3),(3,1),(4,5),(5,4),(6,3),(7,1),(7,2),(8,2),(9,2),(10,3);
INSERT INTO follows (follower_id,following_id) VALUES (2,1),(3,1),(4,1),(5,1),(6,1),(1,2),(1,3),(2,3),(2,5),(3,5),(5,2),(6,2),(7,1),(7,3);
INSERT INTO messages (message_id,sender_id,receiver_id,content,is_read) VALUES (1,1,2,'Hello!',TRUE),(2,2,1,'Hi!',TRUE),(3,1,2,'Ready to study?',FALSE),(4,3,4,'Demo message',FALSE),(5,5,1,'Review the notes.',FALSE);
INSERT INTO roles (role_id,role_name) VALUES (1,'admin'),(2,'member'),(3,'viewer');
INSERT INTO social_groups (group_id,name,description,privacy_settings) VALUES (1,'SQL study group','Demo group','{"visibility":"private"}'),(2,'Design group','Demo group','{"visibility":"public"}');
INSERT INTO group_members (group_id,account_id,role_id) VALUES (1,1,1),(1,2,2),(1,6,2),(2,7,1),(2,3,2);
INSERT INTO channels (channel_id,name,description,admin_id,privacy_settings) VALUES (1,'Database news','Demo channel',1,'{"visibility":"public"}'),(2,'Design notes','Demo channel',7,'{"visibility":"private"}');
INSERT INTO channel_members (channel_id,account_id,role_id) VALUES (1,1,1),(1,2,2),(1,6,3),(2,7,1),(2,3,2);
INSERT INTO stories (story_id,account_id,story_type,created_at,expires_at) VALUES
(1,1,'text',CURRENT_TIMESTAMP - INTERVAL 1 HOUR,CURRENT_TIMESTAMP + INTERVAL 23 HOUR),
(2,2,'media',CURRENT_TIMESTAMP - INTERVAL 2 DAY,CURRENT_TIMESTAMP - INTERVAL 1 DAY),
(3,3,'audio',CURRENT_TIMESTAMP - INTERVAL 2 HOUR,CURRENT_TIMESTAMP + INTERVAL 22 HOUR),
(4,4,'poll',CURRENT_TIMESTAMP - INTERVAL 3 HOUR,CURRENT_TIMESTAMP + INTERVAL 21 HOUR),
(5,5,'text',CURRENT_TIMESTAMP - INTERVAL 3 DAY,CURRENT_TIMESTAMP - INTERVAL 2 DAY);
INSERT INTO text_stories (story_id,caption) VALUES (1,'Today we study SQL'),(5,'Expired story');
INSERT INTO media_stories (story_id,media_url,caption) VALUES (2,'https://example.invalid/story.png','Expired example');
INSERT INTO audio_stories (story_id,audio_url,caption) VALUES (3,'https://example.invalid/story.mp3','Audio example');
INSERT INTO poll_stories (story_id,poll_options,poll_results) VALUES (4,'["Yes","No"]','{"Yes":2,"No":1}');
INSERT INTO post_reports (report_id,reporter_id,reported_post_id,reason,status) VALUES (1,2,4,'Demo moderation report','pending'),(2,6,4,'Duplicate content example','reviewed'),(3,3,6,'Demo report','dismissed');
INSERT INTO account_reports (report_id,reporter_id,reported_account_id,reason,status) VALUES (1,2,3,'Demo account report','pending'),(2,2,4,'Demo account report','reviewed'),(3,6,3,'Demo account report','pending');
COMMIT;

