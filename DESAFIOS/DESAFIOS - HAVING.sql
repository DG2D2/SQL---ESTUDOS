-- DESAFIO 1
/* Estamos querendo identificar as províncias (stateProvinceID) com o maior número de 
cadastros no sistema, então é preciso encontrar quais províncias estão resgistradas mais que 1000 vezes. */

SELECT * FROM person.Address;

SELECT StateProvinceID, COUNT(StateProvinceID) AS "Quantidade de repetições"
FROM person.Address
GROUP BY StateProvinceID
HAVING COUNT(StateProvinceID) > 1000
----------------------------------------------------------------------------------------------------------------

-- DESAFIO 2
/* Tratando-se de uma multiacional os gerentes querem saber quias produtos (ProductID) não
estão trazendo em média no mínimo 1 milhão em total de vendas (LineTotal).*/

SELECT * FROM sales.SalesOrderDetail;

SELECT ProductID, AVG(LineTotal) AS "Média de Vendas"
FROM sales.SalesOrderDetail
GROUP BY ProductID
HAVING AVG(LineTotal) < 1000000
ORDER BY ProductID;