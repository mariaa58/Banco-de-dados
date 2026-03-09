-- projeção
select
    *
from
    curso;

select
    nome,
    id
from
    curso;

select
    duracao as 'Duração (segundos)'
from
    curso;

select
    duracao duracaoEmSegundos,
    id codigo,
    nome curso
from 
    curso;