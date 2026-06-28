-- Registrar presença do candidato

UPDATE alocacao_candidato
SET presente = TRUE,
    assinou_lista = TRUE,
    data_assinatura = NOW()
WHERE id_inscricao = 1;

-- Inserir respostas do candidato

INSERT INTO resposta (resposta_marcada, id_inscricao, id_questao)
VALUES
('A', 1, 1),
('B', 1, 2),
('C', 1, 3),
('D', 1, 4),
('A', 1, 5);

-- Consultar acertos e erros por prova

SELECT
    i.id_inscricao,
    i.numero_inscricao,
    c.nome AS candidato,
    p.nome AS prova,
    SUM(CASE WHEN q.anulada = TRUE OR r.resposta_marcada = q.gabarito THEN 1 ELSE 0 END) AS acertos,
    SUM(CASE WHEN q.anulada = FALSE AND r.resposta_marcada <> q.gabarito THEN 1 ELSE 0 END) AS erros,
    COUNT(q.id_questao) AS total_questoes,
    ROUND((SUM(CASE WHEN q.anulada = TRUE OR r.resposta_marcada = q.gabarito THEN 1 ELSE 0 END) / COUNT(q.id_questao)) * 100, 2) AS percentual_acertos
FROM resposta r
INNER JOIN inscricao i ON r.id_inscricao = i.id_inscricao
INNER JOIN candidato c ON i.id_candidato = c.id_candidato
INNER JOIN questao q ON r.id_questao = q.id_questao
INNER JOIN prova p ON q.id_prova = p.id_prova
GROUP BY i.id_inscricao, i.numero_inscricao, c.nome, p.id_prova, p.nome;

-- Abrir recurso contra uma questão

INSERT INTO recurso (data_recurso, justificativa, status_recurso, decisao, data_julgamento, id_inscricao, id_questao)
VALUES ('2026-03-10', 'A questão apresenta inconsistência no gabarito.', 'EM_ANALISE', NULL, NULL, 1, 1);

-- Julgar recurso e anular questão

UPDATE recurso
SET status_recurso = 'DEFERIDO',
    decisao = 'Recurso aceito. Questão anulada.',
    data_julgamento = CURDATE()
WHERE id_recurso = 1;

UPDATE questao
SET anulada = TRUE
WHERE id_questao = 1;

