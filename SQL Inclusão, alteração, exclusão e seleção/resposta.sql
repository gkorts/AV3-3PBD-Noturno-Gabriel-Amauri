INSERT INTO resposta (resposta_marcada, id_inscricao, id_questao)
VALUES ('A', 1, 1);

UPDATE resposta
SET resposta_marcada = 'B'
WHERE id_resposta = 1;

DELETE FROM resposta
WHERE id_resposta = 1;

SELECT *
FROM resposta;