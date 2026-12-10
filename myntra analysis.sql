
CREATE DATABASE myntra_analytics;

USE myntra_analytics;


SELECT COUNT(*) 
FROM myntra_sales;

USE myntra_analytics;

SHOW TABLES;

USE myntra_analytics;

RENAME TABLE myntra_cleaned TO myntra_sales;

USE myntra_analytics;

SELECT
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    SUM(Quantity) AS Units_Sold,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM myntra_sales;


SELECT
    Category,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Quantity) AS Units_Sold,
    SUM(Revenue) AS Total_Revenue
FROM myntra_sales
GROUP BY Category
ORDER BY Total_Revenue DESC;

SELECT
    Brand,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Quantity) AS Units_Sold,
    SUM(Revenue) AS Total_Revenue
FROM myntra_sales
GROUP BY Brand
ORDER BY Total_Revenue DESC
LIMIT 5;


SELECT
    Year,
    Month_Number,
    Month,
    SUM(Revenue) AS Total_Revenue,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM myntra_sales
GROUP BY Year, Month_Number, Month
ORDER BY Year, Month_Number;

SELECT
    CASE
        WHEN Discount_Percent = 0 THEN 'No Discount'
        WHEN Discount_Percent <= 20 THEN '1-20%'
        WHEN Discount_Percent <= 40 THEN '21-40%'
        ELSE 'Above 40%'
    END AS Discount_Band,
    COUNT(*) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    ROUND(AVG(Discount_Percent), 2) AS Average_Discount
FROM myntra_sales
GROUP BY Discount_Band
ORDER BY Total_Revenue DESC;

SELECT
    Returned,
    COUNT(*) AS Total_Orders,
    SUM(Refund_Amount) AS Total_Refund,
    ROUND(AVG(Refund_Amount), 2) AS Average_Refund
FROM myntra_sales
GROUP BY Returned;


SELECT
    City,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Quantity) AS Units_Sold,
    SUM(Revenue) AS Total_Revenue,
    ROUND(AVG(Revenue), 2) AS Average_Order_Value
FROM myntra_sales
GROUP BY City
ORDER BY Total_Revenue DESC;

SELECT
    Order_Status,
    COUNT(*) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM myntra_sales),
        2
    ) AS Order_Percentage
FROM myntra_sales
GROUP BY Order_Status
ORDER BY Total_Orders DESC;

SELECT
    Product,
    Category,
    SUM(Quantity) AS Units_Sold,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue
FROM myntra_sales
GROUP BY Product, Category
ORDER BY Total_Revenue DESC
LIMIT 10;


SELECT
    Category,
    COUNT(*) AS Total_Orders,
    SUM(CASE WHEN Returned = 'Yes' THEN 1 ELSE 0 END) AS Returned_Orders,
    ROUND(
        SUM(CASE WHEN Returned = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS Return_Rate
FROM myntra_sales
GROUP BY Category
ORDER BY Return_Rate DESC;


SELECT
    Category,
    ROUND(AVG(Rating), 2) AS Average_Rating,
    SUM(Review_Count) AS Total_Reviews,
    COUNT(*) AS Total_Products_Orders
FROM myntra_sales
GROUP BY Category
ORDER BY Average_Rating DESC;

SELECT
    Category,
    SUM(Revenue) AS Total_Revenue,
    ROUND(
        SUM(Revenue) * 100.0 /
        (SELECT SUM(Revenue) FROM myntra_sales),
        2
    ) AS Revenue_Contribution_Percentage
FROM myntra_sales
GROUP BY Category
ORDER BY Total_Revenue DESC;

SELECT
    Year,
    Month_Number,
    Month,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    ROUND(SUM(Revenue) / COUNT(DISTINCT Order_ID), 2) AS Average_Order_Value
FROM myntra_sales
GROUP BY Year, Month_Number, Month
ORDER BY Year, Month_Number;

SELECT
    MONTH(Order_Date) AS Month_Number,
    COUNT(*) AS Total_Orders
FROM myntra_sales
GROUP BY MONTH(Order_Date)
ORDER BY Month_Number;

SELECT
    YEAR(Order_Date) AS Year,
    MONTH(Order_Date) AS Month_Number,
    DATE_FORMAT(Order_Date, '%b') AS Month,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    ROUND(SUM(Revenue) / COUNT(DISTINCT Order_ID), 2)
        AS Average_Order_Value
FROM myntra_sales
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Year, Month_Number;

SELECT
    YEAR(Order_Date) AS Year,
    MONTH(Order_Date) AS Month_Number,
    DATE_FORMAT(Order_Date, '%b') AS Month,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Revenue) AS Total_Revenue,
    ROUND(SUM(Revenue) / COUNT(DISTINCT Order_ID), 2)
        AS Average_Order_Value
FROM myntra_sales
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    DATE_FORMAT(Order_Date, '%b')
ORDER BY Year, Month_Number;