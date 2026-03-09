drop table if exists postagem;

drop table if exists usuario;

create table if not exists usuario(
    id int unsigned primary key auto_increment,
    nome varchar(120) not null,
    email varchar(120) not null
);

create table if not exists postagem(
    id int unsigned primary key auto_increment,
    titulo varchar(120) not null,
    conteudo text not null,
    id_usuario int unsigned,
    foreign key (id_usuario) references usuario(id)
);

insert into
    usuario (nome, email)
values
    ('João', 'joao123@abcmail.com');
insert into
    usuario (nome, email)
values
    ('Maria', 'maria123@abcmail.com');
insert into
    usuario (nome, email)
values
    ('Lucas', 'lucas123@abcmail.com');
insert into
    usuario (nome, email)
values
    ('Ana', 'ana123@abcmail.com');
    
    
-- publicações
insert into
    postagem (titulo, conteudo, id_usuario)
values
    (
        'Tipos de Joins',
        'Inner, left, right, semi, anti..',
        1
    );


select * from usuario
select * from postagem