USE SuperstoreDB

SELECT Category , SUM(Sales) AS TotalSales
FROM Superstore_Cleaned
GROUP BY Category
ORDER BY TotalSales DESC;

SELECT Category , SUM(Profit) AS TotalProfit
FROM Superstore_Cleaned
GROUP BY Category
ORDER BY TotalProfit DESC;


SELECT TOP 10 
Product_Name , SUM(Sales) AS TotalSales
FROM Superstore_Cleaned
GROUP BY Product_Name 
ORDER BY TotalSales DESC;

SELECT Region , SUM(Sales) AS TotalSales 
FROM Superstore_Cleaned
GROUP BY Region;

SELECT 
YEAR(Order_Date ) AS OrderYear,
MONTH(Order_Date) AS OrderMonth,
SUM(Sales) AS TotalSales
FROM Superstore_Cleaned
GROUP BY YEAR(Order_Date),
MONTH(Order_Date)
ORDER BY OrderYear,OrderMonth;

SELECT Ship_Mode, AVG(DATEDIFF(DAY,Order_Date,Ship_Date)) AS AvgShippingDays
FROM Superstore_Cleaned
GROUP BY Ship_Mode