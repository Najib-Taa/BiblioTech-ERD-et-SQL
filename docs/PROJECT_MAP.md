
# BiblioTech — Project Map

> **Project:** Relational Database for Media Library Management  
> **Database:** PostgreSQL 17  
> **Status:** Architecture & Planning

---

## [TECH_STACK]

| Component | Technology |
|---|---|
| Database Management System | PostgreSQL 17 |
| Environment | Docker |
| Database Administration | pgAdmin 4 |
| Character Set | UTF-8 |
| ERD Modeling | dbdiagram.io |
| Version Control | Git & GitHub |
| SQL Compatibility | PostgreSQL 17 |

---

## [SYSTEM_FLOW]

The project follows this execution workflow:

1. **Analysis:** Identify entities, attributes, relationships and cardinalities.
2. **Modeling:** Design and validate the ERD.
3. **Schema Creation:** Execute `schema.sql` to create the database structure.
4. **Data Seeding:** Populate tables using `seed.sql`.
5. **Data Querying:** Execute business queries from `queries.sql`.
6. **Integrity Validation:** Test constraints, foreign keys and relationships.
7. **Documentation:** Record manual tests and implementation decisions.
8. **Delivery:** Publish the project on GitHub with complete documentation.

---

## [ARCHITECTURE]

### Project Structure

```text
BiblioTech/
│
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   └── queries.sql
│
├── docs/
│   ├── ERD.png
│   ├── PROJECT_MAP.md
│   └── tests.md
│
├── docker-compose.yml
├── README.md
└── .gitignore
```

### Core Entities

- `adherents` — Member information and registration status.
- `ouvrages` — Book information and number of copies.
- `categories` — Book classification and descriptions.
- `prets` — Loan records, including issue and return dates.

### Associative Entity

- `ouvrage_categories` — Pivot table implementing the many-to-many (N:N) relationship between `ouvrages` and `categories`.

### Architecture Principles

- Relational database architecture.
- Referential integrity through primary and foreign keys.
- Data validation using SQL constraints.
- Separation of schema definition, test data and business queries.
- No backend or frontend implementation within the current project scope.
- PostgreSQL is run in a Docker container, and pgAdmin 4 is used as the graphical administration tool.

---

## [ENVIRONMENT_STATUS]

- [x] PostgreSQL 17 Docker image downloaded.
- [x] PostgreSQL container `mediatheque-db` created and running.
- [x] Database `mediatheque` created.
- [ ] Complete and verify the pgAdmin connection to the Docker database.
- [ ] Create and validate the `docker-compose.yml` configuration.

---

## [ORPHANS & PENDING]

The following items require validation or completion:

### Pending Decisions

- [x] Confirm the database management system: PostgreSQL 17.
- [ ] Determine how physical book copies will be managed.
- [ ] Confirm author cardinality (single or multiple authors).
- [ ] Define the member deletion policy.

### Pending Implementation

- [ ] Finalize and validate the ERD.
- [ ] Implement `schema.sql` using PostgreSQL syntax.
- [ ] Implement `seed.sql` using PostgreSQL-compatible data.
- [ ] Implement `queries.sql` using PostgreSQL syntax.

### Pending Validation & Delivery

- [ ] Test all database constraints and relationships.
- [ ] Validate all project acceptance criteria.
- [ ] Document manual test results in `tests.md`.
- [ ] Complete the README documentation.
- [ ] Update the Kanban board.
- [ ] Publish the final project on GitHub.

---

**End of Project Map**
