-- Retorne todos os endereços que estão no estado de 'Alberta'. Pode trazer todas as informações.

SELECT * FROM person.Address;

SELECT * FROM person.StateProvince;


SELECT *
FROM person.Address
WHERE StateProvinceID IN (
	SELECT StateProvinceID
	FROM person.StateProvince
	WHERE Name = 'Alberta');