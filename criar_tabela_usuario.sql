.mode table

DROP TABLE usuario;

CREATE TABLE IF NOT EXISTS usuario (
    id INTEGER PRIMARY KEY,
    nome TEXT,
    email TEXT,
    id_cidade INTEGER,
    FOREIGN KEY (id_cidade)
        REFERENCES cidade(id) 
            ON UPDATE CASCADE
            ON DELETE CASCADE
);

PRAGMA table_info(usuario);

INSERT INTO usuario (nome,email,id_cidade) VALUES ('Gustavo', 'gustavo@email.com',1);
INSERT INTO usuario (nome,email,id_cidade) VALUES ('Antônio', 'tom@email.com',1);
INSERT INTO usuario (nome,email,id_cidade) VALUES ('Silvia', 'silvia27@email.com',3);
INSERT INTO usuario (nome,email,id_cidade) VALUES ('Gabriela', 'gabri31a@email.com',2);
INSERT INTO usuario (nome,email,id_cidade) VALUES ('Martha', 'mta222@email.com',4);
INSERT INTO usuario (nome,email,id_cidade) VALUES ('Marcos', 'mcs222@email.com',5);
INSERT INTO usuario (nome,email,id_cidade) VALUES ('Vilma', 'vilma4321@email.com',5);

SELECT  usuario.id AS id,
        usuario.nome AS nome,
        usuario.email AS email,
        cidade.nome AS cidade
FROM usuario
INNER JOIN cidade
        ON usuario.id_cidade = cidade.id;