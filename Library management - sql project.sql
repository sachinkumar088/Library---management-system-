-- Create database
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Table: Authors
CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Country VARCHAR(50)
);

-- Table: Books
CREATE TABLE Books (
    BookID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(200) NOT NULL,
    AuthorID INT,
    Genre VARCHAR(50),
    Price DECIMAL(6,2),
    PublishedYear INT,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

-- Table: Members
CREATE TABLE Members (
    MemberID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE
);

-- Table: Borrow
CREATE TABLE Borrow (
    BorrowID INT PRIMARY KEY AUTO_INCREMENT,
    MemberID INT,
    BookID INT,
    BorrowDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

 -- Insert Authors
INSERT INTO Authors (Name, Country) VALUES
('J.K. Rowling', 'UK'),
('George R.R. Martin', 'USA'),
('Chetan Bhagat', 'India'),
('Agatha Christie', 'UK');

-- Insert Books
INSERT INTO Books (Title, AuthorID, Genre, Price, PublishedYear) VALUES
('Harry Potter', 1, 'Fantasy', 499.99, 1997),
('Game of Thrones', 2, 'Fantasy', 599.50, 1996),
('Half Girlfriend', 3, 'Romance', 299.00, 2014),
('Murder on the Orient Express', 4, 'Mystery', 350.75, 1934);

-- Insert Members
INSERT INTO Members (Name, Email, JoinDate) VALUES
('Alice', 'alice@mail.com', '2022-01-15'),
('Bob', 'bob@mail.com', '2022-02-20'),
('Charlie', 'charlie@mail.com', '2022-03-10');

-- Insert Borrow records
INSERT INTO Borrow (MemberID, BookID, BorrowDate, ReturnDate) VALUES
(1, 1, '2023-01-01', '2023-01-15'),
(2, 2, '2023-01-05', NULL),
(3, 3, '2023-01-07', '2023-01-20'),
(1, 4, '2023-02-01', NULL);

-- show all authors 
select * from authors;

-- show all books
select * from books; 

-- show all members 
select * from members;

-- show all data of borrow 
select * from borrow; 


-- Find all members from 2022
SELECT * FROM Members WHERE YEAR(JoinDate) = 2022;

-- Books cheaper than 400
SELECT Title, Price FROM Books WHERE Price < 400;


-- Count number of books
SELECT COUNT(*) AS TotalBooks FROM Books;

-- Average book price
SELECT AVG(Price) AS AvgPrice FROM Books;

-- Most expensive book
SELECT Title, MAX(Price) FROM Books;

-- List books with author names
SELECT b.Title, a.Name AS Author
FROM Books b
JOIN Authors a ON b.AuthorID = a.AuthorID;

-- Members who borrowed books
SELECT m.Name AS Member, b.Title AS Book
FROM Borrow br
JOIN Members m ON br.MemberID = m.MemberID
JOIN Books b ON br.BookID = b.BookID;

-- Find members who borrowed 'Harry Potter'
SELECT Name 
FROM Members
WHERE MemberID IN (
    SELECT MemberID FROM Borrow 
    WHERE BookID = (SELECT BookID FROM Books
    WHERE Title = 'Harry Potter')
);

-- Count how many books each author has
SELECT a.Name, COUNT(b.BookID) AS TotalBooks
FROM Authors a
JOIN Books b ON a.AuthorID = b.AuthorID
GROUP BY a.Name
HAVING COUNT(b.BookID) > 0;

START TRANSACTION;

UPDATE Books SET Price = Price - 50 
WHERE Genre = 'Fantasy';

DELETE FROM Borrow
 WHERE ReturnDate IS NULL
 AND BorrowDate < '2023-01-10';

ROLLBACK;      -- or COMMIT;

