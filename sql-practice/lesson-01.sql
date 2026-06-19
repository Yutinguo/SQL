-- SQL Day 1: 岗位数据分析复习
-- 运行前建议先执行：
-- .headers on
-- .mode column

-- 1. 看岗位表前 5 行
SELECT *
FROM jobs
LIMIT 5;

-- 2. 只看你最关心的列
SELECT title, city, salary_min_k, salary_max_k, job_type
FROM jobs;

-- 3. 筛选上海岗位
SELECT title, city, salary_min_k, salary_max_k
FROM jobs
WHERE city = '上海';

-- 4. 筛选最低薪资 >= 10K 的岗位
SELECT title, city, salary_min_k, salary_max_k
FROM jobs
WHERE salary_min_k >= 10;

-- 5. 筛选既要求 SQL 又要求 Python 的岗位
SELECT title, city, salary_min_k, salary_max_k
FROM jobs
WHERE requires_sql = 1
  AND requires_python = 1;

-- 6. 按最高薪资从高到低排序
SELECT title, city, salary_min_k, salary_max_k
FROM jobs
ORDER BY salary_max_k DESC;

-- 7. 统计每个城市有多少岗位
SELECT city, COUNT(*) AS job_count
FROM jobs
GROUP BY city
ORDER BY job_count DESC;

-- 8. 统计每类岗位平均最高薪资
SELECT job_type, ROUND(AVG(salary_max_k), 1) AS avg_max_salary_k
FROM jobs
GROUP BY job_type
ORDER BY avg_max_salary_k DESC;

-- 9. JOIN：把岗位和公司连起来
SELECT
  j.title,
  c.company_name,
  c.industry,
  c.company_type,
  j.city,
  j.salary_min_k,
  j.salary_max_k
FROM jobs AS j
JOIN companies AS c
  ON j.company_id = c.company_id;

-- 10. 找出最适合你的初级数据/ESG/AI相关岗位
SELECT
  j.title,
  c.company_name,
  c.industry,
  j.city,
  j.salary_min_k || '-' || j.salary_max_k || 'K' AS salary,
  j.description
FROM jobs AS j
JOIN companies AS c
  ON j.company_id = c.company_id
WHERE j.experience_level = '应届/初级'
  AND (
    j.job_type LIKE '%数据%'
    OR j.job_type LIKE '%分析%'
    OR j.job_type LIKE '%ESG%'
    OR j.job_type LIKE '%AI%'
  )
ORDER BY j.salary_max_k DESC;
