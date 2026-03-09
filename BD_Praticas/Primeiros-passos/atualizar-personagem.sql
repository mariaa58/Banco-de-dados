select
    *
from
    personagem;

update
    personagem
set
    nome = 'Luke Skywalker'
where
    id = 1;

update
    personagem
set
    id = 100
where
    id = 5
limit
    1;

update
    personagem
set
    nome = 'Leia Organa'
where
    nome = 'Leia';

update
    personagem
set
    nome = 'Líder Supremo Snoke',
where
    id = 100;