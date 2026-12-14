# CineBook | Movie Ticket Booking SQL Project

A relational database practice project simulating a cinema booking platform. It demonstrates database design, SQL querying, reporting, and transactional booking workflows using fictional Indian cinema data (INR).

## Technology
SQLite 3.39+ (SQL); DB Browser for SQLite or Python sqlite3. The project uses SQLite syntax, including partial indexes and date functions; it is not a MySQL script.

## Database design
```mermaid
erDiagram
    CUSTOMERS ||--o{ BOOKINGS : places
    MOVIES ||--o{ SHOWS : schedules
    THEATERS ||--o{ SCREENS : contains
    SCREENS ||--o{ SEATS : contains
    SCREENS ||--o{ SHOWS : hosts
    SHOWS ||--o{ BOOKINGS : receives
    BOOKINGS ||--o{ TICKETS : contains
    SHOWS ||--o{ TICKETS : allocates
    SEATS ||--o{ TICKETS : assigned_to
    BOOKINGS ||--o| PAYMENTS : records
```

Primary and foreign keys, UNIQUE and CHECK constraints, and a partial unique index prevent duplicate active seat reservations for a show. Composite foreign keys ensure tickets refer to the correct booking, show and screen. Cancelled bookings release seats. Pending bookings reserve seats but do not count as paid revenue. Screen capacity is represented by 12 demo seats per screen, not a full-sized real cinema.

## Project files
| File | Purpose |
|---|---|
| `01_schema.sql` | Create nine tables, constraints and indexes |
| `02_sample_data.sql` | Insert fictional records |
| `03_queries.sql` | 47 read-only practice queries |
| `04_operations.sql` | 6 demonstrations of CRUD, views, transactions, savepoints and query plans |
| `cinema.db` | Ready-to-open database |

## Dataset
| Table | Rows |
|---|---:|
| customers | 10 |
| movies | 6 |
| theaters | 3 |
| screens | 4 |
| seats | 48 |
| shows | 10 |
| bookings | 20 |
| tickets | 37 |
| payments | 20 |

## How to run
1. Install [DB Browser for SQLite](https://sqlitebrowser.org/) with SQLite 3.39 or later.
2. Open `cinema.db` and select **Execute SQL**. Execute `PRAGMA foreign_keys = ON;` for the connection.
3. Open `03_queries.sql` and run queries individually to examine results.
4. Run `04_operations.sql` on a connection without an open transaction. Its changes are rolled back to preserve the dataset.
5. To rebuild from scratch, create a new empty database and execute `01_schema.sql` followed by `02_sample_data.sql` once.

## SQL skills demonstrated
- SELECT, WHERE, LIKE, IN, BETWEEN, NULL, DISTINCT, ORDER BY, LIMIT
- COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING, CASE, string/date functions
- INNER, LEFT, RIGHT, FULL OUTER, CROSS and SELF JOIN
- Scalar, nested and correlated subqueries, EXISTS and NOT EXISTS
- UNION, EXCEPT, common table expressions, ROW_NUMBER, DENSE_RANK, running totals
- CRUD, views, constraints, indexing, transactions, rollback, savepoints
- Business reports: revenue, seat availability, occupancy, cancellation and data quality

## Sample results (seed dataset)
| Metric | Value |
|---|---:|
| Total bookings | 20 |
| Confirmed bookings | 15 |
| Pending bookings | 2 |
| Cancelled bookings | 3 |
| Paid revenue | INR 6,940 |

## Validation and limitations
All 47 reporting queries and six operation demonstrations were executed against SQLite 3.46.1. Database integrity, foreign keys, duplicate active seat rejection, payment totals and booking/ticket status checks passed. This is a learning project, not a deployed booking service. Payment processing is simulated; real applications need payment verification, authorization, reservation expiration, show overlap checks, and transaction error handling. Booking/payment status consistency is maintained by the demonstrated transaction workflow and checked by audit queries, not fully enforced by triggers.

## Learning goals
Reproduce the results, modify the queries, test constraints and explain how the schema prevents double booking. This repository uses synthetic data and does not contain real customer information.
