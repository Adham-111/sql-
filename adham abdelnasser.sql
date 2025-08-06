--13.Insert your personal data to the employee table as a new employee in department number 30, SSN = 102672, Superssn = 112233, salary=3000.
insert into Employee (dno,ssn,superssn,salary)
values(30,102672,102672,3000)
--14.Insert another employee with personal data your friend as new employee in department number 30, SSN = 102660, but don’t enter any value for salary or supervisor number to him.
insert into Employee (Dno,ssn)
values (30,102660)
--15.Upgrade your salary by 20 % of its last value.
update employee 
set Salary = Salary*1.2
--1 in lap 4 
select dependent_name , d.sex  , fname as employee_name
from dependent d join  Employee e
on e.SSN = d.ESSN
where d.Sex = 'F' and e.Sex = 'F'
union 
select dependent_name ,d.sex ,fname as employee_name 
from dependent d join  Employee e
on e.SSN = d.ESSN
where d.Sex = 'M' and e.Sex = 'M'
--2.For each project, list the project name and the total hours per week (for all employees) spent on that project.
select pname , sum(hours) as total_hours 
from project p join Works_for w on 
p.Pnumber=w.Pno 
group by Pname
--3.Display the data of the department which has the smallest employee ID over all employees' ID.
select * from Departments d
join Employee e on e.Dno=d.Dnum 
where SSN = (select min(ssn) from Employee) 
--4.For each department, retrieve the department name and the maximum, minimum and average salary of its employees.
select d.Dname , max(e.salary) as maximum_salary ,min(e.salary) as minimum_salry , AVG(e.salary) as average_salary 
from Departments d join  Employee e on 
e.Dno=d.Dnum 
group by d.Dname 
--5.List the full name of all managers who have no dependents
select fname + ' ' + lname as full_name 
from Employee e join Departments d
on e.SSN = d.MGRSSN 
where e.SSN not in (select SSN from 
employee e join dependent d on e.SSN = d.ESSN)
--6.For each department-- if its average salary is less than the average salary of all employees-- display its number, name and number of its employees
select d.Dname ,d.Dnum ,count(e.ssn) as employees_Num
from departments d join employee e 
on e.Dno=d.Dnum
group by Dname ,d.Dnum
having AVG(e.Salary )<(select avg(salary) from employee)
--7.Retrieve a list of employee’s names and the projects names they are working on ordered by department number and within each department, ordered alphabetically 
select e.fname , e.Lname, p.Pname 
from  Employee e join Works_for w  
on e.SSN = w.ESSn join Project p
on w.Pno=p.Pnumber  
order by e.Dno,e.Lname,e.fname
-- 8.Try to get the max 2 salaries using sub query
select salary 
from Employee 
where Salary  =(select top 1 salary from Employee 
order by Salary desc)
--9.Get the full name of employees that is similar to any dependent name
select e.fname, e.lname 
from Employee e join Dependent d on 
e.fname like ('%') + d.Dependent_name + ('%') or 
e.Lname like ('%') + d.Dependent_name + ('%') or 
d.Dependent_name like ('%') + e.Fname + ('%') or 
d.Dependent_name like ('%') + e.Lname + ('%')
--10.Display the employee number and name if at least one of them have dependents (use exists keyword) self-study.
select e.ssn,e.fname,e.lname  
from Employee e
where exists (select 1 from Dependent d
where d.ESSN =e.SSN)
--11.In the department table insert new department called "DEPT IT”, with id , employee with SSN = 112233 as a manager for this department. The start date for this manager is '1-11-2006'
insert into Departments 
values ('DEPT IT',100,112233,'1-11-2006')
--12 a  
update Departments 
set MGRSSN = 968574 
where  Dnum = 100
--b 
update Departments
set MGRSSN = 102672
where Dnum = 20
--c 
update employee  
set Superssn =102672,Dno = 20 
where SSN = 102660  

--14.Try to update all salaries of employees who work in Project ‘Al Rabwah’ by 30%
update Employee 
set Salary = salary*1.3
where SSN in (select SSN 
from Employee e , project P , Works_for w 
where e.SSN=W.ESSn AND P.Pnumber=W.Pno and 
pname = 'Al Rabwah')