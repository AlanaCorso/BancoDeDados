-- Resolução

-- Implementação SQL

-- 1. Criação do Banco de Dados

-- Criação do banco de dados
CREATE DATABASE eventos_bd;

-- Seleciona o banco de dados
USE eventos_bd

-- 2. Criação das Tabelas

-- Tabela de palestrantes
CREATE TABLE palestrantes (
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(100) NOT NULL,
especialidades VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE
);


-- Tabela de eventos
CREATE TABLE eventos (
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
titulo VARCHAR(200) NOT NULL,
data_evento DATE NOT NULL,
local VARCHAR(200) NOT NULL,
capacidade INT NOT NULL DEFAULT 50,
palestrante_id INT
);


-- Tabela de inscrições
CREATE TABLE inscricoes (
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
nome_participante VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL,
data_inscricao TIMESTAMP NOT NULL CURRENT_TIMESTAMP,  -- CURRENT_TIMESTAMP data e hora automáticos
presente TINYINT(1), -- OU presente BOLEAN DEFAULT FALSE
evento_id INT
);

-- Conexão de eventos e palestrantes
ALTER TABLE eventos
ADD CONSTRAINT fk_eventos_palestrantes
FOREIGN KEY (palestrante_id) REFERENCES palestrantes(id);

-- Conexão inscricoes e eventos
ALTER TABLE inscricoes
ADD CONSTRAINT fk_inscricoes_eventos
FOREIGN KEY (evento_id) REFERENCES eventos(id);

-- 3. Inserção de Dados Iniciais

-- Inserir palestrantes
INSERT INTO palestrantes (nome, especialidades, email)
VALUES ('Maria Silva', 'especialista em Inteligência Artificial', 'maria@exemplo.com');

INSERT INTO palestrantes (nome, especialidades, email)
VALUES ('João Santos', 'especialista em Marketing Digital', 'joao@exemplo.com');


-- Inserir eventos
INSERT INTO eventos (titulo, data_evento, local, capacidade, palestrante_id)
VALUES ('Workshop de IA', '2023-11-15', 'Auditório Principal', 100, 1);

INSERT INTO eventos (titulo, data_evento, local, capacidade, palestrante_id)
VALUES ('Conferência de Marketing', '2023-12-10', 'Sala de Convenções', 200, 2);


-- Inserir algumas inscrições
INSERT INTO inscricoes (nome_participante, email, data_inscricao, presente, evento_id)
VALUE ('Carlos Oliveira', 'carlos@email.com', '2025-10-10 10:00:06', 1, 1);

INSERT INTO inscricoes (nome_participante, email, data_inscricao, presente, evento_id)
VALUE ('Ana Souza', 'ana@email.com', '2025-10-10 10:00:07', 1, 1);

INSERT INTO inscricoes (nome_participante, email, data_inscricao, presente, evento_id)
VALUE (' Bruno Lima', 'bruno@email.com', '2025-10-10 10:00:08', 1, 2);

