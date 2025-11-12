drop procedure if exists pro1;
delimiter $
create procedure pro1()
b1: BEGIN
  declare exit handler for 1062 select 'Id Present';
  insert into dept values(10, 'acc', 'pune', 'shj', '02/10/1989');
end b1 $
delimiter ;