CREATE OR ALTER FUNCTION dbo.udf_parse_first_name (@full_name VARCHAR(100))
RETURNS VARCHAR(50)
AS
BEGIN
    DECLARE @first_name VARCHAR(50);
    SET @first_name = SUBSTRING(@full_name, 1, CHARINDEX(' ', @full_name + ' ') - 1);
    RETURN @first_name;
END;