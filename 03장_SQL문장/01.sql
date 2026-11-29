/*
1. ex3_6란 테이블을 만들고, 사원테이블(employees)에서 관리자사번이 124번이고 급여가 2000에서 3000 사이에 있는 사원의 사번, 사원명, 급여, 관리자사번을 입력하는
   INSERT문을 작성해보자.
*/

BEGIN EXECUTE IMMEDIATE 'DROP TABLE ex3_6 PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

   CREATE TABLE ex3_6 ( 
          employee_id  NUMBER(6),
          emp_name     VARCHAR2(80),
          salary       NUMBER(8,2),
          manager_id   NUMBER(6) );
          
   INSERT INTO ex3_6
   SELECT employee_id, emp_name, salary, manager_id
     FROM employees a
    WHERE a.manager_id = 124
      AND a.salary BETWEEN 2000 AND 3000;
