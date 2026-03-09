select
    id,
    nome,
    duracao
from
    aula
where
    duracao in (60, 120, 180, 240, 300)
order by
    duracao; -- ascendente, por padrão, mas pode add asc

select
    id,
    nome,
    duracao
from
    aula
where
    duracao in (60, 120, 180, 240, 300)
order by
    duracao desc; -- descendente

select
    id,
    nome,
    duracao
from
    aula
where
    duracao in (60, 120, 180, 240, 300)
order by
    duracao desc,
    id asc;