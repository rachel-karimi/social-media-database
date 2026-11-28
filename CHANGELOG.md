# Changelog

All notable changes to the Social Media Database project
are documented in this file.

## [1.2.0] - 2026-11-28

### Added
- Automated execution of all 20 SQL retrieval queries.
- Persian Unicode integrity test.
- GitHub Actions CI status badge.
- Verified MySQL integration test results.

### Changed
- Upgraded GitHub Actions dependencies to Node.js 24.
- Updated README with final validation results.
- Updated validation documentation with real MySQL results.
- Increased automated integration test coverage from 37 to 38 test cases.

### Fixed
- Corrected UTF-8 encoding in seed data.
- Restored the complete repository directory structure.
- Resolved MySQL initialization failure caused by missing SQL files.

### Verified
- Successfully initialized MySQL 8.4 using Docker Compose.
- All 23 relational database tables created successfully.
- All 20 SQL retrieval queries executed successfully.
- All 38 automated integration tests passed.
- Zero failed tests.
- MySQL full-text search verified.
- Persian Unicode data retrieved correctly.
- GitHub Actions workflow completed successfully.

### Validation Results

| Metric | Result |
|---|---|
| Database tables | 23 |
| SQL queries executed | 20/20 |
| Automated tests passed | 38/38 |
| Failed tests | 0 |
| Test success rate | 100% |
| Test execution time | 0.48 seconds |
| Database engine | MySQL 8.4 |
| Full-text search | Verified |
| Persian Unicode support | Verified |
| CI status | Passed |

## [1.1.2] - Contributor Information

### Changed
- Updated contributor information in README.md.
- Updated CONTRIBUTORS.md.
- Improved team attribution in project documentation.
- Preserved the academic origin of the project.
- Omitted private contact information from public-facing documentation.

## [1.1.1] - Editable Database Diagrams

### Added
- Editable conceptual ERD in Draw.io format.
- Editable relational database diagram in Draw.io format.
- SQL schema for Visual Paradigm import.
- Diagram editing and import instructions.

### Changed
- Improved database diagram presentation.
- Updated documentation to reference editable diagram sources.
- Improved maintainability of database design artifacts.

## [1.1.0] - Initial Portfolio Revision

### Added
- Comments table.
- Hashtags table.
- Post-hashtag association table.
- Audio stories table.
- Advanced SQL retrieval and analytical queries.
- Database indexes, including full-text indexing.
- Synthetic demonstration dataset.
- English engineering documentation.
- Data dictionary.
- Requirements traceability documentation.
- Query execution guide.
- Database validation documentation.
- Docker Compose configuration.
- Python and pytest integration testing.
- 37 automated database integration test cases.
- GitHub Actions workflow.
- Conceptual ERD and relational database diagrams.
- Project setup and execution instructions.
- Professional README.

### Changed
- Standardized table and column names using snake_case.
- Expanded the relational schema from 19 to 23 tables.
- Expanded SQL retrieval examples from 10 to 20 queries.
- Redesigned social interactions around user accounts.
- Replaced stored follower and following counts with derived queries.
- Introduced explicit content types and composite foreign keys.
- Added required fields, uniqueness constraints, and validation checks.
- Defined selected cascading deletion rules.
- Introduced moderation status for reported content.
- Rebuilt database documentation and diagrams from the revised schema.
- Reorganized the project into a maintainable repository structure.

### Fixed
- Corrected account report relationships.
- Removed the ambiguous Stories.CreatedID attribute.
- Addressed inconsistencies between requirements and database implementation.
- Added constraints to prevent invalid or duplicate relationships.
- Improved relational data integrity.

### Removed
- Original academic course handout.
- Student identification numbers.
- Private contact information.
- Unnecessary duplication in database design.

### Validation Status
- Preliminary schema and source code checks completed.
- SQLite-compatible smoke tests completed.
- Native MySQL runtime validation was pending at this stage.
- Full MySQL validation was subsequently completed in version 1.2.0.

## [1.0.0] - Academic Baseline (2024–2025)

### Added
- Initial social media database requirements analysis.
- 37 documented functional and non-functional requirements.
- Conceptual Entity-Relationship Diagram (ERD).
- Relational database model.
- MySQL database implementation.
- 19 relational database tables.
- Sample database records.
- 10 SQL retrieval queries.
- Three academic project reports.

### Project Phases
1. Requirements Analysis.
2. Conceptual and Relational Database Design.
3. MySQL Database Implementation.

### Contributors
- Fatemeh Karimi
- Sara Saadat

### Notes
The original project was developed as an academic team project
during the Database Design course in the 1403 academic year
(2024–2025).

The original academic files are not distributed as part of
this portfolio revision.

The portfolio revision extends the original work with improved
database design, documentation, reproducibility, automated testing,
and continuous integration.

---

## Version History

| Version | Description |
|---|---|
| 1.2.0 | MySQL-verified portfolio version |
| 1.1.2 | Contributor information update |
| 1.1.1 | Editable database diagrams |
| 1.1.0 | Initial portfolio revision |
| 1.0.0 | Original academic project |

## Disclaimer

This project is intended for educational and engineering
portfolio purposes. Successful integration testing does not
imply production readiness, security certification, or
performance guarantees.
