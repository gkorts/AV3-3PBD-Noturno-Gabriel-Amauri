CREATE DATABASE concurso;
USE concurso;

CREATE TABLE candidato (
    id_candidato INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    data_nascimento DATE,
    email VARCHAR(120) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    telefone VARCHAR(20),
    endereco VARCHAR(255) NOT NULL
);

CREATE TABLE concurso (
    id_concurso INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    tipo_concurso ENUM('NACIONAL', 'ESTADUAL', 'MUNICIPAL') NOT NULL,
    data_abertura_inscricao DATE NOT NULL,
    data_fechamento_inscricao DATE NOT NULL,
    status VARCHAR(50) NOT NULL
);

CREATE TABLE funcionario (
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    email VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE local_prova (
    id_local_prova INT AUTO_INCREMENT PRIMARY KEY,
    nome_local VARCHAR(150) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    regiao VARCHAR(100),
    bairro VARCHAR(100) NOT NULL
);

CREATE TABLE cargo (
    id_cargo INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    descricao TEXT,
    quantidade_vagas INT NOT NULL,
    salario DECIMAL(10,2),
    id_concurso INT NOT NULL,
    FOREIGN KEY (id_concurso) REFERENCES concurso(id_concurso)
);

CREATE TABLE inscricao (
    id_inscricao INT AUTO_INCREMENT PRIMARY KEY,
    numero_inscricao VARCHAR(30) NOT NULL UNIQUE,
    data_inscricao DATETIME NOT NULL,
    status_inscricao VARCHAR(50) NOT NULL,
    id_candidato INT NOT NULL,
    id_cargo INT NOT NULL,
    id_concurso INT NOT NULL,
    FOREIGN KEY (id_candidato) REFERENCES candidato(id_candidato),
    FOREIGN KEY (id_cargo) REFERENCES cargo(id_cargo),
    FOREIGN KEY (id_concurso) REFERENCES concurso(id_concurso)
);

CREATE TABLE boleto (
    id_boleto INT AUTO_INCREMENT PRIMARY KEY,
    valor DECIMAL(10,2) NOT NULL,
    data_emissao DATE NOT NULL,
    data_vencimento DATE NOT NULL,
    codigo_barras VARCHAR(100) NOT NULL UNIQUE,
    status_pagamento VARCHAR(50) NOT NULL,
    id_inscricao INT NOT NULL UNIQUE,
    FOREIGN KEY (id_inscricao) REFERENCES inscricao(id_inscricao)
);

CREATE TABLE pedido_isencao (
    id_pedido_isencao INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido DATE NOT NULL,
    status_pedido VARCHAR(50) NOT NULL,
    data_resultado DATE,
    justificativa_resultado TEXT,
    id_inscricao INT NOT NULL UNIQUE,
    FOREIGN KEY (id_inscricao) REFERENCES inscricao(id_inscricao)
);

CREATE TABLE sala_prova (
    id_sala_prova INT AUTO_INCREMENT PRIMARY KEY,
    numero_sala VARCHAR(20) NOT NULL,
    capacidade INT NOT NULL,
    id_local_prova INT NOT NULL,
    id_concurso INT NOT NULL,
    id_cargo INT NOT NULL,
    id_funcionario INT NOT NULL,
    FOREIGN KEY (id_local_prova) REFERENCES local_prova(id_local_prova),
    FOREIGN KEY (id_concurso) REFERENCES concurso(id_concurso),
    FOREIGN KEY (id_cargo) REFERENCES cargo(id_cargo),
    FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario)
);

CREATE TABLE alocacao_candidato (
    id_alocacao INT AUTO_INCREMENT PRIMARY KEY,
    presente BOOLEAN NOT NULL DEFAULT FALSE,
    assinou_lista BOOLEAN NOT NULL DEFAULT FALSE,
    data_assinatura DATETIME,
    id_inscricao INT NOT NULL UNIQUE,
    id_sala_prova INT NOT NULL,
    FOREIGN KEY (id_inscricao) REFERENCES inscricao(id_inscricao),
    FOREIGN KEY (id_sala_prova) REFERENCES sala_prova(id_sala_prova)
);

CREATE TABLE prova (
    id_prova INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    peso DECIMAL(5,2) NOT NULL,
    quantidade_questoes INT NOT NULL,
    id_cargo INT NOT NULL,
    FOREIGN KEY (id_cargo) REFERENCES cargo(id_cargo)
);

CREATE TABLE questao (
    id_questao INT AUTO_INCREMENT PRIMARY KEY,
    numero_questao INT NOT NULL,
    gabarito CHAR(1) NOT NULL,
    anulada BOOLEAN NOT NULL DEFAULT FALSE,
    id_prova INT NOT NULL,
    FOREIGN KEY (id_prova) REFERENCES prova(id_prova),
    UNIQUE (id_prova, numero_questao)
);

CREATE TABLE resposta (
    id_resposta INT AUTO_INCREMENT PRIMARY KEY,
    resposta_marcada CHAR(1) NOT NULL,
    id_inscricao INT NOT NULL,
    id_questao INT NOT NULL,
    FOREIGN KEY (id_inscricao) REFERENCES inscricao(id_inscricao),
    FOREIGN KEY (id_questao) REFERENCES questao(id_questao),
    UNIQUE (id_inscricao, id_questao)
);

CREATE TABLE recurso (
    id_recurso INT AUTO_INCREMENT PRIMARY KEY,
    data_recurso DATE NOT NULL,
    justificativa TEXT NOT NULL,
    status_recurso VARCHAR(50) NOT NULL,
    decisao TEXT,
    data_julgamento DATE,
    id_inscricao INT NOT NULL,
    id_questao INT NOT NULL,
    FOREIGN KEY (id_inscricao) REFERENCES inscricao(id_inscricao),
    FOREIGN KEY (id_questao) REFERENCES questao(id_questao)
);