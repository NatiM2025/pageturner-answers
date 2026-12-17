use bookstore;
select * from books ;

-- Q1
-- Listing the most expensive books first 
SELECT title, price 
FROM books
ORDER BY price DESC;

-- Q2
-- listing all books published after 2000
SELECT title, publication_year
from books 
WHERE publication_year > 2000;


-- Q3
-- listing all USA customers
SELECT * 
FROM customers
WHERE country = 'USA';


-- Q4
-- list all customers country onec
SELECT DISTINCT country 
FROM customers;


-- Q5
-- list 5 cheapest book
SELECT title, price 
FROM books
ORDER BY price ASC LIMIT 5;


-- Q6
-- list all book if title contains Foundation
SELECT *
FROM books
WHERE title LIKE '%Foundation%';


-- Q7
-- list all out of stock books
SELECT * 
FROM books
WHERE stock_quantity = 0;


-- #############################################################################
-- Q8 
-- count Total amount of books 
SELECT COUNt(book_id) as total_books
FROM books;

-- Q9
-- the average price of a book to 2 decimal places
SELECT ROUND(AVG(price),2) as average_Price
FROM books;

-- Q10
-- Show the MIN and MAX Price of a book
SELECT MIN(price) as min_price,  MAX(price) as max_price
FROM books;


-- Q11
-- Count books in each genre 
SELECT genres.name, COUNT(*) AS total_number
FROM books
JOIN genres ON books.genre_id = genres.genre_id
GROUP BY genres.name;

-- Q12
-- Count stock quantity of books in each genre 
SELECT genre.name, sum(stock_quantity) AS total_number
FROM books
JOIN genres ON books.genre_id = genres.genre_id
GROUP BY genre.name;


-- Q13
-- List genres that have more than three books
SELECT genres.name, COUNT(*) AS total_number
FROM books
JOIN genres ON books.genre_id = genres.genre_id
GROUP BY genres.name
HAVING COUNT(*) >3;


-- Q14
-- Count how many orders have each status
SELECT status,COUNT(*) AS done
FROM orders
group by status;



-- ***************************************************************************************

-- Q15
-- List book title with authors name
SELECT books.title, CONCAT(authors.first_name,' ',authors.last_name) as author_full_name
FROM books
JOIN authors ON authors.author_id = books.author_id;


-- Q16
-- List book title with genre name
SELECT books.title, genres.name
FROM books
JOIN genres ON genres.genre_id = books.genre_id;


-- Q17
-- Show each order id, date, and customer full name
SELECT orders.order_id, orders.order_date,CONCAT(customers.first_name, ' ', customers.last_name) AS customer_full_name
FROM orders
JOIN customers ON customers.customer_id = orders.customer_id;


-- Q18
-- Show each order item book title, quantity, and unit price
SELECT books.title, order_items.quantity, order_items.unit_price
FROM books
JOIN order_items ON books.book_id = order_items.book_id;


-- Q19
-- Show every author and how many books they wrote
SELECT authors.first_name, authors.last_name, COUNT(books.book_id) AS book_count
FROM authors
LEFT JOIN books ON authors.author_id = books.author_id
GROUP BY authors.author_id, authors.first_name, authors.last_name;

-- Q20
-- Show every customer's full name and how many orders they placed
SELECT CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name,COUNT(orders.order_id) AS order_count
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.first_name, customers.last_name;


-- Q21
-- Show each reviewed book's title and its average rating
SELECT books.title, ROUND(AVG(reviews.rating), 1) AS avg_rating
FROM books
JOIN reviews ON books.book_id = reviews.book_id
GROUP BY books.book_id, books.title;

-- ******************************************************************************
-- Q22
-- Find books priced above the average book price
SELECT title, price
FROM books
WHERE price > (SELECT AVG(price) FROM books);


-- Q23
-- Find books that have never been ordered
SELECT books.title AS never_ordered
FROM books
WHERE books.book_id NOT IN (SELECT book_id FROM order_items);


-- Q24
-- Find customers who have never placed an order
SELECT CONCAT(customers.first_name, ' ', customers.last_name) AS never_ordered
FROM customers
WHERE customers.customer_id NOT IN (SELECT customer_id FROM orders);


-- Q25
-- Find the book with the most reviews
SELECT books.title, COUNT(reviews.review_id) AS review_count
FROM books
JOIN reviews ON books.book_id = reviews.book_id
GROUP BY books.book_id, books.title
ORDER BY review_count DESC
LIMIT 1;

-- *******************************************************************************

-- Q26
-- Find the book that has sold the most total copies
SELECT books.title, SUM(order_items.quantity) AS total_copies_sold
FROM books
JOIN order_items ON books.book_id = order_items.book_id
GROUP BY books.book_id, books.title
ORDER BY total_copies_sold DESC
LIMIT 1;



-- Q27
-- Show total revenue by genre, highest first
SELECT genres.name, SUM(order_items.quantity * order_items.unit_price) AS total_revenue
FROM books
JOIN order_items ON books.book_id = order_items.book_id
JOIN genres ON books.genre_id = genres.genre_id
GROUP BY genres.name
ORDER BY total_revenue DESC;


-- Q28
-- Show each customer's total spent, highest first (customers with no orders left out)
SELECT CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name,SUM(order_items.quantity * order_items.unit_price) AS total_spent
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
JOIN order_items ON orders.order_id = order_items.order_id
GROUP BY customers.customer_id, customers.first_name, customers.last_name
ORDER BY total_spent DESC;


-- Q29
-- Find the author with the highest average review rating
SELECT CONCAT(authors.first_name, ' ', authors.last_name) AS author_name,
       ROUND(AVG(reviews.rating), 1) AS avg_rating
FROM authors
JOIN books ON authors.author_id = books.author_id
JOIN reviews ON books.book_id = reviews.book_id
GROUP BY authors.author_id, authors.first_name, authors.last_name
ORDER BY avg_rating DESC
LIMIT 1;

-- Q30
-- For each genre, find the most expensive book
SELECT genres.name, books.title, books.price
FROM genres
JOIN books ON books.genre_id = genres.genre_id
WHERE books.price = (
    SELECT MAX(b2.price)
    FROM books b2
    WHERE b2.genre_id = books.genre_id
);


select *
from books;


