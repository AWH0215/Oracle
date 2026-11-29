/*
2. 현재일자 기준으로 사원테이블의 입사일자(hire_date)를 참조해서 근속년수가 10년 이상인 사원을 다음과 같은 형태의 결과를 출력하도록 쿼리를 작성해보자.
   (근속년수가 많은 사원순서대로 결과를 나오도록 하자)

--------------------------------------
사원번호  사원명  입사일자 근속년수
--------------------------------------
*/

SELECT employee_id, emp_name, HIRE_DATE, 
       ROUND((sysdate - hire_date) / 365) AS 근속년수
  FROM employees
 WHERE ROUND((sysdate - hire_date) / 365) >= 10
 ORDER BY 3;
