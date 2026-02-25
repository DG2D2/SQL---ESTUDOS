-- Retorna o padrão especificado antes do '%', não tendo restrições para o que vem depois.
SELECT *
FROM person.Person
WHERE FirstName LIKE 'ovi%';	


-- Retorna o padrão especificado depois do '%', não tendo restrições para o que vem antes.
SELECT *
FROM person.Person
WHERE FirstName LIKE '%to';


-- Retorna o padrão especificado entre do '%', não tendo restrições para o que vem antes ou depois.
SELECT *
FROM person.Person
WHERE FirstName LIKE '%vi%';


-- Retornando apenas 1 caractere antes do '%' que precede o padrão estabelecido.
SELECT *
FROM person.Person
WHERE FirstName LIKE '%ra_';

/* OBS: O número de '_' pode ser maior que 1, ou seja, se forem 2 '_' o bd 
retornará dois caracteres depois do padrão estabelecido.*/

-- Retornando apenas 1 caractere antes do '%' que sucede o padrão estabelecido.
SELECT *
FROM person.Person
WHERE FirstName LIKE '_ra%';

/* OBS: O número de '_' pode ser maior que 1, ou seja, se forem 2 '_' o bd 
retornará dois caracteres antes do padrão estabelecido.*/