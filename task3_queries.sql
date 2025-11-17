-- 1. Simple SELECT
SELECT * FROM customers;

-- 2. WHERE filter
SELECT * FROM orders
WHERE amount > 1000;

-- 3. ORDER BY
SELECT * FROM orders
ORDER BY amount DESC;

-- 4. GROUP BY + Aggregate
SELECT customer_id, SUM(amount) AS total_spend
FROM orders
GROUP BY customer_id;

-- 5. INNER JOIN
SELECT c.name, o.order_id, o.amount
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

-- 6. LEFT JOIN
SELECT c.name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 7. Subquery
SELECT name 
FROM customers
WHERE customer_id IN (
    SELECT customer_id 
    FROM orders 
    WHERE amount > 500
);

-- 8. Create a View
CREATE VIEW customer_sales AS
SELECT c.name, SUM(o.amount) AS total_spend
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

-- 9. Use the View
SELECT * FROM customer_sales;

-- 10. Create Index
CREATE INDEX idx_customer ON orders(customer_id);
