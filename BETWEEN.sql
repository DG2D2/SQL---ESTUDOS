SELECT * 
FROM production.Product
WHERE ListPrice	NOT BETWEEN 1000 AND 1500;

SELECT * 
FROM humanResources.Employee
WHERE HireDate BETWEEN '2009/01/01' AND '2010/12/31'
ORDER BY HireDate;

