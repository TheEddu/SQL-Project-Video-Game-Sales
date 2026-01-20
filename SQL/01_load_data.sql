
-- Carga dos dados a partir de CSV usando LOCAL INFILE
-- Arquivo disponibilizado via volume Docker

LOAD DATA LOCAL INFILE '/data/games_sales.csv'
INTO TABLE games_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Esse passo precisou ser tomado