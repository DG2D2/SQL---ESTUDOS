SELECT * FROM sales.SalesOrderDetail;


SELECT SpecialOfferID, SUM(UnitPrice) AS "SOMA"
FROM sales.SalesOrderDetail
GROUP BY SpecialOfferID;

SELECT SpecialOfferID, UnitPrice
FROM sales.SalesOrderDetail
WHERE SpecialOfferID = 9;

-- Para saber quantas vezes o 'SpecialOfferID' aparece.
SELECT SpecialOfferID, COUNT(SpecialOfferID) AS "SOMA"
FROM sales.SalesOrderDetail
GROUP BY SpecialOfferID
ORDER BY SOMA;


-- Vamos imaginar que eu queira saber quanto de cada produto foi vendido até hoje.
SELECT ProductID, COUNT(ProductID) AS "Quantidade de Vendas"
FROM sales.SalesOrderDetail
GROUP BY ProductID;


-- Vamos imaginar que eu queira saber a quantidde de vezes que cada nome aparece no banco de dados.
SELECT * FROM person.Person;

SELECT FirstName, COUNT(FirstName) AS "Quantidade de vezes que o nome aparece"
FROM person.Person
GROUP BY FirstName
ORDER BY [Quantidade de vezes que o nome aparece];


-- Na tabela production.Product eu quero saber a média de preço para os produtos que são da cor prata.
SELECT * FROM production.Product;

SELECT Color, AVG(ListPrice) AS "Média de preço dos produtos."
FROM production.Product
WHERE Color = 'Silver'
GROUP BY Color;

-- OBS: Sem o 'WHERE' são retornadas todas as cores.
