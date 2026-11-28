# 01 — Requirements analysis

## Problem and scope

Design a relational database for a simplified social media platform in which users can create accounts, publish posts and stories, follow other accounts, exchange private messages, participate in groups/channels, report content and discover posts. The academic baseline described 37 requirements (REQ_001–REQ_037). This portfolio revision preserves those identifiers while distinguishing database support from application behavior.

## Functional domains

| Domain | Intended capability |
|---|---|
| Accounts | Register, store credentials, edit profiles, deactivate or delete accounts |
| Content | Create, edit, delete and retrieve text, media, audio and poll posts |
| Interactions | Comments, follows, direct messages, read state |
| Stories | Typed stories with a publication and expiration timestamp |
| Communities | Groups and channels, membership, roles and privacy settings |
| Moderation | Record and review reports for posts and accounts |
| Discovery | Search by keywords, hashtags, user profiles and location |

## Business rules adopted in the revision

- A user profile can own multiple accounts; accounts have unique usernames and emails.
- Interactions are attributed to accounts; a follow is directed, unique and never self-referential.
- Group/channel membership is unique per account and community. The original target capacities (20 group members / 10,000 channel members) are documented but not enforced by SQL.
- A post has one declared type; a story has one declared type and expiry later than creation. Non-text posts and all stories require matching child records in a complete application transaction.
- Reports have a reporter, target, reason, time and status. Reports restrict deletion of their targets until addressed explicitly.
- Hashtags are unique, and a post may contain multiple tags.
- Password hashes, security, access controls, load capacity, reliability and backup/recovery remain requirements; the database alone does not deliver them.

See the [traceability matrix](requirements-traceability.md) for every original requirement and its support status. These business rules are revised design decisions, not verbatim claims about the original implementation.
