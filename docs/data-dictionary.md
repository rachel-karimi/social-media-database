# Data dictionary

Generated from the revised MySQL schema. Unmarked foreign-key deletion behavior is restrictive (MySQL default); `ON DELETE CASCADE` is shown where declared. `NOT NULL` and primary keys indicate required values.

## `users`

Personal profile and optional display preferences.

| Column | SQL definition | Role |
|---|---|---|
| `user_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `full_name` | `VARCHAR(150) NOT NULL` | Attribute |
| `profile_image` | `VARCHAR(512)` | Attribute |
| `bio` | `TEXT` | Attribute |
| `location` | `VARCHAR(150)` | Attribute |
| `birth_date` | `DATE` | Attribute |
| `phone_number` | `VARCHAR(20)` | Attribute |
| `remove_watermarks` | `BOOLEAN NOT NULL DEFAULT FALSE` | Attribute |
| `remove_grid` | `BOOLEAN NOT NULL DEFAULT FALSE` | Attribute |
| `created_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |

## `accounts`

Login identity and account status.

| Column | SQL definition | Role |
|---|---|---|
| `account_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `user_id` | `INT NOT NULL` | FK → users.user_id |
| `username` | `VARCHAR(64) NOT NULL UNIQUE` | Attribute |
| `email` | `VARCHAR(255) NOT NULL UNIQUE` | Attribute |
| `password_hash` | `VARCHAR(255) NOT NULL` | Attribute |
| `is_active` | `BOOLEAN NOT NULL DEFAULT TRUE` | Attribute |
| `created_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |
| `updated_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP` | Attribute |

**Table constraints**

- `FOREIGN KEY (user_id) REFERENCES users(user_id)`

## `posts`

Published content and declared type.

| Column | SQL definition | Role |
|---|---|---|
| `post_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `account_id` | `INT NOT NULL` | FK → accounts.account_id |
| `post_type` | `VARCHAR(10) NOT NULL` | Attribute |
| `content` | `TEXT NOT NULL` | Attribute |
| `created_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |

**Table constraints**

- `UNIQUE (post_id, post_type)`
- `CHECK (post_type IN ('text', 'audio', 'media', 'poll'))`
- `FOREIGN KEY (account_id) REFERENCES accounts(account_id)`

## `audio_posts`

Audio payload for audio posts.

| Column | SQL definition | Role |
|---|---|---|
| `post_id` | `INT PRIMARY KEY` | PK; FK → posts.post_id |
| `post_type` | `VARCHAR(10) NOT NULL DEFAULT 'audio'` | FK → posts.post_type |
| `audio_url` | `VARCHAR(512) NOT NULL` | Attribute |
| `caption` | `TEXT` | Attribute |

**Table constraints**

- `CHECK (post_type = 'audio')`
- `FOREIGN KEY (post_id, post_type) REFERENCES posts(post_id, post_type)`

## `media_posts`

Media payload for media posts.

| Column | SQL definition | Role |
|---|---|---|
| `post_id` | `INT PRIMARY KEY` | PK; FK → posts.post_id |
| `post_type` | `VARCHAR(10) NOT NULL DEFAULT 'media'` | FK → posts.post_type |
| `media_url` | `VARCHAR(512) NOT NULL` | Attribute |
| `caption` | `TEXT` | Attribute |

**Table constraints**

- `CHECK (post_type = 'media')`
- `FOREIGN KEY (post_id, post_type) REFERENCES posts(post_id, post_type)`

## `poll_posts`

Poll options and aggregate results.

| Column | SQL definition | Role |
|---|---|---|
| `post_id` | `INT PRIMARY KEY` | PK; FK → posts.post_id |
| `post_type` | `VARCHAR(10) NOT NULL DEFAULT 'poll'` | FK → posts.post_type |
| `poll_options` | `JSON NOT NULL` | Attribute |
| `poll_results` | `JSON NOT NULL` | Attribute |

**Table constraints**

- `CHECK (post_type = 'poll')`
- `CHECK (JSON_TYPE(poll_options) = 'ARRAY' AND JSON_LENGTH(poll_options) >= 2)`
- `CHECK (JSON_TYPE(poll_results) = 'OBJECT')`
- `FOREIGN KEY (post_id, post_type) REFERENCES posts(post_id, post_type)`

## `comments`

Account-authored post comments.

| Column | SQL definition | Role |
|---|---|---|
| `comment_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `post_id` | `INT NOT NULL` | FK → posts.post_id |
| `account_id` | `INT NOT NULL` | FK → accounts.account_id |
| `content` | `TEXT NOT NULL` | Attribute |
| `created_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |

**Table constraints**

- `FOREIGN KEY (post_id) REFERENCES posts(post_id) ON DELETE CASCADE`
- `FOREIGN KEY (account_id) REFERENCES accounts(account_id)`

## `hashtags`

Unique hashtag vocabulary.

| Column | SQL definition | Role |
|---|---|---|
| `hashtag_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `tag` | `VARCHAR(100) NOT NULL UNIQUE` | Attribute |

## `post_hashtags`

Post–hashtag associations.

| Column | SQL definition | Role |
|---|---|---|
| `post_id` | `INT NOT NULL` | PK; FK → posts.post_id |
| `hashtag_id` | `INT NOT NULL` | PK; FK → hashtags.hashtag_id |

**Table constraints**

- `PRIMARY KEY (post_id, hashtag_id)`
- `FOREIGN KEY (post_id) REFERENCES posts(post_id) ON DELETE CASCADE`
- `FOREIGN KEY (hashtag_id) REFERENCES hashtags(hashtag_id) ON DELETE CASCADE`

## `follows`

Directed account follow edges.

| Column | SQL definition | Role |
|---|---|---|
| `follower_id` | `INT NOT NULL` | PK; FK → accounts.account_id |
| `following_id` | `INT NOT NULL` | PK; FK → accounts.account_id |
| `created_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |

**Table constraints**

- `PRIMARY KEY (follower_id, following_id)`
- `CHECK (follower_id <> following_id)`
- `FOREIGN KEY (follower_id) REFERENCES accounts(account_id)`
- `FOREIGN KEY (following_id) REFERENCES accounts(account_id)`

## `messages`

Private account-to-account messages.

| Column | SQL definition | Role |
|---|---|---|
| `message_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `sender_id` | `INT NOT NULL` | FK → accounts.account_id |
| `receiver_id` | `INT NOT NULL` | FK → accounts.account_id |
| `content` | `TEXT NOT NULL` | Attribute |
| `is_read` | `BOOLEAN NOT NULL DEFAULT FALSE` | Attribute |
| `created_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |

**Table constraints**

- `FOREIGN KEY (sender_id) REFERENCES accounts(account_id)`
- `FOREIGN KEY (receiver_id) REFERENCES accounts(account_id)`

## `roles`

Community role vocabulary.

| Column | SQL definition | Role |
|---|---|---|
| `role_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `role_name` | `VARCHAR(20) NOT NULL UNIQUE` | Attribute |

**Table constraints**

- `CHECK (role_name IN ('admin', 'member', 'viewer'))`

## `social_groups`

Group metadata and privacy settings.

| Column | SQL definition | Role |
|---|---|---|
| `group_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `name` | `VARCHAR(150) NOT NULL` | Attribute |
| `description` | `TEXT` | Attribute |
| `privacy_settings` | `JSON NOT NULL` | Attribute |
| `created_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |

## `group_members`

Account membership and role in a group.

| Column | SQL definition | Role |
|---|---|---|
| `group_member_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `group_id` | `INT NOT NULL` | FK → social_groups.group_id |
| `account_id` | `INT NOT NULL` | FK → accounts.account_id |
| `role_id` | `INT NOT NULL` | FK → roles.role_id |
| `joined_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |

**Table constraints**

- `UNIQUE (group_id, account_id)`
- `FOREIGN KEY (group_id) REFERENCES social_groups(group_id) ON DELETE CASCADE`
- `FOREIGN KEY (account_id) REFERENCES accounts(account_id)`
- `FOREIGN KEY (role_id) REFERENCES roles(role_id)`

## `channels`

Channel metadata, owner and privacy settings.

| Column | SQL definition | Role |
|---|---|---|
| `channel_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `name` | `VARCHAR(150) NOT NULL` | Attribute |
| `description` | `TEXT` | Attribute |
| `admin_id` | `INT NOT NULL` | FK → accounts.account_id |
| `privacy_settings` | `JSON NOT NULL` | Attribute |
| `created_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |

**Table constraints**

- `FOREIGN KEY (admin_id) REFERENCES accounts(account_id)`

## `channel_members`

Account membership and role in a channel.

| Column | SQL definition | Role |
|---|---|---|
| `channel_member_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `channel_id` | `INT NOT NULL` | FK → channels.channel_id |
| `account_id` | `INT NOT NULL` | FK → accounts.account_id |
| `role_id` | `INT NOT NULL` | FK → roles.role_id |
| `joined_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |

**Table constraints**

- `UNIQUE (channel_id, account_id)`
- `FOREIGN KEY (channel_id) REFERENCES channels(channel_id) ON DELETE CASCADE`
- `FOREIGN KEY (account_id) REFERENCES accounts(account_id)`
- `FOREIGN KEY (role_id) REFERENCES roles(role_id)`

## `stories`

Temporary content metadata and expiry.

| Column | SQL definition | Role |
|---|---|---|
| `story_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `account_id` | `INT NOT NULL` | FK → accounts.account_id |
| `story_type` | `VARCHAR(10) NOT NULL` | Attribute |
| `created_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |
| `expires_at` | `DATETIME NOT NULL` | Attribute |

**Table constraints**

- `UNIQUE (story_id, story_type)`
- `CHECK (story_type IN ('text', 'audio', 'media', 'poll'))`
- `CHECK (expires_at > created_at)`
- `FOREIGN KEY (account_id) REFERENCES accounts(account_id)`

## `text_stories`

Text story payload.

| Column | SQL definition | Role |
|---|---|---|
| `story_id` | `INT PRIMARY KEY` | PK; FK → stories.story_id |
| `story_type` | `VARCHAR(10) NOT NULL DEFAULT 'text'` | FK → stories.story_type |
| `caption` | `TEXT NOT NULL` | Attribute |

**Table constraints**

- `CHECK (story_type = 'text')`
- `FOREIGN KEY (story_id, story_type) REFERENCES stories(story_id, story_type)`

## `media_stories`

Media story payload.

| Column | SQL definition | Role |
|---|---|---|
| `story_id` | `INT PRIMARY KEY` | PK; FK → stories.story_id |
| `story_type` | `VARCHAR(10) NOT NULL DEFAULT 'media'` | FK → stories.story_type |
| `media_url` | `VARCHAR(512) NOT NULL` | Attribute |
| `caption` | `TEXT` | Attribute |

**Table constraints**

- `CHECK (story_type = 'media')`
- `FOREIGN KEY (story_id, story_type) REFERENCES stories(story_id, story_type)`

## `audio_stories`

Audio story payload.

| Column | SQL definition | Role |
|---|---|---|
| `story_id` | `INT PRIMARY KEY` | PK; FK → stories.story_id |
| `story_type` | `VARCHAR(10) NOT NULL DEFAULT 'audio'` | FK → stories.story_type |
| `audio_url` | `VARCHAR(512) NOT NULL` | Attribute |
| `caption` | `TEXT` | Attribute |

**Table constraints**

- `CHECK (story_type = 'audio')`
- `FOREIGN KEY (story_id, story_type) REFERENCES stories(story_id, story_type)`

## `poll_stories`

Story poll options and aggregate results.

| Column | SQL definition | Role |
|---|---|---|
| `story_id` | `INT PRIMARY KEY` | PK; FK → stories.story_id |
| `story_type` | `VARCHAR(10) NOT NULL DEFAULT 'poll'` | FK → stories.story_type |
| `poll_options` | `JSON NOT NULL` | Attribute |
| `poll_results` | `JSON NOT NULL` | Attribute |

**Table constraints**

- `CHECK (story_type = 'poll')`
- `CHECK (JSON_TYPE(poll_options) = 'ARRAY' AND JSON_LENGTH(poll_options) >= 2)`
- `CHECK (JSON_TYPE(poll_results) = 'OBJECT')`
- `FOREIGN KEY (story_id, story_type) REFERENCES stories(story_id, story_type)`

## `post_reports`

Moderation reports targeting posts.

| Column | SQL definition | Role |
|---|---|---|
| `report_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `reporter_id` | `INT NOT NULL` | FK → accounts.account_id |
| `reported_post_id` | `INT NOT NULL` | FK → posts.post_id |
| `reason` | `TEXT NOT NULL` | Attribute |
| `status` | `VARCHAR(20) NOT NULL DEFAULT 'pending'` | Attribute |
| `reported_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |

**Table constraints**

- `CHECK (status IN ('pending', 'reviewed', 'dismissed'))`
- `FOREIGN KEY (reporter_id) REFERENCES accounts(account_id)`
- `FOREIGN KEY (reported_post_id) REFERENCES posts(post_id)`

## `account_reports`

Moderation reports targeting accounts.

| Column | SQL definition | Role |
|---|---|---|
| `report_id` | `INT AUTO_INCREMENT PRIMARY KEY` | PK |
| `reporter_id` | `INT NOT NULL` | FK → accounts.account_id |
| `reported_account_id` | `INT NOT NULL` | FK → accounts.account_id |
| `reason` | `TEXT NOT NULL` | Attribute |
| `status` | `VARCHAR(20) NOT NULL DEFAULT 'pending'` | Attribute |
| `reported_at` | `DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` | Attribute |

**Table constraints**

- `CHECK (status IN ('pending', 'reviewed', 'dismissed'))`
- `FOREIGN KEY (reporter_id) REFERENCES accounts(account_id)`
- `FOREIGN KEY (reported_account_id) REFERENCES accounts(account_id)`
