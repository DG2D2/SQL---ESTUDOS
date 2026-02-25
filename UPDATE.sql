SELECT * FROM Canal;

UPDATE Canal
SET ContagemInscritos = 1000;
-- OBS: Sem definir uma condição 'WHERE' altera-se todas as linhas da coluna.

UPDATE Canal
SET ContagemInscritos = 5000000
WHERE CanalID = 5;
----------------------------------------------------------------------------------------

SELECT * FROM Video;

UPDATE Video
SET Vizualizacoes = 100000
WHERE VideoID = 1;

UPDATE Video
SET Vizualizacoes = 266000000
WHERE VideoID = 2;

UPDATE Video
SET Vizualizacoes = 4400000
WHERE VideoID = 3;








