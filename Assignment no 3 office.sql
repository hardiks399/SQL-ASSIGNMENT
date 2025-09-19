Create database Assignment

use Assignment
create table EmployeeDetails (Empid int, FullName varchar(max), Managerid int , DateofJoining date , City varchar(max))

select * from EmployeeDetails

insert into EmployeeDetails values ( 121,'John Snow', 321,'01-31-2019','Toronto')
insert into EmployeeDetails values ( 321,'Walter White', 986,'01-30-2020','Califonia')
insert into EmployeeDetails values(421,'kuldeep Rana',876,'11-27-2021','New Delhi')

create table Employeesalary (Empid int, Project varchar(max), salary int, variable int)

select * from Employeesalary

insert into Employeesalary values (121,'P1',8000,500),
(321,'P2',10000,1000),(421,'P1',12000,0)

---Q1)SQL Query to fetch records that are present in one table but not in another table.

SELECT A.* FROM EmployeeDetails A
LEFT JOIN Employeesalary B ON A.Empid = B.Empid
WHERE B.Empid IS NULL;

--Q2)SQL query to fetch all the employees who are not working on any project.

SELECT E.* FROM Employeesalary E
LEFT JOIN EmployeeDetails EP ON E.Empid = EP.Empid
WHERE E.project IS NULL;

---Q3)SQL query to fetch all the Employees from EmployeeDetails who joined in the Year 2020.

SELECT * FROM EmployeeDetails
WHERE YEAR(DateofJoining) = 2020;

--Q4)Fetch all employees from EmployeeDetails who have a salary record in EmployeeSalary

SELECT E.* FROM EmployeeDetails E
INNER JOIN EmployeeSalary S ON E.Empid = S.Empid;

--Q5)Write an SQL query to fetch a project-wise count of employees.

SELECT project, COUNT(empid) AS employee_count
FROM Employeesalary
GROUP BY project;

---Q6)Fetch employee names and salaries even if the salary value is not present for the employee.
SELECT E.FullName, S.salary FROM EmployeeDetails E
LEFT JOIN EmployeeSalary S ON E.Empid = S.Empid

---Q7)Write an SQL query to fetch all the Employees who are also managers.
SELECT DISTINCT M.* FROM EmployeeDetails E
INNER JOIN EmployeeDetails M ON E.Managerid = M.Empid;

select * from Employeesalary
select * from EmployeeDetails

--Q8)Write an SQL query to fetch duplicate records from EmployeeDetails.

SELECT  Empid,FullName, Managerid,  COUNT(*) AS DuplicateCount FROM   EmployeeDetails
GROUP BY  FullName, Managerid, Empid
HAVING   COUNT(*) > 1;
	---Q9)Write an SQL query to fetch only odd rows from the table./// Dout how to find 

SELECT * FROM (SELECT *, ROW_NUMBER() OVER (ORDER BY empid) AS row_num   FROM EmployeeDetails) AS temp
WHERE MOD(row_num, 2) = 1;

--Q10)Write a query to find the 3rd highest salary from a table without top or limit keyword.

SELECT DISTINCT salary
FROM Employeesalary e1
WHERE 2 = (
    SELECT COUNT(DISTINCT salary)
    FROM Employeesalary e2
    WHERE e2.salary > e1.salary);

----Assignment Nos-2
--Ques.1. Write an SQL query to fetch the EmpId and FullName of all the employees working under the Manager with id – ‘986’.

select Empid,FullName from EmployeeDetails where Managerid=986

---Ques.2. Write an SQL query to fetch the different projects available from the EmployeeSalary table.

select distinct Project from Employeesalary

--Ques.3. Write an SQL query to fetch the count of employees working in project ‘P1’.

select * from Employeesalary where Project='p1'

--Ques.4. Write an SQL query to find the maximum, minimum, and average salary of the employees.

select MIN(salary) 'Minimum salary', MAX(salary) 'Maximum salary', AVG(salary) 'Average Salary' from Employeesalary

--Ques.5. Write an SQL query to find the employee id whose salary lies in the range of 9000 and 15000.

select * from Employeesalary where salary between 9000 and 15000

---Ques.6. Write an SQL query to fetch those employees who live in Toronto and work under the manager with ManagerId – 321.// dout not fetching record please check

select * from EmployeeDetails where City='Toronto' and Managerid=321;

--Ques.7. Write an SQL query to fetch all the employees who either live in California or work under a manager with ManagerId – 321.

select * from EmployeeDetails where city='Califonia' or Managerid=321

---Ques.8. Write an SQL query to fetch all those employees who work on Projects other than P1.
SELECT *
FROM Employeesalary
WHERE project <> 'P1';

---Ques.9. Write an SQL query to display the total salary of each employee adding the Salary with Variable value.

SELECT empid,salary,
       variable,
       (salary + variable) AS total_salary
FROM Employeesalary;

---Ques.10. Write an SQL query to fetch the employees whose name begins with any two characters, followed by a text “hn” and ends with any sequence of characters.

SELECT *
FROM EmployeeDetails
WHERE FullName LIKE '__hn%';
----ASSINGMENT nos - 3
---Ques.1 Write an SQL query to fetch all the EmpIds which are present in either of the tables – ‘EmployeeDetails’ and ‘EmployeeSalary’.
SELECT EmpId FROM EmployeeDetails
UNION
SELECT EmpId FROM EmployeeSalary;

---Ques.2 Write an SQL query to fetch common records between two tables.
SELECT *
FROM EmployeeDetails ED
INNER JOIN EmployeeSalary ES
ON ED.EmpId = ES.EmpId;

----Ques.3. Write an SQL query to fetch records that are present in one table but not in another table.
SELECT *
FROM EmployeeDetails ED
LEFT JOIN EmployeeSalary ES ON ED.EmpId = ES.EmpId
WHERE ES.EmpId IS NULL;

----Ques.4. Write an SQL query to fetch the EmpIds that are present in both the tables –  ‘EmployeeDetails’ and ‘EmployeeSalary.
SELECT DISTINCT ed.EmpId
FROM EmployeeDetails ed
INNER JOIN EmployeeSalary es
ON ed.EmpId = es.EmpId;

---Ques.5. Write an SQL query to fetch the EmpIds that are present in EmployeeDetails but not in EmployeeSalary.
SELECT e.EmpId
FROM EmployeeDetails e
LEFT JOIN EmployeeSalary s
    ON e.EmpId = s.EmpId
WHERE s.EmpId IS NULL;

--Ques.6. Write an SQL query to fetch the employee’s full names and replace the space
SELECT REPLACE(FullName, ' ', '') AS FullName_NoSpaces
FROM EmployeeDetails;

---Ques.7. Write an SQL query to fetch the position of a given character(s) in a field.
SELECT CHARINDEX('a', FullName) AS Position
FROM EmployeeDetails;

---Ques.8. Write an SQL query to display both the EmpId and ManagerId together.
SELECT CONCAT(EmpId, '-', ManagerId) AS Emp_Manager
FROM EmployeeDetails;

----Ques.9. Write a query to fetch only the first name(string before space) from the FullName column of the EmployeeDetails table.
SELECT SUBSTRING(FullName, 1, CHARINDEX(' ', FullName) - 1) AS FirstName
FROM EmployeeDetails;

---Ques.10. Write an SQL query to uppercase the name of the employee and lowercase the city values.

SELECT UPPER(FullName) AS EmployeeName_Upper,
    LOWER(City) AS City_Lower
FROM EmployeeDetails;

-------ASSINGMENT nos - 4
--Ques.1. Write an SQL query to find the count of the total occurrences of a particular character – ‘n’ in the FullName field.// DOUT
SELECT FullName,
    LENGTH(FullName) - LENGTH(REPLACE(FullName,'n','')) AS n_count
FROM EmployeeDetails;
---Ques.2. Write an UPDATE EmployeeDetails 
UPDATE EmployeeDetails
SET FullName = TRIM(FullName);

--Ques.3. Fetch all the employees who are not working on any project.
SELECT * FROM EmployeeDetails
WHERE EmpId NOT IN (
    SELECT EmpId FROM Employeesalary);

	---Ques.4. Write an SQL query to fetch employee names having a salary greater than or equal to 5000 and less than or equal to 10000.
	select Ed.empid,ed.fullName, ed.city, es.salary from EmployeeDetails ed
	on employeesalary inner join ed.empid=es.empid

SELECT e.FullName, s.Salary
FROM EmployeeDetails e
INNER JOIN EmployeeSalary s ON e.EmpId = s.EmpId
WHERE s.Salary BETWEEN 5000 AND 10000;
--Ques.5. Write an SQL query to find the current date-time.

SELECT GETDATE();

---Ques.6. Write an SQL query to fetch all the Employee details from the EmployeeDetails table who joined in the Year 2020.
SELECT *FROM EmployeeDetails
WHERE YEAR(DateofJoining) = 2020;

--Ques.7. Write an SQL query to fetch all employee records from the EmployeeDetails table who have a salary record in the EmployeeSalary table.
select ed.empid, ed.fullName , ed.city, es.salary from EmployeeDetails ed
inner join Employeesalary es on es.Empid=ed.Empid

---Ques.8. Write an SQL query to fetch the project-wise count of employees sorted by project’s count in descending order.
select count(project) as 'numberofproject', Project  from Employeesalary
group by project
order by numberofproject desc

--Ques.9. Write a query to fetch employee names and salary records. Display the employee details even if the salary record is not present for the employee.
SELECT ed.FullName, es.Salary
FROM EmployeeDetails ed
LEFT JOIN EmployeeSalary es ON ed.EmpId = es.EmpId;

----Ques.10. Write an SQL query to join 3 tables.
SELECT ed.EmpId,ed.EmployeeName,d.DeptName,es.Salary FROM EmployeeDetails ed
JOIN Department d ON ed.DeptId = d.DeptId
JOIN EmployeeSalary es ON ed.EmpId = es.EmpId



select * from EmployeeDetails
select * from Employeesalary
