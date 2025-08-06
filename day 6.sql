create database Lap6 
create table Department 
(deptno int ,deptname varchar(50) ,location varchar(50) , constraint d_pk primary key (deptno))
create table Employee 
(empno int ,fname varchar(40) not null ,lname varchar(40) not null ,deptno int , salary int ,
constraint e_pk primary key (empno),constraint e_fk foreign key (deptno) 
references Department(deptno),constraint e_un unique (salary) )
create table project 
(projectno int , pname varchar(50) not null , budget int ,constraint P_pk primary key (projectno))
alter table works_on 
add constraint w_fk foreign key (projectno) 
references project (projectno),constraint _fk foreign key (empno)
references employee (empno)
alter table company.project 
add  empno int 
alter table company.project 
add constraint   p_fk foreign key (empno) 
references human_resource.employee(empno)
--insert data into tables 
insert into Department  
values (3,'Marketing','KW')
insert into employee 
values
(10102,'Ann','Jones',3,3000) 

insert into project 
values (1,'Apollo',120000),
(2,'Gemeni',9500),
(3,'Mercury',185600)
--Rules 
create Rule location 
as @location in ('NY','DS','KW')
sp_bindrule 'location','Department.location'
create rule salary_rule 
as @salalry < 6000 
sp_bindrule 'salary_rule','employee.salary'
--1-Add new employee with EmpNo =11111 In the works_on table [what will happen]
insert into works_On (empno)
values(11111)
--Modify the employee number 10102 in the employee table to 22222. [what will happen]
update Employee
set empno =22222   
where empno =10102 
--Delete the employee with id 10102
DELETE FROM Employee
WHERE empno = 10102
--Change the employee number 10102  to 11111  in the works on table 
update works_On 
set empno=11111 
where empno =10102 
--table Modification 
alter table employee 
add  telephon_Number int 
alter table employee 
drop column telephon_Number
-- 2.Create the following schema and transfer the following tables to it 
create schema company
alter schema company
transfer dbo.department 
alter schema company 
transfer dbo.project 
create schema Human_Resource  
alter schema human_resource 
transfer dbo.employee
--3.Write query to display the constraints for the Employee table.
SELECT 
    t.name AS TableName,
    c.name AS ConstraintName,
    c.type_desc AS ConstraintType
FROM 
    sys.tables t
JOIN 
    sys.objects c ON t.object_id = c.parent_object_id
WHERE 
    t.name = 'Employee';
--4.Create Synonym for table Employee as Emp and then run the following queries and describe the results
create synonym emp
for human_resource.employee
Select * from employee
Select * from [Human_Resource].Employee
Select * from Emp
Select * from Human_Resource.emp
--5.Increase the budget of the project where the manager number is  by 10%.
update p
set budget=budget * 1.1 
from company.project p join works_on w on p.empno = w.empno 
where w.empno = 10102 and w.job = 'manager'


--6.Change the name of the department for which the employee named James works.The new department name is Sales.
update d
set d.deptname = 'sales' 
from company.Department d join human_resource.Employee e 
on e.deptno =d.deptno 
where e.fname = 'James'
--7.Change the enter date for the projects for those employees who work in project p1 and belong to department ‘Sales’. The new date is 12.12.2007.
update w
set w.enter_date ='12.12.2007'
from works_On w join Human_Resource.Employee e 
on w.empno=e.empno join company.Department d on e.deptno=d.deptno
where w.projectno = 1 and d.deptname = 'sales'
--8.Delete the information in the works_on table for all employees who work for the department located in KW.
delete w 
from works_On w
join human_resource.employee e on w.empno=e.empno 
join company.Department d on e.deptno=d.deptno 
where d.location = 'KW'
