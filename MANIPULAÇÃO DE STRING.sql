-- Operações em String (AVANÇADO)

SELECT * FROM person.Person;

-- Para concatenar.
SELECT CONCAT(FirstName,' ', LastName)
FROM person.Person;

-------------------------------------------------------------------------------------------------------------------------------------------------

-- Para deixar tudo maiúsculo ou minúsculo.
SELECT UPPER(FirstName), LOWER(FirstName)
FROM person.Person;

-------------------------------------------------------------------------------------------------------------------------------------------------

-- Para saber o tamanho da string.
SELECT FirstName, LEN(FirstName) AS "Tamanho da String"
FROM person.Person;

-------------------------------------------------------------------------------------------------------------------------------------------------

-- Substring -> Para extrair 'pedaços' de uma string, passando por parâmetro a partir de onde e quantos caracteres se deseja extrair.
SELECT FirstName, SUBSTRING(FirstName, 1, 4)
FROM person.Person;

-------------------------------------------------------------------------------------------------------------------------------------------------

SELECT * FROM production.Product;

/*
REPLACE -> Serve para substituir parte de uma string. Para isso é passado por parâmetro a coluna que vai sofrer a alteração, 
o elemento a ser substituído, e o elemento que substituirá.
*/

SELECT ProductNumber, REPLACE(ProductNumber, '-', ' | ')
FROM production.Product;

SELECT ProductNumber, REPLACE(ProductNumber, '-', ' |||||||||| ')
FROM production.Product;
