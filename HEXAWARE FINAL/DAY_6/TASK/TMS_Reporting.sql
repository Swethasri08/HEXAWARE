-- Problem 1 – Top Five Courses by Completion

-- Step 1: Add Completion_Status
USE TMS_PracticeDB;
GO

ALTER TABLE dbo.Enrollment
ADD Completion_Status VARCHAR(20)
CONSTRAINT DF_Enrollment_Completion
DEFAULT 'In Progress' WITH VALUES;

ALTER TABLE dbo.Enrollment
ADD CONSTRAINT CK_Enrollment_Completion
CHECK (Completion_Status IN ('Completed', 'In Progress'));
GO

-- Step 2: Update completed learners
UPDATE dbo.Enrollment
SET Completion_Status = 'Completed'
WHERE Enrollment_ID IN (1, 3, 5);

-- Step 3: Display top five courses
SELECT TOP 5
    C.Course_ID,
    C.Course_Name,
    COUNT(DISTINCT E.Learner_ID) AS Completed_Learners
FROM dbo.Course C
INNER JOIN dbo.Enrollment E
    ON C.Course_ID = E.Course_ID
WHERE E.Completion_Status = 'Completed'
GROUP BY
    C.Course_ID,
    C.Course_Name
ORDER BY Completed_Learners DESC;

-- Problem 2 – Month-wise Attendance Percentage
SELECT
    YEAR(A.Attendance_Date) AS Attendance_Year,

    MONTH(A.Attendance_Date) AS Attendance_Month,

    COUNT(*) AS Total_Attendance_Records,

    SUM(
        CASE
            WHEN A.Attendance_Status = 'Present'
            THEN 1
            ELSE 0
        END
    ) AS Total_Present,

    SUM(
        CASE
            WHEN A.Attendance_Status = 'Absent'
            THEN 1
            ELSE 0
        END
    ) AS Total_Absent,

    CAST(
        100.0 *
        SUM(
            CASE
                WHEN A.Attendance_Status = 'Present'
                THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*), 0)
        AS DECIMAL(5,2)
    ) AS Attendance_Percentage

FROM dbo.Attendance A

GROUP BY
    YEAR(A.Attendance_Date),
    MONTH(A.Attendance_Date)

ORDER BY
    Attendance_Year,
    Attendance_Month;


-- Problem 3 – Trainers with Above-Average Batch Load
WITH TrainerLoad AS
(
    SELECT
        T.Trainer_ID,
        T.Trainer_Name,
        COUNT(B.Batch_ID) AS Total_Batches

    FROM dbo.Trainer T

    LEFT JOIN dbo.Batch B
        ON T.Trainer_ID = B.Trainer_ID

    GROUP BY
        T.Trainer_ID,
        T.Trainer_Name
)

SELECT *
FROM TrainerLoad
WHERE Total_Batches >
(
    SELECT AVG(CAST(Total_Batches AS DECIMAL(10,2)))
    FROM TrainerLoad
);