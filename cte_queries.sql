
-- CTE Queries

-- Simple CTE
WITH Sales AS (
 SELECT * FROM Orders
)
SELECT * FROM Sales;


-- Multiple CTE
WITH CustomerOrders AS (
 SELECT customer_id, COUNT(*) total_orders
 FROM Orders
 GROUP BY customer_id
),
CustomerNames AS (
 SELECT customer_id, customer_name
 FROM Customers
)
SELECT c.customer_name, o.total_orders
FROM CustomerNames c
JOIN CustomerOrders o
ON c.customer_id=o.customer_id;


-- Aggregation CTE
WITH TotalSales AS (
 SELECT product_id, SUM(quantity) total_quantity
 FROM Orders
 GROUP BY product_id
)
SELECT * FROM TotalSales;


-- CTE with JOIN
WITH SalesReport AS (
 SELECT c.customer_name,p.product_name,o.quantity
 FROM Orders o
 JOIN Customers c ON o.customer_id=c.customer_id
 JOIN Products p ON o.product_id=p.product_id
)
SELECT * FROM SalesReport;


-- Recursive CTE example
WITH RECURSIVE Numbers AS (
 SELECT 1 AS number
 UNION ALL
 SELECT number+1 FROM Numbers WHERE number < 5
)
SELECT * FROM Numbers;
