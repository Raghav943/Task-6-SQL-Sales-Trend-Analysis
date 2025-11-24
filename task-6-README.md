# Task 6 – Monthly Sales Trend Analysis using SQL

## 📌 Objective
Analyze monthly revenue and order volume using SQL from an online sales dataset.

## 🛠 Tools Used
- SQLite
- DB Browser for SQLite

## 📊 SQL Queries Used

### 1️⃣ Monthly Sales Summary
```sql
SELECT 
    strftime('%Y', order_date) AS year,
    strftime('%m', order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales
GROUP BY year, month
ORDER BY year, month;
