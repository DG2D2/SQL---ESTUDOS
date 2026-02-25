-- DESAFIO 1
/* 
Retorne:
BusinessEntityID, Name, PhoneNumberTypeID, PhoneNumber.
*/

SELECT TOP 10 * FROM person.PhoneNumberType;

SELECT TOP 10 * FROM person.PersonPhone;

SELECT pp.BusinessEntityID, pnt.Name, pp.PhoneNumberTypeID, pp.PhoneNumber 
FROM person.PersonPhone AS "pp"
INNER JOIN person.PhoneNumberType AS "pnt" ON pp.PhoneNumberTypeID = pnt.PhoneNumberTypeID

---------------------------------------------------------------------------------------------

-- DESAFIO 2
/*
Retorne:
AdressID, City, StateProvinceID, Nome do estado.*/

SELECT TOP 10 * FROM person.StateProvince;

SELECT TOP 10 * FROM PERSON.Address;

SELECT TOP 10 pa.AddressID, pa.City, psp.StateProvinceID, psp.Name
FROM person.Address AS "pa"
INNER JOIN person.StateProvince AS "psp" ON psp.StateProvinceID = pa.StateProvinceID;