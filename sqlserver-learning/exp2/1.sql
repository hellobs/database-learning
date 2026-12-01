use student
GO
create table credits(
    sno char(7) primary key,
    sumcredit decimal(3,1),
    nopass int,
    foreign key (sno) references students(sno)
)
go
create view Student_Grade as(
    select sname,cname,grade
    from students as x,courses as c,sc 
    where x.sno=sc.sno and c.cno=sc.cno
)
GO
