/*
1. 다음은 7장에서 학습했던 부서별 계층형 쿼리이다.

SELECT department_id, LPAD(' ' , 3 * (LEVEL-1)) || department_name, LEVEL
  FROM departments
  START WITH parent_id IS NULL
CONNECT BY PRIOR department_id  = parent_id;

위 문장과 동일한 결과를 내도록 my_dep_hier_proc란 이름으로 프로시저를 만들어보자.
계층형 쿼리 문장은 전혀 사용하지 말고, 커서와 반복문을 사용해서 구현해 보자.
*/

SET SERVEROUTPUT ON

CREATE OR REPLACE PROCEDURE my_dep_hier_proc (
               p_start  departments.department_name%TYPE,
               p_level  NUMBER )
IS
BEGIN
	 DBMS_OUTPUT.PUT_LINE( LPAD( ' ', p_level*2, ' ' ) || p_start );
	 
	 FOR c in ( SELECT * 
	                from departments
                 where parent_id in ( select department_id
                                            from departments
                                          where department_name = p_start )
                 order by department_name )
    LOOP
          my_dep_hier_proc ( c.department_name, p_level+1 );
    END LOOP;
	
END;
/

-- 루트 부서(parent_id 가 NULL 인 부서)부터 호출
DECLARE
  vs_root departments.department_name%TYPE;
BEGIN
  SELECT department_name INTO vs_root FROM departments WHERE parent_id IS NULL;
  my_dep_hier_proc(vs_root, 0);
END;
/
