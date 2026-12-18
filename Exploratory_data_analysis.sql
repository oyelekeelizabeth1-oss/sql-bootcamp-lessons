-- Exploratory Data Analysis --

-- First, I want to look at the cleaned dataset and see what I am working with.
SELECT *
SELECT *
FROM layoffs_staging2;
--Easier queries
-- Check for the number and percentgae of layoffs
SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging2;
-- Check for companies that laid off 100% employees
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;


-- Which companies had the highest number of layoffs?
-- I grouped the records by company and added up their total layoffs to see which companies were most affected.

SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

-- I want to find the earliest and latest dates recorded.
SELECT MIN(`date`), MAX(`date`)
FROM layoffs_staging2;

-- Check total laid off for each industry
SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;


-- By countries
SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;

-- How many layoffs were recorded each year?
-- I used YEAR() to group the records by year and calculate the total layoffs.
SELECT YEAR (`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR (`date`)
ORDER BY 1 DESC;

-- By stages

SELECT stage, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY stage
ORDER BY 2 DESC;

--I also want to look at the total layoffs by company again before moving into the monthly analysis.
SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

-- How many layoffs were recorded each month?
-- I used SUBSTRING() to extract the year and month from the date column.
-- This allows me to group the layoffs by month instead of looking at individual dates.

	SELECT SUBSTRING(`date`,1,7) AS `MONTH`,SUM(total_laid_off)
    FROM layoffs_staging2
    WHERE SUBSTRING(`date`,1,7) IS NOT NULL
    GROUP BY `MONTH`
    ORDER BY 1  ASC;

-- Now I want to calculate the rolling total of layoffs over the months.
-- I used a CTE to first calculate the total layoffs for each month.
-- Then I used SUM() OVER() to keep adding the monthly totals together.
    WITH Rolling_Total AS
    (
    SELECT SUBSTRING(`date`,1,7) AS `MONTH`,SUM(total_laid_off) AS total_off
    FROM layoffs_staging2
    WHERE SUBSTRING(`date`,1,7) IS NOT NULL
    GROUP BY `MONTH`
    ORDER BY 1  ASC
    )
    SELECT `MONTH`, total_off 
    ,SUM(total_off) OVER(ORDER BY`MONTH`) AS rolling_total
    FROM Rolling_Total;


-- Looking at the total layoffs by company again before breaking them down by year.
SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

-- This helps me compare the layoffs recorded for individual companies across different years.

SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
ORDER BY 3 DESC;

-- I want to find the top five companies with the highest layoffs for each year.
-- First, I used a CTE to calculate the total layoffs for each company by year.
-- Then I used DENSE_RANK() to rank the companies within each year.
-- PARTITION BY makes the ranking start again for each year.

WITH Company_Year (company, years, total_laid_off) AS 
(
SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
), Company_Year_Rank AS
(SELECT *, 
DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS Ranking
FROM Company_Year
WHERE years IS NOT NULL
)
SELECT *
FROM Company_Year_Rank
WHERE Ranking <= 5
; 
