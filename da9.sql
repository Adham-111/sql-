--1.Create a stored procedure without parameters to show the number of students per department name.[use ITI DB] 
create procedure number_students as
begin
select  d.dept_name, count(s.st_id) as number_students
from student s join department d 
on s.dept_id=d.dept_id 
group by d.dept_name 
end  
exec number_students
go
--2.Create a stored procedure that will check for the # of employees in the project p1 if they are more than 3
--print message to the user “'The number of employees in the project p1 is 3 or more'” 
--if they are less display a message to the user “'The following employees work for the project p1'”
--in addition to the first name and last name of each one. [Company DB] 
create procedure check1 
as 
begin 
declare @n1 int 
set @n1 = (select count(ssn) 
from Employee e join Works_for w 
on e.SSN=w.ESSn join Project p 
on w.Pno=p.Pnumber 
where Pname = 'p1') ;
if @n1 > 3 
select 'The number of employees in the project p1 is 3 or more' as message1
else 
select fname ,lname,'The following employees work for the project p1' 
from Employee e join Works_for w 
on e.SSN=w.ESSn join Project p 
on w.Pno=p.Pnumber 
where Pname = 'p1'
end
--test_procedure 
exec check1

--3.Create a stored procedure that will be used in case there is an old employee has left
--the project and a new one become instead of him. The procedure should take 3 parameters
--(old Emp. number, new Emp. number and the project number) and it will be used to update
--works_on table. [Company DB]
alter procedure p3 (@oldemp_number int,@newEmp_number int ,@pnumber int) 
as 
begin 
 if not exists(select * from Employee where ssn = @newEmp_number)
select 'employee not found' 
else if exists (select * from Works_for where essn = @newEmp_number )
select 'employee is already exist'
else if exists ( select * from  Works_for where ESSn=@oldemp_number and Pno=@pnumber)
begin
update Works_for 
set ESSn=@newEmp_number 
where essn =@oldemp_number and Pno=@pnumber 
select 'update successfuly'
end 
else 
select 'invalid input data' as message_1
end
--test procedure 
exec p3 112233,102672,100 --update successfuly
select * from Works_for
select * from Employee

--4.
alter table project --add budget coulmn 
add budjet int 
create table Audit_table 
(projectNo int ,UserName varchar(50),ModifiedDate date , budget_old int,budget_new int )
create trigger t1 on project 
after update as
begin 
if update(budjet)
insert into Audit_table 
select i.Pnumber,SUSER_NAME(),GETDATE(),d.budjet,i.budjet 
from inserted i ,deleted d
end
--5.Create a trigger to prevent anyone from inserting a new record in the Department table [ITI DB]
create trigger t2 on department 
instead of insert as 
begin 
select 'you are not allowed to insert' as message1
end 
--test 
insert into Department
values(20,'Hr','marketing','cairo',12121,'2012-12-12')


--6.Create a trigger that prevents the insertion Process for Employee table in March [Company DB].
create trigger tr4 on Employee 
instead of insert as 
begin
if month(getdate()) = 3 
select 'you are not allowed to insert' as message2
end 
 --7.Create a trigger on student table after insert to add Row in Student Audit table 
 --(Server User Name , Date, Note) where note will be “[username] Insert New Row with 
 --Key=[Key Value] in table [table name]”
 create table student_Audit 
 (server_userName varchar(50),date_ date ,note varchar(200))
 create trigger t5 on student 
 after insert as 
 begin  
 insert into  student_Audit 
 select SUSER_NAME(),GETDATE(),CONCAT(SUSER_NAME(), 'Insert New Row with Key=',cast(i.st_id as varchar),'on student table' )
 from inserted i 
 end
--test 
insert into student (st_id,St_Fname)
values (123,'ahmed')
--8.Create a trigger on student table instead of delete to add Row in Student Audit 
--table (Server User Name, Date, Note) where note will be“ try to delete Row with Key=[Key Value]”
create trigger instead_delete on student
instead of delete as 
begin 
insert into student_Audit 
select SUSER_NAME(),GETDATE(),concat('try to delete Row with Key= ',cast(d.st_id as varchar))
from deleted d 
end
--test 
delete from student 
where st_id = 2







