select
    id,
    nome,
    duracao
from
    aula
where
    duracao >= 1
    and duracao <= 60
    and nome = "Conclusao do Módulo";

select
    id,
    nome,
    duracao
from
    aula
where
    duracao between 1 and 60
    and nome = "Conclusão do Módulo";
