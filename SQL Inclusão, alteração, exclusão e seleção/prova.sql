INSERT INTO prova (nome, peso, quantidade_questoes, id_cargo)
VALUES ('Português', 2.00, 10, 1);

UPDATE prova
SET peso = 3.00
WHERE id_prova = 1;

DELETE FROM prova
WHERE id_prova = 1;

SELECT *
FROM prova;