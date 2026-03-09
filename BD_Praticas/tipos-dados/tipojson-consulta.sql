
select
    sumario_disciplinas
from
    aluno;

select
    json_extract(sumario_disciplinas, "$.semestres[0].disciplinas[1].mediaFinal") as media_algoritmo
from
    aluno;

select * from aluno
where 
    json_contains(sumario_disciplinas, '{"nome": "Cálculo I"}', "$.semestres[0].disciplinas");