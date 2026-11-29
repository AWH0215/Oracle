/*
4. 다음의 쿼리를 ANSI 문법으로 변경해 보자.

SELECT a.department_id, a.department_name
  FROM departments a, employees b
 WHERE a.department_id = b.department_id
   AND b.salary > 3000
ORDER BY a.department_name;
*/

SELECT a.department_id, a.department_name
  FROM departments a
  INNER JOIN employees b
     ON ( a.department_id = b.department_id )
 WHERE b.salary > 3000
ORDER BY a.department_name;
