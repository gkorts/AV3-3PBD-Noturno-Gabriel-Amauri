INSERT INTO pedido_isencao (data_pedido, status_pedido, data_resultado, justificativa_resultado, id_inscricao)
VALUES ('2026-01-12', 'EM_ANALISE', NULL, NULL, 1);

UPDATE pedido_isencao
SET status_pedido = 'DEFERIDO', data_resultado = '2026-01-18', justificativa_resultado = 'Pedido aprovado.'
WHERE id_pedido_isencao = 1;

DELETE FROM pedido_isencao
WHERE id_pedido_isencao = 1;

SELECT *
FROM pedido_isencao;