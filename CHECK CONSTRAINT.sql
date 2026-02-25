CREATE TABLE CarteiraMotorista(
	ID INT NOT NULL,
	Nome VARCHAR(40) NOT NULL,
	Idade INT CHECK(Idade >= 18)
);

SELECT * FROM CarteiraMotorista;

INSERT INTO CarteiraMotorista(ID, Nome, Idade)
VALUES (1, 'Ragnar', 18);

INSERT INTO CarteiraMotorista(ID, Nome, Idade)
VALUES (1, 'Bjorn', 17);
/* Aqui é retornado um aviso, não um erro, um aviso de que a instrução 'INSERT' conflitou com
   a restrição 'CHECK' estabelecida na criação da tabela 'CarteiraMotorista', o que está satisfatório,
   pois indica que a restrição funciona.
*/

INSERT INTO CarteiraMotorista(ID, Nome, Idade)
VALUES (1, 'Bjorn', 19);