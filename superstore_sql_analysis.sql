CREATE TABLE orders (
  ship_mode    VARCHAR(20),
  segment      VARCHAR(20),
  country      VARCHAR(30),
  city         VARCHAR(50),
  state        VARCHAR(40),
  postal_code  VARCHAR(10),
  region       VARCHAR(15),
  category     VARCHAR(20),
  sub_category VARCHAR(20),
  sales        NUMERIC(12,4),
  quantity     INT,
  discount     NUMERIC(5,2),
  profit       NUMERIC(12,4)
);

SELECT * FROM orders;

-- What are the total sales, total profit, and total quantity sold?
SELECT
	SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity_sold
FROM orders;

-- Which product category has the highest sales?
SELECT
    category,
    SUM(sales) AS total_sales
FROM orders
GROUP BY category
ORDER BY total_sales DESC;

-- Which product category generates the highest profit?
SELECT
    category,
    SUM(profit) AS total_profit
FROM orders
GROUP BY category
ORDER BY total_profit DESC;

-- Which sub-category has the highest sales?
SELECT
    sub_category,
    SUM(sales) AS total_sales
FROM orders
GROUP BY sub_category
ORDER BY total_sales DESC;

-- Which region generates the highest sales?
SELECT
    region,
    SUM(sales) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;

-- Which 10 states generate the highest profit?
SELECT
    state,
    SUM(profit) AS total_profit
FROM orders
GROUP BY state
ORDER BY total_profit DESC
LIMIT 10;

-- Which customer segment generates the highest sales?
SELECT
    segment,
    SUM(sales) AS total_sales
FROM orders
GROUP BY segment
ORDER BY total_sales DESC;

-- Which shipping mode is used most frequently?
SELECT
    ship_mode,
    COUNT(*) AS total_orders
FROM orders
GROUP BY ship_mode
ORDER BY total_orders DESC;

-- What is the average discount given in each category?
SELECT
    category,
    AVG(discount) AS average_discount
FROM orders
GROUP BY category
ORDER BY average_discount DESC;

-- Which sub-categories are generating an overall loss?
SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM orders
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit;

-- Total rows and overall profit margin
SELECT
    COUNT(*) AS total_rows,
    100 * SUM(profit) / SUM(sales) AS profit_margin_pct
FROM orders;

-- Profit margin by category
SELECT
    category,
    100 * SUM(profit) / SUM(sales) AS margin_pct
FROM orders
GROUP BY category
ORDER BY margin_pct DESC;

-- Discount vs profit
SELECT
    discount,
    SUM(profit) AS total_profit
FROM orders
GROUP BY discount
ORDER BY discount;

