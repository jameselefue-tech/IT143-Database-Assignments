/*
Name: James Elefue
Assignment: IT143 3.4 Adventure Works - Create Answers
*/

-- ==========================================
-- MARGINAL COMPLEXITY
-- ==========================================

-- Q1 (Source: Carlos Ruiz) Which products have the highest list prices? (Top 10)
SELECT TOP 10 Name, ListPrice 
FROM Production.Product 
ORDER BY ListPrice DESC;

-- Q2 (Source: Godstime Wozuame) Which products in our inventory are currently marked as discontinued?
SELECT Name, ProductNumber, DiscontinuedDate
FROM Production.Product 
WHERE DiscontinuedDate IS NOT NULL;

-- ==========================================
-- MODERATE COMPLEXITY
-- ==========================================

-- Q3 (Source: Dmytro Ivanytskyi) Which five products generated the highest total revenue, calculated as order quantity multiplied by unit price?
SELECT TOP 5 p.Name, SUM(sod.OrderQty * sod.UnitPrice) AS TotalRevenue
FROM Sales.SalesOrderDetail sod
JOIN Production.Product p ON sod.ProductID = p.ProductID
GROUP BY p.Name
ORDER BY TotalRevenue DESC;

-- Q4 (Source: Destin Okoutonadja) Which five customers have placed the highest total number of sales orders, and what are their full names?
SELECT TOP 5 p.FirstName + ' ' + p.LastName AS FullName, COUNT(soh.SalesOrderID) AS OrderCount
FROM Sales.Customer c
JOIN Person.Person p ON c.PersonID = p.BusinessEntityID
JOIN Sales.SalesOrderHeader soh ON c.CustomerID = soh.CustomerID
GROUP BY p.FirstName, p.LastName
ORDER BY OrderCount DESC;

-- ==========================================
-- INCREASED COMPLEXITY
-- ==========================================

-- Q5 (Source: Carlos Ruiz) Which sales territories generated the most revenue, and how many orders did each territory receive? Please rank by total revenue.
SELECT st.Name AS TerritoryName, SUM(soh.TotalDue) AS TotalRevenue, COUNT(soh.SalesOrderID) AS OrderCount
FROM Sales.SalesOrderHeader soh
JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID
GROUP BY st.Name
ORDER BY TotalRevenue DESC;

-- Q6 (Source: Destin Okoutonadja) Looking at current active employees in the Production department, list each job title along with the total headcount and the average base pay rate for each shift.
SELECT e.JobTitle, s.Name AS ShiftName, COUNT(e.BusinessEntityID) AS Headcount, AVG(e.Rate) AS AverageRate
FROM HumanResources.Employee e
JOIN HumanResources.EmployeeDepartmentHistory edh ON e.BusinessEntityID = edh.BusinessEntityID
JOIN HumanResources.Department d ON edh.DepartmentID = d.DepartmentID
JOIN HumanResources.Shift s ON edh.ShiftID = s.ShiftID
WHERE d.Name = 'Production' AND edh.EndDate IS NULL
GROUP BY e.JobTitle, s.Name
ORDER BY e.JobTitle, s.Name;

-- ==========================================
-- METADATA
-- ==========================================

-- Q7 (Source: Godstime Wozuame) List all the tables and their corresponding column names available in the Production schema using INFORMATION_SCHEMA.COLUMNS.
SELECT TABLE_NAME, COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'Production'
ORDER BY TABLE_NAME, ORDINAL_POSITION;

-- Q8 (Source: Alexsander Machad) Which columns in Sales.SalesOrderHeader allows NULL values, and what is the SQL data type of each?
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'Sales' 
  AND TABLE_NAME = 'SalesOrderHeader' 
  AND IS_NULLABLE = 'YES'
ORDER BY ORDINAL_POSITION;