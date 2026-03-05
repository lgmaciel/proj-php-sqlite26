.mode table
--Apagamos a tabela cidade
DROP TABLE cidade;

-- Criamos novamente a tabela cidade
CREATE TABLE IF NOT EXISTS cidade (
	id INTEGER PRIMARY KEY ,
	nome TEXT NOT NULL
);

-- Mostramos a estrutura da tabela
PRAGMA table_info(cidade);

-- Populamos a tabela cidade
INSERT INTO cidade (nome) VALUES ('Porto Alegre');
INSERT INTO cidade (nome) VALUES ('Canoas');
INSERT INTO cidade (nome) VALUES ('Sapucaia');
INSERT INTO cidade (nome) VALUES ('Esteio');
INSERT INTO cidade (nome) VALUES ('São Leopoldo');

-- Mostramos o resultado das inserções
SELECT id, nome FROM cidade;