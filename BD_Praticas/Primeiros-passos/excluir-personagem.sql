-- criando novos personagens para excluir

insert into personagem 
    (id, nome)
values
    (1000,'Carlos');

insert into personagem 
    (id, nome, altura)
values
    (1001,'Daniel', 1.83);

insert into personagem 
    (id, nome)
values
    (1002,'Maria'),
    (1003,'Bia'),
    (1004,'Ana');

select * from personagem;


delete from personagem where id >= 1003;
delete from personagem where nome = 'Daniel';
delete from personagem where altura is null;