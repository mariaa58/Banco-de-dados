drop table if exists curso_stat;
drop table if exists curso;

create table if not exists curso (
    id int unsigned primary key auto_increment,
    nome varchar(120) not null
);

create table if not exists curso_stat (
    id_curso_stat int unsigned primary key auto_increment,
    nota decimal (3,2) not null default 0,
    qtde_alunos int unsigned not null default 0,
    qtde_acessos int unsigned not null default 0,
    qtde_avaliacoes int unsigned not null default 0,
    id_curso int unsigned not null unique,
    foreign key (id_curso) references curso(id)
);