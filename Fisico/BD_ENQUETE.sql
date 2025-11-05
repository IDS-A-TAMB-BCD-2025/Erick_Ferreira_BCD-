CREATE DATABASE IF NOT EXISTS BD_ENQUETES;
USE BD_ENQUETES;

CREATE TABLE IF NOT EXISTS USUARIO(
	USU_CODIGO INTEGER AUTO_INCREMENT,
    USU_DATA_CADRASTRO DATE NOT NULL,
    USU_LOGIN VARCHAR (255) NOT NULL UNIQUE, 
    USU_AREA_ATUACAO VARCHAR (500),
    USU_PROFISSAO VARCHAR (255),
    USU_AREA_FORMACAO  VARCHAR (500),
    USU_DATANASC DATE NOT NULL,
    USU_ESTADO_CIVIL ENUM("SOLTEIRO","CASADO","DIVORCIADO","VIÚVO") NOT NULL, 
    USU_ESTADO VARCHAR (2) NOT NULL,
    USU_ESCOLARIDADE ENUM ("FUNDAMENTAL", "MÉDIO", "SUPERIOR") NOT NULL,
    USU_EMAIL VARCHAR (255) NOT NULL UNIQUE,
    USU_SENHA VARCHAR (255) NOT NULL,
    USU_NOME VARCHAR (255) NOT NULL,
    PRIMARY KEY (USU_CODIGO)
);

CREATE TABLE IF NOT EXISTS ENQUETE(
	ENQ_CODIGO INTEGER AUTO_INCREMENT,
    ENT_DATA_FINAL DATE,
    ENQ_DATE_INICIAL DATE NOT NULL,
    ENT_DESCRICAO VARCHAR (500) NOT NULL, 
    ENT_NOME VARCHAR (255) NOT NULL, 
    FK_USU_CODIGO INTEGER NOT NULL,
    PRIMARY KEY(ENQ_CODIGO),
    FOREIGN KEY (FK_USU_CODIGO) REFERENCES USUARIO (USU_CODIGO) ON DELETE CASCADE
    
);

CREATE TABLE IF NOT EXISTS USU_RESPONDE_ENQUETE(
	URE_CODIGO INTEGER AUTO_INCREMENT,
    URE_DATA DATE NOT NULL,
    FK_USU_CODIGO INTEGER,
    FK_ENQ_CODIGO INTEGER,
    PRIMARY KEY(URE_CODIGO),
    FOREIGN KEY (FK_USU_CODIGO) REFERENCES USUARIO (USU_CODIGO) ON DELETE CASCADE,
    FOREIGN KEY (FK_ENQ_CODIGO) REFERENCES ENQUETE (ENQ_CODIGO) ON DELETE CASCADE
    );
    
CREATE TABLE IF NOT EXISTS PERGUNTAS(
	PER_CODIGO INTEGER AUTO_INCREMENT,
    PER_DESCRICAO VARCHAR (500) NOT NULL UNIQUE,
	FK_ENQ_CODIGO INTEGER NOT NULL,
    PRIMARY KEY (PER_CODIGO),
	FOREIGN KEY (FK_ENQ_CODIGO) REFERENCES ENQUETE (ENQ_CODIGO) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS RESPOSTAS(
	RES_CODIGO INTEGER AUTO_INCREMENT,
    RES_DESCRICAO VARCHAR (500) NOT NULL UNIQUE,
    RES_CERTA VARCHAR (1) NOT NULL,
    FK_PER_CODIGO INTEGER NOT NULL,
    PRIMARY KEY(RES_CODIGO),
    FOREIGN KEY (FK_PER_CODIGO) REFERENCES PERGUNTAS (PER_CODIGO) ON DELETE CASCADE
);

INSERT INTO USUARIO (
    USU_DATA_CADRASTRO,
    USU_LOGIN,
    USU_AREA_ATUACAO,
    USU_PROFISSAO,
    USU_AREA_FORMACAO,
    USU_DATANASC,
    USU_ESTADO_CIVIL,
    USU_ESTADO,
    USU_ESCOLARIDADE,
    USU_EMAIL,
    USU_SENHA,
    USU_NOME
)
VALUES
(
    "2025-10-01",
    "leonardo01",
    "Tecnologia da Informação",
    "Desenvolvedor",
    "Ciência da Computação",
    "1995-06-15",
    "SOLTEIRO",
    "SP",
    "SUPERIOR",
    "leonardo01@gmail.com",
    "senha123",
    "Leonardo Silva"
),
(
    "2025-10-01",
    "maria23",
    "Saúde",
    "Enfermeira",
    "Enfermagem",
    "1990-03-22",
    "CASADO",
    "RJ",
    "SUPERIOR",
    "maria23@gmail.com",
    "senha456",
    "Maria Oliveira"
),
(
    "2025-10-01",
    "joaopereira88",
    "Educação",
    "Professor",
    "Letras",
    "1988-11-10",
    "DIVORCIADO",
    "MG",
    "SUPERIOR",
	"joaopereira88@gmail.com",
    "senha789",
    "João Pereira"
);

SELECT * FROM USUARIO; 

INSERT INTO ENQUETE (
    ENT_DATA_FINAL,
    ENQ_DATE_INICIAL,
    ENT_DESCRICAO,
    ENT_NOME,
    FK_USU_CODIGO
)
VALUES
(
    "2025-12-31",
    "2025-10-01",
    "Pesquisa sobre hábitos de consumo de tecnologia",
    "Enquete Tecnologia 2025",
    "1"
),
(
    "2025-11-15",
    "2025-10-05",
    "Enquete para entender a preferência por linguagens de programação",
    "Preferências em Programação",
    "2"
),
(
    "2026-01-01",
    "2025-10-10",
    "Avaliação do uso de ferramentas de desenvolvimento ágil em equipes",
    "Ferramentas Ágeis",
    "3"
);

SELECT * FROM ENQUETE;

INSERT INTO USU_RESPONDE_ENQUETE (
    URE_DATA,
    FK_USU_CODIGO,
    FK_ENQ_CODIGO
)
VALUES
(
    "2025-10-02",
    "1",
    "1"
),
(
    "2025-10-06",
    "2",
    "2"
),
(
    "2025-10-11",
    "3",
    "3"
);

SELECT * FROM USU_RESPONDE_ENQUETE;

INSERT INTO PERGUNTAS (
    PER_DESCRICAO,
    FK_ENQ_CODIGO
)
VALUES
(
    "Qual a frequência de uso de dispositivos móveis?",
    "1"
),
(
    "Qual sua linguagem de programação preferida?",
    "2"
),
(
    "Você utiliza metodologias ágeis no seu time?",
    "3"
);
SELECT * FROM PERGUNTAS;

INSERT INTO RESPOSTAS (
    RES_DESCRICAO,
    RES_CERTA,
    FK_PER_CODIGO
)
VALUES
(
    "Diariamente",
    "S",
    "1"
),
(
    "Semanalmente",
    "N",
    "1"
),
(
    "JavaScript",
    "S",
    "2"
),
(
    "Python",
    "N",
    "2"
),
(
    "Sim, sempre usamos Scrum",
    "S",
    "3"
),
(
    "Não utilizamos nenhuma metodologia ágil",
    "N",
    "3"
);

SELECT * FROM PERGUNTAS;
SELECT * FROM RESPOSTAS;
