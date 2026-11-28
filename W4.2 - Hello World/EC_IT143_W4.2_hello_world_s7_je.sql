/*
NAME:    EC_IT143_W4.2_hello_world_s7_je.sql
PURPOSE: Step 7 - Turn the ad hoc SQL script into a stored procedure.
...
*/
DROP PROCEDURE IF EXISTS dbo.usp_hello_world_load;
GO
CREATE PROCEDURE dbo.usp_hello_world_load
AS
BEGIN
    SET NOCOUNT ON;
    TRUNCATE TABLE dbo.t_hello_world;
    INSERT INTO dbo.t_hello_world (my_message, current_date_time)
    SELECT my_message, current_date_time FROM dbo.v_hello_world_load;
END
GO