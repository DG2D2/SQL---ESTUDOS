-- DSAFIO CHECK CONSTRAINT
/*
	Crie duas tabelas e pelo menos duas restrições para cada uma.
*/

CREATE TABLE NomesIniciadosA(
	IDregistro INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	Nome VARCHAR(40) CHECK(Nome LIKE 'A%') NOT NULL,
	DataNascimento DATE NOT NULL
);

SELECT * FROM NomesIniciadosA;

INSERT INTO NomesIniciadosA
VALUES ('Ana', '07-07-2007 00:00:00');

INSERT INTO NomesIniciadosA
VALUES ('Astrid', '07-07-2007 00:00:00');
-- Nos dois 'inserts' acima o registro é computado sem problemas, pois atende à restrição.


INSERT INTO NomesIniciadosA
VALUES ('Lucas', '07-07-2007 00:00:00');
/*
Aqui é retornado um aviso de que a instrução 'INSERT' conclitou com a restrição estabelecida, 
já que o nome não inicia com a letra A.
*/

---------------------------------------------------------------------------------------------------------------------------

CREATE TABLE Aposentados(
	ID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	Nome VARCHAR(40) NOT NULL,
	Sexo VARCHAR(9) NOT NULL,
	Idade INT NOT NULL,
	CONSTRAINT CK_Aposentadoria CHECK(
		(Sexo = 'Masculino' AND Idade >= 70)
		OR
		(Sexo = 'Feminino' AND Idade >= 60)
	)
);

SELECT * FROM Aposentados;

INSERT INTO Aposentados(Nome, Sexo, Idade)
VALUES('Doc Hudson', 'Masculino', 69);
-- Aqui é retornado um aviso de que a instrução INSERT conflitou com a restrição do CHECK 'CK_Aposentadoria'.

INSERT INTO Aposentados(Nome, Sexo, Idade)
VALUES('Doc Hudson', 'Masculino', 70);
-- Aqui funciona corretamente, pois atende à restrição 'CK_Aposentadoria'.

INSERT INTO Aposentados(Nome, Sexo, Idade)
VALUES('Lizzie Staley', 'Feminino', 59);

INSERT INTO Aposentados(Nome, Sexo, Idade)
VALUES('Lizzie Staley', 'Feminino', 60);

---------------------------------------------------------------------------------------------------------------------------------

-- Anotações

/*
Neste desafio eu defini dois tipos de contraints.

- CHECK inline.
O Primeiro é 'inline', ou seja, é uma restrição para apenas uma coluna.

- CHECK na tabela.
O segundo é 'table-level constraint', ou seja, envolve duas ou mais colunas da tabela.
*/