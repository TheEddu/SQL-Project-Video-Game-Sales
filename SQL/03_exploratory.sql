
-- Quantos jogos existem no dataset?
SELECT COUNT(*) AS total_games
FROM games_sales;

-- Distribuição de jogos por plataforma
SELECT
    console,
    COUNT(*) AS total_games
FROM games_sales
GROUP BY console
ORDER BY total_games DESC;

-- Quantidade de jogos por titulo
SELECT
    title,
    COUNT(*) AS total_games
FROM games_sales
GROUP BY title
ORDER BY total_games DESC;

-- Ranking por vendas
SELECT
    title,
    MAX(total_sales) AS sales
FROM games_sales
GROUP BY title
ORDER BY sales DESC;

-- Top 10 de vendas
SELECT
    title,
    MAX(total_sales) AS sales
FROM games_sales
GROUP BY title
LIMIT 10;