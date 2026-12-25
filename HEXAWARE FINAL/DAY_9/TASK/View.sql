
-- DAY 9 - SQL SERVER VIEWS
-- Database: TMS_DB

-- Step 1: Select the TMS database
USE TMS_DB;
GO

-- Step 2: Create vw_course_details
-- Display Course ID, Course Name, Duration and Fee

CREATE VIEW vw_course_details
AS
SELECT
    Course_ID,
    Course_Name,
    Duration_Months,
    Course_Fee
FROM Course;
GO

-- Verify View 1
SELECT * FROM vw_course_details;
GO


-- Step 3: Create vw_trainer_batches
-- Display Trainer Name and Batch Name

CREATE VIEW vw_trainer_batches
AS
SELECT
    T.Trainer_Name,
    B.Batch_Name
FROM Trainer T
INNER JOIN Batch B
    ON T.Trainer_ID = B.Trainer_ID;
GO

-- Verify View 2
SELECT * FROM vw_trainer_batches;
GO


-- Step 4: Create vw_learner_enrollment
-- Display Learner, Course and Batch details

CREATE VIEW vw_learner_enrollment
AS
SELECT
    L.Learner_ID,
    L.Learner_Name,
    C.Course_ID,
    C.Course_Name,
    B.Batch_ID,
    B.Batch_Name,
    E.Enrollment_Date,
    E.Enrollment_Status
FROM Enrollment E
INNER JOIN Learner L
    ON E.Learner_ID = L.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN Course C
    ON B.Course_ID = C.Course_ID;
GO

-- Verify View 3
SELECT * FROM vw_learner_enrollment;
GO


-- Step 5: Alter vw_course_details
-- Add Course_Level as an additional column

ALTER VIEW vw_course_details
AS
SELECT
    Course_ID,
    Course_Name,
    Duration_Months,
    Course_Fee,
    Course_Level
FROM Course;
GO

-- Verify altered View 1
SELECT * FROM vw_course_details;
GO


-- Step 6: Execute all views for final verification

SELECT * FROM vw_course_details;
SELECT * FROM vw_trainer_batches;
SELECT * FROM vw_learner_enrollment;
GO
