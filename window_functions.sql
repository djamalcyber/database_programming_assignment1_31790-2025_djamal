
-- SQL Window Functions

-- Ranking Functions
SELECT product_name, price,
ROW_NUMBER() OVER(ORDER BY price DESC) row_number,
RANK() OVER(ORDER BY price DESC) ranking,
DENSE_RANK() OVER(ORDER BY price DESC) dense_rank,
PERCENT_RANK() OVER(ORDER BY price DESC) percent_rank
FROM Products;


-- Aggregate Window Functions
SELECT product_id, quantity,
SUM(quantity) OVER() total_quantity,
AVG(quantity) OVER() average_quantity,
MIN(quantity) OVER() minimum_quantity,
MAX(quantity) OVER() maximum_quantity
FROM Orders;


-- Navigation Functions
SELECT order_date, quantity,
LAG(quantity) OVER(ORDER BY order_date) previous_quantity,
LEAD(quantity) OVER(ORDER BY order_date) next_quantity
FROM Orders;


-- Distribution Functions
SELECT product_name, price,
NTILE(3) OVER(ORDER BY price) price_group,
CUME_DIST() OVER(ORDER BY price) distribution
FROM Products;
