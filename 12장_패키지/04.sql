/*
4. 다음과 같은 기능을 수행하는 get_dep_hierarchy_proc 란 이름으로 2개의 프로시저를 만들어보자.
   (1) 매개변수 : department_id
       출력     : 부서 번호와 부서명

   (2) 매개변수 : department_id, parent_id
       출력     : 해당 부서번호와 부서명,
                  parent_id에 속하는 모든 부서번호와 부서명
*/

SET SERVEROUTPUT ON

CREATE OR REPLACE PACKAGE ch12_exam4_pkg IS
  FUNCTION get_dep_hierarchy ( p_dep_id IN NUMBER ) RETURN VARCHAR2;
  FUNCTION get_dep_hierarchy ( p_dep_id IN NUMBER, p_par_id IN NUMBER ) RETURN VARCHAR2;
END ch12_exam4_pkg;
/
CREATE OR REPLACE PACKAGE BODY ch12_exam4_pkg IS
  FUNCTION get_dep_hierarchy ( p_dep_id IN NUMBER ) RETURN VARCHAR2
  IS
    vs_result VARCHAR2(4000);
  BEGIN
    SELECT department_id || ' - ' || department_name
      INTO vs_result
      FROM departments
     WHERE department_id = p_dep_id;
    RETURN vs_result;
  EXCEPTION WHEN NO_DATA_FOUND THEN
    RETURN '해당 부서 없음';
  END get_dep_hierarchy;

  FUNCTION get_dep_hierarchy ( p_dep_id IN NUMBER, p_par_id IN NUMBER ) RETURN VARCHAR2
  IS
    vs_result VARCHAR2(4000);
  BEGIN
    vs_result := get_dep_hierarchy(p_dep_id);
    FOR rec IN ( SELECT department_id AS dep_id,
                        LPAD(' ', 3 * (LEVEL-1)) || department_name AS dep_nm
                   FROM departments
                  START WITH parent_id = p_par_id
                CONNECT BY PRIOR department_id = parent_id )
    LOOP
      vs_result := vs_result || CHR(10) || rec.dep_id || ' - ' || rec.dep_nm;
    END LOOP;
    RETURN vs_result;
  END get_dep_hierarchy;
END ch12_exam4_pkg;
/
SELECT ch12_exam4_pkg.get_dep_hierarchy(30)     AS result1 FROM dual;
SELECT ch12_exam4_pkg.get_dep_hierarchy(30, 30) AS result2 FROM dual;
