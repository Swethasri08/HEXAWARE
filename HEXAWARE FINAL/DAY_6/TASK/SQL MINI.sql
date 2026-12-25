-- Create database
CREATE DATABASE TMS_PracticeDB;
GO

-- Select database
USE TMS_PracticeDB;
GO

-- Create Learner table
CREATE TABLE Learner
(
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age > 18),
    City VARCHAR(50)
);
GO

INSERT INTO Learner
(Learner_ID, Learner_Name, Email, Age, City)
VALUES
(101, 'Arun', 'arun@gmail.com', 22, 'Jodhpur'),
(102, 'Priya', 'priya@gmail.com', 24, 'Chennai'),
(103, 'Anand', 'anand@gmail.com', 28, 'Jodhpur'),
(104, 'Rahul', 'rahul@gmail.com', 26, 'Bangalore'),
(105, 'Sneha', 'sneha@gmail.com', 21, 'Coimbatore');

SELECT * FROM Learner;

SELECT Learner_Name, City
FROM Learner;

SELECT *
FROM Learner
WHERE City = 'Jodhpur';

SELECT *
FROM Learner
WHERE Age > 25;

SELECT *
FROM Learner
WHERE Learner_Name LIKE 'A%';

UPDATE Learner
SET City = 'Hyderabad'
WHERE Learner_ID = 101;

UPDATE Learner
SET Age = 23
WHERE Learner_ID = 102;

DELETE FROM Learner
WHERE Learner_ID = 105;

SELECT * FROM Learner;

DELETE FROM Learner
WHERE Learner_ID = 101;

-- TRUNCATE: Remove all records
TRUNCATE TABLE Learner;

-- DROP: Remove the complete table
DROP TABLE Learner;