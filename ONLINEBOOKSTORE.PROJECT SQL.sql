DROP TABLE IF EXISTS BOOKS;
CREATE TABLE BOOKS (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

DROP TABLE IF EXISTS CUSTOMERS;
CREATE TABLE CUSTOMERS (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

DROP TABLE IF EXISTS ORDERS;
CREATE TABLE ORDERS(
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM BOOKS;
SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS;

-- 1) Retrieve all books in the "Fiction" genre:
SELECT * 
FROM BOOKS
WHERE Genre= 'Fiction';

-- 2) Find books published after the year 1950:
SELECT *
FROM BOOKS
WHERE Published_Year>1950;

-- 3) List all customers from the Canada:
SELECT *
FROM CUSTOMERS
WHERE Country= 'Canada';

-- 4) Show orders placed in November 2023:
SELECT * 
FROM ORDERS
WHERE Order_Date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrieve the total stock of books available:
SELECT SUM(Stock) AS Total_Stock
FROM BOOKS;

-- 6) Find the details of the most expensive book:
SELECT *
FROM BOOKS
ORDER BY Price DESC
LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:

SELECT *
FROM ORDERS
WHERE Quantity>1;

-- 8) Retrieve all orders where the total amount exceeds $20:
SELECT *
FROM ORDERS
WHERE Total_Amount>20;

-- 9) List all genres available in the Books table:
SELECT DISTINCT Genre
FROM BOOKS;

-- 10) Find the book with the lowest stock:
SELECT *
FROM BOOKS
ORDER BY Stock
LIMIT 1;

-- 11) Calculate the total revenue generated from all orders:
SELECT SUM(Total_Amount) AS Revenue
FROM ORDERS;


-- Advance Questions : 
-- 1) Retrieve the total number of books sold for each genre:

SELECT * FROM ORDERS;

SELECT b.Genre, SUM(o.Quantity) AS Total_Books_sold
FROM ORDERS o
JOIN BOOKS b ON o.Book_ID=b.BOOK_ID
GROUP BY b.Genre;


-- 2) Find the average price of books in the "Fantasy" genre:

SELECT AVG(PRICE) AS Aveage_Price
FROM BOOKS
WHERE GENRE = 'Fantasy';

-- 3) List customers who have placed at least 2 orders:
SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS;

SELECT o.Customer_ID, c.Name, COUNT(o.Order_ID) AS ORDER_COUNT
FROM ORDERS o
JOIN CUSTOMERS c ON o.Customer_ID = c. Customer_ID
GROUP BY o.Customer_ID, c.Name
HAVING COUNT(Order_ID)>=2;

-- 4) Find the most frequently ordered book:

SELECT * FROM BOOKS;
SELECT * FROM ORDERS;
SELECT o.Book_ID, b.Title, COUNT(o.Order_ID) AS TOTAL_ORDER_ID
FROM ORDERS o
JOIN BOOKS b ON o.Book_ID = b.Book_ID
GROUP BY o.Book_ID, b.Title
ORDER BY TOTAL_ORDER_ID DESC
LIMIT 1;

- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
SELECT *
FROM BOOKS
WHERE Genre='Fantasy'
ORDER BY Price DESC
LIMIT 3;

-- 6) Retrieve the total quantity of books sold by each author:
SELECT b.Author, SUM(o.Quantity) AS TOTAL_BOOKS_SOLD
FROM ORDERS o
JOIN BOOKS b ON o.Book_ID=b.Book_ID
GROUP BY b.Author

-- 7) List the cities where customers who spent over $30 are located:
SELECT * FROM CUSTOMERS;

SELECT DISTINCT c.City, Total_Amount
FROM ORDERS o
JOIN CUSTOMERS c ON o.Customer_ID=c.Customer_ID
WHERE o.Total_Amount>30;

-- 8) Find the customer who spent the most on orders:
SELECT c.Customer_ID, c.Name, SUM(o.Total_Amount) AS TOTAL_SPENT
FROM ORDERS o
JOIN CUSTOMERS c ON o.Customer_ID=c.Customer_ID
GROUP BY c.Customer_ID, c.Name
ORDER BY TOTAL_SPENT DESC 
LIMIT 1;

--9) Calculate the stock remaining after fulfilling all orders:
SELECT * FROM BOOKS;
SELECT * FROM ORDERS;

SELECT b.Book_ID, b.Title, b.Stock, COALESCE(SUM(o.Quantity),0) AS Order_Quantity,
b.Stock - COALESCE(SUM(o.Quantity),0) AS Remaining_Quantity
FROM BOOKS b
LEFT JOIN ORDERS o ON b.Book_ID= o.Book_ID
GROUP BY b.Book_ID
ORDER BY b.Book_ID;

