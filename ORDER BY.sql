SELECT * FROM person.Person ORDER BY FirstName asc;

SELECT * FROM person.Person ORDER BY FirstName desc;

SELECT FirstName, LastName FROM person.Person ORDER BY FirstName asc, LastName desc;

-- Desafio 1
/* Obtenha o ID dos 10 produtos mais caros cadastrados no sistema, listando do
mais caro ao mais barato.
*/
SELECT * FROM production.Product;

SELECT TOP 10 ProductID, ListPrice
FROM production.Product
ORDER BY ListPrice desc;

----------------------------------------------------------------------------------

-- Desafio 2
/* Otenha o nome e número dos produtos que tem o ID entre 1~4.*/

SELECT TOP 4 Name, ProductNumber
FROM production.Product
ORDER BY ProductID asc;

-- OBS: Neste caso, sem o 'ORDER BY' o resultado da consulta é o mesmo.