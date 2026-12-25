-- 1. Course-wise Enrollment Summary
USE TMS_DB;

SELECT
    C.Course_ID,
    C.Course_Name,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
LEFT JOIN Batch B
    ON C.Course_ID = B.Course_ID
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
GROUP BY C.Course_ID, C.Course_Name
ORDER BY Total_Enrollments DESC;

-- 2. Trainer-wise Batch Summary
USE TMS_DB;

SELECT
    T.Trainer_ID,
    T.Trainer_Name,
    COUNT(B.Batch_ID) AS Total_Batches
FROM Trainer T
LEFT JOIN Batch B
    ON T.Trainer_ID = B.Trainer_ID
GROUP BY T.Trainer_ID, T.Trainer_Name
ORDER BY Total_Batches DESC;

-- 3. Learner-wise Average Assessment Score
USE TMS_DB;

SELECT
    L.Learner_ID,
    L.Learner_Name,
    AVG(CAST(A.Obtained_Marks AS DECIMAL(10,2))) AS Average_Score
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID
GROUP BY L.Learner_ID, L.Learner_Name
ORDER BY Average_Score DESC;


SELECT
    C.Course_Name,
    T.Trainer_Name,
    L.Learner_Name,
    A.Obtained_Marks,
    DENSE_RANK() OVER (
        PARTITION BY C.Course_ID
        ORDER BY A.Obtained_Marks DESC
    ) AS Course_Rank
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN Course C
    ON B.Course_ID = C.Course_ID
INNER JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID
INNER JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID;



USE TMS_DB;

WITH LearnerRanking AS
(
    SELECT
        C.Course_Name,
        T.Trainer_Name,
        L.Learner_Name,
        A.Obtained_Marks,

        DENSE_RANK() OVER
        (
            PARTITION BY C.Course_ID
            ORDER BY A.Obtained_Marks DESC
        ) AS Course_Rank

    FROM Learner L
    INNER JOIN Enrollment E
        ON L.Learner_ID = E.Learner_ID
    INNER JOIN Batch B
        ON E.Batch_ID = B.Batch_ID
    INNER JOIN Course C
        ON B.Course_ID = C.Course_ID
    INNER JOIN Trainer T
        ON B.Trainer_ID = T.Trainer_ID
    INNER JOIN Assessment_Score A
        ON E.Enrollment_ID = A.Enrollment_ID
)

SELECT *
FROM LearnerRanking
WHERE Course_Rank <= 3
ORDER BY Course_Name, Course_Rank;