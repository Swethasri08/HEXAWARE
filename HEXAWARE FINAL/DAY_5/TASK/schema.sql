-- SQL Server schema for the Training Management System (TMS).
-- Run once in SQL Server Management Studio or with sqlcmd.

IF DB_ID(N'TMS_DB') IS NULL
BEGIN
    EXEC (N'CREATE DATABASE TMS_DB');
END;
GO

USE TMS_DB;
GO

CREATE TABLE dbo.Learner
(
    Learner_ID INT IDENTITY(1, 1) NOT NULL,
    Full_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(254) NOT NULL,
    Phone VARCHAR(25) NULL,
    City VARCHAR(80) NOT NULL
        CONSTRAINT DF_Learner_City DEFAULT ('Unknown'),
    Created_At DATETIME2(0) NOT NULL
        CONSTRAINT DF_Learner_Created_At DEFAULT (SYSDATETIME()),
    CONSTRAINT PK_Learner PRIMARY KEY (Learner_ID),
    CONSTRAINT UQ_Learner_Email UNIQUE (Email)
);
GO

CREATE TABLE dbo.Course
(
    Course_ID INT IDENTITY(1, 1) NOT NULL,
    Course_Code VARCHAR(20) NOT NULL,
    Course_Name VARCHAR(120) NOT NULL,
    Duration_Days INT NOT NULL,
    Fee DECIMAL(10, 2) NOT NULL,
    Is_Active BIT NOT NULL
        CONSTRAINT DF_Course_Is_Active DEFAULT (1),
    CONSTRAINT PK_Course PRIMARY KEY (Course_ID),
    CONSTRAINT UQ_Course_Course_Code UNIQUE (Course_Code),
    CONSTRAINT CK_Course_Duration_Days CHECK (Duration_Days > 0),
    CONSTRAINT CK_Course_Fee CHECK (Fee >= 0)
);
GO

CREATE TABLE dbo.Trainer
(
    Trainer_ID INT IDENTITY(1, 1) NOT NULL,
    Full_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(254) NOT NULL,
    Specialization VARCHAR(100) NOT NULL,
    CONSTRAINT PK_Trainer PRIMARY KEY (Trainer_ID),
    CONSTRAINT UQ_Trainer_Email UNIQUE (Email)
);
GO

CREATE TABLE dbo.Batch
(
    Batch_ID INT IDENTITY(1, 1) NOT NULL,
    Batch_Code VARCHAR(20) NOT NULL,
    Course_ID INT NOT NULL,
    Trainer_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    Capacity INT NOT NULL,
    Status VARCHAR(20) NOT NULL
        CONSTRAINT DF_Batch_Status DEFAULT ('Planned'),
    CONSTRAINT PK_Batch PRIMARY KEY (Batch_ID),
    CONSTRAINT UQ_Batch_Batch_Code UNIQUE (Batch_Code),
    CONSTRAINT FK_Batch_Course FOREIGN KEY (Course_ID)
        REFERENCES dbo.Course (Course_ID),
    CONSTRAINT FK_Batch_Trainer FOREIGN KEY (Trainer_ID)
        REFERENCES dbo.Trainer (Trainer_ID),
    CONSTRAINT CK_Batch_Date_Range CHECK (End_Date >= Start_Date),
    CONSTRAINT CK_Batch_Capacity CHECK (Capacity > 0),
    CONSTRAINT CK_Batch_Status
        CHECK (Status IN ('Planned', 'In Progress', 'Completed', 'Cancelled'))
);
GO

CREATE TABLE dbo.Enrollment
(
    Enrollment_ID INT IDENTITY(1, 1) NOT NULL,
    Learner_ID INT NOT NULL,
    Batch_ID INT NOT NULL,
    Enrolled_On DATE NOT NULL
        CONSTRAINT DF_Enrollment_Enrolled_On DEFAULT (CONVERT(DATE, GETDATE())),
    Status VARCHAR(20) NOT NULL
        CONSTRAINT DF_Enrollment_Status DEFAULT ('Enrolled'),
    CONSTRAINT PK_Enrollment PRIMARY KEY (Enrollment_ID),
    CONSTRAINT UQ_Enrollment_Learner_Batch UNIQUE (Learner_ID, Batch_ID),
    CONSTRAINT FK_Enrollment_Learner FOREIGN KEY (Learner_ID)
        REFERENCES dbo.Learner (Learner_ID),
    CONSTRAINT FK_Enrollment_Batch FOREIGN KEY (Batch_ID)
        REFERENCES dbo.Batch (Batch_ID),
    CONSTRAINT CK_Enrollment_Status
        CHECK (Status IN ('Enrolled', 'Withdrawn', 'Completed'))
);
GO

CREATE TABLE dbo.Attendance
(
    Attendance_ID INT IDENTITY(1, 1) NOT NULL,
    Enrollment_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL,
    Attendance_Status VARCHAR(10) NOT NULL,
    Remarks VARCHAR(250) NULL,
    Marked_At DATETIME2(0) NOT NULL
        CONSTRAINT DF_Attendance_Marked_At DEFAULT (SYSDATETIME()),
    CONSTRAINT PK_Attendance PRIMARY KEY (Attendance_ID),
    CONSTRAINT UQ_Attendance_Enrollment_Date
        UNIQUE (Enrollment_ID, Attendance_Date),
    CONSTRAINT FK_Attendance_Enrollment FOREIGN KEY (Enrollment_ID)
        REFERENCES dbo.Enrollment (Enrollment_ID),
    CONSTRAINT CK_Attendance_Status
        CHECK (Attendance_Status IN ('Present', 'Absent', 'Late'))
);
GO

CREATE TABLE dbo.Assessment_Score
(
    Assessment_Score_ID INT IDENTITY(1, 1) NOT NULL,
    Enrollment_ID INT NOT NULL,
    Assessment_Name VARCHAR(100) NOT NULL,
    Score DECIMAL(5, 2) NOT NULL,
    Max_Score DECIMAL(5, 2) NOT NULL
        CONSTRAINT DF_Assessment_Score_Max_Score DEFAULT (100.00),
    Assessed_On DATE NOT NULL
        CONSTRAINT DF_Assessment_Score_Assessed_On DEFAULT (CONVERT(DATE, GETDATE())),
    Submitted_At DATETIME NOT NULL
        CONSTRAINT DF_Assessment_Score_Submitted_At DEFAULT (GETDATE()),
    CONSTRAINT PK_Assessment_Score PRIMARY KEY (Assessment_Score_ID),
    CONSTRAINT UQ_Assessment_Score_Enrollment_Name
        UNIQUE (Enrollment_ID, Assessment_Name),
    CONSTRAINT FK_Assessment_Score_Enrollment FOREIGN KEY (Enrollment_ID)
        REFERENCES dbo.Enrollment (Enrollment_ID),
    CONSTRAINT CK_Assessment_Score_Max CHECK (Max_Score > 0),
    CONSTRAINT CK_Assessment_Score_Range CHECK (Score >= 0 AND Score <= Max_Score)
);
GO
