-- OPEN NORTHWIND, AND SHOW TABLE INFO
USE northwind;
SHOW TABLES;

-- 1. What is the name of the table that holds the items Northwind sells?
-- Products
USE northwind;
SHOW TABLES;
SELECT * FROM products;

-- 2. Write a query to list the product id, product name, and unit price of every
-- product.
SELECT ProductID, ProductName, UnitPrice FROM products;

-- 3. Write a query to list the product id, product name, and unit price of every
-- product. Except this time, sort them in ascending order by price.
SELECT ProductID, ProductName, UnitPrice FROM products ORDER BY UnitPrice ASC;

-- 4. What are the products that we carry where the unit price is $7.50 or less?
SELECT * FROM products WHERE UnitPrice <= 7.50;

-- 5. What are the products that we carry where we have at least 100 units on hand?
-- Order them in descending order by price.
SELECT * FROM products WHERE UnitPrice >= 100 ORDER BY UnitPrice DESC;

-- 6. What are the products that we carry where we have at least 100 units on hand?
-- Order them in descending order by price. If two or more have the same price, list
-- those in ascending order by product name.
SELECT * FROM products WHERE UnitPrice >= 100 ORDER BY UnitPrice DESC, ProductName ASC;

-- 7. What are the products that we carry where we have no units on hand, but 1 or
-- more units of them on backorder? Order them by product name.
SELECT * FROM products
WHERE UnitsInStock = 0 AND UnitsOnOrder >= 1
ORDER BY ProductName ASC;

-- 8. What is the name of the table that holds the types (categories) of the items
-- Northwind sells?
-- Categories
SELECT * FROM categories;

-- 9. Write a query that lists all of the columns and all the rows of the categories table.
-- What is the category id of seafood?
-- categoryID: 8
SELECT * FROM categories;

-- 10. Examine the Products table. How does it identify the type (category) of each item
-- sold? Write a query to list all of the seafood items we carry.
-- CategoryID is a foreign key connecting to Category, Result #5 shows the table connection
SELECT * FROM products WHERE CategoryID = 8;

-- 11. What are the first and last names of all of the Northwind employees?
SELECT * FROM employees;
SELECT FirstName, LastName FROM employees;

-- 12. What employees have "manager" in their titles?
SELECT FirstName, LastName, Title
FROM employees WHERE Title LIKE "%manager";

-- 13. List the distinct job titles in employees.
SELECT DISTINCT Title FROM employees;

-- 14. What employees have a salary that is between $2000 and $2500?
-- for this we can use BETWEEN or the greater than and less than symbols
-- Salary BETWEEN 2000 AND 2500
-- Salary >= 2000 AND Salary <=2500
SELECT FirstName, LastName, Title, Salary
FROM employees WHERE Salary >= 2000 AND Salary <=2500;

-- 15. List all the information about all of Northwind's suppliers.
SELECT * FROM suppliers;

-- 16. Examine the Products table. How do you know what supplier supplies each
-- product? Write a query to list all the items that "Tokyo Traders" supplies to
-- Northwind
-- from this table you can see SupplierID which is a FK
SELECT * FROM products;
-- supplierID for Tokyo Traders is 4
SELECT * FROM suppliers;
-- this would also find the ID for tokyo traders
SELECT * FROM suppliers WHERE CompanyName = "Tokyo Traders";
-- YO YOSHI OWNS IT!!!!
-- the foreign key matching Tokyo will show up
SELECT * FROM products WHERE SupplierID = 4;