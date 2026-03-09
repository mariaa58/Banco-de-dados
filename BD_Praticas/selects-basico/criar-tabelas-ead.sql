drop table if exists aula;
drop table if exists curso;

create table if not exists curso(
    id int unsigned primary key auto_increment,
    nome varchar(120) not null,
    descricao varchar(4000),
    visivel boolean not null default 0,
    gratis boolean not null default 0,
    data_publicacao datetime,
    duracao int,
    nota decimal(3, 2) not null default 0,
    preco decimal (7, 2) not null default 0,
    constraint chk_nota check (
        nota >= 0
        and nota <= 5
    ),
    constraint chk_preco check (preco >= 0)
);

create table if not exists aula (
    id int unsigned primary key auto_increment,
    nome varchar(120) not null,
    video_url varchar(1000),
    visivel boolean not null default 1,
    gratis boolean not null default 0,
    data_publicacao datetime,
    duracao int not null default 0,
    id_curso int unsigned not null,
    foreign key (id_curso) references curso(id)
)