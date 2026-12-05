/**********************************************************************************************
NAME:      IT143_W6.3_Performance_Analysis_Script.sql
PURPOSE:   To demonstrate execution plans, missing index recommendations, and index creation.
**********************************************************************************************/

-- =====================================================================================
-- QUERY 1: Querying a table with an unindexed character field
-- =====================================================================================
-- Step 1 & 2: Query the table and add a WHERE clause on an unindexed character field.
-- Note: We will run this in the video to see the Missing Index Recommendation.
SELECT SalesOrderID, OrderDate, TotalDue, PurchaseOrderNumber
FROM Sales.SalesOrderHeader
WHERE PurchaseOrderNumber = 'PO-123456';

-- Step 7: Creating the index based on the recommendation.
-- (You will generate this code in the video by right-clicking the recommendation, but here is what it will look like).
CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_PurchaseOrderNumber
ON Sales.SalesOrderHeader (PurchaseOrderNumber);

-- Step 8: Re-run the query to see the performance improvement.
SELECT SalesOrderID, OrderDate, TotalDue, PurchaseOrderNumber
FROM Sales.SalesOrderHeader
WHERE PurchaseOrderNumber = 'PO-123456';


-- =====================================================================================
-- QUERY 2: Your Turn - A second query on a different table
-- =====================================================================================
-- This query will also generate a missing index recommendation.
-- Note: Do NOT create the index for this one, just show the recommendation in the video.
SELECT SalesOrderID, SalesOrderDetailID, CarrierTrackingNumber, OrderQty
FROM Sales.SalesOrderDetail
WHERE CarrierTrackingNumber = '4911-403C-98';