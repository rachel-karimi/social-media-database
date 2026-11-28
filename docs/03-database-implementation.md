# 03 — Database implementation

## Target and deployment

MySQL 8.4 / 8.0.16+, InnoDB, utf8mb4. The Docker setup is local-only and uses fictional credentials stored in an ignored `.env` file. Follow the [README](../README.md) for installation and execution.

| File | Purpose | Execution order |
|---|---|---:|
| `01-schema.sql` | Create 23 tables and integrity constraints | 1 |
| `02-seed-data.sql` | Insert synthetic data in one transaction | 2 |
| `04-indexes.sql` | Create 9 explicit query-oriented indexes | 3 |
| `03-queries.sql` | Execute 20 read-only examples | 4 |

The schema uses non-null keys, referential integrity, uniqueness, CHECK rules and selected cascading deletes. The seed includes eight profiles/accounts, ten posts, fourteen follows and five stories, of which three start active and two expired. No real contact data or authentic passwords are included.

## Query design

The first ten examples are adapted from the academic queries, with corrected account identity, derived follower counts and zero-count coverage. Ten additional examples demonstrate ranking, missing activity, tag popularity, month aggregation, report counts, recommendations, full-text search, activity comparison, location/tag filters and unread messages. [Query guide](query-guide.md).

## Indexing strategy

| Index | Purpose |
|---|---|
| idx_posts_account_created | Posts by author and time |
| idx_posts_created | Time filters and aggregation |
| idx_users_location | Location filtering |
| idx_stories_expiry | Active story filtering |
| idx_messages_inbox | Receiver, read state and time |
| idx_messages_pair | Directional sender/receiver lookup |
| idx_post_reports_status | Moderation queue |
| idx_account_reports_status | Account moderation queue |
| ft_posts_content | MySQL full-text keyword lookup |

These are design choices, not benchmarked improvements. Use `EXPLAIN` on realistic volumes to assess them; MySQL may scan the small demo tables.

## Verification approach

SQL integrity checks and pytest integration tests are provided, together with a GitHub Actions workflow. Runtime validation is pending; see [validation](validation.md). The project does not include a production backup strategy, access-control service, API or front end.
