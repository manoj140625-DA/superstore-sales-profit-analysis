create database store_analytics;
use store_analytics;

-- ==========================================================
-- PROJECT : Superstore Sales & Profit Analysis
-- TOOL    : MySQL
-- TABLES  : orders, customers, products, returns, regional_managers
-- ==========================================================


-- 1. Overall KPIs (sales, profit, orders, margin)
SELECT ROUND(SUM(sales),2) AS total_sales,
       ROUND(SUM(profit),2) AS total_profit,
       COUNT(DISTINCT order_id) AS total_orders,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS profit_margin_pct
FROM orders;

-- 2. Category wise sales and profit
SELECT p.category,
       ROUND(SUM(o.sales),2) AS sales,
       ROUND(SUM(o.profit),2) AS profit
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY profit DESC;

-- 3. Region wise performance
SELECT c.region,
       ROUND(SUM(o.sales),2) AS sales,
       ROUND(SUM(o.profit),2) AS profit
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.region
ORDER BY sales DESC;

-- 4. Top 10 loss making products
SELECT p.product_name, p.sub_category,
       ROUND(SUM(o.profit),2) AS total_profit
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name, p.sub_category
ORDER BY total_profit ASC
LIMIT 10;

-- 5. Year on year sales growth (CTE + LAG)
WITH yearly AS (
    SELECT YEAR(order_date) AS yr, SUM(sales) AS sales
    FROM orders
    GROUP BY YEAR(order_date)
)
SELECT yr,
       ROUND(sales,2) AS sales,
       ROUND((sales - LAG(sales) OVER (ORDER BY yr))
             / LAG(sales) OVER (ORDER BY yr) * 100, 2) AS yoy_growth_pct
FROM yearly;

-- 6. Discount vs profit
SELECT discount,
       COUNT(*) AS line_items,
       ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS margin_pct
FROM orders
GROUP BY discount
ORDER BY discount;

-- 7. Top 10 customers
SELECT c.customer_name, c.segment,
       ROUND(SUM(o.sales),2) AS sales,
       ROUND(SUM(o.profit),2) AS profit
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, c.segment
ORDER BY sales DESC
LIMIT 10;

-- 7b. Segment wise performance
SELECT c.segment,
       ROUND(SUM(o.sales),2) AS sales,
       ROUND(SUM(o.profit),2) AS profit
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.segment
ORDER BY sales DESC;

-- 8. Return rate by category
SELECT p.category,
       COUNT(DISTINCT o.order_id) AS total_orders,
       COUNT(DISTINCT r.order_id) AS returned_orders,
       ROUND(COUNT(DISTINCT r.order_id) / COUNT(DISTINCT o.order_id) * 100, 2) AS return_rate_pct
FROM orders o
JOIN products p ON o.product_id = p.product_id
LEFT JOIN returns r ON o.order_id = r.order_id
GROUP BY p.category
ORDER BY return_rate_pct DESC;

-- 9. Shipping days by ship mode
SELECT ship_mode,
       ROUND(AVG(DATEDIFF(ship_date, order_date)),2) AS avg_ship_days,
       MAX(DATEDIFF(ship_date, order_date)) AS max_ship_days
FROM orders
GROUP BY ship_mode
ORDER BY avg_ship_days DESC;

-- 10. Monthly sales trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       ROUND(SUM(sales),2) AS sales,
       ROUND(SUM(profit),2) AS profit
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;