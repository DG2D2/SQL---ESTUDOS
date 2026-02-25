SELECT TOP 10 sum(LineTotal) AS "Soma"
FROM sales.SalesOrderDetail;

SELECT TOP 10 MIN(LineTotal) AS "Valor Mínimo"
FROM sales.SalesOrderDetail;

SELECT TOP 10 MAX(LineTotal) AS "Valor Máximo"
FROM sales.SalesOrderDetail;

SELECT TOP 10 AVG(LineTotal) AS "Média"
FROM sales.SalesOrderDetail;