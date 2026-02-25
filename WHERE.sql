/* WHERE
Sintaxe: SELECT coluna1, coluna2 FROM tabela WHERE condicao;
*/

SELECT * FROM person.Person WHERE LastName = 'Miller' AND FirstName = 'Anna';


-- Convenção de conculta onde cada comando é separado por linha.
SELECT * 
FROM production.Product 
WHERE Color = 'Black' OR Color = 'Blue';

SELECT *
FROM production.Product
WHERE ListPrice > 1500 AND ListPrice < 5000;

SELECT *
FROM production.Product
WHERE color <> 'Red';

----------------------------------------------------------------------------------------------------------------------
/*A equipe de produção de produtos precisa do nome de todas as peças que pesam
mais que 500kg mas não mais que 700kg para inspeção.*/

SELECT Name, ProductNumber, Weight 
FROM production.Product
WHERE Weight > 500 AND Weight < 700;
----------------------------------------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------------------------------------
/*Foi pedido pelo Marketing uma relação de todos os empregados que são casados e assalariados.*/

SELECT *
FROM humanResources.Employee
WHERE MaritalStatus = 'M' AND SalariedFlag = 1;
----------------------------------------------------------------------------------------------------------------------

-----------------------------'-----------------------------------------------------------------------------------------
/*Um usuário chamado Peter Krebs está devendo um pagamento, consiga o email dele
para que possamos enviar uma cobrança.*/

SELECT * FROM person.Person WHERE FirstName = 'Peter' AND LastName = 'Krebs';

SELECT * 
FROM person.EmailAddress 
WHERE BusinessEntityID = 26;
----------------------------------------------------------------------------------------------------------------------