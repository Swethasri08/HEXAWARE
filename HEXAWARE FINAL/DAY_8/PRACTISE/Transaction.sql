USE TMS_DB;
GO

SELECT * FROM Batch;

SELECT * FROM Enrollment;

USE TMS_DB;
GO

ALTER TABLE Batch
ADD Enrolled_Count INT NOT NULL DEFAULT 0;
GO

UPDATE B
SET B.Enrolled_Count = (
    SELECT COUNT(*)
    FROM Enrollment E
    WHERE E.Batch_ID = B.Batch_ID
      AND E.Enrollment_Status = 'Active'
)
FROM Batch B;


SELECT
    Batch_ID,
    Batch_Name,
    Batch_Capacity,
    Enrolled_Count,
    Batch_Capacity - Enrolled_Count AS Available_Seats
FROM Batch;


BEGIN TRANSACTION;

-- Step 1: Increase the enrolled count
UPDATE Batch
SET Enrolled_Count = Enrolled_Count + 1
WHERE Batch_ID = 401;

-- Step 2: Insert the enrollment
INSERT INTO Enrollment
    (Enrollment_ID, Learner_ID, Batch_ID, Enrollment_Date, Enrollment_Status)
VALUES
    (509, 105, 401, GETDATE(), 'Active');

-- Step 3: Commit both operations
COMMIT TRANSACTION;

-- Check updated seat count
SELECT
    Batch_ID,
    Batch_Name,
    Enrolled_Count,
    Batch_Capacity - Enrolled_Count AS Available_Seats
FROM Batch
WHERE Batch_ID = 401;

-- Check new enrollment
SELECT *
FROM Enrollment
WHERE Enrollment_ID = 509;