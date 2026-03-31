-- Questão 01. Crie uma tabela pessoa com os campos ID, nome, sobrenome e idade. Crie uma cláusula de checagem para o campo idade, impedindo que valores menores que 0 sejam adicionados.

CREATE TABLE pessoa (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    sobrenome VARCHAR(100),
    idade INT,
    CONSTRAINT check_idade CHECK (idade >= 0)
);


--Questão 02. Altere a tabela pessoa e crie uma restrição utilizando a especificação unique ( A1, A2, …, Am) para os campos ID, nome e sobrenome.

ALTER TABLE pessoa
ADD CONSTRAINT ru_pessoa_identidade UNIQUE (id, nome, sobrenome);


-- Questão 03. Altere a coluna idade da tabela pessoa e garanta que ela não receba valores nulos.

ALTER TABLE pessoa
ALTER COLUMN idade INT NOT NULL;


-- Questão 04. Crie uma tabela endereco com os campos ID e rua. Adicione o campo endereco na tabela pessoa e crie uma integridade referencial a partir deste campo com a tabela endereco.

CREATE TABLE endereco (
    id INT PRIMARY KEY,
    rua VARCHAR(255)
);

ALTER TABLE pessoa
ADD id_endereco INT;

ALTER TABLE pessoa
ADD CONSTRAINT fk_pessoa_endereco 
FOREIGN KEY (id_endereco) REFERENCES endereco(id);
