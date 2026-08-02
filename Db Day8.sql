--1. Create a view that displays student full name, course name if the
--student has a grade more than 50.
--
create or alter view StFC
as
select s.St_Fname + ' ' + s.St_Lname as [Full Name], c.Crs_Name  from Student s join Stud_Course sc
on sc.St_Id = s.St_Id
join Course c on c.Crs_Id = sc.Crs_Id
where sc.Grade > 50

select * from StFC




--2. Create an Encrypted view that displays manager names and the topics
--they teach.
--


create or alter view mgrt
with encryption
as
select i.Ins_Name, t.Top_Name
from Instructor i join Ins_Course ic
on ic.Ins_Id = i.Ins_Id
join Course c 
on c.Crs_Id = ic.Crs_Id
join Topic t 
on t.Top_Id = c.Top_Id

select * from mgrt

sp_helptext 'mgrt'



--3. Create a view that will display Instructor Name, Department Name for
--the 'SD' or 'Java' Department
--

create view idn
as
select i.Ins_Name, d.Dept_Name from Instructor i join Department d
on i.Dept_Id = d.Dept_Id
where d.Dept_Name in ('SD' ,'Java')
WITH CHECK OPTION

select * from idn


    --4. Create a view "V1" that displays student data for student who lives in
    --Alex or Cairo.
    --Note: Prevent the users to run the following query
    --Update V1 set st address='tanta'
    --Where st address='alex';


    create or alter view V11
    as
    SELECT [St_Id]
          ,[St_Fname]
          ,[St_Lname]
          ,[St_Address]
          ,[St_Age]
          ,[Dept_Id]
          ,[St_super]
      FROM [ITI].[dbo].[Student]
      where St_Address in ('Alex', 'Cairo')
    with check option


    select * from V11


--5. Create a view that will display the project name and the number of
--employees work on it. "Use Company DB"

use Company_SD

create view pnne
as
select p.Pname, COUNT(e.SSN) as sum
from
Project p join Departments d
on p.Dnum = d.Dnum
join Employee e on e.Dno = d.Dnum
group by p.Pname

select * from pnne

--6. Create index on column (Hiredate) that allow u to cluster the data in
--table Department. What will happen?

use ITI

create nonclustered index I_Hire
on Department(Manager_hiredate)


--7. Create index that allow u to enter unique ages in student table. What will
--happen?

create unique index I_Uniq
on Student(St_Age)


--8. Using Merge statement between the following two tables [User ID,
--Transaction Amount]

create table t1(id int, amount int)
create table t2(id int, amount int)

select * from t1
select * from t2

merge t1 as t
using t2 as s
on t.id = s.id
when matched then
    update
    set t.amount = s.amount
when not matched by target then
    insert
    values(s.id, s.amount);
