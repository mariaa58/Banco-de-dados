drop table if exists departamento;

create table if not exists departamento (
    id int primary key auto_increment,
    nome varchar (60) not null unique,
    localizacao varchar(80) null -- esse null é opcional
);

insert into
    departamento
(nome, localizacao)
values
    ('RH', null);

insert into
    departamento
values
    (100, 'Financeiro', 'Bloco B, Terceiro Andar Sl310')

insert into
    departamento
(nome)
values
    ('Terc.');

select * from departamento;