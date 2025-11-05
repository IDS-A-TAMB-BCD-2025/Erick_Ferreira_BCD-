CREATE DATABASE IF NOT EXISTS ALUGUEL_PRODUTOS;
USE ALUGUEL_PRODUTOS;

CREATE TABLE IF NOT EXISTS CLIENTE(
	CLIENTE_ID INTEGER AUTO_INCREMENT PRIMARY KEY,
    EMAIL VARCHAR (255) NOT NULL,
    CPF VARCHAR (14)NOT NULL,
    NOME VARCHAR (255)NOT NULL, 
    TELEFONE VARCHAR (15) NOT NULL
);

CREATE TABLE IF NOT EXISTS PRODUTO(
	PRODUTO_ID INTEGER AUTO_INCREMENT PRIMARY KEY,
    NOME VARCHAR (255) NOT NULL,
    DESCRICAO VARCHAR (500) NOT NULL,
    PRECO DECIMAL NOT NULL,
    QTD_DISPONIVEL INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS ALUGUEL(
	ALUGUEL_ID INTEGER AUTO_INCREMENT PRIMARY KEY,
    DATA_ALUGUEL DATE NOT NULL,
    DATA_DEVOLUCAO DATE NOT NULL,
    VALOR_TOTAL DECIMAL NOT NULL,
    FK_CLIENTE_ID INTEGER NOT NULL,
    FK_PRODUTO_ID INTEGER NOT NULL,
    FOREIGN KEY (FK_CLIENTE_ID) REFERENCES CLIENTE (CLIENTE_ID) ON DELETE CASCADE,
    FOREIGN KEY (FK_PRODUTO_ID) REFERENCES PRODUTO (PRODUTO_ID) ON DELETE CASCADE
);

-- DML - LINGUAGEM DE MANIPULAÇÃO   
-- INSERT - INSERIR  

INSERT INTO CLIENTE (EMAIL, TELEFONE, CPF, NOME )
VALUES ("Email@gmail.com", "19999999999","123456789", "leo");

-- SELECT - SELECIONAR 
SELECT * FROM CLIENTE;

INSERT INTO CLIENTE (EMAIL, TELEFONE, CPF, NOME )
VALUES ("erick.d.nascimento@aluno.senai.br", "19992897658","48960419842", "Erick");

INSERT INTO CLIENTE (EMAIL, TELEFONE, CPF, NOME )
VALUES ("erick.d.nascimento@aluno.senai.br", "19992897658","22222262626", "Erick");

SELECT * FROM CLIENTE;

-- INSERIR PRODUTOS

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("MacBook M4","Notebook Apple",4789.90,5 );

SELECT * FROM PRODUTO;

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("MacBook M4 1TB","Notebook Apple",4789.90,5 );

SELECT * FROM PRODUTO;

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("iPhone 15 Pro","Smartphone Apple",7299.00,12);

SELECT * FROM PRODUTO;

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("Galaxy S24 Ultra","Smartphone Samsung",6599.90,8);

SELECT * FROM PRODUTO;

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("PlayStation 5","Console Sony",4299.00,15);

SELECT * FROM PRODUTO;

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("Xbox Series X","Console Microsoft",3899.00,10);

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("Dell XPS 13","Notebook Dell",5899.90,6);

SELECT * FROM PRODUTO;

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("Kindle Paperwhite","Leitor de eBooks Amazon",699.00,20);

SELECT * FROM PRODUTO;

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("GoPro Hero 12","Câmera de Ação",2599.00,9);

SELECT * FROM PRODUTO;

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("Monitor LG UltraWide","Monitor 34 polegadas",2199.90,7);

SELECT * FROM PRODUTO;

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("Apple Watch Ultra 2","Relógio Inteligente",5899.00,4);

SELECT * FROM PRODUTO;

INSERT INTO PRODUTO (NOME, DESCRICAO, PRECO, QTD_DISPONIVEL)
VALUES ("AirPods Pro 2","Fones sem fio Apple",1899.00,14);

SELECT * FROM PRODUTO;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        3,
                        2
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        10,
                        1
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        3,
                        2
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        10,
                        3
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        12,
                        4
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        11,
                        5
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        4,
                        6
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        7,
                        7
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        10,
                        8
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        9,
                        9
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        8,
                        10
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        13,
                        9
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        14,
                        8
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        4,
                        7
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        1,
                        6
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        3,
                        5
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        4,
                        2
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        5,
                        3
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        3,
                        2
					);
                    
SELECT * FROM ALUGUEL;

INSERT INTO ALUGUEL (	DATA_ALUGUEL,
						DATA_DEVOLUCAO, 
                        VALOR_TOTAL,
                        FK_CLIENTE_ID,
                        FK_PRODUTO_ID)
VALUES 				(	"2025-09-24",
						"2025-10-01",
                        7890,
                        1,
                        2
					);
                    
SELECT * FROM ALUGUEL;
SELECT * FROM PRODUTO;

-- ATUALIZAR IM REGISTRO (UPDATE)
UPDATE	PRODUTO
SET		PRECO= 3500
WHERE	PRODUTO_ID = 1;

UPDATE	PRODUTO
SET		PRECO= 5000
WHERE	PRODUTO_ID = 2;

UPDATE	PRODUTO
SET		PRECO= 10000
WHERE	PRODUTO_ID = 8;

UPDATE	PRODUTO
SET		PRECO= 12000
WHERE	PRODUTO_ID = 6;

UPDATE	PRODUTO
SET		QTD_DISPONIVEL= 3500
WHERE	PRODUTO_ID = 1;

UPDATE	PRODUTO
SET		QTD_DISPONIVEL= 2
WHERE	PRODUTO_ID = 4;

UPDATE	PRODUTO
SET		QTD_DISPONIVEL= 90
WHERE	PRODUTO_ID = 4;

UPDATE	PRODUTO
SET		QTD_DISPONIVEL= 35
WHERE	PRODUTO_ID = 9;

UPDATE	PRODUTO
SET		QTD_DISPONIVEL= 390
WHERE	PRODUTO_ID = 8;

UPDATE CLIENTE
SET EMAIL = "cliente1@email.com"
WHERE CLIENTE_ID = 1;

UPDATE CLIENTE
SET EMAIL = "cliente2@email.com"
WHERE CLIENTE_ID = 2;

UPDATE CLIENTE
SET EMAIL = "cliente3@email.com"
WHERE CLIENTE_ID = 3;

UPDATE CLIENTE
SET EMAIL = "cliente4@email.com"
WHERE CLIENTE_ID = 4;

UPDATE CLIENTE
SET EMAIL = "cliente5@email.com"
WHERE CLIENTE_ID = 5;

UPDATE CLIENTE
SET EMAIL = "cliente6@email.com"
WHERE CLIENTE_ID = 6;

UPDATE CLIENTE
SET EMAIL = "cliente7@email.com"
WHERE CLIENTE_ID = 7;

UPDATE CLIENTE
SET EMAIL = "cliente8@email.com"
WHERE CLIENTE_ID = 8;

UPDATE CLIENTE
SET EMAIL = "cliente9@email.com"
WHERE CLIENTE_ID = 9;

UPDATE CLIENTE
SET EMAIL = "cliente10@email.com"
WHERE CLIENTE_ID = 10;

UPDATE CLIENTE
SET EMAIL = "cliente11@email.com"
WHERE CLIENTE_ID = 11;

UPDATE CLIENTE
SET EMAIL = "cliente12@email.com"
WHERE CLIENTE_ID = 12;

UPDATE CLIENTE
SET EMAIL = "cliente13@email.com"
WHERE CLIENTE_ID = 13;

UPDATE CLIENTE
SET EMAIL = "cliente14@email.com"
WHERE CLIENTE_ID = 14;

UPDATE ALUGUEL
SET DATA_DEVOLUCAO = "cliente14@email.com"
WHERE ALUGUEL_ID = 14;

UPDATE ALUGUEL
SET DATA_DEVOLUCAO = "2025-12-01"
WHERE ALUGUEL_ID = 1;

UPDATE ALUGUEL
SET DATA_DEVOLUCAO = "2025-12-05"
WHERE ALUGUEL_ID = 2;

UPDATE ALUGUEL
SET DATA_DEVOLUCAO = "2025-12-10"
WHERE ALUGUEL_ID = 3;

UPDATE ALUGUEL
SET DATA_DEVOLUCAO = "2025-12-12"
WHERE ALUGUEL_ID = 4;

UPDATE ALUGUEL
SET DATA_DEVOLUCAO = "2025-12-15"
WHERE ALUGUEL_ID = 5;

UPDATE ALUGUEL
SET DATA_DEVOLUCAO = "2025-12-18"
WHERE ALUGUEL_ID = 6;

UPDATE ALUGUEL
SET DATA_DEVOLUCAO = "2025-12-22"
WHERE ALUGUEL_ID = 7;

UPDATE ALUGUEL
SET DATA_DEVOLUCAO = "2025-12-28"
WHERE ALUGUEL_ID = 8;

SELECT * FROM ALUGUEL;
SELECT * FROM PRODUTO;
SELECT * FROM CLIENTE;

-- APAGAR UM REGISTRO (DELETE)
DELETE FROM CLIENTE
WHERE 		CLIENTE_ID = 1;

DELETE FROM PRODUTO
WHERE 		PRODUTO_ID = 3;

DELETE FROM ALUGUEL
WHERE		ALUGUEL_ID  = 5;

SELECT * FROM CLIENTE;

SELECT *
FROM 	CLIENTE
WHERE	CLIENTE_ID = 2;

SELECT	NOME,
		PRECO
FROM 	PRODUTO
WHERE	PRODUTO_ID = 3




