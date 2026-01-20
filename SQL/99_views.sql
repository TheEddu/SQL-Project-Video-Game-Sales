

CREATE VIEW V_sales_by_region AS
SELECT
    title,
    console,
    na_sales,
    jp_sales,
    pal_sales,
    other_sales,
    total_sales
FROM games_sales;

SELECT *
FROM V_sales_by_region
ORDER BY total_sales DESC
LIMIT 10;


