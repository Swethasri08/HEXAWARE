
USE TMS_DB;
GO

-- Step 1: Create Stored Procedure

CREATE OR ALTER PROCEDURE sp_generate_batch_report
AS
BEGIN
    SELECT
        C.Course_Name,
        T.Trainer_Name,
        COUNT(E.Learner_ID) AS Total_Learners
    FROM Batch B
    INNER JOIN Course C
        ON B.Course_ID = C.Course_ID
    INNER JOIN Trainer T
        ON B.Trainer_ID = T.Trainer_ID
    LEFT JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
    GROUP BY
        C.Course_Name,
        T.Trainer_Name;
END;
GO

-- Step 2: Execute Stored Procedure

EXEC sp_generate_batch_report;
GO
