--funcionalidade de matricular o aluno online
--vejo quais servicos estao disponiveis
SELECT *
FROM Servico;

--cadastro o aluno
INSERT INTO Aluno
(nome_aluno, cpf, email, senha, status_aluno)
VALUES
('Joao Silva', '12345678901',
 'joao@email.com', '123456', 'ATIVO');

--realizo a matricula dele
INSERT INTO Matricula
(status_matricula, dt_inicio, idServico, idAluno)
VALUES
('ATIVA', CURDATE(), 1, 1);

--registro o pagamento do aluno
INSERT INTO Pagamento
(dt_vencimento, status_pgto, valor, dt_pagamento, idMatricula)
VALUES
('2026-12-07', 'PAGO', 150.00, CURDATE(), 1);

----------------------

--controlando a entrada e saida das roletas

--verifico se a matricula do aluno está ativa
SELECT *
FROM Matricula
WHERE idAluno = 1
AND status_matricula = 'ATIVA';

--registro a entrada do aluno
INSERT INTO Acesso_roleta
(dt_hr_entrada, dt_hr_saida, idAluno)
VALUES
(NOW(), NULL, 1);

--registro saída

UPDATE Acesso_roleta
SET dt_hr_saida = NOW()
WHERE id_roleta = 1
AND dt_hr_saida IS NULL;
