/*
1. 사원테이블에서 입사년도별 사원수를 구하는 쿼리를 작성해보자.
*/

SELECT TO_CHAR(hire_date, 'YYYY') AS hire_year,
       COUNT(*)
  FROM employees
GROUP BY TO_CHAR(hire_date, 'YYYY')
ORDER BY TO_CHAR(hire_date, 'YYYY');
