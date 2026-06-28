INSERT INTO inscricao (numero_inscricao, data_inscricao, status_inscricao, id_candidato, id_cargo, id_concurso)
VALUES ('202600001', NOW(), 'PENDENTE', 1, 1, 1);

UPDATE inscricao
SET status_inscricao = 'CONFIRMADA'
WHERE id_inscricao = 1;

DELETE FROM inscricao
WHERE id_inscricao = 1;

SELECT *
FROM inscricao;