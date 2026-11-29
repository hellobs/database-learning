use master;
GO
create database student;
GO 

use student
GO
create table students(
    SNO char(7) primary key,
    SNAME varchar(20),
    SEX char(2),
    BDATE date, 
    HEIGHT decimal(3,2),  --三位总长，两位小数
    DEPARTMENT varchar(20)
) 

create table courses(
    CNO char(20) primary key,
    CNAME varchar(20),
    LHOUR INT,
    CREDIT decimal(3,1),
    SEMESTER varchar(10)
);

create table sc(
    SNO char(7),
    CNO char(20),
    grade int,
    foreign key (SNO) references students(SNO),
    foreign key (CNO) references courses(CNO),
    primary key (SNO,CNO)
) 

use Student
GO
insert into students(sno,sname,sex,bdate,height,department)values('0000001','张三','男','1985-01-01',1.85,'计算机系');
insert into students(sno,sname,sex,bdate,height,department)values('0000002','李四','男','1985-02-01',1.75,'计算机系');
insert into students(sno,sname,sex,bdate,height,department)values('0000003','龚五','女','1986-02-01',1.90,'计算机系'); 

Insert into courses(CNO,CNAME,LHOUR,CREDIT,SEMESTER)values ('CS-220','数据库',60,4,'秋季') 
Insert into courses(CNO,CNAME,LHOUR,CREDIT,SEMESTER)values ('CS-221','高级数据库',60,4,'秋季')  
Insert into courses(CNO,CNAME,LHOUR,CREDIT,SEMESTER)values ('CS-110','离散数学',60,4,'秋季')
Insert into courses(CNO,CNAME,LHOUR,CREDIT,SEMESTER)values ('EE-110','数字逻辑',60,4,'秋季')
Insert into courses(CNO,CNAME,LHOUR,CREDIT,SEMESTER) values ('CS-338','人工智能',48,3,'春季') 

Insert into sc(SNO,CNO,grade)values ('0000001','CS-338',65);
Insert into sc(SNO,CNO,grade)values ('0000003','CS-110',null); 
Insert into sc(SNO,CNO,grade)values ('0000001','CS-110',60); 
insert into Sc values('0000003','EE-110',85);
insert into sc values('0000002','CS-338',85);
insert into sc values('0000002','CS-110',90);

