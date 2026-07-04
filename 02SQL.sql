select * from layoff ;

-- 1. Which industries experienced the highest total layoffs between 2020 and 2026?
SELECT industry, sum(number_laid_off) as total_laid_off, count(company) as Companies
FROM layoff
GROUP BY industry
ORDER BY total_laid_off DESC;

-- 2. Which companies have laid off employees multiple times, and how many employees have they laid off in total?
SELECT company, count(*) as times_laid_off, sum(number_laid_off) as total_laid_off
FROM layoff
GROUP BY company
ORDER BY times_laid_off DESC, total_laid_off DESC;

-- 3. Which countries have been most affected by layoffs, and what percentage of global layoffs do they represent?
WITH country_laid_off as (
SELECT hq_country, sum(number_laid_off) as total_laid_off
FROM layoff
GROUP BY hq_country
)

SELECT hq_country, ROUND((total_laid_off/sum(total_laid_off) OVER())*100,2) as percent_laid_off
FROM country_laid_off
ORDER BY percent_laid_off desc;

-- 4. How have layoffs changed year-over-year?
WITH LAD AS(
SELECT year, SUM(number_laid_off) as y_layoff FROM layoff 
GROUP BY year
ORDER BY year
)
SELECT year,y_layoff as yearly_lay_off,SUM(y_layoff) OVER(ORDER BY y_layoff) as Rolling_Total FROM LAD;

WITH LAD AS(
SELECT year, SUM(number_laid_off) as y_layoff FROM layoff 
GROUP BY year
ORDER BY year
)
SELECT y1.year as `from`,y1.y_layoff, y2.year `to`,y2.y_layoff, (y2.y_layoff-y1.y_layoff)/y1.y_layoff*100 as `growth%`
FROM LAD y1 JOIN LAD y2 
ON y1.year+1=y2.year;

-- 5. Which companies reduced the highest percentage of their workforce?
SELECT company,company_size_est, number_laid_off, percentage_of_workforce FROM layoff
ORDER BY percentage_of_workforce DESC
LIMIT 20;

-- 6. Which industries are most dependent on layoffs as a restructuring strategy?
SELECT industry, count(*) as times_laidoff, 
ROUND(avg(number_laid_off),0) as avg_laidoff, ROUND(avg(percentage_of_workforce),0) as avg_p, 
ROUND(avg(percentage_of_workforce),0)*count(*) as `Layoff_dependency_index`
FROM layoff 
GROUP BY industry
ORDER BY `Layoff_dependency_index` DESC;

/*Layoff Dependency Index is a custom metric combining the average percentage of workforce 
-laid off with the frequency of layoff events. It estimates how consistently an industry uses layoffs 
as a restructuring strategy while normalizing for company size.
 */
 
 
 -- 8. What are the Top 5 industries in each country based on total layoffs?
 WITH indus_layoff as(
SELECT hq_country, industry, 
sum(number_laid_off) AS total_laid_off
FROM layoff
GROUP BY hq_country, industry
),

rnk as(
SELECT *, DENSE_RANK() OVER(PARTITION BY hq_country ORDER BY total_laid_off) AS ran
FROM indus_layoff
)
SELECT * FROM rnk
WHERE ran<=5
ORDER BY hq_country, ran;

-- 9. Which months and quarters consistently record the highest layoffs?
SELECT `quarter`, SUM(number_laid_off) as total_layoff, count(*) as times_layoff
FROM layoff
GROUP BY `quarter`
ORDER BY total_layoff DESC;

SELECT `month`, SUM(number_laid_off) as total_layoff, count(*) as times_layoff
FROM layoff
GROUP BY `month`
ORDER BY total_layoff DESC;

-- 10. Which companies are "High Risk" based on repeated layoffs?
SELECT company, count(*) as times_laidoff, ROUND(avg(percentage_of_workforce),0) as avg_p, 
ROUND(avg(percentage_of_workforce),0)*count(*) as `Layoff_dependency_index`, 
ROUND(avg(number_laid_off),0) as avg_laidoff
FROM layoff 
GROUP BY company
ORDER BY `Layoff_dependency_index` DESC;


DESCRIBE layoff



