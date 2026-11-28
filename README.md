# Social Media Database

[![MySQL Integration Tests](https://github.com/rachel-karimi/social-media-database/actions/workflows/mysql-tests.yml/badge.svg)](https://github.com/rachel-karimi/social-media-database/actions/workflows/mysql-tests.yml)
![Version](https://img.shields.io/badge/version-1.2.0-blue)
![MySQL](https://img.shields.io/badge/MySQL-8.4-4479A1)
![Python](https://img.shields.io/badge/Python-3.12-3776AB)
![Tests](https://img.shields.io/badge/tests-38%20passed-brightgreen)
![Docker](https://img.shields.io/badge/Docker-enabled-2496ED)

**Requirements Analysis · Database Design · SQL Implementation · Automated Testing**

## Overview

A relational database engineering project focused on the analysis,
design, implementation, and validation of a database system for
a simplified social media platform.

The project covers the complete database development lifecycle,
from requirements analysis and conceptual modeling to relational
schema implementation, advanced SQL queries, and automated
integration testing.

## Project Background

Originally developed in 2024 as an academic team project
for a Database Design course.

Revised and enhanced in 2026 for professional portfolio
presentation, with improved database design, documentation,
reproducibility, and automated testing.

| Project Information | Details |
|---|---|
| Original Development | 2024 |
| Portfolio Revision | 2026 |
| Current Version | v1.2.0 |
| Project Type | Academic / Engineering Portfolio |
| Database Engine | MySQL 8.4 |
| Validation Status | Verified |

## Project Highlights

- 37 documented original system requirements.
- 23 relational database tables.
- 20 SQL retrieval and analytical queries.
- 38 successful automated integration tests.
- Conceptual and relational database modeling.
- Primary and foreign key constraints.
- Data integrity and validation rules.
- Advanced SQL queries and full-text search.
- Persian Unicode support.
- Docker-based database environment.
- Automated continuous integration using GitHub Actions.
- Editable database diagrams.
- English engineering documentation.

## Database Modules

| Module | Description |
|---|---|
| Users and Accounts | User profiles and account management |
| Posts | Text, audio, media, and poll content |
| Comments | User interactions with posts |
| Hashtags | Content categorization and discovery |
| Stories | Temporary content and expiration |
| Social Connections | Followers and following relationships |
| Messaging | Private messages and read status |
| Groups | Group membership and privacy settings |
| Channels | Channel membership and administration |
| Roles | Membership role modeling |
| Moderation | Account and post reporting |
| Search and Analytics | Content retrieval and analytical queries |

## Database Design

### Conceptual ERD

![Conceptual ERD](diagrams/erd.svg)

[Editable ERD source](diagrams/erd.drawio)

### Relational Database Model

![Relational Database Model](diagrams/relational-model.svg)

[Editable relational model](diagrams/relational-model.drawio)

The diagrams are available in SVG, PNG, Draw.io,
and Graphviz formats.

A SQL schema is also provided for importing the relational
model into Visual Paradigm.

## Technologies and Tools

| Technology | Purpose |
|---|---|
| MySQL 8.4 | Relational database management |
| SQL | Database definition and queries |
| Python | Automated integration testing |
| pytest | Testing framework |
| Docker Compose | Reproducible database environment |
| GitHub Actions | Continuous integration |
| Draw.io | Editable database diagrams |
| Visual Paradigm | Database modeling and schema import |
| Graphviz | Diagram generation |
| Git | Version control |
| Markdown | Engineering documentation |

## SQL Techniques

The project demonstrates the following SQL concepts:

- Data Definition Language (DDL)
- Data Manipulation Language (DML)
- Primary and Foreign Keys
- UNIQUE and CHECK Constraints
- Referential Integrity
- INNER JOIN and LEFT JOIN
- Self Joins
- Aggregate Functions
- GROUP BY and HAVING
- Common Table Expressions (CTEs)
- Window Functions
- DENSE_RANK
- Conditional Aggregation
- JSON Data Types
- Full-text Search
- Database Indexing
- Date and Time Functions
- Unicode Data Handling

## Repository Structure

    social-media-database/
    |
    |-- .github/workflows/
    |-- diagrams/
    |-- docs/
    |-- sql/
    |   |-- 01-schema.sql
    |   |-- 02-seed-data.sql
    |   |-- 03-queries.sql
    |   |-- 04-indexes.sql
    |-- tests/
    |-- .env.example
    |-- .gitignore
    |-- compose.yaml
    |-- requirements-dev.txt
    |-- CONTRIBUTORS.md
    |-- CHANGELOG.md
    |-- README.md

## Getting Started

### Prerequisites

- Git
- Docker with Docker Compose
- Python 3.12 (for running automated tests)

### 1. Clone the Repository

```bash
git clone https://github.com/rachel-karimi/social-media-database.git
cd social-media-database
```

### 2. Configure the Environment

Linux / macOS:

```bash
cp .env.example .env
```

Windows Command Prompt:

```cmd
copy .env.example .env
```

### 3. Start the Database

```bash
docker compose up -d --wait
```

### 4. Install Test Dependencies

```bash
python -m pip install -r requirements-dev.txt
```

### 5. Run Automated Tests

```bash
python -m pytest -q
```

### 6. Stop the Database

```bash
docker compose down
```

## SQL Query Examples

| ID | Description |
|---|---|
| Q01 | Accounts with more than two followers |
| Q02 | Post count for every account |
| Q03 | Reported posts and reasons |
| Q04 | Channel administrators |
| Q05 | Active stories |
| Q06 | Posts published by a specific user |
| Q07 | Private message count |
| Q08 | Poll posts and results |
| Q09 | Stories created by a specific user |
| Q10 | Account reports submitted by users |
| Q11 | Account popularity ranking |
| Q12 | Accounts without posts |
| Q13 | Most frequently used hashtags |
| Q14 | Monthly post statistics |
| Q15 | Accounts with the most received reports |
| Q16 | Account recommendations |
| Q17 | Full-text content search |
| Q18 | Recent and historical user activity |
| Q19 | Search by hashtag and author location |
| Q20 | Unread private messages |

[View SQL Queries](sql/03-queries.sql)

## Validation & Quality Assurance

| Metric | Result |
|---|---|
| Relational database tables | 23 |
| SQL retrieval queries | 20/20 executed successfully |
| Automated integration tests | 38/38 passed |
| Failed tests | 0 |
| Test success rate | 100% |
| Recorded test execution time | 0.48 seconds |
| Database engine | MySQL 8.4 |
| Full-text search | Verified |
| Persian Unicode support | Verified |
| Continuous integration | GitHub Actions |
| Validation date | November 28, 2026 |

### Actual Test Output

    ...................................... [100%]
    38 passed in 0.48s

All 20 SQL retrieval queries and 38 automated
integration tests were successfully executed
against a real MySQL database using Docker
and GitHub Actions.

[View Validation Report](docs/validation.md)

[View GitHub Actions](https://github.com/rachel-karimi/social-media-database/actions)

## Continuous Integration

The GitHub Actions workflow automatically performs:

1. Repository checkout.
2. Python environment setup.
3. MySQL initialization using Docker Compose.
4. Installation of test dependencies.
5. Execution of all 20 SQL queries.
6. Execution of automated integration tests.
7. Diagnostic logging on failure.
8. Database container cleanup.

## Engineering Documentation

| Document | Link |
|---|---|
| Requirements Analysis | [View](docs/01-requirements-analysis.md) |
| Database Design | [View](docs/02-relational-database-design.md) |
| Database Implementation | [View](docs/03-database-implementation.md) |
| Requirements Traceability | [View](docs/requirements-traceability.md) |
| Data Dictionary | [View](docs/data-dictionary.md) |
| Query Guide | [View](docs/query-guide.md) |
| Validation Report | [View](docs/validation.md) |
| Changelog | [View](CHANGELOG.md) |

## Scope and Limitations

This project focuses on relational database engineering.

A complete application backend, frontend, authentication
service, and production infrastructure are outside its
implemented scope.

Successful integration testing demonstrates the behavior
covered by the test cases and does not imply production
readiness, security certification, or performance guarantees.

All demonstration records are synthetic.

## Contributors

Original academic project:

- Fatemeh Karimi
- Sara Saadat

[Contributor Information](CONTRIBUTORS.md)

## Version History

| Version | Description |
|---|---|
| v1.2.0 | MySQL-verified portfolio version |
| v1.1.2 | Contributor information update |
| v1.1.1 | Editable database diagrams |
| v1.1.0 | Initial portfolio revision |
| v1.0.0 | Original academic project (2024) |

[Full Changelog](CHANGELOG.md)

## License

Public distribution and licensing are subject to
the agreement of the project contributors.

---

Originally developed in 2024.
Revised and validated in 2026.
