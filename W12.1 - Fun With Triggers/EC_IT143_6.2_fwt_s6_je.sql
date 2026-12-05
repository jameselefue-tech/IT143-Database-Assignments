/* Step 6: Ask the next question. */
-- Q: How do you set the "last modified by" to "server user"?
-- A: We already handled this in Step 4 using SUSER_NAME(). This query confirms it.
SELECT SUSER_NAME() AS CurrentServerUser;