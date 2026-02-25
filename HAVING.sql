-- Filtrando os nomes no sistema que tem o número de ocorrências maior que 10.
SELECT FirstName, COUNT(FirstName)  
FROM person.Person
GROUP BY FirstName
HAVING COUNT(FirstName) > 10;

-- Quais produtos que no total de vendas estão entre 162k e 500k?
SELECT * FROM sales.SalesOrderDetail;

SELECT ProductID, SUM(LineTotal) AS "Total"
FROM sales.SalesOrderDetail
GROUP BY ProductID
HAVING SUM(LineTotal) BETWEEN 162000 AND 500000;

/* Quais os nomes no sistema tem uma ocorrência maior que 10 vezes, 
porém somente onde o título é 'Mr'. */

SELECT * FROM person.Person;

SELECT FirstName, COUNT(FirstName) AS "Quantidade"
FROM person.Person
WHERE Title = 'Mr.'
GROUP BY FirstName
HAVING COUNT(FirstName) > 10;


