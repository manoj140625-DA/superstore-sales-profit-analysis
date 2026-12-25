# superstore-sales-profit-analysis

SQL project using MySQL to analyze sales, profit, customer behavior, product performance, return rates, and shipping trends.


## 📌 Project Overview
This project analyzes Superstore sales, profit, customer segments, product categories, regional performance and shipping methods using MySQL, and presents the results in an interactive Power BI dashboard.

## 🎯 Project Objectives
- Analyze total sales and total profit
- Identify top-performing and loss-making product categories
- Analyze regional sales performance
- Evaluate customer segment performance
- Analyze orders and delays by shipping mode
- Identify yearly sales trends
- Calculate profit margin and return rate
- Understand the impact of discount on profit

## 🛠️ Tools & Technologies
- MySQL (MySQL Workbench)
- Power BI
- Power Query & DAX

## 🗄️ Dataset

> Synthetic dataset created for practice. Period: 2023 to 2026.

| Table | Rows | Key Columns |
|---|---|---|
| orders | 9,553 | order_id, order_date, ship_date, ship_mode, sales, quantity, discount, profit |
| customers | 700 | customer_id, segment, region, state, city |
| products | 374 | product_id, category, sub_category, product_name, unit_price |
| returns | 280 | order_id, return_date, return_reason |
| regional_managers | 4 | region, regional_manager |

**Total:** 4,000 unique orders (9,553 line items) from 700 customers.

## 🧠 SQL Concepts Used
- SELECT, WHERE, ORDER BY, GROUP BY, HAVING
- Aggregate Functions
- JOINS (INNER, LEFT)
- Subqueries
- CASE Statements
- Common Table Expressions (CTEs)
- Window Functions (LAG)
- Date Functions (YEAR, DATEDIFF, DATE_FORMAT)

## 📊 Business Analysis
1. Total Sales, Profit and Margin
2. Sales and Profit by Category
3. Sales by Region
4. Top 10 Loss-Making Products
5. Year-on-Year Sales Growth
6. Discount vs Profit
7. Top Customers and Segment Performance
8. Return Rate by Category
9. Shipping Delay by Ship Mode
10. Monthly Sales Trend

## 📈 Power BI Dashboard
- **KPI cards:** Total Sales, Total Profit, Profit Margin %, Total Orders, Total Customers, Return Rate %
- **Charts:** Sales by Category, Sales by Region, Sales by Segment, Yearly Trend, Loss-Making Products, Discount vs Profit
- **Slicers:** Region, Year, Segment

## 💡 Key Insights

### Overall Performance
| Metric | Value |
|---|---|
| Total Sales | $5.22M |
| Total Profit | $151.23K |
| Profit Margin | 2.9% |
| Total Orders | 4,000 |
| Return Rate | 7.0% |

### Category
- **Technology** is the top performer: sales $3.52M, profit **+$277K**
- **Furniture** makes a loss of **-$144K**, mainly due to **Tables**
- **Office Supplies** has high volume but only **+$18K** profit

### Region
- **West** leads in sales ($1.53M), followed by **East** ($1.46M)
- **South** has the lowest sales ($0.97M)

### Discount Impact
- Margin is **18.8%** at 0% discount
- Margin turns negative at **20%+ discount** (-3.3%) and reaches **-61%** at 50%

### Segment
- **Consumer** contributes the most sales (55.8%), then **Corporate** (29.5%) and **Home Office** (14.8%)

## ✅ Recommendations
- Cap discounts at 20% for low-margin sub-categories such as Tables
- Review pricing and supplier cost for loss-making products
- Focus promotions on high-margin Technology products

## 👨‍💻 Author
Aspiring Data Analyst

![Dashboard](Superstore_Dashboard.png)