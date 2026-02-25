-- DATEPART + DESAFIO (AVANÇADO)

SELECT * FROM sales.SalesOrderHeader;

SELECT SalesOrderID, DATEPART(MONTH, OrderDate) AS "Month"
FROM sales.SalesOrderHeader;

SELECT AVG(TotalDue) AS "Média", DATEPART(MONTH, OrderDate) AS "Mês"
FROM sales.SalesOrderHeader
GROUP BY DATEPART(MONTH, OrderDate)
ORDER BY Mês;

SELECT AVG(TotalDue) AS "Média", DATEPART(YEAR, OrderDate) AS "Ano"
FROM sales.SalesOrderHeader
GROUP BY DATEPART(YEAR, OrderDate)
ORDER BY Ano;

SELECT AVG(TotalDue) AS "Média", DATEPART(DAY, OrderDate) AS "Dia"
FROM sales.SalesOrderHeader
GROUP BY DATEPART(DAY, OrderDate)
ORDER BY Dia;
-------------------------------------------------------------------------------------------------------------------

-- DESAFIO
-- Usando o 'DATEPART', traga as seguintes informações de qualquer tabela do banco de dados: Ano e Mês.

SELECT * FROM humanResources.Employee;

SELECT DATEPART(YEAR, HireDate) AS "Ano de Contratação", DATEPART(MONTH, HireDate) AS "Mês de Contratação"
FROM humanResources.Employee
ORDER BY [Ano de Contratação];

-- OBS: Os colchetes na coluna em que estou ordenando são necessários por ter espaço em seu título.