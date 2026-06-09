USE bookstore;

/*Tier One (Quering a Single Table)
Skills: SELECT, WHERE, ORDER BY, DISTINCT, LIMIT, LIKE*/

-- Question 1:
SELECT Title, Price
FROM books
ORDER BY Price DESC;

-- Question 2:
SELECT Title, Publication_year
From books
WHERE Publication_year > 2000;

-- Question 3:
SELECT *
FROM customers
WHERE country LIKE "USA";

-- Question 4:
SELECT DISTINCT country
FROM customers;

-- Question 5:
SELECT *
FROM books
ORDER BY price ASC LIMIT 5;

-- Question 6:
SELECT *
FROM books
WHERE Title LIKE "Foundation";

-- Question 7:
SELECT *
FROM books
WHERE Stock_quantity LIKE 0;

/*Tier Two (Summarizing Data)
Skills: COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING*/

-- Question 8:
SELECT COUNT(*) AS TotalBooks
FROM books;

-- Question 9:
SELECT ROUND(AVG(Price),2) AS RoundedAvgPrice
FROM books;

-- Question 10:
SELECT MAX(Price) AS HighestPrice, MIN(Price) AS Price
FROM books;

-- Question 11:
SELECT genres.`name`, Count(*) AS BookCount
FROM genres
JOIN books ON books.genre_id = genres.genre_id
GROUP BY `name`;

-- Question 12:
SELECT genres.`name`, SUM(books.Stock_quantity)
FROM genres
JOIN books ON books.genre_id = genres.genre_id
GROUP BY `name`;

-- Question 13:
SELECT genres.`name`, Count(book_id) AS BookIDCount
FROM genres
JOIN books ON books.genre_id = genres.genre_id
GROUP BY `name`
HAVING Count(*) > 3;

-- Question 14:
SELECT `Status`, Count(Order_id) AS NumberOfOrders
FROM Orders
GROUP BY `Status`;

/*Tier Three (Combining Tables with JOINS)
Skills: INNER JOIN, LEFT JOIN, joining 3+ tables, grouping across joins*/

-- Question 15:
SELECT books.Title, CONCAT(authors.first_name," ", authors.last_name) AS AuthorFullName
FROM authors
JOIN books ON books.author_id = authors.author_id;

-- Question 16:
SELECT books.Title, genres.`name` AS GenreType
FROM books
JOIN genres ON genres.genre_id = books.genre_id;

-- Question 17:
SELECT orders.Order_id, orders.Order_date, CONCAT(customers.first_name," ", customers.last_name) AS CustomerFullNam
FROM Customers
JOIN Orders ON Orders.customer_id = Customers.customer_id;

-- Question 18:
SELECT books.Title, order_items.quantity, order_items.Unit_price
FROM books
JOIN order_items ON order_items.book_id = books.book_id;

-- Question 19:
SELECT Concat(authors.first_name, " ", authors.last_name) AS AutherName, IFNULL(Count(Title), 0) AS BooksWrote
FROM books
RIGHT JOIN authors ON authors.author_id = books.author_id
GROUP BY authors.author_id;

-- Question 20:
SELECT Concat(customers.first_name, " ", customers.last_name) AS customersName, IFNULL(Count(`Status`), 0) AS BooksWrote
FROM orders
RIGHT JOIN customers ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id;

-- Question 21:
SELECT books.Title, ROUND(AVG(reviews.Rating), 1)
FROM books
JOIN reviews ON reviews.book_id = books.book_id
WHERE reviews.Rating >= 1 
GROUP BY Title;

/*Tier Four (Subqueries & Nested Questions)
Skills: subqueries in WHERE, NOT IN / NOT EXISTS, combining everything*/

-- Question 22:
SELECT *
FROM books
WHERE books.price >= (SELECT ROUND(AVG(price), 2) AS AvgBookPrice
						FROM books);

-- Question 23:
SELECT Title
FROM books
WHERE book_id NOT IN (SELECT book_id
						FROM order_items);

-- Question 24:
SELECT *
FROM customers
WHERE customer_id NOT IN (SELECT customer_id
							FROM orders);
                                
-- Question 25:
SELECT books.Title, Count(reviews.book_id) AS NumberOfReviews
From books
JOIN reviews ON books.book_id = reviews.book_id
GROUP BY books.book_id, books.Title
ORDER BY NumberOfReviews
LIMIT 1;

/*Tier Five (Stretch Challenges)
These combine joins, grouping, and subqueries. This is where the real thinking is — don't worry if
they take some real effort.*/

-- Question 26:
SELECT books.Title, SUM(order_items.quantity) AS AmountSold
FROM books
JOIN order_items ON books.book_id = order_items.book_id
GROUP BY books.Title
ORDER BY AmountSold DESC
LIMIT 1;

-- Question 27:
SELECT books.genre_id, SUM(order_items.quantity * order_items.unit_price) AS AmountOfRevenue
FROM books
JOIN order_items ON books.book_id = order_items.book_id
GROUP BY books.genre_id
ORDER BY AmountOfRevenue DESC;

-- Question 28:
SELECT CONCAT(customers.first_name," ", customers.last_name) AS CustomerFullName, SUM(order_items.quantity * order_items.unit_price) AS AmountSpent
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
JOIN order_items ON orders.order_id = order_items.order_id
GROUP BY CustomerFullName
ORDER BY AmountSpent DESC;

-- Question 29:
SELECT CONCAT(authors.first_name," ", authors.last_name) AS AuthorFullName, AVG(reviews.rating) AS AvgRating
FROM reviews
JOIN books ON reviews.book_id = books.book_id
JOIN authors ON books.author_id = authors.author_id
GROUP BY AuthorFullName
ORDER BY AvgRating DESC
LIMIT 1;

-- Question 30:
SELECT genres.`name`, books.Title, books.price
FROM books
JOIN genres ON books.genre_id = genres.genre_id
WHERE books.price = (SELECT MAX(books.price)
						FROM books
                        WHERE books.genre_id = books.genre_id);