

-- Quais são os 10 jogos mais vendidos do dataset?

-- Selecionar o titulo e vendas totais ordenando por vendas totais limitado para 10
SELECT 
    title,
    total_sales
FROM games_sales
ORDER BY total_sales DESC
LIMIT 10;




-- Qual console possui o maior número de jogos lançados?

-- selcionar o console e contar o total de jogos em cada console.
SELECT
    console,
    count(*) AS total_games
FROM games_sales
GROUP BY console
ORDER BY total_games DESC;




-- Qual gênero possui mais jogos cadastrados?

-- Selecionar o genero e contar o total de jogos de cada genero.
SELECT
    genre,
    count(*) AS total_games
FROM games_sales
GROUP BY genre
ORDER BY total_games DESC;



-- Qual publisher lançou mais jogos?

-- Selecionar as publisher e contar o total de jogos delas
SELECT
    publisher,
    count(*) AS total_games
FROM games_sales
GROUP BY publisher
ORDER BY total_games DESC;



-- Qual é a média de vendas globais dos jogos?

-- Selecionar a média de todo o conteudo de vendas totais
SELECT
    AVG(total_sales) AS "Média de vendas global"
FROM games_sales;



-- Quais jogos venderam mais de 10 milhões de cópias globalmente?

-- Selecionar titulo e vendas totais somente dos jogos que venderam acima de 10M
SELECT 
    title,
    total_sales
FROM games_sales
WHERE total_sales > 10;


-- Qual console teve maior volume total de vendas globais?

-- Selecionar console e a soma das vendas totais desse console
SELECT
    console,
    SUM(total_sales) AS total_sales
FROM games_sales
GROUP BY console
ORDER BY total_sales DESC;



-- Quantos jogos foram lançados após 2015?

-- Calcular o total de jogos do dataset, somente depois de 2015

SELECT
    count(*) AS total_games
FROM games_sales
WHERE YEAR(release_date) > 2015;


-- Quais gêneros têm vendas globais acima da média geral?

-- Selecionar o genero e o total de vendas desse genero especifico. 
-- Agrupar por genero, considerando somente o que estiver acima do calculo da media geral

SELECT
    genre,
    SUM(total_sales) AS genre_sales
FROM games_sales
GROUP BY genre
HAVING genre_sales >
    (SELECT AVG(total_sales) FROM games_sales);


-- Quais jogos possuem nota da crítica acima de 9?

-- Selecionar titulo e nota da critica somente se a nota for maior ou igual a 9

SELECT
    title,
    critic_score
FROM games_sales
WHERE critic_score >= 9
ORDER BY critic_score DESC;


-- Quais plataformas tiveram maior impacto no mercado global?

-- Selecionar console e a soma das vendas totais.
-- Limitando também o top 5

SELECT
    console,
    SUM(total_sales) AS total_sales
FROM games_sales
GROUP BY console
ORDER BY total_sales DESC
LIMIT 5;

-- Existem gêneros mais fortes no Japão do que no Ocidente?

-- Selecionar genero
SELECT
    genre,
    -- somar as vendas do genero no Japão
    SUM(jp_sales) AS jp_total,
    -- somar as vendas do ocidente
    SUM(na_sales + pal_sales) AS west_total
FROM games_sales
GROUP BY genre
-- verificar se as vendas no Japão foram maiores que no ocidente 
HAVING jp_total > west_total
ORDER BY jp_total DESC;
-- (Com isso, foi possivel concluir que o genero de Visual Novel é muito forte no Japão, mas desconhecido no ocidente)


-- Quais jogos venderam acima da média global do dataset?

-- verificar a média global
-- comparar com a média de cada jogo

-- Seleciona titulo, console e vendas totais (informações do jogo)
SELECT
    title,
    console,
    total_sales
-- da tabela game_sales
FROM games_sales
-- onde as vendas totais são maiores que a média.
WHERE total_sales > -- A média é calculada...
    -- seleciona a média das vendas totais tabela game_sales
    (SELECT AVG(total_sales) FROM games_sales)
-- ordena pelas vendas totais de modo decrescente
ORDER BY total_sales DESC;



-- Quais publishers têm o portfólio mais diversificado em gêneros?

-- verificar quantos generos cada publisher tem
-- exibir o pódio

-- Seleciona o publisher
SELECT 
    publisher,
    -- conta quantos generos distintos cada publisher tem
    COUNT(DISTINCT genre) AS total_genres
    -- da tabela game_sales
    FROM games_sales
    -- agrupa por publisher
    GROUP BY publisher
    -- ordena pelo total de generos começando do mais alto
    ORDER BY  total_genres DESC;


-- A nota da crítica tem correlação visível com vendas globais?

-- procurar jogos com nota baixa e venda alta
-- procurar jogos com nota alta e venda baixa

-- Caso 1: nota baixa, venda alta
-- Seleciona titulo, critica e vendas
SELECT
    title,
    critic_score,
    total_sales
    -- da tabela games_score
FROM games_sales
-- onde a nota da critica é menor ou igual a 5
WHERE critic_score <= 5
    -- e as vendas totais maiores que 5
    AND total_sales >= 5
-- e ordenar pelas vendas totais em ordem decrescente
ORDER BY total_sales DESC;


-- Caso 2: nota alta, venda baixa
-- Seleciona titulo, critica e vendas
SELECT
    title,
    critic_score,
    total_sales
    -- da tabela games_score
FROM games_sales
-- onde a nota da critica é maior ou igual a 8
WHERE critic_score >= 8
    -- e as vendas totais menores que 1
    AND total_sales <= 1
-- e ordenar pela nota da critica em ordem decrescente
ORDER BY critic_score DESC;




-- Quais consoles dependem mais de poucos jogos “blockbusters”?

-- procurar consoles com menos jogos
-- quais desses jogos venderam muito

SELECT 
    console,
    COUNT(*) AS total_games,
    MAX(total_sales) AS best_seller
FROM games_sales
GROUP BY console;


-- Qual foi o console mais mal sucedido em vendas?

-- procurar as vendas de todos os consoles
-- exibir a menor

SELECT 
    console,
    SUM(total_sales) AS total_sales
FROM games_sales
GROUP BY console
ORDER BY total_sales ASC;


-- Qual foi o console mais bem sucedidos em vendas?

-- procurar as vendas de todos os consoles
-- exibir a maior

SELECT 
    console,
    SUM(total_sales) AS total_sales
FROM games_sales
GROUP BY console
ORDER BY total_sales DESC
LIMIT 10;


-- Qual o top 5 generos mais populares?

-- Selecionar o genero, somar as vendas totais do genero, agrupando por genero.
-- Ordenar pelos mais altos

SELECT
    genre,
    SUM(total_sales) AS global_sales
FROM games_sales
GROUP BY genre
ORDER BY global_sales DESC
LIMIT 5;


-- Qual o top 5 generos menos populares?

-- Selecionar o genero, somar as vendas totais do genero, agrupando por genero.
-- Ordenar pelos mais baixos

SELECT
    genre,
    SUM(total_sales) AS global_sales
FROM games_sales
GROUP BY genre
ORDER BY global_sales ASC
LIMIT 5;


