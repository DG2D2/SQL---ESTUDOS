SELECT * FROM person.Address;

-- Concatenando todas as informações de endereço.
SELECT AddressID, CONCAT(AddressLine1, ', ', City, ', ', StateProvinceID) AS 'Endereço'
FROM person.Address
ORDER BY AddressID;

-- Fiz esta consulta só para tirar a ',' entre o número e o nome da rua em 'AddressLine1'.
SELECT AddressID, CONCAT(REPLACE(AddressLine1, ',', ''), ', ', City, ', ', StateProvinceID) AS 'Endereço'
FROM person.Address
ORDER BY AddressID;

