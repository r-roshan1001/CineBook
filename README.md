# CineBook
# CineBook – Movie Ticket Booking Management System

## Project Overview

CineBook is a SQL-based Movie Ticket Booking Management System designed
to simulate the database operations of an online movie ticket booking
platform. The project focuses on relational database design, customer
management, movie scheduling, seat reservations, ticket booking,
payment management and business analytics.

The primary objective of this project is to demonstrate the practical
application of basic, intermediate and advanced SQL concepts in a
real-world business scenario.

## Project Objectives

- Design a structured relational database.
- Perform CRUD operations using SQL.
- Establish relationships between multiple tables.
- Manage movie schedules and customer bookings.
- Prevent duplicate seat reservations.
- Manage payment records and booking cancellations.
- Generate business insights using analytical queries.
- Maintain data integrity using database constraints.

## Technologies Used

- SQL
- SQLite
- DB Browser for SQLite
- Relational Database Management System (RDBMS)
- Git and GitHub

## Project Structure

```text
CineBook-Movie-Ticket-Booking-SQL/
│
├── 01_schema.sql
├── 02_sample_data.sql
├── 03_queries.sql
├── 04_operations.sql
├── cinema.db
└── README.md
```

| File | Description |
|------|-------------|
| 01_schema.sql | Database creation, tables, keys and constraints |
| 02_sample_data.sql | Sample records for all database tables |
| 03_queries.sql | Basic, intermediate and advanced SQL queries |
| 04_operations.sql | CRUD operations, views and transactions |
| cinema.db | Ready-to-use SQLite database |
| README.md | Project documentation |

## Database Schema

The database consists of nine interconnected tables containing
158 fictional sample records.

| Table | Description | Records |
|-------|-------------|---------|
| customers | Customer information | 10 |
| movies | Movie details and ratings | 6 |
| theaters | Theater information | 3 |
| screens | Screens inside theaters | 4 |
| seats | Regular and premium seats | 48 |
| shows | Movie schedules and ticket prices | 10 |
| bookings | Customer booking records | 20 |
| tickets | Individual seat reservations | 37 |
| payments | Payment and refund information | 20 |
| Total | | 158 |

## Entity Relationship Diagram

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

## SQL Concepts Implemented

### Basic SQL

- SELECT, INSERT, UPDATE, DELETE
- WHERE, AND, OR, NOT
- DISTINCT and ORDER BY
- LIKE, BETWEEN and IN
- LIMIT
- NULL handling

### Intermediate SQL

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN
- SELF JOIN
- CROSS JOIN
- GROUP BY and HAVING
- Aggregate functions: COUNT, SUM, AVG, MIN, MAX
- CASE statements
- Nested and correlated subqueries
- EXISTS and NOT EXISTS
- UNION and EXCEPT

### Advanced SQL

- Common Table Expressions (CTEs)
- Window functions
- ROW_NUMBER()
- DENSE_RANK()
- Running totals
- Views and indexes
- Primary and foreign keys
- UNIQUE and CHECK constraints
- Transaction management
- COMMIT, ROLLBACK and SAVEPOINT
- Query execution plans

## Key Features

- Customer information management
- Movie and theater management
- Movie show scheduling
- Regular and premium seat management
- Seat availability tracking
- Ticket booking and cancellation
- Payment and refund tracking
- Duplicate seat reservation prevention
- Revenue analysis
- Customer booking behavior analysis
- Theater occupancy analysis

## Sample SQL Queries

### 1. Display all available movies

```sql
SELECT * FROM movies;
```

### 2. Find the top three highest-rated movies

```sql
SELECT title, rating
FROM movies
ORDER BY rating DESC
LIMIT 3;
```

### 3. Display customer booking details using joins

```sql
SELECT b.booking_id,
       c.full_name,
       m.title,
       b.status
FROM bookings b
INNER JOIN customers c
    ON b.customer_id = c.customer_id
INNER JOIN shows s
    ON b.show_id = s.show_id
INNER JOIN movies m
    ON s.movie_id = m.movie_id;
```

### 4. Find customers with multiple confirmed bookings

```sql
SELECT customer_id,
       COUNT(*) AS total_bookings
FROM bookings
WHERE status = 'Confirmed'
GROUP BY customer_id
HAVING COUNT(*) >= 2;
```

### 5. Find shows priced above the average ticket price

```sql
SELECT show_id, price
FROM shows
WHERE price > (
    SELECT AVG(price)
    FROM shows
);
```

### 6. Find customers who have never booked tickets

```sql
SELECT c.full_name
FROM customers c
LEFT JOIN bookings b
    ON c.customer_id = b.customer_id
WHERE b.booking_id IS NULL;
```

### 7. Calculate total revenue

```sql
SELECT SUM(amount) AS total_revenue
FROM payments
WHERE status = 'Paid';
```

### 8. Rank movies using window functions

```sql
SELECT title,
       rating,
       DENSE_RANK() OVER (
           ORDER BY rating DESC
       ) AS movie_rank
FROM movies;
```

## Business Insights

The project demonstrates how SQL can be used to answer practical
business questions such as:

- Which movie generates the highest revenue?
- Which movie has the highest rating?
- Which customers book tickets most frequently?
- Which seats are available for a particular show?
- Which theater receives the most bookings?
- What is the average ticket price?
- What percentage of bookings are cancelled?
- Which payment method is most frequently used?
- Which shows have the highest occupancy?
- How much revenue is generated by each theater?

## Sample Analysis Results

The following results are based on the sample dataset.

| Metric | Result |
|--------|--------|
| Total customers | 10 |
| Total movies | 6 |
| Total theaters | 3 |
| Total shows | 10 |
| Total bookings | 20 |
| Confirmed bookings | 15 |
| Cancelled bookings | 3 |
| Pending bookings | 2 |
| Confirmation rate | 75% |
| Cancellation rate | 15% |
| Total paid revenue | INR 6,940 |
| SQL demonstrations | 53 |

## Database Integrity and Security

The project implements several database-level mechanisms to
maintain data accuracy and consistency:

- Primary keys for unique record identification.
- Foreign keys to maintain relationships between tables.
- UNIQUE constraints to prevent duplicate records.
- CHECK constraints to restrict invalid values.
- Partial unique indexing to prevent duplicate active seat reservations.
- Transactions to maintain consistency during booking and cancellation.
- Indexes to improve database query performance.

## Installation and Execution

### Step 1: Clone the repository

```bash
git clone https://github.com/ritikraj1061-cyber/CineBook-Movie-Ticket-Booking-SQL.git
```

### Step 2: Install DB Browser for SQLite

Download and install DB Browser for SQLite:

https://sqlitebrowser.org/

SQLite version 3.39 or above is required.

### Step 3: Open the database

Open the `cinema.db` file using DB Browser for SQLite.

Navigate to the Execute SQL section and run:

```sql
PRAGMA foreign_keys = ON;
```

### Step 4: Execute SQL queries

Open the `03_queries.sql` file and execute the queries individually
to examine their results.

Execute `04_operations.sql` to explore CRUD operations,
transactions, views and database management.

### Step 5: Rebuild the database (Optional)

To create the database from scratch, create a new empty SQLite
database and execute the following files in order:

1. 01_schema.sql
2. 02_sample_data.sql
3. 03_queries.sql
4. 04_operations.sql

The transaction demonstrations use rollback operations to preserve
the original sample dataset.

## Learning Outcomes

This project provides practical experience in designing and managing
relational databases using SQL. It demonstrates how multiple tables
can be connected to manage structured data efficiently and solve
real-world business problems.

The project also provides experience in complex query writing,
database normalization concepts, data analysis, transaction
management and maintaining database integrity.

## Future Enhancements

- Integration with a web-based booking application.
- User authentication and registration.
- Real-time seat availability management.
- Online payment gateway integration.
- Automated ticket generation.
- Dynamic ticket pricing.
- Revenue visualization dashboard.
- Migration to MySQL or PostgreSQL.

## Disclaimer

This project is developed for educational and skill demonstration
purposes. All customer details, movie information and transactions
are fictional. Payment processing is simulated, and the project
is not a production-ready booking application.

## Author

**Rahul Roshan**

B.Tech – Information Technology

Narula Institute of Technology, Kolkata

GitHub: https://github.com/r-roshan1001/CineBook

---

If you find this project useful, consider giving the repository a star.
