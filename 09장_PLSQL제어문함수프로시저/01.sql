/*
1. 다음과 같이 부서테이블의 복사본을 만든다.

부서번호, 부서명, 작업 flag(I: insert, U:update, D:delete)을 매개변수로 받아 ch10_departments 테이블에
각각 INSERT, UPDATE, DELETE 하는 ch10_iud_dep_proc 란 이름의 프로시저를 만들어보자.
*/

SET SERVEROUTPUT ON

-- (문제에 주어진 입력)
BEGIN EXECUTE IMMEDIATE 'DROP TABLE ch10_departments PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
CREATE TABLE ch10_departments
AS
SELECT department_id, department_name
  FROM departments;

ALTER TABLE ch10_departments ADD CONSTRAINTS pk_ch10_departments PRIMARY KEY (department_id);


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
	
END;
/
