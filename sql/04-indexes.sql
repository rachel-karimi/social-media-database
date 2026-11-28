USE social_media_db;
-- Query-oriented indexes; PKs, UNIQUE keys and FKs already supply other indexes.
CREATE INDEX idx_posts_account_created ON posts(account_id,created_at);
CREATE INDEX idx_posts_created ON posts(created_at);
CREATE INDEX idx_users_location ON users(location);
CREATE INDEX idx_stories_expiry ON stories(expires_at);
CREATE INDEX idx_messages_inbox ON messages(receiver_id,is_read,created_at);
CREATE INDEX idx_messages_pair ON messages(sender_id,receiver_id);
CREATE INDEX idx_post_reports_status ON post_reports(status,reported_at);
CREATE INDEX idx_account_reports_status ON account_reports(status,reported_at);
CREATE FULLTEXT INDEX ft_posts_content ON posts(content);
