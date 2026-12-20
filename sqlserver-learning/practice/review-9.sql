create database mydb

drop database mydb

create table course(
    cno int identity(100,2) primary key clustered,
    cname char(8) null unique NONCLUSTERED
    grade int default 0
)
use mydb
go
create table student(
    sname char(10),
    sno int primary key
)

create table elective(
    sno int constraint c1 references student(sno),
    cno int constraint c2 references course(cno),
    grade int,
    constraint c3 primary key(sno,cno)
)

alter table course
add class_hour int 

alter table student
add phone char(8)

alter table student
drop column phone

alter table elective
add constraint c4
foreign key(cno) references course(cno)

alter table elctive
drop constraint c4;

use mydb
GO
create view myview AS
select sno,sname,sex,height
from student
where sex='男'
GO

go
alter view myview
as select sno,sname,sex,height
from student
where sex='男' and birth<'1982/01/01'
GO

drop view myview