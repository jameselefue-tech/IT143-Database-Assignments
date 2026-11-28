/*
NAME:    EC_IT143_W4.2_hello_world_s6_je.sql
PURPOSE: Step 6 - Load the table from the view using an ad hoc SQL script.
...
*/
TRUNCATE TABLE dbo.t_hello_world;
INSERT INTO dbo.t_hello_world (my_message, current_date_time)
SELECT my_message, current_date_time FROM dbo.v_hello_world_load;