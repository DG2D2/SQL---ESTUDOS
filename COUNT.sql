SELECT COUNT(*) FROM person.Person;

SELECT COUNT(title) FROM person.Person;

SELECT COUNT(DISTINCT title) FROM person.Person;

-- Desafio 1
/*Quantos produtos cadastrados temos em nossa tabela de produtos?*/
SELECT COUNT(*) FROM production.Product;
-- R: 504 prodtos.
----------------------------------------------------------------------------------

-- Desafio 2
/*Quantos tamanhos de produtos temos cadastrados em nossa tabela?*/
SELECT * FROM production.Product;
SELECT COUNT(Size) FROM production.Product;

-- R: 211 tamanhos.
----------------------------------------------------------------------------------

-- Desafio 3
/*Quantos tamanhos diferentes de produtos temos cadastrados em nossa tabela?*/
SELECT COUNT(DISTINCT Size)
FROM production.Product;

-- R: 18 tamanhos diferentes.