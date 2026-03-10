 View --
CREATE VIEW sales_analysis AS
SELECT
order_id,
order_date,
region,
product_category,
product_name,
sales,
cost,
discount,
quantity,
(sales - cost) AS profit,
((sales - cost)/sales)*100 AS profit_margin
FROM Sales


-- Total profit per Region --
SELECT 
    region,
    ROUND(SUM(sales),2) AS total_revenue,
    ROUND(SUM(profit),2) AS total_profit
FROM sales_analysis
GROUP BY region
ORDER BY total_revenue DESC;


-- Discount impact analysys --

SELECT 
    product_name,
    AVG(discount) AS avg_discount,
    AVG(profit_margin) AS avg_margin
FROM sales_analysis
GROUP BY product_name
ORDER BY avg_discount DESC;


-- Regions sell well but less profitable --

SELECT 
    region,
    SUM(sales) AS revenue,
    SUM(profit) AS profit,
    AVG(profit_margin) AS avg_margin
FROM sales_analysis
GROUP BY region
ORDER BY --avg_margin
revenue
ASC;


--- Monthly revenue trend --

SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(sales) AS monthly_revenue
FROM sales_analysis
GROUP BY 
    YEAR(order_date),
    MONTH(order_date)
ORDER BY year, month;


-- Top profitable--

SELECT TOP 10
    product_name,
    SUM(profit) AS total_profit
FROM sales_analysis
GROUP BY product_name
ORDER BY total_profit DESC;

-- Less Profitable --

SELECT TOP 10
    product_name,
    SUM(profit) AS total_profit
FROM sales_analysis
GROUP BY product_name
ORDER BY total_profit ASC;