create database tf003

create table autores(
id bigserial PRIMARY KEY,
nome character varying(255)
)

create table livros(
id bigserial PRIMARY KEY,
autor_id bigserial,
titulo character varying(255),
isbn character varying(255),
ano_publicacao integer,
-- Define a FK
CONSTRAINT fk_autor FOREIGN KEY(autor_id) REFERENCES autores(id)
)

select * from livros

insert into autores(nome) values ('pedro'),('joao'),('maria')

select id, nome from autores

insert into livros(autor_id, titulo, isbn, ano_publicacao) values (1, 'livro_a', 'abcd', 2026), (2, 'livro_b', 'abce', 1998), (3, 'livro_c', 'abcf', 2022)

select titulo from livros where ano_publicacao > 2020