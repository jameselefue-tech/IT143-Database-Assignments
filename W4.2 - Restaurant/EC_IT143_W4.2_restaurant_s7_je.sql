/* ... Same header format ... */
DROP PROCEDURE IF EXISTS dbo.usp_restaurant_sales_load;
GO
CREATE PROCEDURE dbo.usp_restaurant_sales_load
AS
BEGIN
    SET NOCOUNT ON;
    TRUNCATE TABLE dbo.t_restaurant_sales;
    INSERT INTO dbo.t_restaurant_sales (category, total_sales)
    SELECT category, total_sales FROM dbo.v_restaurant_sales_by_category;
END
GO