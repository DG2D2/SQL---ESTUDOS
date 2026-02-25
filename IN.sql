-- Consultando IDs espécíficos sem o comando 'IN'.
SELECT *
FROM person.Person
WHERE BusinessEntityID = 2 OR BusinessEntityID = 7 OR BusinessEntityID = 13;


-- Com o comando 'IN'.
SELECT * 
FROM person.Person
WHERE BusinessEntityID IN (2, 7, 13);  -- É possível usar o 'NOT' junto com o 'IN'.

