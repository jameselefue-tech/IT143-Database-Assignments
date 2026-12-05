/* Step 6: Compare UDF results to ad hoc query results. */
SELECT ContactName
     , dbo.udf_parse_first_name(ContactName) AS UDF_Result
     , SUBSTRING(ContactName, 1, CHARINDEX(' ', ContactName) - 1) AS AdHoc_Result
FROM dbo.t_w3_schools_customers;