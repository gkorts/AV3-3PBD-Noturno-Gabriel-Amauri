INSERT INTO alocacao_candidato (presente, assinou_lista, data_assinatura, id_inscricao, id_sala_prova)
VALUES (FALSE, FALSE, NULL, 1, 1);

UPDATE alocacao_candidato
SET presente = TRUE, assinou_lista = TRUE, data_assinatura = NOW()
WHERE id_alocacao = 1;

DELETE FROM alocacao_candidato
WHERE id_alocacao = 1;

SELECT *
FROM alocacao_candidato;