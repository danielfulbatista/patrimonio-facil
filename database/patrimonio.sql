CREATE DATABASE IF NOT EXISTS patrimonio_facil CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE patrimonio_facil;
CREATE TABLE IF NOT EXISTS equipamentos (
 id INT AUTO_INCREMENT PRIMARY KEY,
 nome VARCHAR(120) NOT NULL,
 categoria VARCHAR(80) NOT NULL,
 patrimonio VARCHAR(40) NOT NULL UNIQUE,
 estado ENUM('Disponível','Emprestado','Manutenção') NOT NULL DEFAULT 'Disponível',
 observacoes TEXT NULL,
 criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS emprestimos (
 id INT AUTO_INCREMENT PRIMARY KEY,
 equipamento_id INT NOT NULL,
 responsavel VARCHAR(120) NOT NULL,
 contato VARCHAR(120) NULL,
 data_retirada DATE NOT NULL,
 data_prevista DATE NOT NULL,
 data_devolucao DATE NULL,
 status ENUM('Ativo','Devolvido') NOT NULL DEFAULT 'Ativo',
 criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_emprestimo_equipamento FOREIGN KEY (equipamento_id) REFERENCES equipamentos(id)
);
INSERT IGNORE INTO equipamentos (nome,categoria,patrimonio,estado,observacoes) VALUES
('Notebook Dell Latitude','Informática','PAT-0001','Disponível','Equipamento de demonstração'),
('Projetor Epson','Audiovisual','PAT-0002','Disponível','Equipamento de demonstração'),
('Tablet Samsung','Informática','PAT-0003','Manutenção','Tela em avaliação');
