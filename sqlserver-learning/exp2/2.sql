use student
GO

--(1)
create trigger Upd_Credit on SC
after INSERT 
AS
BEGIN
    update credits
    set sumcredit=(
        select sum(c.credit)
        from sc,courses as C
        where sc.sno=i.sno and c.cno=sc.cno and sc.grade>=60
    ),nopass=(
        select count(*)
        from sc
        where sc.sno=i.sno and sc.grade<60
    ) from inserted as i
    where credits.sno=i.sno
END
go

--(2)
create trigger Upd_StuView on Student_Grade
instead of insert as 
if exists(
    select 1
    from inserted as i 
    where not exists(
        select 1
        from students as x 
        where x.sname=i.sname
    ) or not exists(
        select 1
        from courses as c
        where i.cname=c.cname
    )
) BEGIN
    raiserror('Student Not existed',16,1);
    return;
END
insert into sc(sno,cno,grade)
select x.sno,c.cno,i.grade
from inserted as i,students as x,courses as c 
where x.sname=i.sname and c.cname=i.cname
GO 

--(3)
select name,type_desc
from sys.key_constraints
where parent_object_id=object_id('SC');

select name
from sys.foreign_keys
where parent_object_id=object_id('SC');

alter table sc drop FK__sc__SNO__3F466844
alter table sc drop FK__sc__CNO__403A8C7D
alter table sc drop PK__sc__6601161B95B4B18D 
go
create trigger PK_SC on SC 
after insert,update AS
BEGIN
if exists(
    select 1
    from SC
    group by sno,CNO
    having count(*)>1 --是否重复
)
    BEGIN
        raiserror('Already existed',16,1);
        rollback TRANSACTION;
    END
END

go
create trigger FK_SC_SNO on SC
after insert,update AS
BEGIN
if exists(
    select 1
    from inserted as i 
    where not exists(
        select 1
        from students as x 
        where x.sno=i.sno
    ) 
) 
    BEGIN
        raiserror('sno not exists',16,1);
        rollback transaction
    END
END
go

go
create trigger FK_SC_CNO on SC
after insert,update AS
BEGIN
if exists(
    select 1
    from inserted as i 
    where not exists(
        select 1
        from courses as c
        where c.cno=i.cno
    ) 
) 
    BEGIN
        raiserror('cno not exists',16,1);
        rollback transaction
    END
END
go