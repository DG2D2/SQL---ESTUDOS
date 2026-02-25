-- ALTER TABLE -> Usado para alterar a estrutura de uma tabela.
/*
O 'ALTER TABLE' permite:
- Add, Remover, ou alterar uma coluna;
- Setar valores padrões para uma coluna;
- Add ou Remover restrições de colunas;
- Renomer uma tabela 
*/

SELECT * FROM Canal;

ALTER TABLE Canal
ADD Instagram VARCHAR(20);

-- Para alterar o nome e apenas o nome de uma coluna (não altera tipo de dado):
EXEC SP_RENAME 'Canal.Nome', 'Nome do Canal', 'COLUMN';

-- Para laterar o nome de uma tabela:
EXEC SP_RENAME 'Canal', 'Canais';

SELECT * FROM Canais;





