# Oracle Credit Approval Database

An academic database project built with Oracle SQL and PL/SQL for a cash loan approval system. The full project models the process from a loan application and income records to an approval decision, a loan agreement and a repayment plan.

The project explores relational database design, data integrity, denormalization, logical and physical optimization, partitioning, graph queries and analytical processing.

The initial schema covers:

- Clients and their current accounts.
- Employers, employment records and income information.
- Monthly gross and net income records.
- Loan applications, loan types and currencies.
- Reference data for banks, places and municipalities.

Primary keys, foreign keys, unique constraints and check constraints define the relationships and validation rules in this initial model. Later scripts extend the schema and its integrity rules.

## Technologies

- Oracle Database
- SQL and PL/SQL
- Oracle SQL Developer

The current scripts target the `FREEPDB1` service and the `BP3_NOVI` schema.

## Repository structure

```text
sql/
├── 00_administration/
│   └── 00_create_user_system.sql
└── 01_schema_and_data/
    ├── 01_verify_connection.sql
    ├── 02_create_loan_application_tables_and_seed_data.sql
    └── 06_insert_additional_sample_data.sql
```

## Project phases to be published

- **Denormalization:** pre-joining and short-circuit keys, with triggers and tests for maintaining copied values.
- **Logical optimization:** storing calculated average income and the latest monthly net income.
- **Physical optimization:** B-tree, composite and function-based indexes, with execution plans and repeated-query timing comparisons.
- **Partitioning:** horizontal and vertical partitioning examples.
- **Graph model:** employment-based connections between clients and hybrid SQL queries combining graph and relational data.
- **Analytical processing:** planned repayment summaries by month and year using Oracle analytic views.

## Sample data

Customer identifiers, account numbers, employment records and financial amounts are synthetic demonstration data. Some bank and location names are used as reference data. All examples are part of an academic project.
