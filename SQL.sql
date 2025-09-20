-- 1. --
select COUNT(*) FROM employees;

-- 2. --
select MIN(salary), MAX(salary) from salaries;

-- 3. --
select AVG(salary) FROM salaries;

-- 4. --
select gender, COUNT(*) FROM employees GROUP BY gender;

-- 5. -- 
select title, COUNT(*) cantidad FROM titles GROUP BY title ORDER BY cantidad DESC;

-- 6. --
select title, COUNT(*) cantidad FROM titles GROUP BY title HAVING COUNT(*) > 75000 ORDER BY cantidad DESC;

-- 7. --
select title, gender, COUNT(*) FROM titles t JOIN employees e ON t.emp_no = e.emp_no GROUP BY title, gender ORDER BY title, gender;

-- 8. --
select e.emp_no, e.first_name, d.dept_name FROM employees e JOIN dept_emp de ON e.emp_no = de.emp_no JOIN departments d ON de.dept_no = d.dept_no WHERE de.to_date = '9999-01-01';

-- 9. --
select e.first_name, e.last_name FROM employees e JOIN dept_emp de ON e.emp_no = de.emp_no JOIN departments d ON de.dept_no = d.dept_no WHERE d.dept_name = 'Marketing' AND de.to_date = '9999-01-01';

-- 10. --
select e.emp_no, CONCAT(e.first_name, ' ', e.last_name), d.dept_name FROM dept_manager dm JOIN employees e ON dm.emp_no = e.emp_no JOIN departments d ON dm.dept_no = d.dept_no WHERE dm.to_date = '9999-01-01';

-- 11. --
select d.dept_name, AVG(s.salary) FROM salaries s JOIN dept_emp de ON s.emp_no = de.emp_no AND de.to_date = '9999-01-01' JOIN departments d ON de.dept_no = d.dept_no WHERE s.to_date = '9999-01-01' GROUP BY d.dept_name;

-- 12. --
select title, from_date, to_date FROM titles WHERE emp_no = 10006 ORDER BY from_date;

-- 13. --
select d.dept_name FROM departments d LEFT JOIN dept_emp de ON d.dept_no = de.dept_no WHERE de.emp_no IS NULL;

-- 14. -- 
select e.first_name, e.last_name, s.salary FROM employees e JOIN salaries s ON e.emp_no = s.emp_no WHERE s.to_date = '9999-01-01';

-- 15. --
select e.emp_no, e.first_name, e.last_name, s.salary FROM employees e JOIN salaries s ON e.emp_no = s.emp_no WHERE s.to_date = '9999-01-01' AND s.salary > (SELECT AVG(salary) FROM salaries WHERE to_date = '9999-01-01');

-- 16. --
select DISTINCT e.first_name, e.last_name FROM employees e WHERE e.emp_no IN (SELECT emp_no FROM dept_manager);

-- 17. --
select e.emp_no, e.first_name, e.last_name FROM employees e WHERE e.emp_no NOT IN (SELECT emp_no FROM dept_manager);

-- 18. --
select first_name, last_name, hire_date FROM employees ORDER BY hire_date DESC LIMIT 1;

-- 19. -- 
select DISTINCT e.first_name, e.last_name FROM dept_manager dm JOIN employees e ON dm.emp_no = e.emp_no JOIN departments d ON dm.dept_no = d.dept_no WHERE d.dept_name = 'Development';

-- 20. --
select e.emp_no, e.first_name, e.last_name, s.salary FROM employees e JOIN salaries s ON e.emp_no = s.emp_no WHERE s.salary = (SELECT MAX(salary) FROM salaries);

-- 21. --
select emp_no, CONCAT(first_name, ' ', last_name) FROM employees LIMIT 100;

-- 22. --
select emp_no, FLOOR(DATEDIFF(CURDATE(), hire_date) / 365) FROM employees;

-- 23. --
select e.emp_no, e.first_name, e.last_name, s.salary, CASE WHEN s.salary < 50000 THEN 'Bajo' WHEN s.salary BETWEEN 50000 AND 90000 THEN 'Medio' ELSE 'Alto' END AS categoria_salario FROM employees e JOIN salaries s ON e.emp_no = s.emp_no WHERE s.to_date = '9999-01-01';

-- 24. --
select MONTH(hire_date) AS mes_contratacion, COUNT(*) FROM employees GROUP BY MONTH(hire_date) ORDER BY mes_contratacion;

-- 25. --
select emp_no, CONCAT( UPPER(LEFT(first_name,1)), '.', UPPER(LEFT(last_name,1)) ) FROM employees;

-- 26. --
select d.dept_name, AVG(s.salary) salario_promedio FROM salaries s JOIN dept_emp de ON s.emp_no = de.emp_no AND de.to_date = '9999-01-01' JOIN departments d ON de.dept_no = d.dept_no WHERE s.to_date = '9999-01-01' GROUP BY d.dept_name ORDER BY salario_promedio DESC LIMIT 1;

-- 27. --
select e.emp_no, CONCAT(e.first_name, ' ', e.last_name), MAX(DATEDIFF( IF(dm.to_date = '9999-01-01', CURDATE(), dm.to_date), dm.from_date )) AS dias_en_el_cargo FROM dept_manager dm JOIN employees e ON dm.emp_no = e.emp_no GROUP BY e.emp_no ORDER BY dias_en_el_cargo DESC LIMIT 1;

-- 28. --
select CURRENT.salary - FIRST.salary incremento, FIRST.salary salario_inicial, CURRENT.salary salario_actual FROM (SELECT salary FROM salaries WHERE emp_no = 10001 ORDER BY from_date ASC LIMIT 1) FIRST, (SELECT salary FROM salaries WHERE emp_no = 10001 AND to_date = '9999-01-01') CURRENT;

-- 29. --
select e1.emp_no emp1, e2.emp_no emp2, e1.hire_date FROM employees e1 JOIN employees e2 ON e1.hire_date = e2.hire_date AND e1.emp_no < e2.emp_no;

-- 30. --
select e.emp_no, e.first_name, e.last_name, s.salary FROM employees e JOIN titles t ON e.emp_no = t.emp_no JOIN salaries s ON e.emp_no = s.emp_no WHERE t.title = 'Senior Engineer' AND t.to_date = '9999-01-01' AND s.to_date = '9999-01-01' ORDER BY s.salary DESC LIMIT 1;
