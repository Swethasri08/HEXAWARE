
USE TMS_PracticeDB;
GO

-- 1. LEARNER ENROLLMENT DETAILS
-- Display learner name, course name,
-- enrollment ID and enrollment date.

SELECT
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name,
    E.Enrollment_ID,
    E.Enrollment_Date
FROM dbo.Learner L
INNER JOIN dbo.Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN dbo.Course C
    ON E.Course_ID = C.Course_ID;


-- 2. COURSE-WISE ENROLLMENT COUNT
-- Display each course and its total enrollments.
-- Include courses with zero enrollments.


SELECT
    C.Course_ID,
    C.Course_Name,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM dbo.Course C
LEFT JOIN dbo.Enrollment E
    ON C.Course_ID = E.Course_ID
GROUP BY
    C.Course_ID,
    C.Course_Name
ORDER BY Total_Enrollments DESC;


-- 3. LEARNERS WITHOUT ENROLLMENT
-- Display learners who have not enrolled
-- in any course.


SELECT
    L.Learner_ID,
    L.Learner_Name,
    L.City
FROM dbo.Learner L
LEFT JOIN dbo.Enrollment E
    ON L.Learner_ID = E.Learner_ID
WHERE E.Enrollment_ID IS NULL;


-- 4. ATTENDANCE REPORT WITH LEARNER NAMES
-- Display learner name, course, attendance
-- date and attendance status.

SELECT
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name,
    A.Attendance_Date,
    A.Attendance_Status
FROM dbo.Learner L
INNER JOIN dbo.Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN dbo.Course C
    ON E.Course_ID = C.Course_ID
INNER JOIN dbo.Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
ORDER BY A.Attendance_Date;


-- 5. LEARNER-WISE ATTENDANCE SUMMARY
-- Display total attendance, present, absent
-- and attendance percentage for each learner.

SELECT
    L.Learner_ID,
    L.Learner_Name,

    COUNT(A.Attendance_ID) AS Total_Attendance,

    SUM(
        CASE
            WHEN A.Attendance_Status = 'Present'
            THEN 1 ELSE 0
        END
    ) AS Total_Present,

    SUM(
        CASE
            WHEN A.Attendance_Status = 'Absent'
            THEN 1 ELSE 0
        END
    ) AS Total_Absent,

    CAST(
        100.0 *
        SUM(
            CASE
                WHEN A.Attendance_Status = 'Present'
                THEN 1 ELSE 0
            END
        )
        / NULLIF(COUNT(A.Attendance_ID), 0)
        AS DECIMAL(5,2)
    ) AS Attendance_Percentage

FROM dbo.Learner L

LEFT JOIN dbo.Enrollment E
    ON L.Learner_ID = E.Learner_ID

LEFT JOIN dbo.Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID

GROUP BY
    L.Learner_ID,
    L.Learner_Name

ORDER BY L.Learner_ID;

GO