# Changelog

## 1.1.0 — Proposed portfolio revision (unverified runtime)

- Standardized table and column names using snake_case.
- Added comments, hashtags, post_hashtags and audio_stories (19 original tables → 23).
- Made social interactions account-based, corrected account report target, and removed ambiguous Stories.CreatedID.
- Replaced stored follower/following counts with derived queries.
- Added explicit content types and composite foreign keys to prevent mismatched child types.
- Added required fields, uniqueness rules, checks and selected cascades.
- Added moderation status, synthetic data, search/analytics queries and indexes.
- Rebuilt English documentation, traceability, ERD and relational diagrams from revised schema.
- Added Docker Compose, pytest integration tests and GitHub Actions configuration.
- Omitted original course handout and identifying details; retained academic origin and team attribution notice.

## 1.0.0 — Academic baseline (1403 / 2024–2025)

Three phases: requirements analysis, conceptual/relational modeling, and MySQL implementation. Original SQL contains 19 tables and 10 retrieval queries. Original files are not distributed in this portfolio revision.
