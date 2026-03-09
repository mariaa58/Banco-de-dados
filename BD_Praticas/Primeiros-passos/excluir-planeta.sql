delete from planeta where id%2 <> 0;

select * from planeta;

delete from planeta where id=6;

update planeta set id = 1 where id = 6 limit 1;