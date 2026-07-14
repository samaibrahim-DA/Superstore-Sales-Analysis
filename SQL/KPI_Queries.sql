USE SuperstoreDB;

SELECT SUM(Sales) AS TotalSales
FROM Superstore_Cleaned;

SELECT SUM(Profit) AS TotalProfit
FROM Superstore_Cleaned;

SELECT COUNT(DISTINCT Order_ID) AS TotalOrders
FROM Superstore_Cleaned;

SELECT COUNT(DISTINCT Customer_ID) AS TotalCustomers
FROM Superstore_Cleaned;

SELECT SUM(Sales) / COUNT(DISTINCT Order_ID) AS AvgOrderValue
FROM Superstore_Cleaned;

SELECT SUM(Profit) / SUM(Sales) * 100 As ProfitMargin
FROM Superstore_Cleaned;