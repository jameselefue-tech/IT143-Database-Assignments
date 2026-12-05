-- Creating the UDF for last name
CREATE OR ALTER FUNCTION dbo.udf_parse_last_name (@full_name VARCHAR(100))
RETURNS VARCHAR(50)
AS
BEGIN
    DECLARE @last_name VARCHAR(50);
    SET @last_name = SUBSTRING(@full_name, CHARINDEX(' ', @full_name + ' ') + 1, LEN(@full_name));
    RETURN @last_name;
END;
GO