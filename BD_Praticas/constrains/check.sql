show variables like 'version' 

drop table if exists departamento;

create table if not exists departamento (
    id int primary key auto_increment,
    nome varchar (60) not null unique,
    localizacao varchar(80) null,
    -- esse null é opcional
    qtde_funcionarios int not null 
        check (qtde_funcionarios >= 0)
        default 0
);

insert into
    departamento (nome, qtde_funcionarios)
values
    ('RH', 2);

insert into
    departamento (nome, qtde_funcionarios)
values
    ('TI',0);

insert into
    departamento (nome)
values
    ('Financeiro');

select
    *
from
    departamento;