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




select *
from orders;