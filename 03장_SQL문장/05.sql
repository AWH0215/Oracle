/*
5. 다음의 두 쿼리를 ANY, ALL을 사용해서 동일한 결과를 추출하도록 변경해보자.

SELECT employee_id, salary
  FROM employees
WHERE salary IN (2000, 3000, 4000)
ORDER BY employee_id;
*/

SELECT employee_id, salary 
  FROM employees
WHERE salary = ANY (2000, 3000, 4000)
ORDER BY employee_id;


SELECT employee_id, salary 
  FROM employees
WHERE salary NOT IN (2000, 3000, 4000)
ORDER BY employee_id;

-- (정답)
SELECT employee_id, salary 
  FROM employees
WHERE salary <> ALL (2000, 3000, 4000)
ORDER BY employee_id;
