--1.Display all the employees Data
select * from Employee ;
--2.Display the employee First name, last name, Salary and Department number
select fname,lname,salary,dno 
from employee ;
--3.Display all the projects names, locations and the department which is responsible about it.
select pname,plocation,dnum 
from Project ;
--4.Display each employee full name and his annual commission in an ANNUAL COMM column (alias).
select fname + ' ' + lname  as full_name , salary * 0.1 + salary as Annual_commission 
from Employee ;
--5.Display the employees Id, name who earns more than 1000 LE monthly
select ssn,fname ,Salary
from employee 
where salary >1000 ;
--6.Display the employees Id, name who earns more than 10000 LE annually
select ssn,fname , salary*12 as annual_salary
from employee 
where salary *12>10000;
--7.Display the names and salaries of the female employees 
select fname,salary 
from employee 
where sex = 'F' ;
--8.Display each department id, name which managed by a manager with id equals 968574.
select dnum,dname
from Departments
where mgrssn=968574 ;
--9.Dispaly the ids, names and locations of  the pojects which controled with department 10.
select pname,pnumber,plocation 
from project 
where Dnum= 10 ;