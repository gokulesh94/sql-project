create database project1
use project1

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    dept_id INT,
    cgpa DECIMAL(3,2),
    arrears INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Company (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(100),
    location VARCHAR(100),
    industry VARCHAR(100)
);

CREATE TABLE Job_Role (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(100),
    salary DECIMAL(10,2),
    company_id INT,
    FOREIGN KEY (company_id) REFERENCES Company(company_id)
);

CREATE TABLE Placement_Drive (
    drive_id INT PRIMARY KEY,
    company_id INT,
    drive_date DATE,
    venue VARCHAR(100),
    FOREIGN KEY (company_id) REFERENCES Company(company_id)
);

CREATE TABLE Application (
    application_id INT PRIMARY KEY,
    student_id INT,
    drive_id INT,
    role_id INT,
    status VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (drive_id) REFERENCES Placement_Drive(drive_id),
    FOREIGN KEY (role_id) REFERENCES Job_Role(role_id)
);

CREATE TABLE Training (
    training_id INT PRIMARY KEY,
    training_name VARCHAR(100),
    trainer VARCHAR(100),
    duration INT
);

CREATE TABLE Student_Training (
    id INT PRIMARY KEY,
    student_id INT,
    training_id INT,
    completion_status VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (training_id) REFERENCES Training(training_id)
);

CREATE TABLE Interview (
    interview_id INT PRIMARY KEY,
    application_id INT,
    round_name VARCHAR(50),
    result VARCHAR(50),
    FOREIGN KEY (application_id) REFERENCES Application(application_id)
);

CREATE TABLE Offer (
    offer_id INT PRIMARY KEY,
    student_id INT,
    company_id INT,
    role_id INT,
    offer_date DATE,
    salary DECIMAL(10,2),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (company_id) REFERENCES Company(company_id),
    FOREIGN KEY (role_id) REFERENCES Job_Role(role_id)
);

CREATE TABLE HR (
    hr_id INT PRIMARY KEY,
    hr_name VARCHAR(100),
    company_id INT,
    email VARCHAR(100),
    FOREIGN KEY (company_id) REFERENCES Company(company_id)
);

CREATE TABLE Skill (
    skill_id INT PRIMARY KEY,
    skill_name VARCHAR(100)
);

CREATE TABLE Student_Skill (
    id INT PRIMARY KEY,
    student_id INT,
    skill_id INT,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (skill_id) REFERENCES Skill(skill_id)
);

CREATE TABLE Resume (
    resume_id INT PRIMARY KEY,
    student_id INT,
    resume_link VARCHAR(200),
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

CREATE TABLE Selection (
    selection_id INT PRIMARY KEY,
    student_id INT,
    company_id INT,
    status VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (company_id) REFERENCES Company(company_id)
);

INSERT INTO Department VALUES
(1,'Computer Science'),
(2,'Information Technology'),
(3,'Electronics'),
(4,'Mechanical'),
(5,'Civil'),
(6,'Artificial Intelligence'),
(7,'Data Science'),
(8,'Cyber Security'),
(9,'Electrical'),
(10,'Biomedical'),
(11,'Automobile'),
(12,'Mechatronics'),
(13,'Aerospace'),
(14,'Chemical'),
(15,'Agriculture');
select*from department
INSERT INTO Student VALUES
(101,'Arun','arun@gmail.com','9876543210',1,8.5,0),
(102,'Priya','priya@gmail.com','9876543211',2,7.8,1),
(103,'Karthik','karthik@gmail.com','9876543212',1,9.1,0),
(104,'Divya','divya@gmail.com','9876543213',3,8.0,0),
(105,'Rahul','rahul@gmail.com','9876543214',2,7.5,2),
(106,'Meena','meena@gmail.com','9876543215',1,8.9,0),
(107,'Suresh','suresh@gmail.com','9876543216',4,7.2,1),
(108,'Anitha','anitha@gmail.com','9876543217',5,8.3,0),
(109,'Vijay','vijay@gmail.com','9876543218',3,7.9,0),
(110,'Sneha','sneha@gmail.com','9876543219',1,9.0,0),
(111,'Ravi','ravi@gmail.com','9876543220',2,6.9,2),
(112,'Keerthi','keerthi@gmail.com','9876543221',1,8.4,0),
(113,'Ajay','ajay@gmail.com','9876543222',3,7.6,1),
(114,'Pooja','pooja@gmail.com','9876543223',4,8.1,0),
(115,'Manoj','manoj@gmail.com','9876543224',5,7.4,1);
select*from Student
INSERT INTO Company VALUES
(1,'TCS','Chennai','IT'),
(2,'Infosys','Bangalore','IT'),
(3,'Wipro','Hyderabad','IT'),
(4,'HCL','Chennai','IT'),
(5,'Tech Mahindra','Pune','IT'),
(6,'Amazon','Bangalore','E-commerce'),
(7,'Google','Hyderabad','Technology'),
(8,'Microsoft','Bangalore','Technology'),
(9,'Zoho','Chennai','Software'),
(10,'Capgemini','Mumbai','IT'),
(11,'Accenture','Bangalore','IT'),
(12,'Cognizant','Chennai','IT'),
(13,'IBM','Bangalore','Technology'),
(14,'Oracle','Hyderabad','Technology'),
(15,'Dell','Chennai','Technology');
select*from company
INSERT INTO Job_Role VALUES
(1,'Software Developer',600000,1),
(2,'System Engineer',450000,2),
(3,'Programmer Analyst',500000,3),
(4,'Technical Support',400000,4),
(5,'Web Developer',550000,5),
(6,'Cloud Engineer',900000,6),
(7,'Data Analyst',850000,7),
(8,'AI Engineer',1000000,8),
(9,'Backend Developer',700000,9),
(10,'Software Tester',420000,10),
(11,'Full Stack Developer',750000,11),
(12,'Network Engineer',500000,12),
(13,'DevOps Engineer',850000,13),
(14,'Database Administrator',720000,14),
(15,'Security Analyst',780000,15);
select*from job_Role
INSERT INTO Placement_Drive VALUES
(1,1,'2025-09-10','Auditorium'),
(2,2,'2025-09-12','Seminar Hall'),
(3,3,'2025-09-15','Lab 1'),
(4,4,'2025-09-18','Lab 2'),
(5,5,'2025-09-20','Auditorium'),
(6,6,'2025-09-22','Seminar Hall'),
(7,7,'2025-09-25','Lab 3'),
(8,8,'2025-09-27','Lab 4'),
(9,9,'2025-09-29','Auditorium'),
(10,10,'2025-10-01','Conference Hall'),
(11,11,'2025-10-03','Seminar Hall'),
(12,12,'2025-10-05','Lab 5'),
(13,13,'2025-10-07','Auditorium'),
(14,14,'2025-10-09','Lab 6'),
(15,15,'2025-10-11','Conference Hall');
select*from Placement_Drive
INSERT INTO Application VALUES
(1,101,1,1,'Applied'),
(2,102,2,2,'Applied'),
(3,103,3,3,'Shortlisted'),
(4,104,4,4,'Rejected'),
(5,105,5,5,'Applied'),
(6,106,6,6,'Shortlisted'),
(7,107,7,7,'Rejected'),
(8,108,8,8,'Applied'),
(9,109,9,9,'Shortlisted'),
(10,110,10,10,'Applied'),
(11,111,11,11,'Rejected'),
(12,112,12,12,'Applied'),
(13,113,13,13,'Shortlisted'),
(14,114,14,14,'Applied'),
(15,115,15,15,'Rejected');
select*from application
INSERT INTO Training VALUES
(1,'Aptitude Training','Mr.Raj',30),
(2,'Java Programming','Ms.Anita',45),
(3,'Python Programming','Mr.Kumar',40),
(4,'Soft Skills','Ms.Latha',20),
(5,'Interview Preparation','Mr.Arun',25),
(6,'Data Structures','Mr.Suresh',35),
(7,'Web Development','Ms.Priya',30),
(8,'Machine Learning','Mr.Vijay',50),
(9,'Cloud Computing','Ms.Divya',40),
(10,'Cyber Security','Mr.Ravi',45),
(11,'Communication Skills','Ms.Sneha',20),
(12,'Resume Building','Mr.Karthik',15),
(13,'Database Management','Ms.Anitha',30),
(14,'DevOps Basics','Mr.Ajay',35),
(15,'AI Fundamentals','Ms.Meena',45);
select*from Training
INSERT INTO Student_Training VALUES
(1,101,1,'Completed'),
(2,102,2,'Completed'),
(3,103,3,'Completed'),
(4,104,4,'Completed'),
(5,105,5,'Pending'),
(6,106,6,'Completed'),
(7,107,7,'Pending'),
(8,108,8,'Completed'),
(9,109,9,'Completed'),
(10,110,10,'Completed'),
(11,111,11,'Pending'),
(12,112,12,'Completed'),
(13,113,13,'Completed'),
(14,114,14,'Completed'),
(15,115,15,'Completed');
select*from student_training
INSERT INTO Interview VALUES
(1,1,'Aptitude','Pass'),
(2,2,'Technical','Pass'),
(3,3,'HR','Pass'),
(4,4,'Technical','Fail'),
(5,5,'Aptitude','Pass'),
(6,6,'Technical','Pass'),
(7,7,'HR','Fail'),
(8,8,'Technical','Pass'),
(9,9,'HR','Pass'),
(10,10,'Technical','Pass'),
(11,11,'Aptitude','Fail'),
(12,12,'Technical','Pass'),
(13,13,'HR','Pass'),
(14,14,'Technical','Pass'),
(15,15,'HR','Fail');
select*from interview
INSERT INTO Offer VALUES
(1,101,1,1,'2025-10-10',600000),
(2,103,3,3,'2025-10-11',500000),
(3,106,6,6,'2025-10-12',900000),
(4,108,8,8,'2025-10-13',1000000),
(5,109,9,9,'2025-10-14',700000),
(6,110,10,10,'2025-10-15',420000),
(7,112,2,2,'2025-10-16',450000),
(8,114,4,4,'2025-10-17',400000),
(9,101,11,11,'2025-10-18',750000),
(10,103,12,12,'2025-10-19',500000),
(11,106,13,13,'2025-10-20',850000),
(12,108,14,14,'2025-10-21',720000),
(13,109,15,15,'2025-10-22',780000),
(14,110,5,5,'2025-10-23',550000),
(15,112,7,7,'2025-10-24',850000);
select*from offer
INSERT INTO HR VALUES
(1,'Ramesh',1,'ramesh@tcs.com'),
(2,'Sita',2,'sita@infosys.com'),
(3,'Arjun',3,'arjun@wipro.com'),
(4,'Lakshmi',4,'lakshmi@hcl.com'),
(5,'Kiran',5,'kiran@techmahindra.com'),
(6,'John',6,'john@amazon.com'),
(7,'David',7,'david@google.com'),
(8,'Sarah',8,'sarah@microsoft.com'),
(9,'Mani',9,'mani@zoho.com'),
(10,'Kumar',10,'kumar@capgemini.com'),
(11,'Anil',11,'anil@accenture.com'),
(12,'Deepa',12,'deepa@cognizant.com'),
(13,'Rahul',13,'rahul@ibm.com'),
(14,'Megha',14,'megha@oracle.com'),
(15,'Vikas',15,'vikas@dell.com');
select*from hr
INSERT INTO Skill VALUES
(1,'Java'),
(2,'Python'),
(3,'C++'),
(4,'SQL'),
(5,'HTML'),
(6,'CSS'),
(7,'JavaScript'),
(8,'Machine Learning'),
(9,'Data Analysis'),
(10,'Cloud Computing'),
(11,'Cyber Security'),
(12,'React'),
(13,'Node.js'),
(14,'Docker'),
(15,'Linux');
select*from Skill
INSERT INTO Student_Skill VALUES
(1,101,1),
(2,102,2),
(3,103,3),
(4,104,4),
(5,105,5),
(6,106,6),
(7,107,7),
(8,108,8),
(9,109,9),
(10,110,10),
(11,111,11),
(12,112,12),
(13,113,13),
(14,114,14),
(15,115,15);
select*from Student_Skill


INSERT INTO Resume VALUES
(1,101,'resume101.pdf'),
(2,102,'resume102.pdf'),
(3,103,'resume103.pdf'),
(4,104,'resume104.pdf'),
(5,105,'resume105.pdf'),
(6,106,'resume106.pdf'),
(7,107,'resume107.pdf'),
(8,108,'resume108.pdf'),
(9,109,'resume109.pdf'),
(10,110,'resume110.pdf'),
(11,111,'resume111.pdf'),
(12,112,'resume112.pdf'),
(13,113,'resume113.pdf'),
(14,114,'resume114.pdf'),
(15,115,'resume115.pdf');
select*from Resume
INSERT INTO Selection VALUES
(1,101,1,'Selected'),
(2,102,2,'Rejected'),
(3,103,3,'Selected'),
(4,104,4,'Rejected'),
(5,105,5,'Selected'),
(6,106,6,'Selected'),
(7,107,7,'Rejected'),
(8,108,8,'Selected'),
(9,109,9,'Selected'),
(10,110,10,'Selected'),
(11,111,11,'Rejected'),
(12,112,12,'Selected'),
(13,113,13,'Selected'),
(14,114,14,'Selected'),
(15,115,15,'Rejected');
select*from selection
-- 1. Find students from Computer Science department
SELECT s.student_name, s.cgpa
FROM Student s
JOIN Department d ON s.dept_id = d.dept_id
WHERE d.dept_name = 'Computer Science';

-- 2. Students with CGPA greater than 8
SELECT student_name, cgpa
FROM Student
WHERE cgpa > 8;

-- 3. Companies conducting placement drives
SELECT c.company_name, p.drive_date
FROM Company c
JOIN Placement_Drive p ON c.company_id = p.company_id;

-- 4. Students who applied for placement drives
SELECT s.student_name
FROM Student s
JOIN Application a ON s.student_id = a.student_id;

-- 5. Job roles offered by each company
SELECT c.company_name, j.role_name
FROM Company c
JOIN Job_Role j ON c.company_id = j.company_id;
 
-- 6. Students who completed training 
SELECT s.student_name, t.training_name
FROM Student s
JOIN Student_Training st ON s.student_id = st.student_id
JOIN Training t ON st.training_id = t.training_id
WHERE st.completion_status = 'Completed';

-- 7.Students who passed interview rounds
SELECT s.student_name, i.round_name
FROM Student s
JOIN Application a ON s.student_id = a.student_id
JOIN Interview i ON a.application_id = i.application_id
WHERE i.result = 'Pass';

-- 8.Students who received job offers
SELECT s.student_name, c.company_name, o.salary
FROM Offer o
JOIN Student s ON o.student_id = s.student_id
JOIN Company c ON o.company_id = c.company_id;

-- 9.Skills of students
SELECT s.student_name, sk.skill_name
FROM Student s
JOIN Student_Skill ss ON s.student_id = ss.student_id
JOIN Skill sk ON ss.skill_id = sk.skill_id;

-- 10.Students selected by companies
SELECT s.student_name, c.company_name
FROM Selection se
JOIN Student s ON se.student_id = s.student_id
JOIN Company c ON se.company_id = c.company_id
WHERE se.status = 'Selected';

-- 11. HR names with company names
SELECT h.hr_name, c.company_name
FROM HR h
JOIN Company c ON h.company_id = c.company_id;

-- 12.Students who applied for a specific company (example: TCS)
SELECT s.student_name
FROM Student s
JOIN Application a ON s.student_id = a.student_id
JOIN Placement_Drive p ON a.drive_id = p.drive_id
JOIN Company c ON p.company_id = c.company_id
WHERE c.company_name = 'TCS';

-- 13.Students with no arrears
SELECT student_name
FROM Student
WHERE arrears = 0;

-- 14.. Count students applied for each company
SELECT c.company_name, COUNT(a.application_id) AS total_students
FROM Company c
JOIN Placement_Drive p ON c.company_id = p.company_id
JOIN Application a ON p.drive_id = a.drive_id
GROUP BY c.company_name;
-- 15.Highest salary offered
SELECT MAX(salary) AS highest_salary
FROM Offer;
-- 16.Students who attended more than one training
SELECT student_id, COUNT(training_id) AS total_training
FROM Student_Training
GROUP BY student_id
HAVING COUNT(training_id) > 1;
-- 17.Companies in a specific city
SELECT company_name
FROM Company
WHERE location = 'Chennai';
-- 18.Number of students in each department
SELECT d.dept_name, COUNT(s.student_id) AS total_students
FROM Department d
LEFT JOIN Student s ON d.dept_id = s.dept_id
GROUP BY d.dept_name;
-- 19.Students who applied for more than one role
SELECT student_id, COUNT(role_id) AS total_roles
FROM Application
GROUP BY student_id
HAVING COUNT(role_id) > 1;
-- 20.Students who uploaded resumes
SELECT s.student_name, r.resume_link
FROM Student s
JOIN Resume r ON s.student_id = r.student_id;

-- 21.Total placement drives conducted by each company
SELECT c.company_name, COUNT(p.drive_id) AS total_drives
FROM Company c
LEFT JOIN Placement_Drive p ON c.company_id = p.company_id
GROUP BY c.company_name;
-- 22. Students with both Java and Python skills
SELECT s.student_name
FROM Student s
JOIN Student_Skill ss ON s.student_id = ss.student_id
JOIN Skill sk ON ss.skill_id = sk.skill_id
WHERE sk.skill_name IN ('Java','Python')
GROUP BY s.student_name
HAVING COUNT(DISTINCT sk.skill_name) = 2;
-- 23.Students who applied but did not attend interview
SELECT s.student_name
FROM Student s
JOIN Application a ON s.student_id = a.student_id
LEFT JOIN Interview i ON a.application_id = i.application_id
WHERE i.application_id IS NULL;
-- 24.Companies offering more than one job role
SELECT c.company_name
FROM Company c
JOIN Job_Role j ON c.company_id = j.company_id
GROUP BY c.company_name
HAVING COUNT(j.role_id) > 1;
-- 25.Students who received more than one offer
SELECT student_id, COUNT(offer_id) AS total_offers
FROM Offer
GROUP BY student_id
HAVING COUNT(offer_id) > 1;
-- 26.Average CGPA of students in each department
SELECT d.dept_name, AVG(s.cgpa) AS avg_cgpa
FROM Department d
JOIN Student s ON d.dept_id = s.dept_id
GROUP BY d.dept_name;
-- 27.Number of students who completed each training
SELECT t.training_name, COUNT(st.student_id) AS total_students
FROM Training t
JOIN Student_Training st ON t.training_id = st.training_id
WHERE st.completion_status = 'Completed'
GROUP BY t.training_name;
-- 28. Companies that have not conducted placement drives
SELECT c.company_name
FROM Company c
LEFT JOIN Placement_Drive p ON c.company_id = p.company_id
WHERE p.drive_id IS NULL;
-- 29.Students who applied but were not selected
SELECT s.student_name
FROM Student s
JOIN Selection se ON s.student_id = se.student_id
WHERE se.status != 'Selected';
-- 30.Second highest salary offered
SELECT MAX(salary) AS second_highest_salary
FROM Offer
WHERE salary < (SELECT MAX(salary) FROM Offer);