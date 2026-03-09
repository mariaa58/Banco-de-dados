drop table if exists departamento;

create table departamento (
    id int not null,
    nome varchar (60) not null,
    localizacao varchar(80) null -- esse null é opcional
);

insert into
    departamento
values
    (null, 'Gerência de TI', 'Bloco B, Tercero Andar Sl310')

insert into
    departamento
values
    (1, null, 'Bloco B, Terceiro Andar Sl310')

insert into
    departamento
values
    (1, 'Gerência de TI', null);

insert into
    departamento
values
    (2, 'RH', 'Bloco B, Quarto Andar Sl407');

select * from departamento;