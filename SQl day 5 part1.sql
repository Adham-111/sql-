--1.Retrieve number of students who have a value in their age
select count(st_id) as number_students 
from Student
where st_age is not null 
--2.Get all instructors Names without repetition
select distinct ins_name 
from Instructor
--3.Display student with the following Format (use isNull function)
select * from Student
select s.st_id as student_ID , CONCAt(s.st_Fname,' ',s.st_lname) as student_fullname,
ISNULL(d.dept_name,'no department') as Department_name
from Student s left join Department d on s.Dept_Id=d.Dept_Id
--4.Display instructor Name and Department Name 
select i.ins_name , d.dept_name 
from Instructor i left join Department d on
i.Dept_Id=d.Dept_Id
--5.Display student full name and the name of the course he is taking For only courses which have a grade
select CONCAT(st_fname,' ',st_lname) as full_name, CO.crs_name
from Student s join Stud_Course st on 
s.St_Id = st.St_Id join Course co 
on co.Crs_Id=st.Crs_Id 
where grade is not null
---6.Display number of courses for each topic name
select count(crs_id) as number_courses ,t.Top_Name 
from Course c join topic t on c.Top_Id=t.Top_Id
group by t.Top_Name 
--7.Display max and min salary for instructors
select min(salary) as minimum_salary ,max(salary)as max_salary 
from Instructor
--8.Display instructors who have salaries less than the average salary of all instructors.
select ins_name , Salary from 
Instructor 
where Salary < (select AVG(salary) from Instructor
--9.Display the Department name that contains the instructor who receives the minimum salary.
select d.dept_name
from Department d join Instructor s on 
d.Dept_Id=s.Dept_Id 
where Salary = ( select min(salary) from Instructor)
--Select max two salaries in instructor table
select top 2 salary 
from Instructor 
order by Salary desc 
--11.Select instructor name and his salary but if there is no salary display instructor bonus keyword. “use coalesce Function”
select ins_name , coalesce(convert(varchar(50),salary),'bonus') as salary 
from Instructor
--12.Select Average Salary for instructors
select avg(salary) as average_salary 
from Instructor
--13.Select Student first name and the data of his supervisor 
select s.st_fname as student  , su.St_Fname as super_visor
from Student s join student su 
on su.St_Id = s.St_super
--14.Write a query to select the highest two salaries in Each Department for instructors who have salaries. “using one of Ranking Functions”
select i.salary , d.dept_name  ,DENSE_RANK()over(partition by dept_name order by i.salary desc) as ranking
from Instructor i join Department d 
on d.Dept_Id=i.Dept_Id
--15-Write a query to select a random  student from each department.  “using one of Ranking Functions”
SELECT *
FROM (
    SELECT 
        st_fname,st_lname,dept_id,
        ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY NEWID()) AS rAnking
    FROM Student 
) AS ranked
WHERE rAnking = 1
