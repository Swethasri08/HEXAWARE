-- Task 1. Display learner names with their batch names
SELECT
    L.Learner_Name,
    B.Batch_Name
FROM dbo.Learner L
INNER JOIN dbo.Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN dbo.Batch B
    ON E.Batch_ID = B.Batch_ID;

-- Task 2. Display batch name, course name and trainer name
SELECT
    B.Batch_Name,
    C.Course_Name,
    T.Trainer_Name
FROM dbo.Batch B
INNER JOIN dbo.Course C
    ON B.Course_ID = C.Course_ID
INNER JOIN dbo.Trainer T
    ON B.Trainer_ID = T.Trainer_ID;

-- Task 3. Display all learners, including learners who have not enrolled
SELECT
    L.Learner_ID,
    L.Learner_Name,
    E.Enrollment_ID,
    E.Course_ID
FROM dbo.Learner L
LEFT JOIN dbo.Enrollment E
    ON L.Learner_ID = E.Learner_ID;

-- Task 4. Display all courses, including courses without batches
SELECT
    C.Course_ID,
    C.Course_Name,
    B.Batch_ID,
    B.Batch_Name
FROM dbo.Course C
LEFT JOIN dbo.Batch B
    ON C.Course_ID = B.Course_ID;
	
-- Task 5. Display all batches with learner names, even if no learner is enrolled
SELECT
    B.Batch_ID,
    B.Batch_Name,
    L.Learner_Name
FROM dbo.Batch B
LEFT JOIN dbo.Enrollment E
    ON B.Batch_ID = E.Batch_ID
LEFT JOIN dbo.Learner L
    ON E.Learner_ID = L.Learner_ID;

-- Task 6. Display the total number of learners in each batch
SELECT
    B.Batch_ID,
    B.Batch_Name,
    COUNT(DISTINCT E.Learner_ID) AS Total_Learners
FROM dbo.Batch B
LEFT JOIN dbo.Enrollment E
    ON B.Batch_ID = E.Batch_ID
GROUP BY
    B.Batch_ID,
    B.Batch_Name;

-- Task 7. Display learners who were absent from training
SELECT
    L.Learner_ID,
    L.Learner_Name,
    B.Batch_Name,
    A.Attendance_Date,
    A.Attendance_Status
FROM dbo.Learner L
INNER JOIN dbo.Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN dbo.Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN dbo.Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
WHERE A.Attendance_Status = 'Absent';

-- Bonus Challenge
-- Task 8. Training Performance Report
SELECT
    C.Course_Name AS CourseName,
    B.Batch_Name AS BatchName,

    COUNT(DISTINCT E.Learner_ID) AS TotalLearners,

    SUM(
        CASE
            WHEN A.Attendance_Status = 'Present'
            THEN 1
            ELSE 0
        END
    ) AS TotalPresent,

    SUM(
        CASE
            WHEN A.Attendance_Status = 'Absent'
            THEN 1
            ELSE 0
        END
    ) AS TotalAbsent

FROM dbo.Batch B

INNER JOIN dbo.Course C
    ON B.Course_ID = C.Course_ID

LEFT JOIN dbo.Enrollment E
    ON B.Batch_ID = E.Batch_ID

LEFT JOIN dbo.Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID

GROUP BY
    C.Course_Name,
    B.Batch_Name;
