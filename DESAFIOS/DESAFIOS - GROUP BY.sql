-- DESAFIO 1
/* Quantas pessoas tem o mesmo MiddleName agrupadas por MiddleName.*/

SELECT * FROM person.Person;

SELECT MiddleName, COUNT(FirstName) AS "Quntidade de Repetições"
FROM person.Person
GROUP BY MiddleName;
-----------------------------------------------------------------------------------------------------

-- DESAFIO 2
/* Em média, qual a quantidade que cada produto é vendido na loja? */

SELECT * FROM sales.SalesOrderDetail;

SELECT ProductID, AVG(OrderQty) AS "Média de Vendas"
FROM sales.SalesOrderDetail
GROUP BY ProductID;
-----------------------------------------------------------------------------------------------------

-- DESASFIO 3
/* Quais foram as 10 vendas que no total tiveram os maiores valores de venda
por produto do maior para o menor? */

SELECT * FROM sales.SalesOrderDetail;

SELECT TOP 10 ProductID, SUM(LineTotal)
FROM sales.SalesOrderDetail
GROUP BY ProductID
ORDER BY SUM(LineTotal) desc;
-----------------------------------------------------------------------------------------------------


-- DESAFIO 4
/* Quantos produtos e qual a quantidade média de produtos temos cadastrados 
nas ordens de serviço (WorkOrders), agrupando por 'ProductID'. */

SELECT * FROM production.WorkOrder;

SELECT ProductID, COUNT(ProductID) AS "Quantidade", 
AVG(OrderQty) AS "Média"
FROM production.WorkOrder
GROUP BY ProductID;
