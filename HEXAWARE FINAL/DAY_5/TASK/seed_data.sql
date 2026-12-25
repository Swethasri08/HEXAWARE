-- Sample data and practical SQL operations for TMS_DB.
-- Run schema.sql first. Run this seed script once in a clean TMS_DB.

USE TMS_DB;
GO

SET NOCOUNT ON;

INSERT INTO dbo.Learner (Full_Name, Email, Phone, City)
VALUES
    ('Amit Verma', 'amit.verma@example.test', '555-0101', 'Bengaluru'),
    ('Nisha Rao', 'nisha.rao@example.test', '555-0102', 'Mysuru'),
    ('Ravi Kumar', 'ravi.kumar@example.test', '555-0103', 'Chennai'),
    ('Sara Iyer', 'sara.iyer@example.test', '555-0104', 'Bengaluru'),
    ('Dev Patel', 'dev.patel@example.test', '555-0105', 'Hyderabad'),
    ('Mina Das', 'mina.das@example.test', '555-0106', 'Pune');

INSERT INTO dbo.Course (Course_Code, Course_Name, Duration_Days, Fee)
VALUES
    ('PY101', 'Python Foundations', 10, 12500.00),
    ('JV101', 'Java Fundamentals', 12, 15000.00),
    ('DB101', 'Database Fundamentals', 8, 10000.00);

INSERT INTO dbo.Trainer (Full_Name, Email, Specialization)
VALUES
    ('Bhavna Shah', 'bhavna.shah@example.test', 'Python'),
    ('Amit Joshi', 'amit.joshi@example.test', 'Java'),
    ('Meera Nair', 'meera.nair@example.test', 'Databases');

INSERT INTO dbo.Batch
    (Batch_Code, Course_ID, Trainer_ID, Start_Date, End_Date, Capacity, Status)
VALUES
    ('PY-DEC-A', 1, 1, '2026-12-14', '2026-12-23', 20, 'In Progress'),
    ('JV-DEC-A', 2, 2, '2026-12-14', '2026-12-25', 18, 'In Progress'),
    ('DB-JAN-A', 3, 3, '2027-01-04', '2027-01-11', 16, 'Planned');

INSERT INTO dbo.Enrollment (Learner_ID, Batch_ID)
VALUES
    (1, 1),
    (2, 1),
    (3, 2),
    (4, 3),
    (5, 3);

INSERT INTO dbo.Attendance (Enrollment_ID, Attendance_Date, Attendance_Status, Remarks)
VALUES
    (1, '2026-12-14', 'Present', 'Joined on time'),
    (1, '2026-12-15', 'Present', NULL),
    (2, '2026-12-14', 'Present', NULL),
    (2, '2026-12-15', 'Late', 'Arrived 10 minutes late'),
    (3, '2026-12-14', 'Absent', 'Reported sick'),
    (3, '2026-12-15', 'Present', NULL),
    (4, '2027-01-04', 'Present', NULL),
    (5, '2027-01-04', 'Present', NULL);

INSERT INTO dbo.Assessment_Score
    (Enrollment_ID, Assessment_Name, Score, Max_Score, Assessed_On)
VALUES
    (1, 'Python Quiz 1', 88.00, 100.00, '2026-12-16'),
    (1, 'Python Lab 1', 46.00, 50.00, '2026-12-18'),
    (2, 'Python Quiz 1', 92.00, 100.00, '2026-12-16'),
    (3, 'Java Quiz 1', 79.00, 100.00, '2026-12-16'),
    (4, 'Database Quiz 1', 85.00, 100.00, '2027-01-06'),
    (5, 'Database Quiz 1', 73.00, 100.00, '2027-01-06');

-- Display all rows from each of the seven tables.
SELECT * FROM dbo.Learner;
SELECT * FROM dbo.Course;
SELECT * FROM dbo.Batch;
SELECT * FROM dbo.Trainer;
SELECT * FROM dbo.Enrollment;
SELECT * FROM dbo.Attendance;
SELECT * FROM dbo.Assessment_Score;

-- Filter learners by city and by a name pattern.
SELECT Learner_ID, Full_Name, Email, City
FROM dbo.Learner
WHERE City = 'Bengaluru';

SELECT Learner_ID, Full_Name, Email
FROM dbo.Learner
WHERE Full_Name LIKE 'A%';

-- Update one learner record.
UPDATE dbo.Learner
SET City = 'Coimbatore'
WHERE Email = 'ravi.kumar@example.test';

SELECT Learner_ID, Full_Name, City
FROM dbo.Learner
WHERE Email = 'ravi.kumar@example.test';

-- Delete the learner with no enrollments (and therefore no dependent rows).
DELETE l
FROM dbo.Learner AS l
WHERE l.Email = 'mina.das@example.test'
  AND NOT EXISTS
  (
      SELECT 1
      FROM dbo.Enrollment
      WHERE Enrollment.Learner_ID = l.Learner_ID
  );

SELECT Learner_ID, Full_Name, Email
FROM dbo.Learner
WHERE Email = 'mina.das@example.test';

-- Show learner, course, batch, and trainer for each enrollment.
SELECT
    l.Full_Name AS Learner_Name,
    c.Course_Name,
    b.Batch_Code AS Batch_Name,
    t.Full_Name AS Trainer_Name
FROM dbo.Enrollment AS e
INNER JOIN dbo.Learner AS l ON l.Learner_ID = e.Learner_ID
INNER JOIN dbo.Batch AS b ON b.Batch_ID = e.Batch_ID
INNER JOIN dbo.Course AS c ON c.Course_ID = b.Course_ID
INNER JOIN dbo.Trainer AS t ON t.Trainer_ID = b.Trainer_ID
ORDER BY l.Full_Name;

-- Show attendance details for each enrolled learner.
SELECT
    l.Full_Name AS Learner_Name,
    c.Course_Name,
    a.Attendance_Date,
    a.Attendance_Status
FROM dbo.Enrollment AS e
INNER JOIN dbo.Learner AS l ON l.Learner_ID = e.Learner_ID
INNER JOIN dbo.Batch AS b ON b.Batch_ID = e.Batch_ID
INNER JOIN dbo.Course AS c ON c.Course_ID = b.Course_ID
LEFT JOIN dbo.Attendance AS a ON a.Enrollment_ID = e.Enrollment_ID
ORDER BY l.Full_Name, a.Attendance_Date;

-- Show assessment details for each enrolled learner.
SELECT
    l.Full_Name AS Learner_Name,
    c.Course_Name,
    s.Assessment_Name,
    s.Score,
    s.Max_Score,
    s.Assessed_On
FROM dbo.Enrollment AS e
INNER JOIN dbo.Learner AS l ON l.Learner_ID = e.Learner_ID
INNER JOIN dbo.Batch AS b ON b.Batch_ID = e.Batch_ID
INNER JOIN dbo.Course AS c ON c.Course_ID = b.Course_ID
LEFT JOIN dbo.Assessment_Score AS s ON s.Enrollment_ID = e.Enrollment_ID
ORDER BY l.Full_Name, s.Assessed_On;

-- Deliberately violate the learner foreign key. The error is printed and
-- caught so that the rest of the script can continue successfully.
BEGIN TRY
    INSERT INTO dbo.Enrollment (Learner_ID, Batch_ID)
    VALUES (999999, 1);

    PRINT 'Unexpected: invalid foreign key value was accepted.';
END TRY
BEGIN CATCH
    PRINT 'Expected foreign key constraint error:';
    SELECT ERROR_NUMBER() AS Error_Number, ERROR_MESSAGE() AS Error_Message;
END CATCH;
GO
