--#01
select nome, raio * 2 as diametro from planeta;

--#02
select nome from planeta where nome <> 'Tatooine',

--#03
select * from planeta where habitado = 0;

--#04
select * from planeta where habitado = 1;

--#05
select * from planeta where id%2 = 0;

--#05
select * from planeta where id%2 <> 0;

