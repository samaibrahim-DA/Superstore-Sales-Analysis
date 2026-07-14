USE SuperstoreDB

SELECT TOP 10 
Customer_Name , SUM(Sales) AS TotalSales 
FROM Superstore_Cleaned
GROUP BY Customer_Name 
ORDER BY TotalSales DESC;

SELECT Category , ROUND((SUM(Profit) / SUM(Sales))*100,2) AS ProfitMargin
FROM Superstore_Cleaned
GROUP BY Category
ORDER BY ProfitMargin DESC;

SELECT Product_Name,SUM(Profit) AS TotalProfit 
FROM Superstore_Cleaned
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY TotalProfit;

ALTER TABLE Superstore_Cleaned
ADD Discount_Decimal DECIMAL(18,4);

UPDATE Superstore_Cleaned
SET Discount_Decimal = CAST(REPLACE(Discount,'%' ,'') AS DECIMAL(18,4))/100;

SELECT Discount , Discount_Decimal
FROM Superstore_Cleaned;

WITH DiscountGroups AS (
    SELECT 
        CASE
            WHEN Discount_Decimal = 0 THEN '0%'
            WHEN Discount_Decimal <= 0.1 THEN '0-10%'
            WHEN Discount_Decimal <= 0.2 THEN '10-20%'
            WHEN Discount_Decimal <= 0.3 THEN '20-30%'
            ELSE '30%+'
            END AS DiscountGroup,Profit
            FROM Superstore_Cleaned
            )

    SELECT
    DiscountGroup,SUM(Profit) AS TotalProfit
    FROM DiscountGroups
    GROUP BY DiscountGroup;

    SELECT Category , Product_Name , SUM(Sales) AS TotalSales,
    RANK() OVER(
    PARTITION BY Category 
    ORDER BY SUM(Sales) DESC
    ) AS SalesRank
    FROM Superstore_Cleaned
    GROUP BY Category , Product_Name;
   