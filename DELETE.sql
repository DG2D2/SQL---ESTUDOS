SELECT * FROM Canal;

INSERT INTO Canal(Nome, DataCriacao)
VALUES
	('Canal Teste', GETDATE()),
	('Canal Teste 2', GETDATE());

DELETE FROM Canal
WHERE CanalID = 8;

-- OBS: Caso não hjaa um filtro (WHERE) especificando onde deve ser aplicado o 'DELETE' toda a tabela será apagada.