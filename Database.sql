🚀 Day 73 – SQL Subqueries, GROUP BY & ROLLUP! 🗄️

Today, I learned about Subqueries, GROUP BY, and ROLLUP in SQL. These are powerful tools for advanced data analysis and reporting.

📌 SUBQUERY – A query inside another query.
🔹 Can be used in SELECT, WHERE, or FROM.
🔹 Helps break complex queries into manageable parts.

✅ Example:

SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);


👉 Finds employees earning more than the average salary.

📌 GROUP BY – Groups rows that have the same values into summary rows.
🔹 Often used with aggregate functions (COUNT, SUM, AVG, etc.).

✅ Example:

SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department;


👉 Returns average salary per department.

📌 ROLLUP – Extension of GROUP BY that adds subtotals and grand totals.
🔹 Useful for hierarchical summaries.

✅ Example:

SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY ROLLUP(department);


👉 Returns total salary per department + overall total.

🔥 Why These Concepts Are Essential
✅ Subqueries – Simplify complex filtering & comparisons.
✅ GROUP BY – Helps analyze aggregated data.
✅ ROLLUP – Provides reports with subtotals and grand totals in one query.

📌 I’ve uploaded today’s SQL practice on GitHub! Check it out here:
🔗 [GitHub Link]

💪 Excited for Day 74, where I’ll explore HAVING clause & Advanced Aggregations!

#Day73 #SQL #Subqueries #GroupBy #Rollup #DatabaseManagement #BackendDevelopment #CodeEveryday