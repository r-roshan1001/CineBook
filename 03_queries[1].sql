-- Read-only SQL practice: run individually to inspect each result.

-- Q01 | Basic SELECT: List all movies
SELECT * FROM movies;

-- Q02 | Basic SELECT: Select specific customer columns
SELECT full_name,email,city FROM customers;

-- Q03 | Filtering: Hindi movies rated at least 8
SELECT title,rating FROM movies WHERE language='Hindi' AND rating>=8;

-- Q04 | Filtering: Movies in selected genres
SELECT title,genre FROM movies WHERE genre IN ('Thriller','Drama');

-- Q05 | Filtering: Search movie titles
SELECT title FROM movies WHERE title LIKE '%the%';

-- Q06 | Filtering: Shows in price range
SELECT * FROM shows WHERE price BETWEEN 200 AND 260;

-- Q07 | Filtering: Upcoming shows in demo date range
SELECT * FROM shows WHERE starts_at>='2026-12-20' AND starts_at<'2026-12-22';

-- Q08 | Filtering: Pending payments without payment date
SELECT * FROM payments WHERE paid_at IS NULL;

-- Q09 | Sorting: Top three rated movies
SELECT title,rating FROM movies ORDER BY rating DESC,movie_id LIMIT 3;

-- Q10 | Distinct: Unique customer cities
SELECT DISTINCT city FROM customers ORDER BY city;

-- Q11 | Aggregates: Number of bookings
SELECT COUNT(*) AS total_bookings FROM bookings;

-- Q12 | Aggregates: Minimum maximum and average base price
SELECT MIN(price) AS min_price, MAX(price) AS max_price, ROUND(AVG(price),2) AS avg_price FROM shows;

-- Q13 | Aggregates: Total collected revenue excluding refunds
SELECT SUM(amount) AS revenue_inr FROM payments WHERE status='Paid';

-- Q14 | Group by: Bookings by status
SELECT status,COUNT(*) AS booking_count FROM bookings GROUP BY status;

-- Q15 | Group by: Movies by language
SELECT language,COUNT(*) AS movie_count FROM movies GROUP BY language;

-- Q16 | Having: Customers with at least two confirmed bookings
SELECT customer_id,COUNT(*) AS booking_count FROM bookings WHERE status='Confirmed' GROUP BY customer_id HAVING COUNT(*)>=2;

-- Q17 | CASE: Classify show prices
SELECT show_id,price,CASE WHEN price>=280 THEN 'High' WHEN price>=220 THEN 'Medium' ELSE 'Budget' END AS price_band FROM shows;

-- Q18 | Functions: Format customer names and email domains
SELECT UPPER(full_name) AS customer, SUBSTR(email,INSTR(email,'@')+1) AS email_domain FROM customers;

-- Q19 | Inner join: Show schedule with movie titles
SELECT s.show_id,m.title,s.starts_at,s.price FROM shows s INNER JOIN movies m ON m.movie_id=s.movie_id;

-- Q20 | Multi-table join: Full show schedule by venue
SELECT m.title,t.name,sc.screen_name,s.starts_at,s.price FROM shows s JOIN movies m ON m.movie_id=s.movie_id JOIN screens sc ON sc.screen_id=s.screen_id JOIN theaters t ON t.theater_id=sc.theater_id ORDER BY s.starts_at;

-- Q21 | Left join: All customers including those without bookings
SELECT c.full_name,COUNT(b.booking_id) AS booking_count FROM customers c LEFT JOIN bookings b ON b.customer_id=c.customer_id GROUP BY c.customer_id,c.full_name;

-- Q22 | Left join: Movies without scheduled shows
SELECT m.title FROM movies m LEFT JOIN shows s ON s.movie_id=m.movie_id WHERE s.show_id IS NULL;

-- Q23 | Self join: Customer pairs from same city
SELECT a.full_name AS customer_1,b.full_name AS customer_2,a.city FROM customers a JOIN customers b ON a.city=b.city AND a.customer_id<b.customer_id;

-- Q24 | Cross join: Possible movie and theater combinations
SELECT m.title,t.name FROM movies m CROSS JOIN theaters t;

-- Q25 | Right join: All movies including unscheduled movies (SQLite 3.39+)
SELECT m.title,s.show_id FROM shows s RIGHT JOIN movies m ON m.movie_id=s.movie_id;

-- Q26 | Full outer join: All movies and all shows (SQLite 3.39+)
SELECT m.title,s.show_id FROM movies m FULL OUTER JOIN shows s ON m.movie_id=s.movie_id;

-- Q27 | Multi-table join: Confirmed ticket details
SELECT b.booking_id,c.full_name,m.title,st.seat_label,tk.fare FROM tickets tk JOIN bookings b ON b.booking_id=tk.booking_id JOIN customers c ON c.customer_id=b.customer_id JOIN shows s ON s.show_id=b.show_id JOIN movies m ON m.movie_id=s.movie_id JOIN seats st ON st.seat_id=tk.seat_id WHERE b.status='Confirmed' AND tk.status='Reserved';

-- Q28 | Join and aggregate: Revenue per movie including zero
SELECT m.title,COALESCE(SUM(p.amount),0) AS revenue FROM movies m LEFT JOIN shows s ON s.movie_id=m.movie_id LEFT JOIN bookings b ON b.show_id=s.show_id LEFT JOIN payments p ON p.booking_id=b.booking_id AND p.status='Paid' GROUP BY m.movie_id,m.title ORDER BY revenue DESC;

-- Q29 | Scalar subquery: Shows priced above average
SELECT * FROM shows WHERE price>(SELECT AVG(price) FROM shows);

-- Q30 | IN subquery: Customers with paid bookings
SELECT full_name FROM customers WHERE customer_id IN (SELECT b.customer_id FROM bookings b JOIN payments p ON p.booking_id=b.booking_id WHERE p.status='Paid');

-- Q31 | Correlated subquery: Shows priced above their movie average
SELECT s.show_id,s.movie_id,s.price FROM shows s WHERE s.price>(SELECT AVG(s2.price) FROM shows s2 WHERE s2.movie_id=s.movie_id);

-- Q32 | EXISTS: Customers with pending bookings
SELECT c.full_name FROM customers c WHERE EXISTS (SELECT 1 FROM bookings b WHERE b.customer_id=c.customer_id AND b.status='Pending');

-- Q33 | NOT EXISTS: Customers who never booked
SELECT c.full_name FROM customers c WHERE NOT EXISTS (SELECT 1 FROM bookings b WHERE b.customer_id=c.customer_id);

-- Q34 | Nested subquery: Second highest distinct show price
SELECT MAX(price) AS second_highest FROM shows WHERE price<(SELECT MAX(price) FROM shows);

-- Q35 | Set operation: Cities represented by customers or theaters
SELECT city FROM customers UNION SELECT city FROM theaters;

-- Q36 | Set operation: Customer cities without theaters
SELECT city FROM customers EXCEPT SELECT city FROM theaters;

-- Q37 | CTE: Customer spending report
WITH spending AS (SELECT b.customer_id,SUM(p.amount) AS total FROM bookings b JOIN payments p ON p.booking_id=b.booking_id WHERE p.status='Paid' GROUP BY b.customer_id) SELECT c.full_name,COALESCE(s.total,0) AS total_spent FROM customers c LEFT JOIN spending s ON s.customer_id=c.customer_id ORDER BY total_spent DESC;

-- Q38 | Window function: Rank movies by rating
SELECT title,rating,DENSE_RANK() OVER(ORDER BY rating DESC) AS rating_rank FROM movies;

-- Q39 | Window function: Rank shows within each movie by price
SELECT show_id,movie_id,price,ROW_NUMBER() OVER(PARTITION BY movie_id ORDER BY price DESC,show_id) AS price_rank FROM shows;

-- Q40 | Window function: Running daily revenue
WITH daily AS (SELECT DATE(paid_at) AS day,SUM(amount) AS revenue FROM payments WHERE status='Paid' GROUP BY DATE(paid_at)) SELECT day,revenue,SUM(revenue) OVER(ORDER BY day ROWS UNBOUNDED PRECEDING) AS cumulative_revenue FROM daily;

-- Q41 | Business analytics: Available seats for show 1
SELECT st.seat_label,st.seat_type,s.price+CASE WHEN st.seat_type='Premium' THEN 80 ELSE 0 END AS fare FROM shows s JOIN seats st ON st.screen_id=s.screen_id WHERE s.show_id=1 AND NOT EXISTS (SELECT 1 FROM tickets tk WHERE tk.show_id=s.show_id AND tk.seat_id=st.seat_id AND tk.status='Reserved') ORDER BY st.seat_label;

-- Q42 | Business analytics: Occupancy by show including pending reservations
WITH capacity AS (SELECT screen_id,COUNT(*) AS seats FROM seats GROUP BY screen_id), reserved AS (SELECT show_id,COUNT(*) AS occupied FROM tickets WHERE status='Reserved' GROUP BY show_id) SELECT s.show_id,m.title,c.seats,COALESCE(r.occupied,0) AS reserved,c.seats-COALESCE(r.occupied,0) AS available,ROUND(100.0*COALESCE(r.occupied,0)/c.seats,2) AS occupancy_pct FROM shows s JOIN movies m ON m.movie_id=s.movie_id JOIN capacity c ON c.screen_id=s.screen_id LEFT JOIN reserved r ON r.show_id=s.show_id;

-- Q43 | Business analytics: Revenue by theater
SELECT t.name,COALESCE(SUM(p.amount),0) AS revenue FROM theaters t LEFT JOIN screens sc ON sc.theater_id=t.theater_id LEFT JOIN shows s ON s.screen_id=sc.screen_id LEFT JOIN bookings b ON b.show_id=s.show_id LEFT JOIN payments p ON p.booking_id=b.booking_id AND p.status='Paid' GROUP BY t.theater_id,t.name ORDER BY revenue DESC;

-- Q44 | Business analytics: Payment method breakdown
SELECT method,COUNT(*) AS transactions,SUM(amount) AS revenue FROM payments WHERE status='Paid' GROUP BY method;

-- Q45 | Business analytics: Cancellation rate
SELECT ROUND(100.0*SUM(CASE WHEN status='Cancelled' THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),2) AS cancellation_pct FROM bookings;

-- Q46 | Data quality: Find payment and ticket total mismatches
SELECT b.booking_id,p.amount,SUM(t.fare) AS ticket_total FROM bookings b JOIN payments p ON p.booking_id=b.booking_id JOIN tickets t ON t.booking_id=b.booking_id GROUP BY b.booking_id,p.amount HAVING p.amount<>SUM(t.fare);

-- Q47 | Data quality: Find inconsistent booking and ticket statuses
SELECT b.booking_id,t.ticket_id FROM bookings b JOIN tickets t ON t.booking_id=b.booking_id WHERE (b.status='Cancelled' AND t.status<>'Released') OR (b.status<>'Cancelled' AND t.status<>'Reserved');
