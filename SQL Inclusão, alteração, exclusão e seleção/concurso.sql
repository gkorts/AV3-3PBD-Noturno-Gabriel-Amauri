INSERT INTO concurso (nome, tipo_concurso, data_abertura_inscricao, data_fechamento_inscricao, status)
VALUES ('Concurso Público KeyFalls 2026', 'MUNICIPAL', '2026-01-10', '2026-02-10', 'INSCRICOES_ABERTAS');

UPDATE concurso
SET status = 'INSCRICOES_FECHADAS'
WHERE id_concurso = 1;

DELETE FROM concurso
WHERE id_concurso = 1;

SELECT *
FROM concurso;