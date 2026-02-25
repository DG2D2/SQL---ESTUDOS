INSERT INTO Canal(Nome, DataCriacao)
VALUES('My First Chanel', GETDATE());
-- OBS: GETDATE -> Para pegar a data atual.

INSERT INTO Canal(Nome, DataCriacao)
VALUES
	('My Chamical Romance', '15-09-2001 00:00:00'),
	('As It Is', '17-02-2012 00:00:00');


INSERT INTO Video(Nome, Duracao, CanalID)
VALUES
	('My First Video', 480, 1),
	('Helena', 210, 5),
	('The Stigma [Boys Dont Cry]', 215, 6);


SELECT * FROM Canal;
SELECT * FROM Video;