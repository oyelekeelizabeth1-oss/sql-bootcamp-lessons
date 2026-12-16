-- Explore the original dataset
SELECT *
FROM layoffs;

-- STEPS TO FOLLOW WHEN CLEANING DATA--
-- Remove Duplicates --
-- Standardize the Data --
-- Null Values or blank values --
-- Remove Unnecessary Columns  or Rows --


-- Create a staging table to work with a copy of the original data--
CREATE TABLE layoffs_staging
LIKE layoffs;

-- Check the newly created staging table
SELECT *
FROM layoffs_staging;

-- Copy the original data into the staging table--
INSERT layoffs_staging
SELECT *
FROM layoffs;

-- Initially check for possible duplicates using selected columns
SELECT *,
ROW_NUMBER () OVER (
PARTITION BY company, industry, total_laid_off, percentage_laid_off, `date`)  AS row_num
FROM layoffs_staging;


-- Use a CTE to identify duplicates using all columns in the dataset
WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER () OVER (
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, 
country, funds_raised_millions)  AS row_num
FROM layoffs_staging
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1; 

-- Check the records for a specific company
SELECT *
FROM layoffs_staging
WHERE company = 'Casper' ;

-- Remove duplicate records identified by the CTE
WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER () OVER (
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, 
country, funds_raised_millions)  AS row_num
FROM layoffs_staging
)
DELETE
FROM duplicate_cte
WHERE row_num > 1; 

-- Create a second staging table with an additional row_num column

 CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


SELECT *
FROM layoffs_staging2
WHERE row_num > 1; 

-- Populate the table and assign row numbers to identify duplicates
INSERT INTO layoffs_staging2 
SELECT *,
ROW_NUMBER () OVER (
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, 
country, funds_raised_millions)  AS row_num
FROM layoffs_staging; 

-- Remove duplicate records from the second staging table
DELETE
FROM layoffs_staging2
WHERE row_num > 1; 

-- Check the cleaned staging table

SELECT *
FROM layoffs_staging2; 

-- Standardizing data --

-- Check company names for unwanted spaces
SELECT company, (TRIM(company))
FROM layoffs_staging2;

-- Remove unwanted spaces from company names
 UPDATE layoffs_staging2
 SET company = TRIM(company);

-- Check the unique industry entries for inconsistencies
 SELECT DISTINCT industry
FROM layoffs_staging2
;

-- Standardise industry entries that begin with Crypto
UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

-- Check country names for unwanted trailing full stops
SELECT DISTINCT country, TRIM( TRAILING '.' FROM country)
FROM layoffs_staging2
ORDER BY 1;

-- Remove trailing full stops from United States entries
UPDATE layoffs_staging2
SET country = TRIM( TRAILING '.' FROM country)
WHERE country LIKE 'United States%' ;

-- Check the date column before converting its data type
SELECT `date`
FROM layoffs_staging2;

-- Convert the date values into the DATE format
UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, ' %m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;

-- Null and blank values--

-- Check for records with missing layoff figures
SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

-- Replace blank industry values with NULL
UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

-- Identify records with missing industry information

SELECT *
FROM layoffs_staging2
WHERE industry IS NULL
OR industry = '';

-- Check Bally's records to investigate missing industry values
SELECT *
FROM layoffs_staging2
WHERE company LIKE 'Bally%';

-- Compare records from the same company to find available industry values

SELECT t1.industry, t2.industry
FROM layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company = t2.company
    WHERE (t1.industry IS NULL OR t1.industry = '')
    AND t2.industry IS NOT NULL;

	-- Populate missing industry values using matching company records
    
    UPDATE layoffs_staging2 t1
    JOIN layoffs_staging2 t2
		ON t1.company = t2.company
	SET t1.industry = t2.industry
    WHERE t1.industry IS NULL 
    AND t2.industry IS NOT NULL;
    
 -- Check the updated staging table   
SELECT *
FROM layoffs_staging2;

-- Recheck records with missing layoff figures before removing them
SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

-- Remove records where both layoff figures are missing

DELETE
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

-- Review the final cleaned dataset
SELECT *
FROM layoffs_staging2;

-- Remove the row_num column used during duplicate identification
ALTER TABLE layoffs_staging2
DROP COLUMN row_num;

SELECT *
FROM layoffs_staging2;
