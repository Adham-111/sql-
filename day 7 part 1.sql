--1.Create a view that displays student full name, course name if the student has a grade more than 50. 
create view v1 as 
select CONCAT(s.st_fname,' ' ,s.st_lname) as full_name ,crs_name 
from Student s join Stud_Course st on
s.St_Id=st.St_Id join Course cr on cr.Crs_Id=st.Crs_Id 
where grade > 50
--2.Create an Encrypted view that displays manager names and the topics they teach. 
create view v2 as 
select i.Ins_Name , t.Top_Name 
from Department d join Instructor I 
on d.Dept_Manager=i.Dept_Id join Ins_Course ic 
on i.Ins_Id=ic.Ins_Id join Course co 
on co.Crs_Id=ic.Crs_Id join Topic t 
on t.Top_Id = co.Top_Id 
--3.Create a view that will display Instructor Name, Department Name for the ‘SD’ or ‘Java’ Department 
create view v3 as
select i.Ins_Name , d.Dept_Name 
from Instructor i join Department d 
on i.Dept_Id= d.Dept_Id 
where d.Dept_Desc in ('java','sd') 
--Create a view “V1” that displays student data for student who lives in Alex or Cairo. Note: Prevent the users to run the following query 
create view v11 as 
select * from Student 
where St_Address in ('alex','cairo') with check option 
--Update V11 set st_address='tanta'
--Where st_address='alex' can't update 
--4.Create a view that will display the project name and the number of employees work on it. “Use Company DB”
create view p_name_AND_n_emp As
select p.pname , count (w.essn) as numbers_employees 
from Project p join Works_for w on 
p.Pnumber=w.Pno join Employee e
on e.SSN=w.ESSn
group by p.pname
--5.Create index on column (Hiredate) that allow u to cluster the data in table Department. What will happen?
create index Index_1 
on department (manager_hiredate)
--6.Create index that allow u to enter unique ages in student table. What will happen?
create unique index st_index 
on student (st_Age)  
--can't because coulmn have a duplicates value 
