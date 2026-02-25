-- FUNÇÕES MATEMÁTICAS

SELECT * FROM sales.SalesOrderDetail;

-- Para as demias operações basta substituir o sinal.
SELECT UnitPrice + LineTotal
FROM sales.SalesOrderDetail;


SELECT AVG(LineTotal) AS "Média de LineTotal"
FROM sales.SalesOrderDetail;

SELECT SUM(LineTotal) AS "Soma de LineTotal"
FROM sales.SalesOrderDetail;

SELECT MIN(LineTotal) AS "Valor Mínimo de LineTotal"
FROM sales.SalesOrderDetail;

SELECT MAX(LineTotal) AS "Valor Máximo de LineTotal"
FROM sales.SalesOrderDetail;

-- ROUND -> Arredondamento.
SELECT LineTotal, ROUND(LineTotal, 2) AS "LineTotal Arrendondada"
FROM sales.SalesOrderDetail;

-- SQRT -> Raiz Quadrada.
SELECT SQRT(Linetotal)
FROM sales.SalesOrderDetail;





