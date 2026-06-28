INSERT INTO candidato (nome, cpf, data_nascimento, email, senha, telefone, endereco)
VALUES ('João Silva', '12345678901', '1995-04-10', 'joao@email.com', '123456', '21999999999', 'Rua A, 100');

UPDATE candidato
SET telefone = '21888888888', endereco = 'Rua B, 200'
WHERE id_candidato = 1;

DELETE FROM candidato
WHERE id_candidato = 1;

SELECT *
FROM candidato;