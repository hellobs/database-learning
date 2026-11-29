use student
GO

--(1)
select department as 系,
sum(case when sex='男' then 1 else 0 end) as 男生人数,
sum(case when sex='女' then 1 else 0 end) as 女生人数
from students
group by DEPARTMENT

--(2)
select distinct x.sname
from students as x 
where exists(
    select 1
    from sc
    where sc.sno=x.sno and grade>=90 and exists(
        select 1
        from courses as c 
        where c.cno=sc.cno and cname in ('编译原理','数据库','体系结构')
    )
)

--(3)
select count(*)
from students as x
where exists(
    select 1
    from sc
    where sc.sno=x.sno and exists(
        select 1
        from courses as c
        where c.cno=sc.cno and c.cname in ('数字电路','数字逻辑')
    ) and not exists(
        select 1
        from sc as sc2
        where sc2.sno=x.sno and exists(
            select 1
            from courses as c2
            where c2.cno=sc2.cno and c2.cname='电子技术'
        )
    )
)

--(4)
select c.cno,x.sname,grade
from courses as c left join sc on c.cno=sc.cno left join students as x on x.sno=sc.sno 
order by Cno

--(5)
GO
create view AV as 
    select sname,avg(grade) as avgscore
    from students as x left join sc on x.sno=sc.sno
    group by x.sno,x.sname
GO

select sname,avgscore
from AV as x1
where not exists(
    select 1
    from AV as x2
    where x2.avgscore>x1.avgscore
)