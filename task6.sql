-- Create Table (optional)
CREATE TABLE online_sales (
    order_id    INTEGER,
    order_date  TEXT,
    product_id  INTEGER,
    amount      REAL
);

-- Insert Data
INSERT INTO online_sales (order_id, order_date, product_id, amount) VALUES
(1, '2023-01-15', 101, 450),
(2, '2023-01-19', 103, 250),
(3, '2023-02-02', 102, 320),
(4, '2023-02-14', 104, 610),
(5, '2023-02-21', 105, 280),
(6, '2023-03-04', 106, 900),
(7, '2023-03-12', 102, 120),
(8, '2023-03-28', 101, 850),
(9, '2023-04-01', 103, 450),
(10, '2023-04-15', 105, 150),
(11, '2023-04-30', 104, 670),
(12, '2023-05-08', 106, 230),
(13, '2023-05-22', 102, 510),
(14, '2023-05-29', 105, 175),
(15, '2023-06-05', 101, 999),
(16, '2023-06-18', 103, 410),
(17, '2023-06-29', 104, 590),
(18, '2023-07-03', 102, 350),
(19, '2023-07-20', 105, 270),
(20, '2023-07-27', 106, 780);

-- Main Task Query
SELECT 
    strftime('%Y', order_date) AS year,
    strftime('%m', order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales
GROUP BY year, month
ORDER BY year, month;

-- Optional: Top 3 Months by Revenue
SELECT 
    strftime('%Y-%m', order_date) AS month,
    SUM(amount) AS revenue
FROM online_sales
GROUP BY month
ORDER BY revenue DESC
LIMIT 3;
