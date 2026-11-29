/*
3. ch10_iud_dep_proc 에서 시스템 예외 처리 로직을 추가해 보자. 예외가 발생할 경우 ROLLBACK 하도록 한다. 그리고 2번 문제의 프로시저를 실행해보고 결과를 확인해보자.
*/

SET SERVEROUTPUT ON

CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
                    p_department_id    ch10_departments.department_id%TYPE,
                    p_department_name  ch10_departments.department_name%TYPE,
                    p_flag             VARCHAR2 )
IS

BEGIN
	
	IF p_flag = 'I' THEN
	   
	   INSERT INTO ch10_departments
	          VALUES ( p_department_id, p_department_name);
	  
	ELSIF p_flag = 'U' THEN
	
	   UPDATE ch10_departments
	      SET department_name = p_department_name
	    WHERE department_id   = p_department_id;
	
	
	ELSIF p_flag = 'D' THEN
	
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

-- 2번과 같은 호출을 다시 실행
EXEC ch10_iud_dep_proc (10, '총무기획부', 'I');
