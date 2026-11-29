/*
6. 5번 문제와 동일한 로직을 구현하는데, 이번에는 RAISE_APPLICATION_ERROR 를 사용해서 구현해보자.
*/

SET SERVEROUTPUT ON

CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
                    p_department_id    ch10_departments.department_id%TYPE,
                    p_department_name  ch10_departments.department_name%TYPE,
                    p_flag             VARCHAR2 )
IS
  vn_cnt         NUMBER := 0;
  dept_exception EXCEPTION;

BEGIN
	
	IF p_flag = 'I' THEN
	   
	   INSERT INTO ch10_departments
	          VALUES ( p_department_id, p_department_name);
	  
	ELSIF p_flag = 'U' THEN
	
	   UPDATE ch10_departments
	      SET department_name = p_department_name
	    WHERE department_id   = p_department_id;
	
	
	ELSIF p_flag = 'D' THEN
	   
	  SELECT COUNT(*)
	    INTO vn_cnt 
	    FROM employees
	   WHERE department_id = p_department_id;
	   
	  IF vn_cnt > 0 THEN
	     RAISE_APPLICATION_ERROR (-20000, '해당 부서에 할당된 사원이 존재해 삭제할 수 없습니다!');
	  
	  END IF;
	
	  DELETE ch10_departments
	   WHERE department_id   = p_department_id;
	
	
  END IF;
  
  COMMIT;
  
  EXCEPTION WHEN OTHERS THEN
                 DBMS_OUTPUT.PUT_LINE(SQLCODE);
                 DBMS_OUTPUT.PUT_LINE(SQLERRM);
                 ROLLBACK;
	
END;
/

-- 사원이 있는 부서(30번)를 삭제 시도
EXEC ch10_iud_dep_proc (30, '', 'D');
