
-- Quantos registros possuem nota de crítica ausente?
SELECT COUNT(*) AS missing_critic_score
FROM games_sales
WHERE critic_score IS NULL;

-- Existem jogos onde a soma regional difere do total global?
SELECT
    title,
    total_sales,
    (na_sales + jp_sales + pal_sales + other_sales) AS regional_sum
FROM games_sales
WHERE ABS(
    total_sales - (na_sales + jp_sales + pal_sales + other_sales)
) > 0.01;

-- Verificações desse tipo são importantes para garantir a integridade dos dados e identificar possíveis problemas na coleta ou no carregamento dos dados.
-- Por exemplo, valores ausentes podem indicar falhas na entrada de dados, enquanto discrepâncias nas somas podem apontar para erros de cálculo ou inconsistências na origem dos dados.
-- Para lidar com isso na vida real é importante definir regras claras de validação e limpeza de dados antes de utilizá-los para análises ou relatórios.
