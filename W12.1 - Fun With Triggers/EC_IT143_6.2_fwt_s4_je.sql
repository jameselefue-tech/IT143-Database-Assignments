/* Step 4: Create an after-update trigger. */
CREATE OR ALTER TRIGGER trg_AuditCustomerUpdates
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE t
    SET t.LastModifiedDate = GETDATE(),
        t.LastModifiedBy = SUSER_NAME() -- Gets the current server user
    FROM dbo.t_w3_schools_customers t
    INNER JOIN inserted i ON t.CustomerID = i.CustomerID;
END;