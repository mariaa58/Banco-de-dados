drop table if exists ator_filme;

drop table if exists ator;

drop table if exists filme;

create table if not exists ator (
    id int unsigned primary key auto_increment,
    nome varchar(120) not null
);

create table if not exists filme (
    id int unsigned primary key auto_increment,
    nome varchar(120) not null
);

create table if not exists ator_filme (
    id_ator int unsigned not null,
    id_filme int unsigned not null,
    nota_atuacao decimal (4, 2) not null default 0,
    primary key (id_ator, id_filme),
    -- essa combinação que não pode ser repetida
    foreign key (id_ator) references ator(id),
    foreign key (id_filme) references filme(id)
);

insert into
    ator (nome)
values
    ('Ana'),
    ('Pedro'),
    ('Fernanda');

insert into
    filme (nome)
values
    ('Uma história #1'),
    ('Guerra Mundial'),
    ('Todo mundo louco!');

insert into
    ator_filme (id_ator, id_filme, nota_atuacao)
values
    (1, 1, 8.2),
    (1, 2, 6.2),
    (1, 3, 9.8),
    (2, 1, 5.2),
    (2, 2, 4.7),
    (2, 3, 6.1),
    (3, 1, 9.2),
    (3, 2, 9.2),
    (3, 3, 9.8);

select
    *
from
    filme;

select
    *
from
    ator;

select
    *
from
    ator_filme;