/* ... Same header format ... */
DROP TABLE IF EXISTS dbo.t_restaurant_sales;
GO
SELECT * INTO dbo.t_restaurant_sales FROM dbo.v_restaurant_sales_by_category;
GO