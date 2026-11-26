-- sql 数据更新语句
/* use mydb
GO
insert into student_t
values(200200110,'陈小春','女','1981-7-20',166,'mm1','changchun'); */

/* insert into student_t(sno,sname,sex)
values(2002001020,'李大秋','男'); */

/* insert into student
select *
from student_t
where sno>200200110; */

/* insert into student(sno,sname,sex)
select sno,sname,sex 
from s where not exists(
    select 1
    from sc 
    where grade<80 and s.sno=sc.sno
) */

/* update elective
set grade=grade*1.05
where cno='c06' and grade< (
    select avg(grade)
    from elective
    where cno='c06'
) */

/* use mydb_ppt
update course_t
set cno='SCUT'+cno;  */

/* use mydb_ppt
update sc
set grade=NULL
where grade<60 and c# in(
    select C#
    from C
    where cname='MATHS'
); */

/* use mydb_ppt
GO
update sc
set grade=grade*1.05
where c#='C04' and grade<=75; */

/* use mydb_ppt
delete from sc
where s# in(
    select S#
    from s          
    where sname='WANG'
); */

/* use mydb_ppt
delete from course
where current of row_cursor */

/* delete from SC
where grade is null */

