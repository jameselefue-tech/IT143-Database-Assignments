/* Step 4: Research and test a solution. */
-- (I used Microsoft Docs to understand CHARINDEX and SUBSTRING)
SELECT ContactName
     , CHARINDEX(' ', ContactName) AS SpacePosition
FROM dbo.t_w3_schools_customers;