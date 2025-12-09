-- CREATE DATABASE store_book_db;

USE store_book_db;

DROP TABLE IF EXISTS book_stores;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS store_locations;
 
CREATE TABLE books(
	book_ID INT AUTO_INCREMENT PRIMARY KEY ,
	name VARCHAR(150),
	author VARCHAR(150),
	isbn BIGINT,
	release_date DATE,
	genre VARCHAR(150),
	hardcover BOOL,
	paperback BOOL,
	in_stock BOOL
);
 
CREATE TABLE Store_Locations(
	store_ID INT AUTO_INCREMENT PRIMARY KEY,
	location VARCHAR(150),
	total_stock INT ,
	number_of_staff INT,
	opening_hours VARCHAR(150),
	stock_paperback BOOL ,
	stock_hardcover BOOL,
	speciality_genre VARCHAR(150),
	founding_date DATE
);
 
CREATE TABLE book_stores(
	Book_Store_ID INT AUTO_INCREMENT PRIMARY KEY,
	book_ID INT,
	store_ID INT,
	FOREIGN KEY (book_ID) REFERENCES books(Book_ID),
	FOREIGN KEY (store_ID) REFERENCES store_locations(store_ID)
);

ALTER TABLE books
ADD COLUMN copies INT AFTER in_stock;

INSERT INTO books(name, author, isbn, release_date, genre, hardcover, paperback, in_stock, copies)
VALUES
	('The Hobbit', 'J.R.R. Tolkien', '9780261102217', '1937-09-21', 'Fantasy', 1, 0, 1, 33),
	('To Kill a Mockingbird', 'Harper Lee', '9780446310789', '1960-07-11', 'Fiction', 1, 0, 0, 0),
	('Go Set a Watchman', 'Harper Lee', '9780062409850', '2015-07-14', 'Historical Fiction', 0, 1, 1, 19),
	('1984', 'George Orwell', '9780451524935', '1949-06-08', 'Dystopian', 0, 1, 1, 52),
	('Pride and Prejudice', 'Jane Austen', '9780141439518', '1813-01-28', 'Romance', 1, 1, 1, 88),
	('The Great Gatsby', 'F. Scott Fitzgerald', '9780743273565', '1925-04-10', 'Classic', 0, 1, 0, 0),
	('The Beautiful and Damned', 'F. Scott Fitzgerald', '9780141180871', '1922-04-05', NULL, 1, 1, 1, 3),
	('Tender Is the Night', 'F. Scott Fitzgerald', '9780141183599', NULL, 'Psychological', 0, 1, 0, 0),
	('Dune', 'Frank Herbert', '9780441172719', '1965-08-01', 'Science Fiction', 0, 1, 1, 68),
	('Frankenstein', 'Mary Shelley', '9780486282114', '1818-01-01', 'Gothic', 1, 1, 1, NULL),
	('The Handmaid''s Tale', 'Margaret Atwood', '9780385490818', '1985-08-01', 'Dystopian', 1, 0, 0, 21),
	('The Name of the Wind', 'Patrick Rothfuss', '9780756404741', '2007-03-27', 'Fantasy', 0, 1, 0, 9),
	('Born a Crime', 'Trevor Noah', '9780399588174', '2016-11-15', 'Autobiography', 0, 1, 1, 17),
	('More than just a carpenter', 'Josh McDowell', '9781850788461', NULL, 'spirituality', 0, 1, 1, 5);

INSERT INTO Store_locations (location, total_stock, number_of_staff, opening_hours, stock_paperback, stock_hardcover, speciality_genre, founding_date) 
VALUES
	('Edinburgh', 300, 10, '08:00 - 18:00 Mon-Sun', 1, 1, 'Historical Fiction', '1919-01-24'),
	('Glasgow', 200, 6, '08:00 - 20:00 Mon-Sun', 0, 1, 'Fantasy', '2000-06-05'),
	('London', 350, 13, '08:00 - 18:00 Mon-Sun', 1, 0, 'Dystopian', '1990-03-08'),
	('Bristol', 400, 9, '08:00 - 16:00 Mon-Sun', 1, NULL, 'Non-Fiction', '2015-04-10'),
	('Manchester', 250, 8, '10:00 - 17:00 Mon-Sun', 0, 1, 'Classics', '2016-11-05');
    
INSERT INTO book_stores (book_ID, store_ID) 
VALUES
	-- The Hobbit (Fantasy, Hardcover) -> Glasgow specializes in Fantasy & stocks hardcover
	(1, 2),
	-- To Kill a Mockingbird (Fiction, Hardcover) -> Edinburgh (Historical Fiction specialty) stocks hardcover
	(2, 1),
	-- Go Set a Watchman (Historical Fiction, Paperback) -> Perfect match for Edinburgh
	(3, 1),
	-- 1984 (Dystopian, Paperback) -> Perfect match for London
	(4, 3),
	-- Pride and Prejudice (Romance, Both) -> Available in most stores
	(5, 1),
	(5, 3),
	(5, 4),
	-- The Great Gatsby (Classic, Paperback) -> Manchester specializes in Classics
	(6, 5),
	-- The Beautiful and Damned (NULL Genre, Both) -> Random assignment based on format stock
	(7, 1),
	(7, 4),
	-- Tender Is the Night (Psychological, Paperback) -> Random general stock
	(8, 3),
	-- Dune (Sci-Fi, Paperback) -> General stock as no Sci-Fi specialty
	(9, 2),
	(9, 4),
	-- Frankenstein (Gothic, Both) -> Available in stores stocking both formats
	(10, 1),
	(10, 2),
	-- The Handmaid's Tale (Dystopian, Hardcover) -> London specializes in Dystopian but only stocks paperback, so not stocked.
	-- The Name of the Wind (Fantasy, Paperback) -> Glasgow specializes in Fantasy
	(12, 2),
	-- Born a Crime (Autobiography, Paperback) -> Bristol stocks Non-Fiction (related genre)
	(13, 4),
	-- More than just a carpenter (spirituality, Paperback) -> General stock
	(14, 3),
	(14, 5);