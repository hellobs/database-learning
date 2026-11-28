/* 
declare cursor_name
for select ...

use mydb_11
declare e1 cursor  --默认为dynamic游标
for select * from student
GO
declare e2 CURSOR
STATIC
for select * from student
GO */

/* open e1
print @@cursor_rows
open e2
print @@cursor_rows */

/* open e1
fetch next from e1
while @@fetch_status=0
begin 
    fetch next from e1
END
close e1
deallocate e1
GO */

/* use mydb_11
GO
declare e1 CURSOR
for select * from student
go
open e1
fetch next from e1
update student
    set address='aaaa'
    where current of e1
fetch next from e1
delete from student
where current of e1
close e1
deallocate e1
GO */

/* use mydb_11
GO
declare e1 CURSOR
for select *from student;
open e1;
close e1 */

--删除游标 deallocate cursor_name

--事务transaction
--要么全部执行，要么全部不执行

/* use mydb_11
go
update 支付表 
set 账户余额=账户余额-100
where 账户号='A' */

/* use mydb_11
BEGIN TRANSACTION
update 支付表
set 账户余额=账户余额+100
where 账户号='A' 
commit*/

/*
begin transaction
commit transaction
rollback transaction
save transaction
*/

-- 定义事务的例子
/* use mydb
BEGIN TRANSACTION
update elective
set grade=grade*1.1
where cno='C12';
delete 
from elective
where sno=200200107;
if @@ERROR!=0 or @@ROWCOUNT=0
BEGIN
    rollback TRANSACTION
    print 'error,cancel!'
    RETURN
END
commit transaction; */

use mydb2
GO
create view e1_view
as 
select sno
from elective