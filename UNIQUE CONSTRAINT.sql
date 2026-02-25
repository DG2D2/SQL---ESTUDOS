SELECT * FROM CarteiraMotorista;

ALTER TABLE CarteiraMotorista
ADD CodigoCNH INT;

UPDATE CarteiraMotorista
SET CodigoCNH = 12345
WHERE ID = 1;

UPDATE CarteiraMotorista
SET CodigoCNH = 67890
WHERE ID = 2;


ALTER TABLE CarteiraMotorista
ALTER COLUMN CodigoCNH INT NOT NULL;

-- Definindo a constraint 'UNIQUE'.
ALTER TABLE CarteiraMotorista
ADD CONSTRAINT CK_CodigoCNH UNIQUE(CodigoCNH);


INSERT INTO CarteiraMotorista(ID, Nome, Idade, CodigoCNH)
VALUES (3, 'Astrid', 22, 12345);
/* 
Aqui o registro não é efetuado e é retornado um aviso:
Violação da restrição UNIQUE KEY 'CK_CodigoCNH'. Não é possível inserir a chave duplicada no objeto 'dbo.CarteiraMotorista'. 
O valor de chave duplicada é (12345).
*/

INSERT INTO CarteiraMotorista(ID, Nome, Idade, CodigoCNH)
VALUES (3, 'Astrid', 22, 54896);
-- Aqui o registro é computado, pois atende às restrições estabelecidas.

---------------------------------------------------------------------------------------------------------------------------------------

-- Anotações
/*
	Precisei realizar os 'updates' antes de definir as restrições 'NOT NULL' e 'UNIQUE' ao campo 'CodigoCNH'
	porque não seria possível defini-las sem que os valores nos registros já existentes não fossem diferentes.
	Se eu tentasse aplicar tais restrições antes de diferenciar os valores eu teria um erro como resultado, pois
	teria tanto valores 'NULL' quanto valores iguais (2 valores null).
*/