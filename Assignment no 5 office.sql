create database Gujaratuniversity

use Assignment

create table collage_table (Collage_id int primary key, collage_Name varchar(max), collage_Area varchar(max));

select * from collage_table
select * from Department_table

create table Department_table ( Dept_id int primary key, Dept_name varchar(max), Dept_facility varchar(max));

create table Proffesor_table  (professor_table int primary key , Professor_Name varchar(max), Professor_subject varchar(max));

select * from Proffesor_table

create table student_table ( student_id int primary key , student_name varchar(max), student_stream varchar(max));

select * from student_table

--3. Apply foreign key on Department key from College_table    also

ALTER TABLE department_table
ADD CONSTRAINT fk_department
FOREIGN KEY (Dept_ID) REFERENCES Collage_table(collage_ID);

--4. Apply foreign Key on Student_Table from Professor_Table  
ALTER TABLE Proffesor_table
ADD CONSTRAINT fk_student_department
FOREIGN KEY (Professor_Id)
REFERENCES student_table(student_ID)
ON DELETE CASCADE
ON UPDATE CASCADE;


select * from Proffesor_table
---5. Insert atleast 10 Records in each table

select * from collage_table
INSERT INTO collage_table (Collage_id, collage_Name, collage_Area) VALUES
(101, 'National Institute of Science', 'Delhi'),
(102, 'Modern Engineering College', 'Mumbai'),
(103, 'Sunrise Arts & Commerce', 'Pune'),
(104, 'Green Valley Medical College', 'Bangalore'),
(105, 'Silver Oak Polytechnic', 'Ahmedabad'),
(106, 'Riverdale Management Institute', 'Kolkata'),
(107, 'Horizon Law College', 'Chennai'),
(108, 'Bright Future Pharmacy College', 'Hyderabad'),
(109, 'Global IT & Research Institute', 'Jaipur'),
(110, 'Royal Institute of Design', 'Lucknow');

INSERT INTO Department_table (Dept_ID, Dept_Name, Dept_facility) VALUES
(101, 'Computer Science', 'Programming Labs'),
(102, 'Mechanical Engg.', 'CAD/CAM Workshop'),
(103, 'Civil Engg.', 'Structural Lab'),
(104, 'Electrical Engg.', 'Power Systems Lab'),
(105, 'Electronics', 'Robotics & IoT Lab'),
(106, 'Management Studies', 'Seminar Hall & Case Study Lab'),
(107, 'Medical Science', 'Anatomy & Physiology Lab'),
(108, 'Law', 'Moot Court & Legal Aid Center'),
(109, 'Pharmacy', 'Pharmacology Lab'),
(110, 'Fine Arts', 'Design Studio & Art Gallery');

INSERT INTO Proffesor_table (Professor_ID, Professor_Name, Professor_Subject) VALUES
(201, 'Dr. Anil Sharma', 'Computer Science'),
(202, 'Prof. Meera Iyer', 'Mechanical Engg.'),
(203, 'Dr. Rajesh Patel', 'Civil Engg.'),
(204, 'Prof. Kavita Menon', 'Electrical Engg.'),
(205, 'Dr. Sunil Nair', 'Electronics'),
(206, 'Prof. Neha Choudhary', 'Management Studies'),
(207, 'Dr. Arvind Rao', 'Medical Science'),
(208, 'Prof. Sneha Kapoor', 'Law'),
(209, 'Dr. Manoj Verma', 'Pharmacy'),
(210, 'Prof. Ritu Joshi', 'Fine Arts');

select * from Proffesor_table

INSERT INTO Student_table (Student_ID, Student_Name, Student_Stream) VALUES
(201, 'Aarav Mehta', 'Computer Science'),
(202, 'Priya Sharma', 'Mechanical Engg.'),
(203, 'Rohan Verma', 'Civil Engg.'),
(204, 'Sneha Iyer', 'Electrical Engg.'),
(205, 'Kunal Patel', 'Electronics'),
(206, 'Neha Kapoor', 'Management Studies'),
(207, 'Arjun Nair', 'Medical Science'),
(208, 'Simran Choudhary', 'Law'),
(209, 'Manish Gupta', 'Pharmacy'),
(210, 'Riya Joshi', 'Fine Arts');

select * from student_table
--Task 2:- 1.1.	Give the information of College_ID and College_name from College_Table

select collage_id, collage_name from collage_table

--2.	Show  Top 5 rows from Student table.
SELECT TOP 5 * FROM student_table

---3.	What is the name of  professor  whose ID  is 205
SELECT * FROM Proffesor_table WHERE Professor_id=205;

--4.	Convert the name of the Professor into Upper case 

SELECT UPPER(Professor_name)  from  Proffesor_table 

--5.	Show me the names of those students whose name is start with a
SELECT * FROM student_table WHERE student_name LIKE 'A%';

--6.Give the name of those colleges whose end with a
SELECT * FROM collage_table WHERE collage_Name like '%c'

--7 Add one Salary Column in Professor_Table

ALTER TABLE Proffesor_table
ADD salary INT;

--8.Add one Contact Column in Student_table
ALTER TABLE Student_table
ADD Contact int;

update Proffesor_table 
SET Salary = CASE  Professor_id
WHEN 201 THEN 1000
WHEN 202 THEN 2000
WHEN 203 THEN 3000
WHEN 204 THEN 4000
WHEN 205 THEN 5000
WHEN 206 THEN 6000
WHEN 207 THEN 7000
WHEN 208THEN 8000
WHEN 209 THEN 9000
WHEN 210 THEN 9500
END
WHERE Professor_id IN (201,202,203,204,205,206,207,208,209,210);


select * from student_table
--9.	Find the total Salary of Professor 

SELECT SUM(Salary) as 'Total salary' from Proffesor_table

--10.	Change datatype of any one column of any one Table

ALTER TABLE Proffesor_table
ALTER COLUMN SALARY VARCHAR(MAX);


ALTER TABLE proffesor_table
ALTER COLUMN Salary INT;


--Task 3:---1.Show first 5 records from Students table and Professor table Combine

SELECT TOP 5 * FROM student_table
INNER JOIN Proffesor_table
ON student_table.student_id=Proffesor_table.Professor_id

--2.Apply Inner join on all 4 tables together

SELECT c.Collage_id,c.collage_Name,d.Dept_ID, d.Dept_Name,p.Professor_ID,p.Professor_Name,p.Professor_Subject,s.Student_ID,s.Student_Name,
    s.Student_Stream
FROM collage_table c
INNER JOIN Department_table d
    ON c.Collage_id = d.Dept_id
FULL OUTER JOIN Proffesor_table p  
FULL OUTER JOIN Student_table s
    ON c.Collage_id = s.student_id;

	insert into collage_table values (111,null,'gujarat'),(116,'Hardik',null);

INSERT INTO Department_table (Dept_id, Dept_Name, Dept_facility)
VALUES (111, NULL,'Basic Science Lab'),   -- Dept_Name NULL
       (116, 'Biology', NULL);

  select * from collage_table
  select * from Department_table

  --3.	Show Some null values from Department table and Professor table.
  select * from collage_table where collage_name is null OR collage_Area IS NULL;

SELECT * FROM collage_table WHERE collage_Area IS NULL;  --

--4.Create a View from College Table  and give those records whose college name starts with G
CREATE VIEW College_C_View AS
SELECT *
FROM collage_table
WHERE collage_Name LIKE 'g%';

select * from college_c_view

--5.Create Stored Procedure  of Professor table whatever customer ID will be 
CREATE PROCEDURE GetProfessorByID  @ProfessorID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM Proffesor_table
    WHERE Professor_id = @ProfessorID;
END;

EXEC GetProfessorByID @ProfessorID = 201;
---6.Rename the College_Table to College_Tables_Data .

EXEC sp_rename 'Collage_Table', 'College_Tables';

SELECT * FROM college_tables


select * from Proffesor_table