USE store_book_db;

DROP TABLE IF EXISTS books_data_joined;
SELECT*FROM books;

SELECT*FROM books 
WHERE in_stock = TRUE;

SELECT* FROM books
WHERE name LIKE "The%";

SELECT* 
FROM books
WHERE release_date = (
	SELECT MIN(release_date)
	FROM books
);

UPDATE books
SET name = "More Than Just a Carpenter"
WHERE book_id = 14;

UPDATE books
SET genre = "Spirituality"
WHERE book_id = 14;

SELECT DISTINCT author, COUNT(*)
FROM books
GROUP BY author;

CREATE TABLE books_data_joined
	SELECT books.name, books.author, books.genre, books.in_stock, books.copies, book_stores.Book_Store_ID, book_stores.Store_ID
	FROM books
	JOIN book_stores
	ON books.book_id  = book_stores.book_store_id
	GROUP BY book_stores.Book_Store_ID;

SELECT*FROM books_data_joined;

SELECT*FROM books_data_joined
WHERE in_stock = TRUE
ORDER BY store_id ASC;

-- SELECT* author COUNT(*) AS no_of_books 
-- FROM books_data_joined
-- WHERE store_id=1
-- AND in_stock=FALSE;

SELECT COUNT(*) name, store_id
FROM books_data_joined
WHERE store_id=1
AND in_stock=TRUE;

SELECT COUNT(*) name, store_id
FROM books_data_joined
WHERE store_id=2
AND in_stock=TRUE;

SELECT COUNT(*) name, store_id
FROM books_data_joined
WHERE store_id=3
AND in_stock=TRUE;

SELECT COUNT(*) name, store_id
FROM books_data_joined
WHERE store_id=4
AND in_stock=TRUE;

SELECT COUNT(*) name, store_id
FROM books_data_joined
WHERE store_id=5
AND in_stock=TRUE;