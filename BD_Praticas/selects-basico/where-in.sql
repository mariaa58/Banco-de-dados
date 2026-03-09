select
    id,
    nome,
    duracao
from
    aula
where
    duracao in (60, 120, 180, 240, 300);

select
    id,
    nome,
    duracao
from
    aula
where
    duracao = 60
    or duracao = 120
    or duracao = 180
    or duracao = 240
    or duracao = 300;