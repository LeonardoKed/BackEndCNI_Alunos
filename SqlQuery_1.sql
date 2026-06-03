-- Cria o banco se não existir e seleciona
CREATE DATABASE IF NOT EXISTS `AplicationLeoKed`
  DEFAULT CHARACTER SET = utf8mb4
  DEFAULT COLLATE = utf8mb4_unicode_ci;
USE `AplicationLeoKed`;

-- Cria a tabela Alunos
CREATE TABLE IF NOT EXISTS `Alunos` (
  `id_aluno` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nome_completo` VARCHAR(200) NOT NULL,
  `usuario_acesso` VARCHAR(100) NOT NULL,
  `senha_hash` VARCHAR(256) NOT NULL,
  `email_aluno` VARCHAR(200) NOT NULL,
  `observacao` TEXT NULL,
  `data_cadastro` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY `UQ_Alunos_Usuario` (`usuario_acesso`),
  UNIQUE KEY `UQ_Alunos_Email` (`email_aluno`),
  KEY `IX_Alunos_Usuario` (`usuario_acesso`),
  KEY `IX_Alunos_Email` (`email_aluno`)
);


-- Exemplo de inserção para testes
-- ATENÇÃO: NÃO salvar senhas em texto claro em produção — aplique hashing antes de inserir.
INSERT INTO `Alunos` (nome_completo, usuario_acesso, senha_hash, email_aluno, observacao)
VALUES ('Teste Usuario', 'teste', 'senha_em_texto_para_teste', 'teste@exemplo.com', 'Inserção inicial de teste');