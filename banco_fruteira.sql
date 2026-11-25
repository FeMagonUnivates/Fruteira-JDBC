-- ============================================================
-- FRUTEIRA_JDBC - Banco de dados PostgreSQL
-- ============================================================
--
-- COMO UTILIZAR (pgAdmin):
-- 1. Abra o pgAdmin e conecte ao seu servidor PostgreSQL.
-- 2. Abra o Query Tool conectado ao banco "postgres".
-- 3. Execute SOMENTE o comando da secao 1 para criar o banco.
-- 4. No painel Databases, clique com o botao direito em "mercado"
--    e abra um novo Query Tool conectado ao banco "mercado".
-- 5. Execute todo o conteudo da secao 2.
--
-- ATENCAO:
-- - O banco deve se chamar exatamente: mercado
-- - O arquivo JAR espera PostgreSQL em localhost:5432.
-- - As credenciais configuradas atualmente no projeto sao:
--     usuario: postgres
--     senha:   postgres
-- - O usuario inicial do sistema sera:
--     login: admin
--     senha: admin
--
-- ============================================================
-- SECAO 1 - CRIAR O BANCO
-- Execute este comando conectado ao banco "postgres".
-- Execute apenas uma vez. Se o banco ja existir, pule esta secao.
-- ============================================================

CREATE DATABASE mercado;

-- ============================================================
-- SECAO 2 - TABELAS
-- Conecte-se ao banco "mercado" antes de executar esta secao.
-- ============================================================

CREATE TABLE IF NOT EXISTS produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    preco NUMERIC(10, 2)
);

CREATE TABLE IF NOT EXISTS clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    cpf VARCHAR(14)
);

CREATE TABLE IF NOT EXISTS vendas (
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER,
    produto_id INTEGER,
    quantidade INTEGER,
    CONSTRAINT fk_vendas_cliente
        FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    CONSTRAINT fk_vendas_produto
        FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

CREATE TABLE IF NOT EXISTS usuario (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150),
    login VARCHAR(50) UNIQUE,
    senha_hash CHAR(64)
);

-- ============================================================
-- SECAO 3 - USUARIO INICIAL
-- Cria o acesso admin/admin somente se o login ainda nao existir.
-- O hash e gerado com SHA-256, conforme o codigo Java do projeto.
-- ============================================================

INSERT INTO usuario (nome, login, senha_hash)
VALUES (
    'Administrador',
    'admin',
    encode(sha256('admin'::bytea), 'hex')
)
ON CONFLICT (login) DO NOTHING;

-- ============================================================
-- FIM DO SCRIPT
-- ============================================================
