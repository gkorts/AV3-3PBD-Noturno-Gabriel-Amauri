INSERT INTO funcionario (nome, cpf, email)
VALUES ('Carlos Souza', '98765432100', 'carlos@keyfalls.com');

UPDATE funcionario
SET email = 'carlos.souza@keyfalls.com'
WHERE id_funcionario = 1;

DELETE FROM funcionario
WHERE id_funcionario = 1;

SELECT *
FROM funcionario;