drop table if exists departamento;

drop table if exists funcionario;

create table if not exists departamento (
    id int primary key auto_increment,
    nome varchar (60) not null unique,
    localizacao varchar(80) null, -- esse null é opcional
    qtde_funcionarios int not null check (qtde_funcionarios >= 0) default 0
);

create table if not exists funcionario (
    id int primary key auto_increment,
    nome varchar(60) not null,
    id_departamento int not null,
    foreign key (id_departamento) references departamento(id)
);

insert into
    funcionario (nome, id_departamento)
values
    ('Rafael', 2);

insert into
    funcionario (nome, id_departamento)
values
    ('Bruno', 2);

insert into
    funcionario (nome, id_departamento)
values
    ('Ana', 1);

insert into
    funcionario (nome, id_departamento)
values
    ('Carlos', 112);

insert into
    departamento (nome, qtde_funcionarios)
values
    ('RH', 2);

insert into
    departamento (nome, qtde_funcionarios)
values
    ('TI', 0);

insert into
    departamento (nome)
values
    ('Financeiro');

select
    *
from
    departamento;

select
    f.nome as func,
    d.nome as dep
from
    funcionario f,
    departamento d
where
    f.id_departamento = d.id;