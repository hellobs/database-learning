use mydb
go
/*
student(sno,sname,sex,birth,height,class,address)
course(cno,cname,credit)
elective(sno,cno,grade)
*/

-- select from where 句型
/*
select sno,grade AS Margin
from elective;
*/

-- select * from student;

-- select distinct sex from student; 除去结果中的重复行

/*
select *
from elective
where grade>80;*/

/*
select *
from student
where birth<'01-01-1982';
*/

/*
select *
from elective
where grade is null;
*/

/*
select * 
from student
where address like '*h';
*/

/* select *
from elective 
where 60<=grade and grade<=75; */

/* select *
from elective
where grade between 60 and 75; */

/* select *
from student
where height in (176,177,178); */

/* select *
from student
where height>175 and birth>'01-01-1982' or sex='女'; */

/* select student.sno,student.sname
from student,elective
where student.sno=elective.sno and elective.cno='c06'  */

/* select sno,sname
from student
where sno in (
    select sno 
    from elective 
    where cno='c06'
); */

/* select student.sno,student.sname
from student,course,elective
where student.sno=elective.sno AND course.cno=elective.cno and cname='english'; */

/* select electiveA.sno 
from elective as electiveA,elective as electiveB
where electiveA.sno = electiveB.sno
    and electiveA.cno='c03' and electiveB.cno='c06'; */

/* select student.sno,student.sname
from student
where sno not IN(
    select elective.sno
    from elective
    where elective.cno in(
        select course.cno
        from course
        where course.cname='maths'
    )
); */

/* select student.sno,student.sname
from student
where not exists(
    select sno
    from elective
    where student.sno=elective.sno
    and cno in (
        select cno
        from course
        where cname='maths'
    )
); */

/* select s.sno,s.sname
from student s
where s.sname != '关学文' and exists(
    select 1
    from elective e1
    where e1.sno=s.sno
    and exists(
        select 1
        from student s2,elective e2
        where s2.sname='关学文' 
            and e2.sno=s2.sno
            and e2.cno=e1.cno
    )
) */

/* select x.sno,x.sname
from student as x 
where x.sname!='关学温' and exists(
    select 1
    from elective e1
    where e1.sno=x.sno
    and exists(
        select 1
        from elective e2,student s2
        where s2.sname='关学温'
        and e2.sno=s2.sno
        and e2.cno=e1.cno
    )
)  */

/* select x.sname,x.sno
from student as x
where x.sno!='200200101' and not exists(
    select 1
    from elective as e1
    where e1.sno='200200101' and not exists(
        select 1
        from elective as e2
        where e2.sno=x.sno
        and e1.cno=e2.cno
    ) 
) */

/* select x.sno
from student as x 
where exists(
    select e1.grade
    from elective as e1
    where e1.sno='200200105' and exists(
        select e2.grade
        from elective as e2
        where e2.sno=x.sno and e2.grade>e1.grade
    )
); */

/* select x.sname,x.sno  
from student as x  
where exists(
    select 1
    from elective as e1
    where exists(
        select course1.cname
        from course as course1
        where (course1.cname='英语' or course1.cname='数据库') and e1.sno=x.sno and e1.cno=course1.cno
    )
)  */

/* select x.sname,x.sno  
from student as x  
where exists(
    select 1
    from elective e1,course c1  
    where c1.cname='英语' and e1.cno=c1.cno and e1.sno=x.sno
) and exists(
    select 1
    from elective e2,course c2
    where(c2.cname='数据库') and e2.cno=c2.cno and e2.sno=x.sno
); */

/* count()
select count(distinct cno) from grade
select count(grade) from grade
select sum() as ... from ...
select avg() from ...
select max() from ...
select min() from ... */

/* select cno,cname  
from course
where cno in(
    select cno
    from (
        select cno,m=count(sno)
        from elective
        group by cno
    ) as A 
    where M>= all (
        select count(sno)
        from elective
        group by cno
    )
) */

/* select c.cno,c.cname 
from course as c
where not exists(
    select 1
    from elective e2  
    where e2.cno != c.cno
    group by e2.cno
    having count(e2.sno)>(
        select count(e1.sno)
        from elective e1
        where e1.cno = c.cno
    )
) */

/* select c.cno,c.cname  
from course as c
where not exists(
    select 1
    from elective as e2
    group by e2.cno
    having count(e2.sno)>(
        select count(e1.sno)
        from elective e1
        where e1.cno=c.cno
    )
); */

/* select count(*) as N,avg(height) as avg_height
from student; */

/* use mydb
GO
select count(distinct sno) as N, max(grade) as max_grade,min(grade) as min_grade
from elective
go */

/* select student.sno,sname,cno,grade
from student inner join elective
on student.sno=elective.sno and student.sno='200200101'; */

-- inner join：仅返回满足连接条件的行

/* select sno,course.cno
from elective left join course
on elective.cno =course.cno and sno='200200101'; */

/* use mydb
GO
select sno,avg(grade) as avg_grade, max(grade) as max_grade
from elective
group by sno
order by avg_grade DESC */

/* use mydb 
GO
select sno,avg(grade) as avg_grade
from elective
group by sno
having count(*)>1; */

/* use mydb
GO
select sno,grade  
from elective
order by 2 desc */

/* use mydb
GO
select year(birth) as age,count(sno) as N
into m_student
from student
where sex='男'
group by year(birth)
having year(birth)>1981
order by 2,year(birth) desc */

/* select *
from student_t
UNION
select *
from student; */

/* select *
from student
INTERSECT
select *
from student_t; */

/* select *
from student
where not exists(
    select 1
    from student_t
    where student.sno=student_t.sno
) */

/* use mydb
select(select sum(grade)
    from elective
    where student.sno=sno) as total,sname
from student
order by 1 desc */


/* select A from R

select * 
from R
where B='17'

select A,B,C,D,E,F from R,S

select A,F from R,S where R.C=S.D */

-- select A,B,C from R union select A,B,C from S