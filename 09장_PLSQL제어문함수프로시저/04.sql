/*
4. ch10_iud_dep_proc에서 부서를 삭제 시, 사원테이블을 검색해 해당 부서에 할당된 사원이 있는 경우,
   삭제할 수 없다는 메시지와 함께 이를 사용자 정의 예외로 구현해보자.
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
	     RAISE dept_exception;
	  
	  END IF;
	
	  DELETE ch10_departments
	   WHERE department_id   = p_department_id;
	
	
  END IF;
  
  COMMIT;
  
  EXCEPTION WHEN dept_exception THEN
                 DBMS_OUTPUT.PUT_LINE('해당 부서에 할당된 사원이 존재해 삭제할 수 없습니다!');
                 ROLLBACK;
  
            WHEN OTHERS THEN
                 DBMS_OUTPUT.PUT_LINE(SQLCODE);
                 DBMS_OUTPUT.PUT_LINE(SQLERRM);
                 ROLLBACK;
	
END;
/

-- 사원이 있는 부서(30번)를 삭제 시도
EXEC ch10_iud_dep_proc (30, '', 'D');
