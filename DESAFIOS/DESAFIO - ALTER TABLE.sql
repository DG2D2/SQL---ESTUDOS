-- DESAFIO - ALTER TABLE
/*
	Criar uma tabela nova com três colunas e depois:

	1 - Alerar o tipo de uma coluna;
	2 - Renomear uma coluna;
	3 - Renomear a tabela criada.
*/

CREATE TABLE Aula(
	AulaID INT IDENTITY(1,1) PRIMARY KEY,
	Materia CHAR(20) NOT NULL,
	Duracao INT NOT NULL
);

SELECT * FROM Aula;
-- OBS: Após a mudança do nome da tabela esta consulta torna-se ineficaz.

-- 1
ALTER TABLE Aula
ALTER COLUMN Materia VARCHAR(20);

-- 2
EXEC SP_RENAME 'Aula.Materia', 'Disciplina', 'COLUMN';

-- 3
EXEC SP_RENAME 'Aula', 'Aulas';

SELECT * FROM Aulas;