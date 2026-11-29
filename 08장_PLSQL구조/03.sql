/*
3. 사원 테이블에서 사원번호가 제일 큰 사원을 찾아낸 뒤, 이 번호 +1번으로 아래의 사원을 사원테이블에 신규 입력하는 익명 블록을 만들어 보자.

<사원명>   : Harrison Ford
<이메일>   : HARRIS
<입사일자> : 현재일자
<부서번호> : 50
*/

SET SERVEROUTPUT ON

DECLARE
   vn_max_empno employees.employee_id%TYPE;
   vs_email    employees.email%TYPE;
BEGIN
   
   SELECT MAX(employee_id)
     INTO vn_max_empno
     FROM employees;
     
   INSERT INTO employees ( employee_id, emp_name, email, hire_date, department_id )
                  VALUES ( vn_max_empno + 1, 'Harrison Ford', 'HARRIS', SYSDATE, 50);
                  
   COMMIT;                  

END;
/

SELECT employee_id, emp_name, email, hire_date, department_id
  FROM employees
 WHERE emp_name = 'Harrison Ford';
