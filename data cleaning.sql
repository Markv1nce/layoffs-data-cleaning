-- STEP 1: REMOVE ALL DUPS

-- CREATE TABLE staging_layoffs LIKE layoffs;

-- SELECT * FROM layoffs;

-- SELECT * FROM staging_layoffs;

-- INSERT INTO staging_layoffs
-- SELECT * FROM layoffs;

-- WITH duplicate_cte AS (
-- SELECT *, ROW_NUMBER() OVER(PARTITION BY 
-- company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
-- )row_num FROM staging_layoffs)

-- select * from duplicate_cte
-- WHERE row_num > 1;

-- -- CREATE TABLE `staging_layoffs2` (
-- --   `company` text,
-- --   `location` text,
-- --   `industry` text,
-- --   `total_laid_off` int DEFAULT NULL,
-- --   `percentage_laid_off` text,
-- --   `date` text,
-- --   `stage` text,
-- --   `country` text,
-- --   `funds_raised_millions` int DEFAULT NULL,
-- --   `row_num` int
-- -- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
-- INSERT INTO staging_layoffs2
-- SELECT *, ROW_NUMBER() OVER(PARTITION BY 
-- company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
-- )row_num FROM staging_layoffs;

-- DELETE FROM staging_layoffs2
-- WHERE row_num > 1;

-- SELECT * FROM staging_layoffs2;

-- ----------------------------
-- STEP 2: STANDARDIZE THE DATE
-- UPDATE staging_layoffs2
-- SET company = TRIM(company);

-- SELECT * FROM staging_layoffs2;

-- SELECT distinct industry
-- FROM staging_layoffs2
-- ORDER BY 1;

-- UPDATE staging_layoffs2
-- SET industry = 'Crypto'
-- WHERE industry = 'CryptoCurrency';

-- SELECT DISTINCT country, TRIM(TRAILING '.' FROM country) FROM staging_layoffs2
-- order by 1;

-- UPDATE staging_layoffs2
-- SET country = TRIM(TRAILING '.' FROM country);

-- SELECT DISTINCT country FROM staging_layoffs2
-- order by 1;

-- UPDATE staging_layoffs2
-- SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

-- SELECT * FROM staging_layoffs2;

-- ALTER TABLE staging_layoffs2
-- MODIFY COLUMN `date` DATE;


-- --------------------------------
-- STEP 3 NULL VALUES OR BLANK VALUES

-- SELECT * FROM staging_layoffs2;

-- SELECT * FROM staging_layoffs2
-- WHERE total_laid_off IS NULL
-- AND percentage_laid_off IS NULL;

-- SELECT * FROM staging_layoffs2
-- WHERE industry IS NULL 
-- OR industry = '';

-- SELECT * FROM staging_layoffs2
-- WHERE company = 'Airbnb';

-- UPDATE staging_layoffs2
-- SET industry = NULL
-- WHERE industry = '';


-- SELECT * FROM staging_layoffs2
-- WHERE industry = '';

-- UPDATE staging_layoffs2 as t1
-- JOIN staging_layoffs2 as t2
-- 	ON t1.company = t2.company
-- SET t1.industry = t2.industry
-- WHERE t1.industry is null
-- and t2.industry is not null;

-- SELECT * FROM staging_layoffs2
-- WHERE company = 'Airbnb';
    
-- ------------------------------
-- STEP 4: REMOVE ANY COLUMNS

-- SELECT * FROM staging_layoffs2
-- WHERE total_laid_off IS NULL
-- AND percentage_laid_off IS NULL;

-- DELETE FROM staging_layoffs2
-- WHERE total_laid_off IS NULL
-- AND percentage_laid_off IS NULL;

-- SELECT COUNT(row_num) FROM staging_layoffs2;

-- -- AFTER THIS 1995 DATA IS ONLY HERE THE ORIGINAL DATA COUNT IS 2361

-- SELECT * FROM staging_layoffs2;

-- ALTER TABLE staging_layoffs2
-- DROP COLUMN row_num;


-- THE DATA CLEANING IS COMPLETE.

