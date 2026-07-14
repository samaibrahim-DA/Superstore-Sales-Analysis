USE SuperstoreDB

SELECT COUNT(*) AS TotalRows
FROM Superstore_Cleaned;

SELECT TOP 10 *
FROM Superstore_Cleaned;

SELECT MIN(Order_DATE) AS FirstOrder ,
       MAX(Order_DATE) AS LastOrder
FROM Superstore_Cleaned;

SELECT DISTINCT Region 
FROM Superstore_Cleaned;

SELECT DISTINCT Category
FROM Superstore_Cleaned;