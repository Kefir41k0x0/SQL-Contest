--1
SELECT t_1.employee_id, (SELECT COUNT(*) FROM employees WHERE salary < t_1.salary)
FROM 
	(SELECT employee_id, salary
	FROM employees) t_1

--2
SELECT department_id, SUM(salary)
FROM employees
GROUP BY department_id
HAVING COUNT(*) IN (
	SELECT COUNT(*)
	FROM employees
	GROUP BY department_id
	ORDER BY COUNT(*)
	LIMIT 1);

--3
SELECT EXTRACT (YEAR FROM hire_date)
FROM employees
GROUP BY EXTRACT (YEAR FROM hire_date)
HAVING COUNT(*) = (
	SELECT MAX(cnt)
	FROM (
		SELECT COUNT(*) AS cnt
		FROM employees
		GROUP BY EXTRACT (YEAR FROM hire_date)
	))

--4
SELECT manager_id, country_id
FROM 
	locations l JOIN departments d
	USING(location_id) 
	JOIN employees e
	USING(department_id)
WHERE country_id IN (
	SELECT country_id
	FROM 
		locations l JOIN departments d
		USING(location_id)
	GROUP BY country_id
	HAVING COUNT(*) = (
		SELECT MAX(cnt)
		FROM (
			SELECT COUNT(*) AS cnt
			FROM locations l JOIN departments d
			USING(location_id)
			GROUP BY country_id
		)))
GROUP BY manager_id, country_id
HAVING COUNT(*) IN (
	SELECT MAX(cnt2)
	FROM (
		SELECT COUNT(*) AS cnt2
		FROM 
		locations l JOIN departments d
		USING(location_id) 
		JOIN employees e
		USING(department_id)
		WHERE manager_id IS NOT NULL AND country_id IN (
	SELECT country_id
	FROM 
		locations l JOIN departments d
		USING(location_id)
	GROUP BY country_id
	HAVING COUNT(*) = (
		SELECT MAX(cnt)
		FROM (
			SELECT COUNT(*) AS cnt
			FROM locations l JOIN departments d
			USING(location_id)
			GROUP BY country_id
		)))
		GROUP BY manager_id
	));

--5
SELECT manager_id, COUNT(*)
FROM 
	locations l JOIN departments d
	USING(location_id) 
	JOIN employees e
	USING(department_id)
WHERE manager_id IS NOT NULL AND country_id IN (
	SELECT DISTINCT country_id
	FROM 
		locations l JOIN departments d
		USING(location_id)
		JOIN employees e
		USING(department_id)
	GROUP BY employee_id, country_id
	HAVING hire_date = (
		SELECT MAX(hire_date)
		FROM employees))
GROUP BY manager_id
HAVING COUNT(*) IN (
	SELECT MAX(cnt2)
	FROM (
		SELECT manager_id, COUNT(*) AS cnt2
		FROM 
			locations l JOIN departments d
			USING(location_id) 
			JOIN employees e
			USING(department_id)
		GROUP BY manager_id, country_id
		HAVING manager_id IS NOT NULL AND country_id IN (
			SELECT DISTINCT country_id
			FROM 
				locations l JOIN departments d
				USING(location_id)
				JOIN employees e
				USING(department_id)
			GROUP BY employee_id, country_id
			HAVING hire_date = (
				SELECT MAX(hire_date)
				FROM employees)	
		)))
