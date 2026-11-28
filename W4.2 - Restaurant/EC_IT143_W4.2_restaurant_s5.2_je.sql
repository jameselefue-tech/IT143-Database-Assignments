/* ... Same header format ... */
ALTER TABLE dbo.t_restaurant_sales ALTER COLUMN category VARCHAR(100) NOT NULL;
ALTER TABLE dbo.t_restaurant_sales ADD CONSTRAINT PK_t_restaurant_sales PRIMARY KEY (category);