INSERT INTO recurso (data_recurso, justificativa, status_recurso, decisao, data_julgamento, id_inscricao, id_questao)
VALUES ('2026-03-10', 'A questão possui mais de uma alternativa correta.', 'EM_ANALISE', NULL, NULL, 1, 1);

UPDATE recurso
SET status_recurso = 'DEFERIDO', decisao = 'Recurso aceito. Questão anulada.', data_julgamento = '2026-03-15'
WHERE id_recurso = 1;

DELETE FROM recurso
WHERE id_recurso = 1;

SELECT *
FROM recurso;