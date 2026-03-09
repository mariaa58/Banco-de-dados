drop table aluno;

create table aluno (
    matricula char(10) not null,
    nome varchar(120) not null,
    nome_social varchar(80),
    semestre tinyint,
    creditos_cursados smallint,
    media_geral decimal(4, 2),
    data_ingresso date not null,
    data_conclusao date,
    sexo enum('masculino', 'feminino'),
    periodo enum('diurno', 'noturno') not null,
    areas_interesse set('Big Data', 'Banco de Dados', 'Desenvolvimento')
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
        "Banco de Dados,Desenvolvimento" -- area de interesse
    );

select
    *
from
    aluno;

select * from aluno where find_in_set('Desenvolvimento', areas_interesse);