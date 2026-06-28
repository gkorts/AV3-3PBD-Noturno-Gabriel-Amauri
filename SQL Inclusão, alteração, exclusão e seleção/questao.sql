INSERT INTO questao (numero_questao, gabarito, anulada, id_prova)
VALUES (1, 'A', FALSE, 1);

UPDATE questao
SET gabarito = 'B'
WHERE id_questao = 1;

DELETE FROM questao
WHERE id_questao = 1;

SELECT *
FROM questao;