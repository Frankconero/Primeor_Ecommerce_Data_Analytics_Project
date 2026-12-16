CREATE DATABASE Primeor_Ecommerce_DB;

USE Primeor_Ecommerce_DB;
SELECT COUNT(*) AS Total_Records
FROM dbo.Primeor_Ecommerce_Cleaned;

-- QUERY 1: Top 10 profitable products
SELECT TOP 10
    product_name,
    SUM(profit) AS Total_Profit
FROM dbo.Primeor_Ecommerce_Cleaned
GROUP BY product_name
ORDER BY Total_Profit DESC;

--QUERY 2: Top 10 customers by sales
SELECT TOP 10
    customer_name,
    SUM(sales) AS Total_Sales
FROM dbo.Primeor_Ecommerce_Cleaned
GROUP BY customer_name
ORDER BY Total_Sales DESC;

-- QUERY 3: Region-wise total sales
SELECT
    region,
    SUM(sales) AS Total_Sales
FROM dbo.Primeor_Ecommerce_Cleaned
GROUP BY region
ORDER BY Total_Sales DESC;

--QUERY 4: Category-wise average profit 
SELECT
    category,
    CAST(AVG(profit) AS DECIMAL(18,2)) AS Average_Profit
FROM dbo.Primeor_Ecommerce_Cleaned
GROUP BY category
ORDER BY Average_Profit DESC;

--QUERY 5: Highest discount category
SELECT
    category,
    CAST(AVG(discount) AS DECIMAL(10,4)) AS Average_Discount
FROM dbo.Primeor_Ecommerce_Cleaned
GROUP BY category
ORDER BY Average_Discount DESC;

--QUERY 6: Orders with negative profit
SELECT
    order_id,
    product_name,
    sales,
    profit
FROM dbo.Primeor_Ecommerce_Cleaned
WHERE profit < 0
ORDER BY profit ASC;

-- QUERY 6B: Total Number of Loss-making Records
SELECT
    COUNT(*) AS Loss_Making_Records,
    COUNT(DISTINCT order_id) AS Affected_Orders,
    CAST(SUM(profit) AS DECIMAL(18,2)) AS Total_Loss
FROM dbo.Primeor_Ecommerce_Cleaned
WHERE profit < 0;

--QUERY 7: Monthly sales trend
SELECT
    YEAR(order_date) AS Sales_Year,
    MONTH(order_date) AS Sales_Month,
    DATENAME(MONTH, order_date) AS Month_Name,
    CAST(SUM(sales) AS DECIMAL(18,2)) AS Total_Sales
FROM dbo.Primeor_Ecommerce_Cleaned
GROUP BY
    YEAR(order_date),
    MONTH(order_date),
    DATENAME(MONTH, order_date)
ORDER BY
    Sales_Year,
    Sales_Month;

--QUERY 8: Market-wise revenue analysis
SELECT
    market,
    CAST(SUM(sales) AS DECIMAL(18,2)) AS Total_Revenue
FROM dbo.Primeor_Ecommerce_Cleaned
GROUP BY market
ORDER BY Total_Revenue DESC;

--QUERY 9: Top-performing sub-categories
SELECT
    sub_category,
    CAST(SUM(profit) AS DECIMAL(18,2)) AS Total_Profit
FROM dbo.Primeor_Ecommerce_Cleaned
GROUP BY sub_category
ORDER BY Total_Profit DESC;

--QUERY 10: Ship mode usage analysis
SELECT
    ship_mode,
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT order_id) AS Unique_Orders
FROM dbo.Primeor_Ecommerce_Cleaned
GROUP BY ship_mode
ORDER BY Total_Records DESC;
















