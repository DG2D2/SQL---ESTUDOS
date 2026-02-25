-- Selecione o ProductID, Name, ProductNumber onde exista 'Chain' e 'Decal' no nome.

SELECT ProductID, Name, ProductNumber
	FROM production.Product
	WHERE Name LIKE '%Chain%'

UNION

SELECT ProductID, Name, ProductNumber
	FROM production.Product
	WHERE Name LIKE '%Decal%';
---------------------------------------------------------------------------------------------

SELECT * FROM person.Person;

SELECT FirstName, Title, MiddleName
FROM person.Person
WHERE Title = 'Mr.'
UNION 
SELECT FirstName, Title, MiddleName
FROM person.Person
WHERE MiddleName = 'A';
---------------------------------------------------------------------------------------------
