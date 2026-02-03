CREATE DATABASE lista;

USE lista;

CREATE TABLE departamento (
	id INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
    nome VARCHAR(255),
    local VARCHAR(255),
    descricao VARCHAR(1000),
    PRIMARY KEY(id)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8;
    
    CREATE TABLE funcionario (
    id INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
    departamento_id INTEGER UNSIGNED NOT NULL,
    nome VARCHAR(255),
    funcao VARCHAR(255),
    registro VARCHAR(255),
    PRIMARY KEY(id),
    FOREIGN KEY (departamento_id) REFERENCES departamento(id)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8;
    
GRANT ALL PRIVILEGES ON lista.* TO 'aluno'@'%' IDENTIFIED BY 'segredo';