drop table if exists departamento;

create table departamento (
    -- equivalente a chave primária (not null + unique)
    id int not null unique,
    nome varchar (60) not null unique,
    localizacao varchar(80) null -- esse null é opcional
);

insert into
    departamento
values
    (1, 'Gerência de TI', null);

insert into
    departamento
values
    (1, 'Gerência de TI', 'Bloco B, Terceiro Andar Sl310')

insert into
    departamento
values
    (2, 'RH', 'Bloco B, Quarto Andar Sl407');

select * from departamento;