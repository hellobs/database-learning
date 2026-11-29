use student
GO

--(1)
create table prereq(
    CNO char(20),
    PRE_CNO char(20),
    primary key(CNO,PRE_CNO),
    foreign key (CNO) references courses(CNO),
    foreign key (PRE_CNO) references courses(CNO)
)

--(2)
insert into prereq(CNO,PRE_CNO) values('CS-220','CS-110')

select sname 
from students as x
where not exists(
    select 1
    from prereq as p
    where p.cno='CS-220'
    and not exists(
        select 1
        from SC
        where sc.sno=x.sno and sc.cno=p.pre_cno and grade>=60
    )
)