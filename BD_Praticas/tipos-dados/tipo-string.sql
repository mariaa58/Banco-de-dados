create table aluno (
    matricula char(10) not null,
    nome varchar(120) not null,
    nome_social varchar(80)
);

insert into
    aluno
values (
        "202106A6F7",
        "Marlos Pinheiros Borges",
        "Marlin"
    );

select
    *
from
    aluno;