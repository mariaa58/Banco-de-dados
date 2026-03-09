drop table if exists item_venda;

drop table if exists produto;

drop table if exists venda;

create table if not exists produto(
    id int unsigned primary key auto_increment,
    nome varchar(120) not null,
    preco decimal(8, 2) not null default 0
);

create table if not exists venda(
    id int unsigned primary key auto_increment,
    data datetime not null default current_timestamp
);

create table if not exists item_venda(
    id_produto int unsigned not null,
    id_venda int unsigned not null,
    primary key (id_produto, id_venda),
    foreign key (id_produto) references produto(id),
    foreign key (id_venda) references venda(id),
    qtde_item int unsigned default 0,
    preco decimal(8, 2) not null
);

insert into
    produto(nome, preco)
values
    ('Caneta', 3.99),
    ('Caderno', 23.49),
    ('Geladeira', 3109.55),
    ('Computador gamer', 8999.99);

insert into
    venda(data)
values
    ('2021-02-12 11:30:45'),
    ('2021-02-12 11:33:45'),
    ('2021-02-12 11:39:45'),
    ('2021-02-12 12:08:45');

insert into
    item_venda(id_venda, id_produto, qtde_item, preco)
values
    (1, 1, 100, 2.99),
    (2, 2, 2, 23.49),
    (2, 4, 1, 8500),
    (3, 1, 100, 2.99),
    (4, 1, 1, 3000);

select
    *
from
    produto;

select
    *
from
    venda;

select
    *
from
    item_venda;