/*
student(sno,sname,sex,birth,height,class,address)
course(cno,cname,credit)
elective(sno,cno,grade)
*/
use mydb2
go


select sno,grade-75 as margin
from elective;

select * from student

select distinct sex from student

select * from elective where grade>80;

select *
from student
where birth<'01-01-1982'

select *
from elective
where grade is null;

select *
from student
where address like '*g';

select *
from elective
where grade between 60 and 75;

select *
from student
where height in(176,177,178);

select *
from student
where height>175 and sex='女';

select x.sno,x.sname
from student as x
where exists(
    select 1
    from elective as e
    where e.cno='c06' and e.sno=x.sno
)

select x.sno,x.sname
from student as x 
where exists(
    select 1
    from elective as e 
    where e.sno=x.sno and exists(
        select 1
        from course as c 
        where c.cno=e.cno and c.cname='English'
    )
)

select A.cno 
from elective as A, elective as B 
where A.sno=B.sno and A.cno='C03' and B.cno='C06';

select x.sno,x.sname
from student as x 
where not exists(
    
)