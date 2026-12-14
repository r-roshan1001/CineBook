-- Run after schema and sample data. All demo changes are rolled back.
PRAGMA foreign_keys = ON;
-- 48. CRUD: create, read, update, delete a test customer.
BEGIN;
INSERT INTO customers VALUES (99,'Test Customer','test@example.com','Kolkata','2026-12-15');
SELECT * FROM customers WHERE customer_id=99;
UPDATE customers SET city='Howrah' WHERE customer_id=99;
DELETE FROM customers WHERE customer_id=99;
ROLLBACK;

-- 49. DDL and view: create a reusable paid booking report.
BEGIN;
CREATE VIEW paid_booking_report AS
SELECT b.booking_id,c.full_name,m.title,p.amount,p.method
FROM bookings b JOIN customers c ON c.customer_id=b.customer_id
JOIN shows s ON s.show_id=b.show_id JOIN movies m ON m.movie_id=s.movie_id
JOIN payments p ON p.booking_id=b.booking_id WHERE p.status='Paid';
SELECT * FROM paid_booking_report;
DROP VIEW paid_booking_report;
ROLLBACK;

-- 50. Transaction: reserve an available seat and record payment atomically.
-- For real application use, rollback on any SQL error, and commit only after payment confirmation.
BEGIN IMMEDIATE;
INSERT INTO bookings VALUES (99,10,10,'2026-12-15 12:00','Confirmed');
INSERT INTO tickets VALUES (99,99,10,2,13,260,'Reserved');
INSERT INTO payments VALUES (99,99,260,'UPI','Paid','2026-12-15 12:00');
SELECT * FROM bookings WHERE booking_id=99;
-- COMMIT would persist the new booking; rollback preserves the sample dataset.
ROLLBACK;

-- 51. Cancellation and refund simulation: release seats in the same transaction.
BEGIN IMMEDIATE;
UPDATE bookings SET status='Cancelled' WHERE booking_id=1 AND status='Confirmed';
UPDATE tickets SET status='Released' WHERE booking_id=1;
UPDATE payments SET status='Refunded' WHERE booking_id=1 AND status='Paid';
SELECT b.booking_id,b.status,p.status AS payment_status FROM bookings b JOIN payments p ON p.booking_id=b.booking_id WHERE b.booking_id=1;
ROLLBACK;

-- 52. SAVEPOINT: undo part of a transaction.
BEGIN;
SAVEPOINT price_change;
UPDATE shows SET price=price+20 WHERE show_id=1;
ROLLBACK TO price_change;
RELEASE price_change;
ROLLBACK;

-- 53. Query plan: inspect index usage.
EXPLAIN QUERY PLAN SELECT * FROM bookings WHERE customer_id=1;
