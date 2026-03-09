drop table if exists pedido;

drop table if exists cliente;

create table if not exists cliente (
    id int unsigned primary key auto_increment,
    nome varchar(120) not null,
    endereco varchar(120) not null,
    telefone bigint not null unique,
    email varchar(60) not null
);

create table if not exists pedido (
    id int unsigned primary key auto_increment,
    itens varchar(300) not null,
    total decimal (12, 2) unsigned,
    id_cliente int unsigned,
    foreign key (id_cliente) references cliente(id)
);

insert into
    cliente (nome, endereco, telefone, email)
values
    (
        'João',
        'Rua teste teste',
        31992368455,
        'joao123@mail.com'
    );

insert into
    cliente (nome, endereco, telefone, email)
values
    (
        'Maria',
        'Rua teste dois',
        31985266341,
        'maria123@mail.com'
    );

insert into
    pedido (itens, total, id_cliente)
values
    ('1 un borracha, 2 un lápis hb', 22.36, 1);

insert into
    pedido (itens, total, id_cliente)
values
    (
        '1 un pincel de quadro, 2 un caneta azul',
        35.17,
        2
    );

select * from pedido;
select * from cliente;