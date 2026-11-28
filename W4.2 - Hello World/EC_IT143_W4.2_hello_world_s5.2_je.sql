/*
NAME:    EC_IT143_W4.2_hello_world_s5.2_je.sql
PURPOSE: Step 5.2 - Refine your table architecture (Add PK).
...
*/
ALTER TABLE dbo.t_hello_world ALTER COLUMN my_message VARCHAR(50) NOT NULL;
ALTER TABLE dbo.t_hello_world ADD CONSTRAINT PK_t_hello_world PRIMARY KEY (my_message);