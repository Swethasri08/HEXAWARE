-- Day 5 Practical Assessment: SQL Server
-- Run once in the target database. The script creates the four tables,
-- loads sample data, demonstrates CRUD, and prints the expected FK error.

SET NOCOUNT ON;

CREATE TABLE dbo.Learner_Practical
(
    Learner_ID INT NOT NULL PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(100) NOT NULL
);

CREATE TABLE dbo.Course_Practical
(
    Course_ID INT NOT NULL PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Fee DECIMAL(10, 2) NOT NULL,
    CONSTRAINT CK_Course_Practical_Fee_Positive CHECK (Fee > 0)
);

CREATE TABLE dbo.Trainer_Practical
(
    Trainer_ID INT NOT NULL PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE dbo.Enrollment_Practical
(
    Enrollment_ID INT NOT NULL PRIMARY KEY,
    Learner_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    CONSTRAINT FK_Enrollment_Practical_Learner
        FOREIGN KEY (Learner_ID) REFERENCES dbo.Learner_Practical (Learner_ID),
    CONSTRAINT FK_Enrollment_Practical_Course
        FOREIGN KEY (Course_ID) REFERENCES dbo.Course_Practical (Course_ID)
);

INSERT INTO dbo.Learner_Practical (Learner_ID, Learner_Name, Email, City)
VALUES
    (1001, 'Aarav Sharma', 'aarav.sharma@example.test', 'Bengaluru'),
    (1002, 'Diya Patel', 'diya.patel@example.test', 'Mysuru'),
    (1003, 'Kabir Rao', 'kabir.rao@example.test', 'Bengaluru');

INSERT INTO dbo.Course_Practical (Course_ID, Course_Name, Fee)
VALUES
    (201, 'SQL Server Fundamentals', 4500.00),
    (202, 'MongoDB Essentials', 5200.00);

INSERT INTO dbo.Trainer_Practical (Trainer_ID, Trainer_Name, Email)
VALUES
    (301, 'Meera Iyer', 'meera.iyer@example.test'),
    (302, 'Rohan Das', 'rohan.das@example.test');

INSERT INTO dbo.Enrollment_Practical (Enrollment_ID, Learner_ID, Course_ID)
VALUES
    (4001, 1001, 201),
    (4002, 1002, 202);

-- Display every table.
SELECT * FROM dbo.Learner_Practical;
SELECT * FROM dbo.Course_Practical;
SELECT * FROM dbo.Trainer_Practical;
SELECT * FROM dbo.Enrollment_Practical;

-- Find learners in a particular city.
SELECT Learner_ID, Learner_Name, Email, City
FROM dbo.Learner_Practical
WHERE City = 'Bengaluru';

-- Update the fee for one course.
UPDATE dbo.Course_Practical
SET Fee = 4750.00
WHERE Course_ID = 201;

-- Delete an un-enrolled learner; the NOT EXISTS guard preserves referential integrity.
DELETE FROM dbo.Learner_Practical
WHERE Learner_ID = 1003
  AND NOT EXISTS
  (
      SELECT 1
      FROM dbo.Enrollment_Practical
      WHERE Enrollment_Practical.Learner_ID = Learner_Practical.Learner_ID
  );

-- Verify the update and delete.
SELECT * FROM dbo.Course_Practical WHERE Course_ID = 201;
SELECT * FROM dbo.Learner_Practical;

-- Attempt an enrollment for a learner ID that does not exist.
-- The expected FK violation is caught and displayed; no invalid row is saved.
BEGIN TRY
    INSERT INTO dbo.Enrollment_Practical (Enrollment_ID, Learner_ID, Course_ID)
    VALUES (4003, 9999, 201);

    PRINT 'Unexpected: invalid learner enrollment was accepted.';
END TRY
BEGIN CATCH
    PRINT 'Expected foreign key constraint error:';
    PRINT ERROR_MESSAGE();
    SELECT ERROR_NUMBER() AS Error_Number, ERROR_MESSAGE() AS Error_Message;
END CATCH;
