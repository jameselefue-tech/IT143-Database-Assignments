/* ... Same header format ... */
DROP VIEW IF EXISTS dbo.v_restaurant_sales_by_category;
GO
CREATE VIEW dbo.v_restaurant_sales_by_category
AS
SELECT m.category
     , SUM(oli.price * oli.quantity) AS total_sales
FROM dbo.orders o
JOIN dbo.order_line_items oli ON o.order_id = oli.order_id
JOIN dbo.menus m ON oli.menu_id = m.menu_id
GROUP BY m.category;
GO