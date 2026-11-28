/*
NAME:    EC_IT143_W4.2_hello_world_s4_je.sql
PURPOSE: Step 4 - Turn the ad hoc SQL query into a view.
...
*/
DROP VIEW IF EXISTS dbo.v_hello_world_load;
GO
CREATE VIEW dbo.v_hello_world_load
AS
SELECT 'Hello World' AS my_message
     , GETDATE() AS current_date_time;
GO