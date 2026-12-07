
CREATE DATABASE sistema_academia;

USE sistema_academia;



CREATE TABLE Aluno (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome_aluno VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL,
    senha VARCHAR(255) NOT NULL,
    status_aluno ENUM('ATIVO', 'INATIVO') NOT NULL
);

CREATE TABLE Servico (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    nome_servico VARCHAR(100) NOT NULL
);

CREATE TABLE Matricula (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    status_matricula ENUM(
        'ATIVA', 'CANCELADA', 'TRANCADA'
    ) NOT NULL,
    dt_inicio DATE NOT NULL,

    idServico INT NOT NULL,
    idAluno INT NOT NULL,

    CONSTRAINT fk_matricula_servico
        FOREIGN KEY (idServico)
        REFERENCES Servico(id_servico),

    CONSTRAINT fk_matricula_aluno
        FOREIGN KEY (idAluno)
        REFERENCES Aluno(id_aluno)
);

CREATE TABLE Pagamento (
    id_pgto INT AUTO_INCREMENT PRIMARY KEY,
    dt_vencimento DATE NOT NULL,
    status_pgto ENUM(
        'PENDENTE', 'PAGO', 'ATRASADO'
    ) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    dt_pagamento DATE NULL,

    idMatricula INT NOT NULL,

    CONSTRAINT fk_pagamento_matricula
        FOREIGN KEY (idMatricula)
        REFERENCES Matricula(id_matricula)
);

CREATE TABLE Acesso_roleta (
    id_roleta INT AUTO_INCREMENT PRIMARY KEY,
    dt_hr_entrada DATETIME NOT NULL,

    idAluno INT NOT NULL,

    CONSTRAINT fk_acesso_aluno
        FOREIGN KEY (idAluno)
        REFERENCES Aluno(id_aluno)
);
