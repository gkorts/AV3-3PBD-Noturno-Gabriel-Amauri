INSERT INTO cargo (nome, descricao, quantidade_vagas, salario, id_concurso)
VALUES ('Assistente Administrativo', 'Cargo administrativo de nível médio', 20, 2500.00, 1);

UPDATE cargo
SET quantidade_vagas = 25, salario = 2700.00
WHERE id_cargo = 1;

DELETE FROM cargo
WHERE id_cargo = 1;

SELECT *
FROM cargo;