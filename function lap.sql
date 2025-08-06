--1.Create a scalar function that takes date and returns Month name of that date.
create function month_name (@d date)
returns varchar(20) 
as 
begin  
declare @month_name varchar(20)
set @month_name = FORMAT(@d, 'MMMM') 
return @month_name
end 
--test function
select dbo.month_name('10-11-2012') as month_name--october



--2.Create a multi-statements table-valued function that takes 2 integers and returns the Even values between them.
alter function get_even_number_betweem (@num1 int ,@num2 int )
returns @te table ( even_number int ) 
as 
begin 
	declare @test int
	if @num1>@num2 -- first condition 
	begin  
		set @test=@num2
		while @test <@num1
		begin 
			if @test%2=0 
			begin 
				insert into @te 
				values(@test)
			end 
	set @test =@test+1
		end
	return 
	end
	set @test=@num1   
	while  @test <@num2 
	begin 
		if @test%2 = 0 
		begin 
		insert into @te
		values (@test)
		end
	set @test=@test+1
	end
 return ;
end
--test_function 
select * from dbo.get_even_number_betweem(2,10)--2,4,6,8



--3.Create inline function that takes Student No and returns Department Name with Student full name.
create function dept_student_fullname (@no int )
returns table as 
return ( select d.dept_name ,concat(s.st_fname,' ',s.st_lname)  as full_name 
from department d join student s on 
d.dept_id =s.dept_id 
where st_id = @no )
--test_function
select * from dbo.dept_student_fullname(2)--table with dept_name (SD) and full_name (Amr Magdy)




--4.Create a scalar function that takes Student ID and returns a message to user
create function name_indication (@id int )
returns varchar(100) as 
begin 
declare @Message varchar(100)
declare @first_name varchar(100)
declare @last_name varchar(100) 
set @first_name= (select st_fname from student where st_id = @id) 
set @last_name= (select st_lname from student where st_id = @id)
if @first_name is null and @last_name is null 
set @message = 'First name & last name are null'
else if @first_name is null 
set @message = 'First name is null'
else if @last_name is null 
set  @message = 'last name is null'
else 
set  @message='First name & last name are not null'
return @message
end
--test_Function 
select dbo.name_indication(13)--last name is null 



--5.Create inline function that takes integer which represents manager ID and displays department name, Manager Name and hiring date 
create function mangid_dept_table (@id int)
returns table as 
return ( select d.dept_name,i.ins_name,d.manager_hiredate 
from Department d  join instructor i 
on d.dept_id=i.dept_id 
where d.dept_manager = @id)
--testfunction 
select * from dbo.mangid_dept_table(1)
--6.Create multi-statements table-valued function that takes a string
alter function return_name (@n varchar(50))
returns @ta table (name varchar(50))
begin 
declare @test varchar(50) 
set @test=@n
if @test ='first name' 
insert into @ta 
 select st_fname from student 
 else if 
 @test = 'last name'
 insert into @ta 
 select st_lname from student
 else if
 @test = 'full name'
 insert into @ta 
 select concat(st_fname,' ',st_lname) from student
 else  
 insert into @ta 
 values('invalid input')
 return 
 end 
 --test_function 
 select * from dbo.return_name('full nam\e')--invalid input

 --7.Using Merge statement between the following two tables 
 create table transaction1 --create first table 
 (userid int ,trans_amount int ) 

 insert into transaction1 
 values(1,1000),(2,2000),(3,1000)

 create table last_transaction 
 (userid int,trans_amount int)
 insert into last_transaction 
 values (1,4000),(4,2000),(2,10000)

Merge into [dbo].transaction1 as T 
using [dbo].last_transaction as S
On T.userid=S.userid

When matched then
update set T.trans_amount=S.trans_amount

When not matched by target Then 
insert(userid,trans_amount)
values(S.userid,S.trans_amount); 
select * from transaction1
---8.Display Course Name , Student Full Name with Grade In each course with name of leading student and lag student in each course
select c.crs_name,concat(s.st_fname,' ',s.st_lname) as full_name,sc.grade,
lag(s.st_fname)over(partition by c.crs_name order by sc.grade) as prev_grade ,lead(s.st_fname)over(partition by c.crs_name order by sc.grade) as next_grad
from course c join stud_Course sc on 
c.crs_id=sc.crs_id join student s 
on s.st_id=sc.st_id 