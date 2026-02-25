-- DESAFIO UNIQUE CONSTRAINT
-- Crie duas novas tabelas e defina campos com valores únicos.

-- Tabela 1.
CREATE TABLE Alunos(
	AlunoID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	Nome VARCHAR(40) NOT NULL,
	Email VARCHAR(30) NOT NULL UNIQUE,
	CPF CHAR(11) NOT NULL UNIQUE
);

INSERT INTO Alunos(Nome, Email, CPF)
VALUES ('Walter White', 'ww@gmail.com', 12345678910)

INSERT INTO Alunos(Nome, Email, CPF)
VALUES ('Skyler White', 'skyler@gmail.com', 10987654321)
-- Os dois registros acima são comuptados sem problemas, pois atendem às restrições.

INSERT INTO Alunos(Nome, Email, CPF)
VALUES ('Walter Júnior', 'ww@gmail.com', 12345678910)
/* 
Aqui o registro não é efetuado e é retornado um aviso:
Violação da restrição UNIQUE KEY 'UQ__Alunos__A9D105347906FB30'. Não é possível inserir a chave duplicada no objeto 'dbo.Alunos'. 
O valor de chave duplicada é (12345678910).

Se o CPF fosse diferente mas o email não, seria retornado o mesmo aviso porém com o valor do email como sendo duplicado.
*/

SELECT * FROM Alunos;
--------------------------------------------------------------------------------------------------------------------------------------------

-- Tabela 2.
CREATE TABLE Funcionarios(
	FuncionarioID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	Nome VARCHAR (40) NOT NULL,
	Setor VARCHAR(40) NOT NULL,
	RF VARCHAR(30) NOT NULL UNIQUE,
	EmailEmpresarial VARCHAR(30) NOT NULL UNIQUE
);


INSERT INTO Funcionarios(Nome, Setor, RF, EmailEmpresarial)
VALUES ('Rúbens', 'Recursos Humanos', 'x4567', 'rubens@interprise.com');

INSERT INTO Funcionarios(Nome, Setor, RF, EmailEmpresarial)
VALUES ('Amanda', 'Recursos Humanos', 'x4568', 'amanda@interprise.com');
-- Os dois registros acima são comuptados sem problemas, pois atendem às restrições.


INSERT INTO Funcionarios(Nome, Setor, RF, EmailEmpresarial)
VALUES ('Carlos', 'TI', 'x4567', 'carlos@interprise.com');
/*
Aqui o registro não é efetuado e é retornado um aviso:
Violação da restrição UNIQUE KEY 'UQ__Funciona__321537CB0E9B07CA'. Não é possível inserir a chave duplicada no objeto 'dbo.Funcionarios'. 
O valor de chave duplicada é (x4567).

Se o RF fosse diferente mas o email não, seria retornado o mesmo aviso porém com o valor do email como sendo duplicado.
*/

SELECT * FROM Funcionarios;



