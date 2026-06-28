INSERT INTO local_prova (nome_local, cidade, regiao, bairro)
VALUES ('Escola Municipal Central', 'Rio de Janeiro', 'Centro', 'Centro');

UPDATE local_prova
SET bairro = 'Cidade Nova'
WHERE id_local_prova = 1;

DELETE FROM local_prova
WHERE id_local_prova = 1;

SELECT *
FROM local_prova;