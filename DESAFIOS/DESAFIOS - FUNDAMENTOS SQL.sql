-- DESAFIO 1
/* Quantos produtos cadastrados no sistema custam mais de 1500 dolares? */

SELECT * FROM production.Product;

SELECT COUNT(ListPrice)
FROM production.Product
WHERE ListPrice > 1500;

-- R: 39 produtos.

-------------------------------------------------------------------------------------------------

-- DESAFIO 2
/* Quantas pessoa registradas no sistema iniciam o sobrenome com a letra P? */

SELECT COUNT(LastName)
FROM person.Person
WHERE LastName LIKE 'p%';

-- R: 1187 pessoas.

-------------------------------------------------------------------------------------------------

-- DESAFIO 3
/* Em quantas cidades unicas estão cadatsrados os clientes registrados? */

SELECT * FROM person.Address;

SELECT COUNT (DISTINCT City)
FROM person.Address;

-- R: 575 cidades.

-------------------------------------------------------------------------------------------------

-- DESAFIO 4
/* Quais são as cidades únicas que temos cadastradas no sistema? */

SELECT DISTINCT City
FROM person.Address
ORDER BY City;

-------------------------------------------------------------------------------------------------

-- DESAFIO 5
/* Quantos produtos vermelhos tem o preço entre 500 e 1000 dólares? */

SELECT * FROM production.Product;

SELECT COUNT(*) 
FROM production.Product
WHERE Color = 'red'
AND ListPrice BETWEEN 500 AND 1000;

-------------------------------------------------------------------------------------------------

-- DESAFIO 6
/* Quantos produtos cadastrados tem a palavra 'road' no nome deles? */

SELECT * FROM production.Product;

SELECT COUNT(*)
FROM production.Product
WHERE Name LIKE '%road%';

-- R: 103 produtos.