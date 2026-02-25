-- Quias pessoas tem um cartão de crédito registrado?

SELECT * FROM person.Person;

SELECT * FROM sales.PersonCreditCard;

SELECT *  
FROM person.Person AS "pp"
INNER JOIN sales.PersonCreditCard AS "pc" 
ON pp.BusinessEntityID = pc.BusinessEntityID
ORDER BY pp.BusinessEntityID;

/*INNER JOIN: 19.118 linhas.
  O 'INNER JOIN' retorna apenas os resultados que existem em ambas as tebaelas,
  o que significa que ele não retorna todos os dados. Aqui no caso eu sei quantas pessoas
  tem o cartão registrado, mas não sei quantas não tem.*/


SELECT *
FROM person.Person AS "pp"
LEFT JOIN sales.PersonCreditCard AS "pc" 
ON pp.BusinessEntityID = pc.BusinessEntityID
ORDER BY pp.BusinessEntityID;
-- LEFT JOIN: 19.972 linhas. 

SELECT 19972 - 19118
--  19.972 - 19.118 = 854 -> Pessoas que não tem o cartão registardo.

SELECT *
FROM person.Person AS "pp"
LEFT JOIN sales.PersonCreditCard AS "pc" 
ON pp.BusinessEntityID = pc.BusinessEntityID
WHERE pc.BusinessEntityID IS NULL
ORDER BY pp.BusinessEntityID;

-- Com o 'WHERE' eu consigo trazer como resultado as pessoas que não tem o cartão de crétido registrado.