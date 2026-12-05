USE SuperstoreDB;
GO

SELECT name
FROM sys.tables;
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
SELECT COUNT(*) AS Total_Records
FROM [dbo].[Superstore.];

SELECT TOP 10 *
FROM [dbo].[Superstore.];

SELECT ROUND(SUM(Sales), 2) AS Total_Sales
FROM [dbo].[Superstore.];

SELECT ROUND(SUM(Profit), 2) AS Total_Profit
FROM [dbo].[Superstore.];

SELECT COUNT(DISTINCT [Customer_ID]) AS Total_Customers
FROM [dbo].[Superstore.];

SELECT DISTINCT Category
FROM [dbo].[Superstore.];

SELECT *
FROM [dbo].[Superstore.]
WHERE Sales > 1000;

SELECT *
FROM [dbo].[Superstore.]
WHERE Category = 'Technology';

SELECT TOP 10
    [Product_Name], Sales
FROM [dbo].[Superstore.]
ORDER BY Sales DESC;

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM [dbo].[Superstore.]
GROUP BY Category;

SELECT
    Region,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM [dbo].[Superstore.]
GROUP BY Region
ORDER BY Total_Profit DESC;

SELECT
    ROUND(AVG(Sales), 2) AS Average_Sales
FROM [dbo].[Superstore.];

SELECT
    COUNT(DISTINCT [Order_ID]) AS Total_Orders
FROM [dbo].[Superstore.];

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM [dbo].[Superstore.]
GROUP BY Category;

SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM [dbo].[Superstore.]
GROUP BY Category
HAVING SUM(Sales) > 700000;

SELECT
    [Sub_Category],
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM [dbo].[Superstore.]
GROUP BY [Sub_Category]
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;


WITH CustomerSales AS
(
    SELECT
        [Customer_ID],
        [Customer_Name],
        SUM(Sales) AS Total_Sales
    FROM [dbo].[Superstore.]
    GROUP BY [Customer_ID], [Customer_Name]
),
CustomerOrders AS
(
    SELECT
        [Customer_ID],
        COUNT(DISTINCT [Order_ID]) AS Total_Orders
    FROM [dbo].[Superstore.]
    GROUP BY [Customer_ID]
)
SELECT TOP 10
    cs.[Customer_Name],
    ROUND(cs.Total_Sales, 2) AS Total_Sales,
    co.Total_Orders
FROM CustomerSales cs
INNER JOIN CustomerOrders co
    ON cs.[Customer_ID] = co.[Customer_ID]
ORDER BY cs.Total_Sales DESC;


SELECT
    c.[Customer_ID],
    c.[Customer_Name],
    COUNT(DISTINCT o.[Order_ID]) AS Total_Orders
FROM
(
    SELECT DISTINCT [Customer_ID], [Customer_Name]
    FROM [dbo].[Superstore.]
) AS c
LEFT JOIN [dbo].[Superstore.] AS o
    ON c.[Customer_ID] = o.[Customer_ID]
GROUP BY
    c.[Customer_ID],
    c.[Customer_Name]
ORDER BY Total_Orders DESC;

SELECT TOP 5
    [Product_Name],
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM [dbo].[Superstore.]
GROUP BY [Product_Name]
ORDER BY Total_Profit DESC;

SELECT TOP 5
    State,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM [dbo].[Superstore.]
GROUP BY State
ORDER BY Total_Sales DESC;

SELECT
    Category,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2
    ) AS Profit_Margin
FROM [dbo].[Superstore.]
GROUP BY Category
ORDER BY Profit_Margin DESC;

SELECT
    [Order_ID],
    [Product_Name],
    Sales,
    Profit
FROM [dbo].[Superstore.]
WHERE Profit < 0
ORDER BY Profit ASC;

SELECT
    [Ship_Mode],
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM [dbo].[Superstore.]
GROUP BY [Ship_Mode]
ORDER BY Total_Sales DESC;

SELECT
    YEAR([Order_Date]) AS Order_Year,
    MONTH([Order_Date]) AS Order_Month,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM [dbo].[Superstore.]
GROUP BY
    YEAR([Order_Date]),
    MONTH([Order_Date])
ORDER BY
    Order_Year,
    Order_Month;

SELECT
    Discount,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM [dbo].[Superstore.]
GROUP BY Discount
ORDER BY Discount;