# 📚 Estudos de SQL - Criação de Tabelas

Este repositório contém meus estudos de SQL, começando pela **criação de tabelas**.  
Vou documentando todos os comandos que aprendo, com exemplos e explicações.

---

## 📝 Estrutura das Tabelas

### 1️⃣ Tabela `alunos`

```sql
CREATE TABLE alunos (
    id INT PRIMARY KEY AUTO_INCREMENT, -- Identificador único
    nome VARCHAR(50) NOT NULL,         -- Nome do aluno
    idade INT,                         -- Idade do aluno
    nota_portugues DECIMAL(5,2),       -- Nota de português
    bolsa BOOLEAN DEFAULT FALSE        -- Indica se tem bolsa
);

CREATE TABLE usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,   -- Identificador único do usuário
    nome VARCHAR(50) NOT NULL,           -- Nome do usuário
    email VARCHAR(100) NOT NULL UNIQUE,  -- Email do usuário (único)
    senha VARCHAR(255) NOT NULL,         -- Senha (criptografada)
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Data de criação
);

🚀 Próximos passos

Adicionar exemplos de:

INSERT INTO (inserção de dados)

SELECT (consultas simples e complexas)

JOIN (INNER, LEFT, RIGHT, FULL)

GROUP BY, HAVING, ORDER BY

Atualizações e exclusões (UPDATE, DELETE)
