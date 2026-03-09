use starwars;
create table if not exists personagem (
    id int, 
    nome varchar(120),
    altura decimal (4,2),
    -- quatro digitos, sendo que 2 são decimeis
    destaque boolean,
    nascimento date
);
