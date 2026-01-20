
-- Vendas globais por gênero
SELECT
    genre,
    SUM(total_sales) AS global_sales
FROM games_sales
GROUP BY genre
ORDER BY global_sales DESC;


-- Média de vendas globais por jogo, por plataforma
SELECT
    console,
    ROUND(AVG(total_sales), 2) AS avg_sales
FROM games_sales
GROUP BY console
ORDER BY avg_sales DESC;


