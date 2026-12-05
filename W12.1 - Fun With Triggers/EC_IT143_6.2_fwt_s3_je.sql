/* Step 3: Research and test a solution. */
-- Adding columns to hold the data
ALTER TABLE dbo.t_w3_schools_customers 
ADD LastModifiedDate DATETIME, 
    LastModifiedBy VARCHAR(100);