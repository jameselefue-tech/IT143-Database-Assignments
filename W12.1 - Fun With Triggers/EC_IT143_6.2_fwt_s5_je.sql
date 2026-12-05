/* Step 5: Test results to see if they are as expected. */
-- 1. Update a record
UPDATE dbo.t_w3_schools_customers 
SET City = 'Berlin' 
WHERE CustomerID = 1;

-- 2. Check the result
SELECT CustomerID, ContactName, City, LastModifiedDate, LastModifiedBy
FROM dbo.t_w3_schools_customers 
WHERE CustomerID = 1;