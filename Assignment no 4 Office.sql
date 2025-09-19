use AdvancedAssignment

create table student ( studentid int, name varchar(max), surname varchar(max), birthdate date, gender varchar(max), class varchar(max), point int );

INSERT INTO Student (studentid, name, surname, birthdate, gender, class, point) VALUES
(1, 'Amit', 'Sharma', '2005-03-15', 'Male', '10A', 85),
(2, 'Priya', 'Verma', '2004-07-21', 'Female', '12B', 92),
(3, 'Rahul', 'Mehta', '2005-01-09', 'Male', '10A', 76),
(4, 'Sneha', 'Patel', '2003-11-30', 'Female', '12C', 88),
(5, 'Karan', 'Singh', '2004-04-25', 'Male', '11B', 81),
(6, 'Neha', 'Rao', '2005-08-14', 'Female', '10B', 95),
(7, 'Vikas', 'Yadav', '2003-12-19', 'Male', '12A', 67),
(8, 'Anjali', 'Kapoor', '2004-02-27', 'Female', '11C', 90),
(9, 'Rohit', 'Nair', '2005-05-03', 'Male', '10C', 78),
(10, 'Pooja', 'Joshi', '2004-09-11', 'Female', '11A', 84);

INSERT INTO Student (studentid, name, surname, birthdate, gender, class, point) VALUES
(11, 'Ritika', 'Gupta', '2005-06-10', 'Female', '10Math', 88),
(12, 'Nisha', 'Shah', '2005-12-05', 'Female', '10Math', 91);

--Example 1:  List all the records in the student chart
select * from student

--Example 2: List the name surname and class of the student in the student table
select name,surname,class from student

--Example 3: List the gender Female (F) records in the student table
select * from student where gender='female'

--Example 4 : List the names of each class in the way of being seen once in the student table
select distinct (class) from student

--Example 5: List the students with Female gender and the class 10Math in the student table

SELECT * FROM Student WHERE gender = 'Female'  AND class = '10math';

--Example 6: List the names, surnames and classes of the students in the class 10Math or 10Sci in the student table

select name,surname ,class from student where class='10math'

--Example 7: List the students name surname and school number in the student table

SELECT studentid AS school_number, name, surname FROM Student;

--Example 8: List the students name and surname by combining them as name surname in the student table

select CONCAT(name,' ', surname) as Fullname from student

--Example 9: List the students with the names starting with “A” letter in the student table

select * from student where name like 'A%';

--Example 10: List the book names and pages count with number of pages between 50 and 200 in the book table

SELECT book_name, pages_count FROM Book
WHERE pages_count BETWEEN 50 AND 200;


--Example 11: List the students with names Emma Sophia and Robert in the student table

SELECT * FROM Student WHERE name IN ('Emma', 'Sophia', 'Robert');

--Example 12: List the students with names starting with A D and K in the student table

select * from student where name like 'A%' or name like'D%' or name like'k%';

---Example 13: List the names surnames classes and genders of males in 9Math or females in 9His in the student table
select name,surname, class ,gender from student where gender='male' and class='10math'

--Example 14: List the males whose classes are 10Math or 10Bio
SELECT * FROM Student WHERE gender = 'Male'  AND class IN ('10Math', '10Bio');

--Example 15: List the students with birth year 1989 in the student table
select * from student where year(birthdate) = '1989';

