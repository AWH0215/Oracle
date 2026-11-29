/*
1. 계층형 쿼리 응용편에서 LISTAGG 함수를 사용해 다음과 같이 로우를 컬럼으로 분리했었다.

  SELECT department_id,
         LISTAGG(emp_name, ',') WITHIN GROUP (ORDER BY emp_name) as empnames
    FROM employees
   WHERE department_id IS NOT NULL
   GROUP BY department_id;

  LISTAGG 함수 대신 계층형 쿼리, 분석함수를 사용해서 위 쿼리와 동일한 결과를 산출하는 쿼리를 작성해 보자.
*/

SELECT department_id, 
       SUBSTR(SYS_CONNECT_BY_PATH(emp_name, ','),2) empnames
 FROM ( SELECT emp_name, 
               department_id, 
               COUNT(*) OVER ( partition BY department_id ) cnt, 
               ROW_NUMBER () OVER ( partition BY department_id order BY emp_name) rowseq 
          FROM employees
         WHERE department_id IS NOT NULL) 
 WHERE rowseq = cnt 
 START WITH rowseq = 1 
CONNECT BY PRIOR rowseq + 1 = rowseq 
    AND PRIOR department_id = department_id;
