-- MySQL 8.4 / 8.0.16+; run against a new database.
CREATE DATABASE IF NOT EXISTS social_media_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE social_media_db;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    profile_image VARCHAR(512),
    bio TEXT,
    location VARCHAR(150),
    birth_date DATE,
    phone_number VARCHAR(20),
    remove_watermarks BOOLEAN NOT NULL DEFAULT FALSE,
    remove_grid BOOLEAN NOT NULL DEFAULT FALSE,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    username VARCHAR(64) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
) ENGINE=InnoDB;

CREATE TABLE posts (
    post_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    post_type VARCHAR(10) NOT NULL,
    content TEXT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (post_id, post_type),
    CHECK (post_type IN ('text', 'audio', 'media', 'poll')),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

CREATE TABLE audio_posts (
    post_id INT PRIMARY KEY,
    post_type VARCHAR(10) NOT NULL DEFAULT 'audio',
    audio_url VARCHAR(512) NOT NULL,
    caption TEXT,
    CHECK (post_type = 'audio'),
    FOREIGN KEY (post_id, post_type) REFERENCES posts(post_id, post_type)
) ENGINE=InnoDB;

CREATE TABLE media_posts (
    post_id INT PRIMARY KEY,
    post_type VARCHAR(10) NOT NULL DEFAULT 'media',
    media_url VARCHAR(512) NOT NULL,
    caption TEXT,
    CHECK (post_type = 'media'),
    FOREIGN KEY (post_id, post_type) REFERENCES posts(post_id, post_type)
) ENGINE=InnoDB;

CREATE TABLE poll_posts (
    post_id INT PRIMARY KEY,
    post_type VARCHAR(10) NOT NULL DEFAULT 'poll',
    poll_options JSON NOT NULL,
    poll_results JSON NOT NULL,
    CHECK (post_type = 'poll'),
    CHECK (JSON_TYPE(poll_options) = 'ARRAY' AND JSON_LENGTH(poll_options) >= 2),
    CHECK (JSON_TYPE(poll_results) = 'OBJECT'),
    FOREIGN KEY (post_id, post_type) REFERENCES posts(post_id, post_type)
) ENGINE=InnoDB;

CREATE TABLE comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT NOT NULL,
    account_id INT NOT NULL,
    content TEXT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

CREATE TABLE hashtags (
    hashtag_id INT AUTO_INCREMENT PRIMARY KEY,
    tag VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE post_hashtags (
    post_id INT NOT NULL,
    hashtag_id INT NOT NULL,
    PRIMARY KEY (post_id, hashtag_id),
    FOREIGN KEY (post_id) REFERENCES posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (hashtag_id) REFERENCES hashtags(hashtag_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE follows (
    follower_id INT NOT NULL,
    following_id INT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (follower_id, following_id),
    CHECK (follower_id <> following_id),
    FOREIGN KEY (follower_id) REFERENCES accounts(account_id),
    FOREIGN KEY (following_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

CREATE TABLE messages (
    message_id INT AUTO_INCREMENT PRIMARY KEY,
    sender_id INT NOT NULL,
    receiver_id INT NOT NULL,
    content TEXT NOT NULL,
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES accounts(account_id),
    FOREIGN KEY (receiver_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

CREATE TABLE roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(20) NOT NULL UNIQUE,
    CHECK (role_name IN ('admin', 'member', 'viewer'))
) ENGINE=InnoDB;

CREATE TABLE social_groups (
    group_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    privacy_settings JSON NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE group_members (
    group_member_id INT AUTO_INCREMENT PRIMARY KEY,
    group_id INT NOT NULL,
    account_id INT NOT NULL,
    role_id INT NOT NULL,
    joined_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (group_id, account_id),
    FOREIGN KEY (group_id) REFERENCES social_groups(group_id) ON DELETE CASCADE,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    FOREIGN KEY (role_id) REFERENCES roles(role_id)
) ENGINE=InnoDB;

CREATE TABLE channels (
    channel_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    admin_id INT NOT NULL,
    privacy_settings JSON NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (admin_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

CREATE TABLE channel_members (
    channel_member_id INT AUTO_INCREMENT PRIMARY KEY,
    channel_id INT NOT NULL,
    account_id INT NOT NULL,
    role_id INT NOT NULL,
    joined_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (channel_id, account_id),
    FOREIGN KEY (channel_id) REFERENCES channels(channel_id) ON DELETE CASCADE,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    FOREIGN KEY (role_id) REFERENCES roles(role_id)
) ENGINE=InnoDB;

CREATE TABLE stories (
    story_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    story_type VARCHAR(10) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at DATETIME NOT NULL,
    UNIQUE (story_id, story_type),
    CHECK (story_type IN ('text', 'audio', 'media', 'poll')),
    CHECK (expires_at > created_at),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

CREATE TABLE text_stories (
    story_id INT PRIMARY KEY,
    story_type VARCHAR(10) NOT NULL DEFAULT 'text',
    caption TEXT NOT NULL,
    CHECK (story_type = 'text'),
    FOREIGN KEY (story_id, story_type) REFERENCES stories(story_id, story_type)
) ENGINE=InnoDB;

CREATE TABLE media_stories (
    story_id INT PRIMARY KEY,
    story_type VARCHAR(10) NOT NULL DEFAULT 'media',
    media_url VARCHAR(512) NOT NULL,
    caption TEXT,
    CHECK (story_type = 'media'),
    FOREIGN KEY (story_id, story_type) REFERENCES stories(story_id, story_type)
) ENGINE=InnoDB;

CREATE TABLE audio_stories (
    story_id INT PRIMARY KEY,
    story_type VARCHAR(10) NOT NULL DEFAULT 'audio',
    audio_url VARCHAR(512) NOT NULL,
    caption TEXT,
    CHECK (story_type = 'audio'),
    FOREIGN KEY (story_id, story_type) REFERENCES stories(story_id, story_type)
) ENGINE=InnoDB;

CREATE TABLE poll_stories (
    story_id INT PRIMARY KEY,
    story_type VARCHAR(10) NOT NULL DEFAULT 'poll',
    poll_options JSON NOT NULL,
    poll_results JSON NOT NULL,
    CHECK (story_type = 'poll'),
    CHECK (JSON_TYPE(poll_options) = 'ARRAY' AND JSON_LENGTH(poll_options) >= 2),
    CHECK (JSON_TYPE(poll_results) = 'OBJECT'),
    FOREIGN KEY (story_id, story_type) REFERENCES stories(story_id, story_type)
) ENGINE=InnoDB;

CREATE TABLE post_reports (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    reporter_id INT NOT NULL,
    reported_post_id INT NOT NULL,
    reason TEXT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    reported_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (status IN ('pending', 'reviewed', 'dismissed')),
    FOREIGN KEY (reporter_id) REFERENCES accounts(account_id),
    FOREIGN KEY (reported_post_id) REFERENCES posts(post_id)
) ENGINE=InnoDB;

CREATE TABLE account_reports (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    reporter_id INT NOT NULL,
    reported_account_id INT NOT NULL,
    reason TEXT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    reported_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (status IN ('pending', 'reviewed', 'dismissed')),
    FOREIGN KEY (reporter_id) REFERENCES accounts(account_id),
    FOREIGN KEY (reported_account_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;
