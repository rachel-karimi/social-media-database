# SQL query guide

Run `sql/03-queries.sql` after the schema, seed and indexes. The following examples are read-only. IDs are for the revised fictional dataset; relative dates depend on initialization time. Expected results below are derived from the seed, not captured MySQL output.

| Query | Purpose | Technique | Expected example |
|---|---|---|---|
| Q01 | Accounts with >2 followers | GROUP BY, HAVING | demo01, demo02, demo03 |
| Q02 | Post count per account | LEFT JOIN, COUNT | demo08 = 0 |
| Q03 | Reported posts and reasons | JOIN | 3 reports |
| Q04 | Channel 1 admins | Multi-table JOIN | demo01 |
| Q05 | Active stories | Time comparison | 1, 3, 4 shortly after seed |
| Q06 | Posts by user 2 | JOIN, WHERE | Posts 3, 9 |
| Q07 | Message count between 1 and 2 | OR, COUNT | 3 |
| Q08 | Poll posts | JOIN, JSON retrieval | Posts 3, 10 |
| Q09 | Stories by user 1 | JOIN | Story 1 |
| Q10 | Reports sent per user | LEFT JOIN | User 2 = 2; includes zeros |
| Q11 | Account popularity ranks | CTE, DENSE_RANK | demo01 rank 1 |
| Q12 | Accounts without posts | LEFT JOIN, IS NULL | demo08 |
| Q13 | Hashtag popularity | Aggregation | database = 5 |
| Q14 | Posts by month | DATE_FORMAT | Depends on initialization date |
| Q15 | Most reported accounts | Aggregation | demo03 = 2 |
| Q16 | Follow recommendations | Self JOIN, anti-join | demo05, 2 mutual paths |
| Q17 | Keyword search | MATCH/AGAINST | Database-related text; engine-dependent ranking |
| Q18 | Compare recent/older posting | Conditional aggregation | 8 account rows |
| Q19 | Tag and author location filter | Multi-table JOIN | Posts 1, 2, 8, 9 |
| Q20 | Unread inbox of account 1 | Filtering | Message 5 |

To compare index usage, run `EXPLAIN` before the target SELECT in MySQL Workbench. Do not report timings without recording the engine version, dataset and execution environment.
