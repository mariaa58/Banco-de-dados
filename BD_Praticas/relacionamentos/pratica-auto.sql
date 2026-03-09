drop table if exists categoria;

create table if not exists categoria (
    id int unsigned primary key auto_increment,
    nome varchar(120) not null,
    categoria_pai int unsigned,
    foreign key (categoria_pai) references categoria(id)
);

insert into
    categoria (nome)
values
    ('Web'),
    ('Mobile'),
    ('Desktop');

insert into
    categoria (nome, categoria_pai)
values
    ('ReactJS', 1), ('Flutter', 2), ('ElectronJS', 3);

insert into
    categoria (nome, categoria_pai)
values
    ('Redux', 4), ('Provider', 5), ('IPC', 6);

select * from categoria;
