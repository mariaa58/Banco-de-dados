drop table if exists professor;

drop table if exists vendedor;

drop table if exists funcionario;

create table if not exists funcionario(
    id int unsigned primary key auto_increment,
    tipo enum('professor', 'vendedor') not null,
    nome varchar(120) not null,
    email varchar(120)
);

create table if not exists professor(
    id int unsigned primary key auto_increment,
    bio text not null,
    lattes varchar(120),
    id_funcionario int unsigned not null unique,
    foreign key (id_funcionario) references funcionario(id)
);

create table if not exists vendedor(
    id int unsigned primary key auto_increment,
    bonus int not null,
    meta decimal (7, 2) not null,
    id_funcionario int unsigned not null unique,
    foreign key (id_funcionario) references funcionario(id)
);

insert into
    funcionario (tipo, nome, email)
values
    (
        'professor',
        'Fernando',
        'fefefe@email.com'
    );

insert into
    funcionario (tipo, nome, email)
values
    (
        'vendedor',
        'Maria',
        'mamama@email.com'
    );

insert into
    vendedor (bonus, meta, id_funcionario)
values
    (25, 99999.99, 2);

insert into
    professor (lattes, bio, id_funcionario)
values
    (
        'https://...',
        'Muito bom',
        1
    );

select
    *
from
    professor;

select
    *
from
    funcionario;

select
    *
from
    vendedor;

select
    nome,
    email,
    lattes,
    bio
from
    funcionario as f,
    professor as p
where
    f.id = p.id_funcionario
    and f.tipo = 'professor';