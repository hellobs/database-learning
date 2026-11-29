use student
GO

--(1)
select sno,sname
from students as x
where x.height>1.80 and x.sex='男';

--(2)
select cno,credit
from courses as c
where c.semester='秋季' and c.cno like 'CS-%';

--(3)
select sname,c.cno,credit,grade
from students as s,courses as c,sc
where semester='秋季' and sex='男' and sc.sno=s.sno and c.cno=sc.cno and c.cno like 'CS-%';

--(4)
select sname 
from students as x
where x.sex='女' and exists(
    select 1
    from SC
    where SC.cno like 'EE-%' and sc.sno=x.sno
)

--(5)
select sno as 学生,count(*) as 已选修门数,avg(grade) as 总平均成绩
from SC
group by sno

--(6)
select cno as 每门课程,count(*) as 学生人数,
max(grade) as 最高成绩,min(grade) as 最低成绩,
avg(grade) as 平均成绩
from SC
group by cno 

--(7)
select sname,sno
from students as x
where not exists(
    select 1
    from sc
    where sc.sno=x.sno and grade<80 and grade is not NULL
)
order by sno ASC

--(8)
select sname,cno,grade 
from students as x,sc 
where grade IS null and x.sno=sc.sno

--(9)
select sname 
from students as x
where exists(
    select 1
    from sc 
    where sc.sno=x.sno and grade<70 and exists(
        select 1
        from courses as c
        where c.cno=sc.cno and credit>=3
    )
)

--(10)
select x.sname as 姓名,avg(grade) as 总平均成绩,sum(credit) as 学分数
from students as x,courses as c,sc
where x.sno=sc.sno and c.cno=sc.cno and year(x.bdate) between 1984 and 1986
group by x.sno

--(11)
DELETE from sc where sno like '01%'
DELETE from students where sno like '01%'

--(12)
insert into students(sno,sname,sex,bdate,height)
values('0409101','何平','女','1987-03-02',1.62);

insert into students(sno,sname,sex,bdate,height)
values('0408130','向阳','男','1986-12-11',1.75);

--(13)
update courses
set credit=3,lhour=60
where cno='CS-221';