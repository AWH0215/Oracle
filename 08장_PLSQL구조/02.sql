/*
2. 사원 테이블에서 201번 사원의 이름과 이메일주소를 출력하는 익명 블록을 만들어 보자.
*/

SET SERVEROUTPUT ON

DECLARE
   vs_emp_name employees.emp_name%TYPE;
   vs_email    employees.email%TYPE;
BEGIN
   
   SELECT emp_name, email
     INTO vs_emp_name, vs_email
     FROM employees
    WHERE employee_id = 201;
    
   DBMS_OUTPUT.PUT_LINE ( vs_emp_name || ' - ' || vs_email);
END;
/
