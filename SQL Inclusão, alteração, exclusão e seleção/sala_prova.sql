INSERT INTO sala_prova (numero_sala, capacidade, id_local_prova, id_concurso, id_cargo, id_funcionario)
VALUES ('101', 40, 1, 1, 1, 1);

UPDATE sala_prova
SET capacidade = 45
WHERE id_sala_prova = 1;

DELETE FROM sala_prova
WHERE id_sala_prova = 1;

SELECT *
FROM sala_prova;