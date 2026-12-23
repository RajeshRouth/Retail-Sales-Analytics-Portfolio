CREATE DATABASE retail_sales_db;
USE retail_sales_db;

SELECT *
FROM retail_orders
LIMIT 10;
SELECT COUNT(*) AS Total_Orders
FROM retail_orders;
SELECT SUM(CAST(Sales AS DECIMAL(12,2))) AS Total_Sales
FROM retail_orders;
SELECT Sales
FROM retail_orders
LIMIT 10;
SELECT
    SUM(
        CAST(
            REPLACE(
                REPLACE(Sales, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Sales
FROM retail_orders;
SELECT
    SUM(
        CAST(
            REPLACE(
                REPLACE(Profit, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Profit
FROM retail_orders;
SELECT
    Region,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Sales, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Sales
FROM retail_orders
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT
    ProductName,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Sales, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Sales
FROM retail_orders
GROUP BY ProductName
ORDER BY Total_Sales DESC;
SELECT
    MONTH(OrderDate) AS Sales_Month,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Sales, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Sales
FROM retail_orders
GROUP BY MONTH(OrderDate)
ORDER BY Sales_Month;
SELECT OrderDate
FROM retail_orders
LIMIT 10;
SELECT
    MONTH(STR_TO_DATE(OrderDate, '%d-%m-%Y')) AS Sales_Month,
    MONTHNAME(STR_TO_DATE(OrderDate, '%d-%m-%Y')) AS Month_Name,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Sales, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Sales
FROM retail_orders
GROUP BY Sales_Month, Month_Name
ORDER BY Sales_Month;
SELECT
    Category,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Sales, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Sales
FROM retail_orders
GROUP BY Category
ORDER BY Total_Sales DESC;
SELECT
    SalesChannel,
    COUNT(*) AS Total_Orders,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Sales, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Sales
FROM retail_orders
GROUP BY SalesChannel
ORDER BY Total_Sales DESC;
SELECT
    Region,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Profit, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Profit
FROM retail_orders
GROUP BY Region
ORDER BY Total_Profit DESC;
SELECT
    ProductName,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Profit, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Profit
FROM retail_orders
GROUP BY ProductName
ORDER BY Total_Profit DESC;
SELECT
    COUNT(*) AS Total_Orders,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Sales, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Sales,
    ROUND(
        SUM(
            CAST(
                REPLACE(
                    REPLACE(Sales, 'â‚¹', ''),
                    ',', ''
                ) AS DECIMAL(15,2)
            )
        ) / COUNT(*),
        2
    ) AS Average_Order_Value
FROM retail_orders;
SELECT
    CustomerID,
    COUNT(*) AS Total_Orders,
    SUM(
        CAST(
            REPLACE(
                REPLACE(Sales, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Sales
FROM retail_orders
GROUP BY CustomerID
ORDER BY Total_Sales DESC
LIMIT 10;
USE retail_sales_db;

DESCRIBE retail_customers;
ALTER TABLE retail_customers
CHANGE COLUMN `ï»¿CustomerID` CustomerID TEXT;
SELECT
    o.CustomerID,
    c.CustomerName,
    COUNT(*) AS Total_Orders,
    SUM(
        CAST(
            REPLACE(
                REPLACE(o.Sales, 'â‚¹', ''),
                ',', ''
            ) AS DECIMAL(15,2)
        )
    ) AS Total_Sales
FROM retail_orders o
INNER JOIN retail_customers c
    ON o.CustomerID = c.CustomerID
GROUP BY
    o.CustomerID,
    c.CustomerName
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    c.CustomerID,
    c.CustomerName,
    COUNT(o.CustomerID) AS Total_Orders
FROM retail_customers c
LEFT JOIN retail_orders o
    ON c.CustomerID = o.CustomerID
GROUP BY
    c.CustomerID,
    c.CustomerName
ORDER BY Total_Orders ASC;
SELECT
    c.CustomerID,
    c.CustomerName
FROM retail_customers c
LEFT JOIN retail_orders o
    ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;
SELECT
    ProductName,
    SUM(
        CAST(
            REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Sales
FROM retail_orders
GROUP BY ProductName
HAVING Total_Sales > (
    SELECT AVG(Product_Sales)
    FROM (
        SELECT
            SUM(
                CAST(
                    REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
                    AS DECIMAL(15,2)
                )
            ) AS Product_Sales
        FROM retail_orders
        GROUP BY ProductName
    ) AS Product_Average
)
ORDER BY Total_Sales DESC;
SELECT
    ProductName,
    SUM(
        CAST(
            REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Sales,
    CASE
        WHEN SUM(
            CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2))
        ) >= 10000000 THEN 'High Sales'

        WHEN SUM(
            CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2))
        ) >= 1000000 THEN 'Medium Sales'

        ELSE 'Low Sales'
    END AS Sales_Category
FROM retail_orders
GROUP BY ProductName
ORDER BY Total_Sales DESC;
SELECT
    ProductName,
    SUM(
        CAST(
            REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Sales,
    ROUND(
        SUM(
            CAST(
                REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
                AS DECIMAL(15,2)
            )
        ) * 100 /
        (SELECT SUM(
            CAST(
                REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
                AS DECIMAL(15,2)
            )
        ) FROM retail_orders),
        2
    ) AS Sales_Percentage
FROM retail_orders
GROUP BY ProductName
ORDER BY Total_Sales DESC;
WITH Product_Sales AS (
    SELECT
        ProductName,
        SUM(
            CAST(
                REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
                AS DECIMAL(15,2)
            )
        ) AS Total_Sales
    FROM retail_orders
    GROUP BY ProductName
)
SELECT
    ProductName,
    Total_Sales,
    RANK() OVER (ORDER BY Total_Sales DESC) AS Sales_Rank
FROM Product_Sales;
WITH Product_Sales AS (
    SELECT
        ProductName,
        SUM(
            CAST(
                REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
                AS DECIMAL(15,2)
            )
        ) AS Total_Sales
    FROM retail_orders
    GROUP BY ProductName
)
SELECT
    ProductName,
    Total_Sales,
    DENSE_RANK() OVER (ORDER BY Total_Sales DESC) AS Dense_Rank
FROM Product_Sales;
WITH Product_Sales AS (
    SELECT
        ProductName,
        SUM(
            CAST(
                REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
                AS DECIMAL(15,2)
            )
        ) AS Total_Sales
    FROM retail_orders
    GROUP BY ProductName
)
SELECT
    ProductName,
    Total_Sales,
    DENSE_RANK() OVER (ORDER BY Total_Sales DESC) AS Product_Ranking
FROM Product_Sales;
WITH Product_Sales AS (
    SELECT
        ProductName,
        SUM(
            CAST(
                REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
                AS DECIMAL(15,2)
            )
        ) AS Total_Sales
    FROM retail_orders
    GROUP BY ProductName
)
SELECT
    ProductName,
    Total_Sales,
    ROW_NUMBER() OVER (ORDER BY Total_Sales DESC) AS Row_Number
FROM Product_Sales;
WITH Product_Sales AS (
    SELECT
        ProductName,
        SUM(
            CAST(
                REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
                AS DECIMAL(15,2)
            )
        ) AS Total_Sales
    FROM retail_orders
    GROUP BY ProductName
)
SELECT
    ProductName,
    Total_Sales,
    ROW_NUMBER() OVER (ORDER BY Total_Sales DESC) AS Serial_No
FROM Product_Sales;
SELECT
    MONTH(STR_TO_DATE(OrderDate, '%d-%m-%Y')) AS Sales_Month,
    MONTHNAME(STR_TO_DATE(OrderDate, '%d-%m-%Y')) AS Month_Name,

    SUM(
        CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
        AS DECIMAL(15,2))
    ) AS Total_Sales,

    SUM(
        CAST(REPLACE(REPLACE(Profit, 'â‚¹', ''), ',', '')
        AS DECIMAL(15,2))
    ) AS Total_Profit

FROM retail_orders
GROUP BY Sales_Month, Month_Name
ORDER BY Sales_Month;
SELECT
    Region,

    COUNT(*) AS Total_Orders,

    SUM(
        CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
        AS DECIMAL(15,2))
    ) AS Total_Sales,

    SUM(
        CAST(REPLACE(REPLACE(Profit, 'â‚¹', ''), ',', '')
        AS DECIMAL(15,2))
    ) AS Total_Profit

FROM retail_orders
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT
    CustomerID,
    COUNT(*) AS Total_Orders,

    SUM(
        CAST(
            REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Sales,

    CASE
        WHEN SUM(
            CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2))
        ) >= 500000 THEN 'High Value'

        WHEN SUM(
            CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2))
        ) >= 200000 THEN 'Medium Value'

        ELSE 'Low Value'
    END AS Customer_Segment

FROM retail_orders
GROUP BY CustomerID
ORDER BY Total_Sales DESC;
SELECT
    Customer_Segment,
    COUNT(*) AS Total_Customers
FROM (
    SELECT
        CustomerID,
        SUM(
            CAST(
                REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
                AS DECIMAL(15,2)
            )
        ) AS Total_Sales,
        CASE
            WHEN SUM(
                CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
                AS DECIMAL(15,2))
            ) >= 500000 THEN 'High Value'
            WHEN SUM(
                CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
                AS DECIMAL(15,2))
            ) >= 200000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS Customer_Segment
    FROM retail_orders
    GROUP BY CustomerID
) AS Customer_Data
GROUP BY Customer_Segment;
SELECT
    ProductName,
    SUM(
        CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
        AS DECIMAL(15,2))
    ) AS Total_Sales,
    SUM(
        CAST(REPLACE(REPLACE(Profit, 'â‚¹', ''), ',', '')
        AS DECIMAL(15,2))
    ) AS Total_Profit
FROM retail_orders
GROUP BY ProductName
ORDER BY Total_Sales DESC
LIMIT 5;
SELECT
    ProductName,

    SUM(
        CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
        AS DECIMAL(15,2))
    ) AS Total_Sales,

    SUM(
        CAST(REPLACE(REPLACE(Profit, 'â‚¹', ''), ',', '')
        AS DECIMAL(15,2))
    ) AS Total_Profit,

    ROUND(
        SUM(
            CAST(REPLACE(REPLACE(Profit, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2))
        ) /
        SUM(
            CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2))
        ) * 100,
        2
    ) AS Profit_Margin_Percentage

FROM retail_orders
GROUP BY ProductName
ORDER BY Profit_Margin_Percentage DESC;
SELECT
    COUNT(*) AS Total_Orders,

    SUM(
        CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
        AS DECIMAL(15,2))
    ) AS Total_Revenue,

    SUM(
        CAST(REPLACE(REPLACE(Cost, 'â‚¹', ''), ',', '')
        AS DECIMAL(15,2))
    ) AS Total_Cost,

    SUM(
        CAST(REPLACE(REPLACE(Profit, 'â‚¹', ''), ',', '')
        AS DECIMAL(15,2))
    ) AS Total_Profit,

    ROUND(
        SUM(
            CAST(REPLACE(REPLACE(Profit, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2))
        ) /
        SUM(
            CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2))
        ) * 100,
        2
    ) AS Overall_Profit_Margin,

    ROUND(
        SUM(
            CAST(REPLACE(REPLACE(Sales, 'â‚¹', ''), ',', '')
            AS DECIMAL(15,2))
        ) / COUNT(*),
        2
    ) AS Average_Order_Value

FROM retail_orders;
