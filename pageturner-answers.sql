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

select *
from books;


