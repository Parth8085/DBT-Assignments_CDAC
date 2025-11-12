/* 
drop function if exists fn1;
delimiter $
create function fn1(x int, y int) returns int
DETERMINISTIC
b1:BEGIN
	return ifnull(x,0) + ifnull(y,0);
end b1$
delimiter ;



drop function if exists fn1;
delimiter $
create function fn1() returns int
DETERMINISTIC
BEGIN
	declare v_deptno int default 0;
	select max(deptno) + 1 into v_deptno from dept;	
	return v_deptno;
end $
delimiter ;

*/

drop procedure if exists pro1;
delimiter $
create procedure pro1(p_dname varchar(20), p_loc varchar(20), p_pwd varchar(20), p_STARTEDON varchar(20) )
BEGIN
	insert into dept values(fn1(), upper(p_dname),  upper(p_loc) , p_pwd, p_STARTEDON);
	select  "Record inserted ....." as Message;
end $
delimiter ;