# Social Media Database

**Requirements analysis · ER modeling · Relational design · MySQL implementation**

A database-engineering portfolio project for a simplified social media platform, evolved from a two-person academic project completed in the Iranian academic year 1403 (2024–2025). The focus is relational data modeling, integrity, SQL retrieval and reproducible local setup—not a complete social media application.

## Project at a glance

| Artifact | Revised portfolio version |
|---|---:|
| Original documented requirements | 37 |
| Relational tables | 23 |
| SQL query examples | 20 |
| Explicit query-oriented indexes | 9 |
| Automated integration test cases | 37 |

The counts describe the files in this repository, not verified runtime performance. See [validation status](docs/validation.md).

## Data model

![Conceptual ER overview](diagrams/erd.svg)

The model separates user profiles from accounts, and uses associative tables for follows, group and channel memberships, and hashtags. Typed child tables model media, audio and poll content. Reports, comments, private messages and expiring stories are separate modules.

[Full relational diagram (SVG)](diagrams/relational-model.svg) · [Data dictionary](docs/data-dictionary.md) · [Design decisions](docs/02-relational-database-design.md)

## Features represented at the database layer

- User profiles and accounts, unique usernames and emails, active/inactive state
- Text, audio, media and poll posts; comments and hashtags
- Account-to-account follows, messaging and read status
- Groups, channels, memberships, roles and stored privacy settings
- Expiring text, media, audio and poll stories
- Post and account reports with moderation status
- Search and analytics examples using joins, aggregation, CTEs, window functions and MySQL full-text search

## Quick start (Docker Compose)

Prerequisites: Docker with Compose v2, Git, and Python 3.10+ if running tests. The database listens only on localhost, port 3307 by default.

```bash
# From the repository root (PowerShell: Copy-Item .env.example .env)
cp .env.example .env
docker compose up -d --wait
```

The container automatically creates the schema, loads fictional seed data and creates indexes on first initialization. Credentials in `.env.example` are local demo values only; do not use them for public deployment. Do not commit your `.env`.

To execute all query examples in a shell (default demo credentials are read from the container environment):

```bash
docker compose exec -T mysql sh -c 'mysql -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" social_media_db' < sql/03-queries.sql
```

Alternatively, connect MySQL Workbench to `127.0.0.1:3307` using the username/password in `.env` and open the query file. On PowerShell, you can pipe the file using `Get-Content -Raw -Encoding utf8 sql/03-queries.sql | docker compose exec -T mysql sh -c 'mysql --default-character-set=utf8mb4 -u"$MYSQL_USER" -p"$MYSQL_PASSWORD" social_media_db'`.

### Without Docker

Use a fresh MySQL 8.4 (or 8.0.16+ with enforced CHECK constraints) instance. In MySQL Workbench or the CLI, run the following files in this exact order, with a user allowed to create the database and tables:

1. `sql/01-schema.sql`
2. `sql/02-seed-data.sql`
3. `sql/04-indexes.sql`
4. `sql/03-queries.sql`

The initialization files are intended for a fresh database, not repeated execution against existing tables. Set `MYSQL_HOST`, `MYSQL_HOST_PORT`, `MYSQL_USER` and `MYSQL_PASSWORD` in `.env` for the tests if using a different instance.

### Tests

```bash
python -m pip install -r requirements-dev.txt
python -m pytest -q
```

The integration suite checks constraints, deletion behavior, seed consistency and all 20 example queries. Test mutations are rolled back. Use only a disposable demo database. GitHub Actions is configured to run the suite on push and pull request. A workflow configuration is not proof of a passing run.

Stop the service with `docker compose down`. To reset **and permanently delete the local demo database**, run `docker compose down -v` and initialize again. This also refreshes the time-relative story fixtures.

## Example SQL

Rank accounts without storing inconsistent follower counters:

```sql
WITH counts AS (
    SELECT a.account_id, a.username, COUNT(f.follower_id) AS follower_count
    FROM accounts a LEFT JOIN follows f ON f.following_id = a.account_id
    GROUP BY a.account_id, a.username
)
SELECT *, DENSE_RANK() OVER (ORDER BY follower_count DESC) AS popularity_rank
FROM counts ORDER BY popularity_rank, account_id;
```

Expected seed snapshot (not an observed MySQL execution): `demo01` has 6 followers, `demo02` and `demo03` have 3 each, `demo05` has 2, and the remaining accounts have 0. See [query guide](docs/query-guide.md) for all examples.

## Repository layout

```text
social-media-database/
├── README.md
├── .env.example
├── .gitignore
├── compose.yaml
├── requirements-dev.txt
├── .github/workflows/mysql-tests.yml
├── diagrams/              # SVG, PNG, and editable Graphviz sources
├── docs/                  # Requirements, design, implementation, dictionary
├── sql/                   # Schema, demo seed, queries, indexes
└── tests/                 # SQL checks and pytest integration suite
```

## Documentation

- [01 — Requirements analysis](docs/01-requirements-analysis.md)
- [02 — Relational database design](docs/02-relational-database-design.md)
- [03 — Database implementation](docs/03-database-implementation.md)
- [Requirements traceability](docs/requirements-traceability.md)
- [Data dictionary](docs/data-dictionary.md)
- [Query guide](docs/query-guide.md)
- [Validation and limitations](docs/validation.md)
- [Change log](CHANGELOG.md)
- [Printable PDF reports](docs/pdf/)

## Scope and limitations

The implementation models data and constraints; it does not implement application authentication, authorization, secure password hashing, UI, message delivery, production scaling, backup automation or actual moderation decisions. JSON poll results represent sample aggregates, not individual votes. Group/channel capacity limits and creation of mandatory subtype rows need application transactions or additional database logic. Search examples do not constitute a complete search service; Persian linguistic search has not been validated. Demo URLs and password placeholders are intentionally nonfunctional. No performance benchmark is claimed.

## Project background and contributors

Originally a two-person academic project for a Database Design course, 1403 (2024–2025). This repository is a proposed portfolio revision of that work. Contributor names and individual responsibilities are intentionally pending confirmation; see [CONTRIBUTORS.md](CONTRIBUTORS.md). No third-party course handout or original personal information is included.

## License

No open-source license has been selected pending agreement from the original contributors. Public availability alone does not grant reuse rights.
