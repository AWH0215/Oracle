/*
4. 매개변수로 부서번호를 넘기면 해당 부서에 속한 사원번호, 사원이름, 부서이름을 출력하는 프로시저를 만들어보자.
   단, 사원번호, 사원이름, 부서이름 정보를 조회해 가져와 중첩테이블에 담은 다음, 다시 이 중첩 테이블에 들어간 데이터를 출력하도록 작성해보자.
*/

SET SERVEROUTPUT ON

CREATE OR REPLACE PROCEDURE ch11_emp_proc ( p_dep_id departments.department_id%TYPE )


IS
  -- 사원정보를 받는 커서 선언 
  CURSOR c1 IS
    SELECT a.employee_id, a.emp_name, b.department_name
      FROM employees a,
           departments b
     WHERE a.department_id = b.department_id;
      
  -- 중첩테이블 선언     
  TYPE nt_ch11_emp IS TABLE OF c1%ROWTYPE;
  
  -- 중첩테이블 변수 선언 
  vnt_test nt_ch11_emp; 



BEGIN

  -- 1개 이상 데이터를 넣을 때는 BULK COLLECT INTO 구문을 사용한다
  
    SELECT a.employee_id, a.emp_name, b.department_name
    BULK COLLECT INTO vnt_test
      FROM employees a,
           departments b
     WHERE a.department_id = b.department_id
       AND a.department_id = p_dep_id;
  
  FOR i IN vnt_test.FIRST .. vnt_test.LAST 
  LOOP
      DBMS_OUTPUT.PUT_LINE (
           vnt_test(i).employee_id || ' ' ||
           vnt_test(i).emp_name || ', ' ||
           vnt_test(i).department_name
      );
  END LOOP;
  
END;
/

EXEC ch11_emp_proc(30);
