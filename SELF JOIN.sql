--SELECT coluna1
--FROM tabela AS x, tabela AS y
--WHERE condição

-- Retorne todos os clientes que moram na mesma reguião.
SELECT * FROM dbo.Customers;

SELECT x.ContactName, x.Region, y.ContactName, y.Region
FROM dbo.Customers AS "x", dbo.Customers AS "y"
WHERE x.Region = y.Region;


/* Retorne o nome e data de contratação de todos os funcionários que foram contratados no mesmo ano. */

SELECT * FROM Employees;

SELECT a.FirstName, a.HireDate, b.FirstName, b.HireDate
FROM Employees AS "a", Employees AS "b"
WHERE DATEPART(YEAR, a.HireDate) = DATEPART(YEAR, b.HireDate);


/* Retornando o nome e data de contratação de todos os funcionários que foram contratados
   no mesmo ano, mas retornando apenas um ano específico. */

SELECT FirstName, HireDate
FROM Employees
WHERE DATEPART(YEAR, HireDate) = 1993;
