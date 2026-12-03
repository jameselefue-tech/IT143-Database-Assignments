/**********************************************************************************************
NAME:      EC_IT143_W5.2_Restaurant_je.sql
PURPOSE:   To answer four questions regarding the Local Restaurant community data set.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   ---------------------------------------------------------
1.0     12/02/2026   James Elefue   1. Built this script for EC IT143 Assignment 5.2

RUNTIME: 
1s

NOTES: 
This script contains the four questions and answers for the Restaurant data set.
**********************************************************************************************/

-- Q1 (Author: [James Elefue): Which menu categories generate the highest total revenue in our restaurant? 
-- A1: Joining the orders, order_line_items, and menus tables to calculate total revenue per item.
SELECT m.item_name
     , SUM(oli.price_per_item * oli.quantity) AS total_revenue
FROM dbo.orders o
JOIN dbo.order_line_items oli ON o.order_id = oli.order_id
JOIN dbo.menus m ON oli.menu_id = m.menu_id
GROUP BY m.item_name
ORDER BY total_revenue DESC;

-- Q2 (Author: James Elefue): Which specific menu item is ordered the most frequently by total quantity? 
-- A2: Summing the quantity from the order_line_items table grouped by the menu item name.
SELECT m.item_name
     , SUM(oli.quantity) AS total_quantity_ordered
FROM dbo.order_line_items oli
JOIN dbo.menus m ON oli.menu_id = m.menu_id
GROUP BY m.item_name
ORDER BY total_quantity_ordered DESC;

-- Q3 (Author: James Elefue): How does the sales performance compare during specific months? 
-- A3: Extracting the month and year from the order_time column and calculating total monthly sales.
SELECT YEAR(o.order_time) AS sales_year
     , MONTH(o.order_time) AS sales_month
     , SUM(oli.price_per_item * oli.quantity) AS total_sales
FROM dbo.orders o
JOIN dbo.order_line_items oli ON o.order_id = oli.order_id
GROUP BY YEAR(o.order_time), MONTH(o.order_time)
ORDER BY sales_year DESC, sales_month DESC;

-- Q4 (Author: David Eguabor): What is the average total sales amount for each menu item? 
-- A4: Using the AVG() function and GROUP BY to find the average sales per item.
SELECT m.item_name
     , AVG(oli.price_per_item * oli.quantity) AS avg_sales_per_item
FROM dbo.orders o
JOIN dbo.order_line_items oli ON o.order_id = oli.order_id
JOIN dbo.menus m ON oli.menu_id = m.menu_id
GROUP BY m.item_name;