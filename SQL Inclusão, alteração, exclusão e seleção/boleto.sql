INSERT INTO boleto (valor, data_emissao, data_vencimento, codigo_barras, status_pagamento, id_inscricao)
VALUES (80.00, '2026-01-10', '2026-01-20', '001900000000000000001', 'PENDENTE', 1);

UPDATE boleto
SET status_pagamento = 'PAGO'
WHERE id_boleto = 1;

DELETE FROM boleto
WHERE id_boleto = 1;

SELECT *
FROM boleto;