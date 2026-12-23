CREATE database TMS_DB;
GO
USE TMS_DB;
create table Learner(
Learner_ID INT PRIMARY KEY,
Learner_Name VARCHAR(100) NOT NULL,
Email VARCHAR(100) UNIQUE,
City VARCHAR(200) DEFAULT 'TRICHY',
Age INT CHECK(Age >= 18)
);
GO
create table Course(
Course_ID INT PRIMARY KEY,
Course_Name VARCHAR(100) NOT NULL,
Duration INT,
Course_Fee DECIMAL(10, 2)
);
GO
create table Trainer(
Trainer_ID INT PRIMARY KEY,
Trainer_Name VARCHAR(100) NOT NULL,
Email VARCHAR(150) UNIQUE,
Specialization VARCHAR(150) NOT NULL
);
GO
create table Batch(
Batch_ID INT PRIMARY KEY,
Batch_Name VARCHAR(200) NOT NULL,
Course_id INT FOREIGN KEY REFERENCES Course(Course_ID),
Trainer_id INT FOREIGN KEY REFERENCES Trainer(Trainer_ID),
Start_date DATE,
End_date DATE
);
GO
create table Enrollment(
Enrollment_ID INT PRIMARY KEY,
Learner_ID INT FOREIGN KEY REFERENCES Learner(Learner_ID),
Batch_ID INT FOREIGN KEY REFERENCES Batch(Batch_ID),
Enrollment_Date DATE DEFAULT GETDATE(),
Status VARCHAR(20) DEFAULT 'Active'
);
GO
create table Attendance(
Attendance_ID INT PRIMARY KEY,
Enrollment_ID INT FOREIGN KEY REFERENCES Enrollment(Enrollment_ID),
Attendance_Date DATE NOT NULL,
Status VARCHAR(10) CHECK (Status IN ('Present', 'Absent'))
);
GO
create table Assessment_Score(
Assessment_ID INT PRIMARY KEY,
Enrollment_ID INT FOREIGN KEY REFERENCES Enrollment(Enrollment_ID),
Assessment_Name VARCHAR(100) NOT NULL,
Score DECIMAL(5,2) CHECK (Score BETWEEN 0 AND 100),
Assessment_Date DATE
);
GO

insert into Learner VALUES 
(101, 'Deekshita', 'Trichy', 21),
(102, 'Harini', 'Namakkal', 21),
(103, 'Tharunika', 'Karur', 20),
(104, 'Keerthihaa Sri', 'Namakkal', 22),
(105, 'Shivani', 'Manapparai', 20);

insert into Course VALUES
(201, 'Java', 30, 4000.00),
(202, 'Python', 30, 3000.00),
(203, 'C', 25, 1000.00),
(204, 'Machine Learning', 35, 5000.00);

insert into Trainer VALUES
(301, 'Priya', 'priya@gmail.com', 'Java'),
(302, 'Hema', 'heam@gmail.com', 'Python'),
(303, 'Neha', 'neha@gmail.com', 'C');

insert into batch VALUES
(1, 'Batch-01', 201, 301, '2027-01-02', '2027-02-10'),
(2, 'Batch-02', 202, 302, '2027-02-11', '2027-03-10'),
(3, 'Batch-03', 203, 303, '2027-03-11', '2027-04-10');

insert into Enrollment VALUES
(1, 101, 1, '2026-12-01', 'Active'),
(2, 102, 2, '2027-01-01', 'Active'),
(3, 103, 3, '2027-01-05', 'Inactive'),
(4, 104, 2, '2027-01-03', 'Active'),
(5, 105, 1, '2027-01-04', 'Active');

insert into Attendance VALUES
(1, 1, '2027-01-02', 'Present'),
(2, 2, '2027-01-02', 'Absent'),
(3, 3, '2027-01-05', 'Present'),
(4, 4, '2027-01-06', 'Absent'),
(5, 5, '2027-01-10', 'Absent');

insert into Assessment_Score VALUES
(1, 1, 'CIA_I', 50, '2026-12-15'),
(2, 2, 'CIA_II', 50, '2027-01-25'),
(3, 3, 'MODEL', 100, '2027-03-15');

select * from Course;
select * from Learner;
select * from Trainer;
select * from Batch;
select * from Enrollment;
select * from Attendance;
select * from Assessment_Score;

select * from Learner where City = 'Namakkal';
Update Learner set Age = 20 where Learner_ID = 102;
select * from Learner;
delete from Attendance where Attendance_ID = 5;
select L.Learner_Name, C.Course_Name,B.Batch_Name, T.Trainer_Name from Enrollment E INNER JOIN Learner L on E.Learner_ID = L.Learner_ID INNER JOIN Batch B ON E.Batch_ID = B.Batch_ID INNER JOIN Course C ON B.Course_ID =  C.Course_ID INNER JOIN Trainer T ON B.Trainer_ID = T.Trainer_ID;

