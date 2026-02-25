-- SUBQUERY (SUBSELECT) (AVANÇADO)

-- Monte um relatório de todos os produtos cadastrados que tem o preço de venda acima da média.

SELECT * FROM production.Product;

-- De maneira separada seria o seguinte:
/*SELECT AVG(ListPrice)
FROM production.Product;

SELECT * FROM production.Product
WHERE ListPrice > 438.66;
*/
-- Porém, se eu somar ou subtrair valores o valor da média utilizado na consulta (438.66 no caso) não servirá mais.
-- Então, ao utilizar subqueryes eu torno a consulta dinâmica...

SELECT * FROM production.Product
WHERE ListPrice > (SELECT AVG(ListPrice) FROM production.Product);

-- Retornando o nome dos funcionários que tem o cargo de 'Design Engineer'.

-- Sem subquery.
SELECT * FROM person.Person
WHERE BusinessEntityID IN (5, 6, 15);

SELECT * FROM humanResources.Employee
WHERE JobTitle = 'Design Engineer';

-- Com subquery.
SELECT BusinessEntityID, FirstName
FROM person.Person
WHERE BusinessEntityID IN (
	SELECT BusinessEntityID 
	FROM humanResources.Employee 
	WHERE JobTitle = 'Design Engineer');

-------------------------------------------------------------------------------------------------------

-- EXTRA -> Obtendo o mesmo resultado ustilizando o 'INNER JOIN'.

SELECT pp.BusinessEntityID, pp.FirstName
FROM person.Person AS "pp"
INNER JOIN humanResources.Employee AS "hre" 
ON pp.BusinessEntityID = hre.BusinessEntityID
WHERE JobTitle = 'Design Engineer';

-- OBS 1: O 'AND' no lugar do 'WHERE' também funciona.
/* OBS 2: Incluindo o 'Plano de Execução Real' (Ctrl+M) pode-se saber qual query gasta mais tempo para trazer o resultado, 
   o que pode afetar em sua escolha de uso.
*/

