/*
1. hr_pkg에는 사원이름반환, 신규사원입력, 퇴사사원을 처리하는 서브 프로그램이 있다.
   hr_pkg2라는 패키지를 만들고, 이번에는 부서이름반환, 신규부서입력, 부서를 삭제하는 서브프로그램을 만들어 보자.
   ( 단, 부서를 삭제할 때는 삭제할 부서에 속한 사원이 있는지 체크해서, 있으면 메시지처리하고 없을 경우만 삭제해야 한다)
*/

SET SERVEROUTPUT ON

CREATE OR REPLACE PACKAGE hr_pkg2 IS

  -- 부서번호를 받아 부서명을 반환하는 함수
  FUNCTION fn_get_dep_name ( pn_department_id IN NUMBER )
     RETURN VARCHAR2;
     
  -- 신규부서 입력  
  PROCEDURE new_dep_proc ( ps_dep_name   IN VARCHAR2, 
                           pn_parent_id  IN NUMBER, 
                           pn_manager_id IN NUMBER);
                               
  -- 부서삭제처리                     
  PROCEDURE del_dep_proc ( pn_department_id IN NUMBER );
  
END  hr_pkg2; 
/

CREATE OR REPLACE PACKAGE BODY hr_pkg2 IS

  -- 부서번호를 받아 부서명을 반환하는 함수
  FUNCTION fn_get_dep_name ( pn_department_id IN NUMBER )
     RETURN VARCHAR2
  IS
    vs_dep_name departments.department_name%TYPE;
  BEGIN
  
    SELECT department_name
      INTO vs_dep_name
      FROM departments 
     WHERE department_id = pn_department_id;
     
     RETURN vs_dep_name;

     EXCEPTION WHEN OTHERS THEN
           RETURN '해당 부서 없음';
           
  END fn_get_dep_name;
     
  -- 신규부서 입력  
  PROCEDURE new_dep_proc ( ps_dep_name   IN VARCHAR2, 
                           pn_parent_id  IN NUMBER, 
                           pn_manager_id IN NUMBER)
  IS
     vn_max_dep_id departments.department_id%TYPE;
     vn_cnt NUMBER := 0;
  BEGIN
     SELECT COUNT(*)
       INTO vn_cnt
       FROM departments
      WHERE department_name = ps_dep_name;
      
     SELECT NVL(max(department_id),0) + 1
       INTO vn_max_dep_id
       FROM departments;
      
     IF vn_cnt > 0 THEN
        DBMS_OUTPUT.PUT_LINE(ps_dep_name || ' 라는 부서가 이미 존재합니다!');
        RETURN;
     END IF;
     
     INSERT INTO departments (department_id, department_name, parent_id, manager_id, create_date, update_date)
     VALUES (vn_max_dep_id, ps_dep_name, pn_parent_id, pn_manager_id, SYSDATE, SYSDATE);
     
     COMMIT;
     
     EXCEPTION WHEN OTHERS THEN
              DBMS_OUTPUT.PUT_LINE(SQLERRM);
              ROLLBACK;
  END new_dep_proc;
                               
  -- 부서삭제처리                     
  PROCEDURE del_dep_proc ( pn_department_id IN NUMBER )
  IS 
    vn_cnt1 NUMBER := 0;
    vn_cnt2 NUMBER := 0;
  BEGIN
  
    SELECT COUNT(*)
      INTO vn_cnt1
      FROM departments 
     WHERE department_id = pn_department_id;
  
     IF vn_cnt1 = 0 THEN
        DBMS_OUTPUT.PUT_LINE(pn_department_id || ' 부서가 존재하지 않습니다!');
        RETURN;
     END IF;  
     
    SELECT COUNT(*)
      INTO vn_cnt2
      FROM employees 
     WHERE department_id = pn_department_id
       AND retire_date IS NULL;
  
     IF vn_cnt2 > 0 THEN
        DBMS_OUTPUT.PUT_LINE(pn_department_id || ' 부서에 속한 사원이 존재하므로 삭제할 수 없습니다');
        RETURN;
     END IF;       
     
     DELETE departments
      WHERE department_id = pn_department_id;
      
     COMMIT;
     
     EXCEPTION WHEN OTHERS THEN
              DBMS_OUTPUT.PUT_LINE(SQLERRM);
              ROLLBACK;     

  END del_dep_proc;
  
END  hr_pkg2;
/

SELECT hr_pkg2.fn_get_dep_name(30) AS dep_name FROM dual;

-- 사원이 있는 부서이므로 삭제되지 않고 메시지가 나온다
EXEC hr_pkg2.del_dep_proc(30);

SELECT department_id, department_name FROM departments WHERE department_id = 30;
