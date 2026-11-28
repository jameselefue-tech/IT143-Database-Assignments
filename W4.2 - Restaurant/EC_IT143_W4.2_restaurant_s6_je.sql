/* ... Same header format ... */
TRUNCATE TABLE dbo.t_restaurant_sales;
INSERT INTO dbo.t_restaurant_sales (category, total_sales)
SELECT category, total_sales FROM dbo.v_restaurant_sales_by_category;