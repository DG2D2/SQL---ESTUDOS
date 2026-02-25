-- Retorne o BusinessentityID, nome, sobrenome, e endereço de email.

SELECT * FROM person.Person;

SELECT * FROM person.EmailAddress;

SELECT p.BusinessEntityID, 
p.FirstName, 
p.LastName, 
pe.EmailAddress
FROM person.Person AS "p"
INNER JOIN person.EmailAddress AS "pe" ON p.BusinessEntityID = pe.BusinessEntityID;


/* Vamos imaginar que queremos os nomes dos proddutos e as informações de suas subcategorias.
   Preço, Nome do Produto, Nome da Subcategoria
*/

SELECT * FROM production.Product;

SELECT * FROM production.ProductSubcategory;

SELECT pr.Name, pr.ListPrice, psc.Name AS "Nome da Subcategoria"
FROM production.Product AS "pr"
INNER JOIN production.ProductSubcategory AS "psc" ON pr.ProductSubcategoryID = psc.ProductSubcategoryID;


-- Caso se quiera juntar todas as informações de um atabela com outra sem algum tipo de filtro...
SELECT TOP 10 * FROM person.BusinessEntityAddress;

SELECT TOP 10 * FROM person.Address;

SELECT TOP 10 * 
FROM person.BusinessEntityAddress AS "ba"
INNER JOIN person.Address AS "pa" ON pa.AddressID = ba.AddressID;

