select
    id,
    nome,
    duracao
FROM
    aula
WHERE
    duracao <> 0,
    and duracao <= 60;

select
    id,
    nome,
    duracao,
    gratis
FROM
    aula
WHERE
    duracao > 20 * 60
    and gratis = 1;

select
    id,
    nome,
    duracao
from
    curso
WHERE
    duracao >= 40*60*60
    and not gratis;