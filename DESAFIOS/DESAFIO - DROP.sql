-- DESAFIO - DROP
/*
	1 - Crie uma tabela.
	2 - Adicione registros na tabela.
	3 - Exclua apenas os registros da tabela.
	4 - Exclua a tabela.
*/

-- 1
CREATE TABLE Alunos(
	Nome VARCHAR(40)
)

SELECT * FROM Alunos;
--------------------------------------------------------

-- 2
INSERT INTO Alunos(Nome)
VALUES 
	('Ana'),
	('Bianca'),
	('Carlos'),
	('Davi'),
	('Eduarda');

SELECT * FROM Alunos;
--------------------------------------------------------

-- 3
TRUNCATE TABLE Alunos;

SELECT * FROM Alunos;
--------------------------------------------------------

-- 4
DROP TABLE Alunos;

SELECT * FROM Alunos;