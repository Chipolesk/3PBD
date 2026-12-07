-- tabela aluno
  --insercao
INSERT INTO Aluno
(nome_aluno, cpf, email, senha, status_aluno)
VALUES
('Daniel Chipolesk', '12345678901',
 'daniel@gmail.com', 'senhaCriptografadaNoSistema', 'ATIVO');

--alteracao
UPDATE Aluno
SET nome_aluno = 'Daniel Almeida',
    email = 'daniel.almeida@gmail.com',
    status_aluno = 'INATIVO'
WHERE id_aluno = 1;

--exclusao
DELETE FROM Aluno
WHERE id_aluno = 1;

--selecinando todos alunos
SELECT * FROM Aluno;

--selecionando aluno pelo nome
SELECT * FROM Aluno
WHERE nome_aluno = 'Daniel Almeida';

---------------------------

--tabela servico

--insercao
INSERT INTO Servico (nome_servico)
VALUES ('Musculacao');

--alteracao
UPDATE Servico
SET nome_servico = 'Natacao'
WHERE id_servico = 1;


--exclusao
DELETE FROM Servico
WHERE id_servico = 1;


--selecionando todos os servicos
SELECT * FROM Servico;

--selecionando servico pelo id
SELECT * FROM Servico
WHERE id_servico = 1;

-----------------------------

--tabela matricula

--inclusao
INSERT INTO Matricula
(status_matricula, dt_inicio, idServico, idAluno)
VALUES
('ATIVA', '2026-12-07', 1, 1);

--alteracao
UPDATE Matricula
SET status_matricula = 'TRANCADA'
WHERE id_matricula = 1;

--exclusao
DELETE FROM Matricula
WHERE id_matricula = 1;

--selecionando todas matriculas
SELECT * FROM Matricula;

selecionando matricula pelo id
SELECT * FROM Matricula
WHERE id_matricula = 1;

------------------------

--tabela pagamento
  
--inclusao
INSERT INTO Pagamento
(dt_vencimento, status_pgto, valor,
 dt_pagamento, idMatricula)
VALUES
('2027-01-10', 'PENDENTE', 150.00,
 NULL, 1);

--alteracao

UPDATE Pagamento
SET status_pgto = 'PAGO',
    dt_pagamento = '2027-01-08'
WHERE id_pgto = 1;

--exclusao

DELETE FROM Pagamento
WHERE id_pgto = 1;

--selecionando todos os pagamentos
SELECT * FROM Pagamento;

--selecionando pagamento pelo id
SELECT * FROM Pagamento
WHERE id_pgto = 1;

----------------------------

--tabela Acesso_roleta

  --insercao
INSERT INTO Acesso_roleta
(dt_hr_entrada, idAluno)
VALUES
('2026-12-07 08:30:00', 1);

--alteracao

UPDATE Acesso_roleta
SET dt_hr_entrada = '2026-12-07 09:00:00'
WHERE id_roleta = 1;

--exclusao

DELETE FROM Acesso_roleta
WHERE id_roleta = 1;

--selecionando todos os acessos 
SELECT * FROM Acesso_roleta;

--selecionandoo acesso especifico
SELECT * FROM Acesso_roleta
WHERE id_roleta = 1;

