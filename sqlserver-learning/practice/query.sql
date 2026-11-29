-- CREATE DATABASE mydb2
/*
use mydb2
GO
create table course
(cno int identity(100,2) primary key CLUSTERED,  --聚集索引决定表中数据的物理存储顺序
    cname char(8) null unique NONCLUSTERED, --unique唯一约束 值不能重复
    grade int default 0,check(0<= grade and grade <= 100)
)
GO*/

/*
USE mydb2
CREATE TABLE student
(sno int NOT NULL PRIMARY KEY,
sname char(8),
sex char(2),
birth datetime,
height int,
class char(20),
address char(40)
)*/

/*
create table elective
(sno int constraint c1 references student(sno),
cno int identity(100,2) constraint c2 references course(cno),
grade INTEGER
constraint c3 primary key (sno,cno)
);
*/

/*
use mydb2
GO
alter table course add class_hour int NOT NULL
    constraint c4 default 48
GO*/

-- alter table student add phone char(15);

/*
alter table student
drop column phone;
*/

/*
alter table elective
add constraint c5
foreign key(cno) references course (cno);
*/

-- alter table elective drop constraint c5;

/*
use mydb2
GO
create view student1_view
as 
    select sno,sname,sex,height
    from student
    where sex='男'
with check OPTION
GO*/

/*
use mydb2
GO
CREATE VIEW student1_view
AS
    SELECT sno,sname,sex,height
    FROM student
    where sex='男'
GO*/

/*
select * from student1_view
GO*/

/*
use mydb2
GO
select * from student1_view
GO
alter view student1_view
AS
    select sno,sname,sex,height
    from student
    where sex='男' and birth<'1982/01/01'
with check OPTION
GO
select * from student1_view
*/

/*
use mydb2
GO
exec sp_rename 'student1_view','student2_view'
*/

/*
use mydb2
GO
drop view student2_view
*/

--创建索引

/*
create index sname_index
on student(sname);
*/

/*
use mydb2
GO
create index cname_index
on course(cname) 
*/

/*
drop index sname_index on student;
use mydb2
GO
drop index course.cname_index
*/

--创建规则

/*
use mydb2
GO
create rule range_rule as @range>=0 and @range<=100
*/

/*
use mydb2
exec sp_bindrule 'range_rule','course.grade'
*/

/*
use mydb2
exec sp_unbindrule 'course.grade'
*/

/*
use mydb2
GO
drop rule range_rule
*/


/*
use mydb2
GO
create default address_default as 'unknown'
*/

/*
use mydb2
exec sp_bindefault 'address_default','student.address'
*/

/*
use mydb2
exec sp_unbindefault 'student.address'
*/

/*
use mydb2
GO
drop default address_default
*/

--约束
/*
1. primary key约束
*/

--触发器

/*
use mydb2
GO
create trigger message1 on elective
for insert,UPDATE
as raiserror('Warning !',10,1)
GO
*/

/*
use mydb2
GO
drop trigger message1
*/

