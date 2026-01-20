
-- Criação da tabela de vendas de jogos
-- Tipos definidos com base no dicionário de dados do dataset

CREATE TABLE IF NOT EXISTS games_sales (
    img VARCHAR(255),
    title VARCHAR(255),
    console VARCHAR(50),
    genre VARCHAR(50),
    publisher VARCHAR(100),
    developer VARCHAR(100),
    critic_score DECIMAL(3,1),
    total_sales DECIMAL(5,2),
    na_sales DECIMAL(5,2),
    jp_sales DECIMAL(5,2),
    pal_sales DECIMAL(5,2),
    other_sales DECIMAL(5,2),
    release_date DATE,
    last_update DATE
);
