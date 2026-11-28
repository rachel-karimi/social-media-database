# Validation status

**Portfolio revision — MySQL runtime validation pending.**

## Checks actually performed during preparation

- Parsed the revised schema: 23 table definitions; all referenced tables exist.
- Compiled the Python test source files with `compileall`.
- Loaded a temporary SQLite-compatible translation of the schema and seed with foreign keys enabled. It contained 23 tables and no foreign-key violations.
- Executed 19 of 20 translated retrieval examples; all returned results. The MySQL-specific full-text example Q17 was excluded. Q01 returned 3 accounts, Q07 returned 3 messages, Q12 found account 8, and Q16 returned account 5 with two mutual paths.
- Executed all six translated integrity checks; each returned zero violations.
- Generated both diagrams directly from the revised design and inspected the overview.

The SQLite smoke check translates MySQL syntax and JSON/date functions; it is **not** proof of MySQL DDL, indexing, collation, JSON semantics, constraints or full-text behavior. No MySQL server or Docker executable was available in the preparation environment. The 37 pytest cases are supplied, not claimed to have passed. No fabricated execution screenshots or performance numbers are included.

## Required acceptance before public release

1. Start a clean MySQL 8.4 database using `docker compose up -d --wait` after copying `.env.example` to `.env`.
2. Run the entire query file and check Q17 specifically.
3. Run `python -m pytest -q` and confirm all cases pass.
4. Review the diagrams and design decisions; correct any MySQL-specific issues if detected.
5. Verify contributor attribution and agree on public distribution and license.
6. Push to a private repository, confirm the GitHub Actions workflow succeeds, and only then make the repository public.

Optional: record actual output screenshots or EXPLAIN results after successful execution, with environment details. Do not claim production readiness, performance or security based on this demo.
