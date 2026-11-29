/*
3. 사원테이블(employees)에서 커미션(commission_pct) 값이 없는 사원의 사번과 사원명을 추출하는 쿼리를 작성해보자.
*/

SELECT employee_id, emp_name
  FROM employees
WHERE commission_pct IS NULL
ORDER BY employee_id;
