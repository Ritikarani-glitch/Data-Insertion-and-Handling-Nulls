
----1.Use INSERT INTO for adding rows
CREATE TABLE Library (
    Book_ID INT,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Quantity INT DEFAULT 1
);
INSERT INTO Library (Book_ID, Title, Author, Genre, Published_Year, Quantity)
VALUES 
(1, 'The Alchemist', 'Paulo Coelho', 'Fiction', 1988, 5),
(2, 'Atomic Habits', 'James Clear', 'Self Help', 2018, 10),
(3, 'The Power of Now', 'Eckhart Tolle', 'Spiritual', 1997, 7),
(4, 'Ikigai', 'Hector Garcia', 'Self Help', 2016, 8);
SELECT * FROM Library;

---------handle Data with Missing Values (Using NULL or Default)----

INSERT INTO Library (Book_ID, Title, Author, Genre, Published_Year, Quantity)
VALUES (3, 'Unknown Book', NULL, 'Mystery', 2005, 3);
 
 INSERT INTO Library (Book_ID, Title, Author, Genre, Published_Year)
VALUES (4, 'Think Like a Monk', 'Jay Shetty', 'Motivation', 2020);

SELECT * FROM Library;

-------3.Use UPDATE and DELETE with WHERE conditions-----UPDATE Library
SET Quantity = 15
WHERE Book_ID = 2;


DELETE FROM Library
WHERE Title = 'Unknown Book';

SELECT * FROM Library;
