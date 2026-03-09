drop table aluno;

create table aluno (
    matricula char(10) not null,
    nome varchar(120) not null,
    nome_social varchar(80),
    semestre tinyint default 1,
    creditos_cursados smallint default 0,
    media_geral decimal(4, 2) default 0,
    data_ingresso date not null default (current_date),
    data_conclusao date,
    sexo enum('masculino', 'feminino'),
    periodo enum('diurno', 'noturno') not null,
    areas_interesse set('Big Data', 'Banco de Dados', 'Desenvolvimento'),
    bolsista boolean default false
);

insert into
    aluno
values
    (
        "202106A6F7", -- matricula
        "Marlos Pinheiros Borges", -- nome
        "Marlin", -- nome_social
        3, -- semestre
        56, -- creditos_cursados
        8.7, -- media_geral
        "2021-02-10", -- data_ingresso
        null, -- data_conclusao
        "masculino", -- sexo
        "noturno", -- periodo
        "Banco de Dados,Desenvolvimento", -- area de interesse
        true -- bolsista
    );

select
    *
from
    aluno;