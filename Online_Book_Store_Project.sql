-- Create Database
CREATE DATABASE OnlineBookstore;

-- Switch to the database
\c OnlineBookstore;

-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


COPY Books
(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'C:/SQLData/Books.csv'
DELIMITER ','
CSV HEADER;

-- Import Data into Customers Table
COPY Customers(Customer_ID, Name, Email, Phone, City, Country) 
FROM 'C:/SQLData/Customers.csv' 
CSV HEADER;

-- Import Data into Orders Table
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount) 
FROM 'C:/SQLData/Orders.csv'  
CSV HEADER;


SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

SELECT * FROM Books
WHERE genre = 'Fiction';


SELECT * FROM Books
WHERE published_year >1950;

SELECT * FROM Customers
WHERE country ='Canada'

SELECT * FROM Orders
WHERE order_date BETWEEN'1-11-2023'AND '30-11-23';


SELECT SUM(stock) AS total_stock FROM Books;

SELECT *FROM books ORDER BY price DESC;

SELECT * FROM orders WHERE quantity>1;

SELECT * FROM orders WHERE total_amount>20;

SELECT DISTINCT(genre) FROM Books;


SELECT *FROM books ORDER BY stock ASC LIMIT 1;

SELECT SUM(total_amount) AS revenue FROM Orders;

SELECT SUM(genre) FROM Books;

SELECT b.genre,SUM(o.quantity) AS total_Book_sold
FROM Books b
JOIN Orders o
ON b.book_id = o.book_id
GROUP BY b.genre;

SELECT AVG(price) AS avg_price FROM books
WHERE genre = 'Fantasy';

SELECT customer_id, COUNT(order_id) AS order_count FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) >=2;

SELECT c.name , o.customer_id, COUNT(o.order_id) AS order_count
FROM orders o
JOIN
Customers c
ON o.customer_id = c.customer_id
GROUP BY  o.customer_id ,c.name
HAVING COUNT(o.order_id) >=2;

SELECT book_id, COUNT(order_id) AS order_count
FROM orders
GROUP BY book_id
ORDER BY order_count DESC LIMIT 1;


SELECT b.title, o.book_id, COUNT(o.order_id) AS order_count
FROM orders o
JOIN Books b
ON o.book_id = b.book_id
GROUP BY o.book_id , b.title
ORDER BY order_count DESC LIMIT 1;

SELECT * FROM Books
WHERE genre = 'Fantasy'
ORDER BY price DESC LIMIT 3; 

SELECT b.author,SUM(o.quantity) AS total_book_sold
FROM orders o
JOIN Books b
on o.book_id = b.book_id
Group BY b.author;

SELECT DISTINCT c.city
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
WHERE o.total_amount > 30;

SELECT c.customer_id, c.name, SUM(o.total_amount) AS total_Spent
FROM orders o
JOIN
Customers c
ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC LIMIT 1;


SELECT b.book_id,b.title, b.stock,COALESCE(SUM(O.quantity),0) AS order_quantity,
b.stock-COALESCE(SUM(O.quantity),0) AS Remaining_quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id ORDER BY b.book_id;