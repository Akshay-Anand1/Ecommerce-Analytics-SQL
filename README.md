# E-Commerce Analytics Database (MySQL)

A portfolio-ready SQL project that demonstrates an e-commerce analytics database built for MySQL.

## Project Overview

This repository contains a complete e-commerce database design with:
- schema creation scripts
- sample seed data
- views for reporting
- stored procedures
- triggers for business logic
- analytics query examples

It is intended as a demonstration of database modeling, query design, and analytics reporting.

## Files and Folders

- `schema/`
  - `create_tables.sql` — creates tables and relationships
  - `indexes.sql` — adds database indexes for performance
- `data/`
  - `sample_data.sql` — inserts sample rows for users, sellers, products, orders, payments, and reviews
- `views/`
  - `views.sql` — defines reporting views such as customer order summaries
- `procedures/`
  - `procedures.sql` — defines stored procedures for analytics operations
- `triggers/`
  - `triggers.sql` — defines triggers to enforce inventory changes automatically
- `analytics/`
  - `beginner_queries.sql` — example analytics queries
  - `advanced_queries.sql` — advanced reporting and insights queries

## Setup and Run Instructions

Use MySQL to execute the scripts in the following order, or use the provided helper file `setup.sql` to run them automatically:

1. `schema/create_tables.sql`
2. `schema/indexes.sql`
3. `data/sample_data.sql`
4. `views/views.sql`
5. `procedures/procedures.sql`
6. `triggers/triggers.sql`
7. `analytics/beginner_queries.sql` (and optionally `analytics/advanced_queries.sql`)

Example commands:

```bash
mysql -u root -p < setup.sql
```

or from the MySQL prompt:

```sql
source /path/to/schema/create_tables.sql;
source /path/to/schema/indexes.sql;
source /path/to/data/sample_data.sql;
source /path/to/views/views.sql;
source /path/to/procedures/procedures.sql;
source /path/to/triggers/triggers.sql;
```

### Helper files

- `setup.sql` — sources all required SQL files in order
- `run_all.sh` — shell wrapper for running `setup.sql` with the MySQL CLI. It is simple; if you want, I can also make it check for `mysql` and print usage instructions.

## Notes

- The schema includes common e-commerce entities such as `Users`, `Products`, `Orders`, `OrderItems`, `Payments`, and `Reviews`.
- The trigger updates `Products.stock` after new `OrderItems` records are inserted.
- The `CustomerOrderSummary` view provides aggregated customer spending data.

## What is a LICENSE file?

A `LICENSE` file defines the legal terms under which other people can use, modify, and share your project. For a public GitHub repository, adding a clear license is recommended if you want reuse or contribution rights to be explicit.

Common open-source licenses include MIT, Apache 2.0, and GPL. If you want, I can add a `LICENSE` file for this repository.

## Author

Designed by Akshay Anand.
