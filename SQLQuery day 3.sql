select * from Departments
--1.Display the Department id, name and id and the name of its manager.
select dnum,mgrssn ,fname as manager_name
from Departments,Employee
where SSN = MGRSSN
--2.Display the name of the departments and the name of the projects under its control.
select dname,pname 
from departments d ,Project p
where d.Dnum= p.Dnum
--3.Display the full data about all the dependence associated with the name of the employee they depend on him/her
select e.fname as employee_name , de.ESSN , de.Dependent_name,de.Sex,de.Bdate 
from Employee e ,Dependent de 
where e.SSN=de.ESSN 
--4.Display the Id, name and location of the projects in Cairo or Alex city.
select pnumber,pname,plocation 
from Project
where City in ('Cairo','Alex')
--5.Display the Projects full data of the projects with a name starts with "a" letter
select * from project 
where Pname like 'a%'
--6.display all the employees in department 30 whose salary from 1000 to 2000 LE monthly
select fname,dno , Salary
from Employee 
where Dno = 30 and Salary between 1000 and 2000
--7.Retrieve the names of all employees in department 10 who works more than or equal10 hours per week on "AL Rabwah" project.
select e.fname ,e.dno , p.pname , w.Hours
from employee e , Works_for w , Project p
where e.SSN=w.ESSn and p.Pnumber=w.Pno
and dno = 10 and Pname = 'AL Rabwah'
--8.Find the names of the employees who directly supervised with Kamel Mohamed
select e.fname as employee_first, e.Lname as employee_last, s.fname as super_visor_f,s.Lname as super_visor_l
from 
Employee e join employee s  
on s.SSN = e.Superssn 
where s.Fname = 'Kamel'and s.Lname = 'Mohamed'
--9.Retrieve the names of all employees and the names of the projects they are working on, sorted by the project name
select e.fname,e.lname,p.pname 
from Employee e ,project p ,Works_for w
where e.SSN = w.ESSn and p.Pnumber=w.Pno 
order by pname 
--10.For each project located in Cairo City ,find the project number,the controlling department name ,the department manager last name ,address and birthdate.
select pnumber,dname,lname as manger_lastname,address,Bdate 
from Project p  join Departments d 
 on d.Dnum = p.Dnum 
 join Employee e 
 on e.SSN = d.MGRSSN 
 where City = 'cairo'
 --11.Display All Data of the managers
 select * from 
 Employee e join Departments d 
 on e.SSN = d.MGRSSN
 --12.Display All Employees data and the data of their dependents even if they have no dependents
 select * from employee e
 left join Dependent d
 on e.SSN=d.ESSN