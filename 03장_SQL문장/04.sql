/*
4. 아래의 쿼리를 논리연산자로 변환해보자.

SELECT employee_id, salary
  FROM employees
WHERE salary BETWEEN 2000 AND 2500
ORDER BY employee_id;
*/

SELECT employee_id, salary 
  FROM employees
WHERE salary >= 2000 
  AND salary <= 2500
ORDER BY employee_id;
