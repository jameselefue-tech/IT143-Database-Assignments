/*
NAME: EC_IT143_6.4_Interview_Prep_xx.sql
PURPOSE: Verbal interview preparation for SQL concepts.
*/

-- Question 1: How do you explain what SQL is to someone without a technical background?
-- Answer: SQL is a language used to talk to databases. Imagine a massive library with millions of books. SQL is like a magical librarian who can instantly find exactly the book you need, organize the shelves, and tell you how many books are checked out.

-- Question 2: What are the different types of keys in SQL, and when do you use them?
-- Answer: The two main keys are Primary Keys and Foreign Keys. A Primary Key is a unique ID for a row, like a Social Security Number. You use it to ensure every record is unique. A Foreign Key is a column that links to a Primary Key in another table. You use it to connect data, like linking an Order to a specific Customer.

-- Question 3: Can you list all of the joins in SQL and the use case for each of them?
-- Answer: There are four main joins. 
-- 1. INNER JOIN: Returns only matching records. Use it when you only want data that exists in both tables.
-- 2. LEFT JOIN: Returns all records from the left table, and matches from the right. Use it when you want all customers, even those who haven't placed an order.
-- 3. RIGHT JOIN: The opposite of LEFT JOIN. 
-- 4. FULL JOIN: Returns all records from both tables. Use it when you need a complete picture of both tables.

-- Question 4: What is the importance of data integrity in your work with SQL?
-- Answer: Data integrity means keeping the data accurate, consistent, and safe. It is crucial because if our data is wrong, the business decisions based on that data will also be wrong. Integrity constraints like Primary Keys prevent errors, like creating an order without a valid customer.