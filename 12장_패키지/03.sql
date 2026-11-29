/*
3. 패키지 커서를 사용할 때는 주의해야 한다. 즉, 사용 후 커서를 닫지 않았을 경우, 같은 세션에서 다시 해당 커서를 사용할 때 오류가 발생한다.

   CREATE OR REPLACE PACKAGE ch12_exacur_pkg IS

     -- ROWTYPE형 커서 헤더선언
     CURSOR pc_depname_cur ( dep_id IN departments.department_id%TYPE )
         RETURN departments%ROWTYPE;

   END ch12_exacur_pkg;

   ch12_exacur_pkg 패키지의 선언부인데. pc_depname_cur 커서를 사용해 부서정보를 추출하는 프로시저를 추가해보자.
   단, 이 프로시저 내부에서는 해당 커서의 "열기-패치-닫기" 작업을 수행해야 하며,
   해당 커서를 열때 혹시라도 닫혀 있지 않을 경우에는 오류를 발생시키지 말고 닫는 작업까지 수행하도록 작성해야 한다.
*/

SET SERVEROUTPUT ON

   CREATE OR REPLACE PACKAGE ch12_exacur_pkg IS 
       
     -- ROWTYPE형 커서 헤더선언 
     CURSOR pc_depname_cur ( p_parent_id IN departments.department_id%TYPE ) 
         RETURN departments%ROWTYPE;
         
     -- 커서 처리 프로시저     
     PROCEDURE cur_example_proc ( p_parent_id IN NUMBER);

   END ch12_exacur_pkg;
/
   
   
   CREATE OR REPLACE PACKAGE BODY ch12_exacur_pkg IS 
       
     -- ROWTYPE형 커서 본문 
     CURSOR pc_depname_cur ( p_parent_id IN departments.department_id%TYPE ) 
         RETURN departments%ROWTYPE
     IS 
        SELECT *
          FROM departments
         WHERE parent_id = p_parent_id;
         
     -- 커서 처리 프로시저     
     PROCEDURE cur_example_proc ( p_parent_id IN NUMBER)
     IS
      -- 커서변수 선언
      dep_cur  ch12_exacur_pkg.pc_depname_cur%ROWTYPE;

     BEGIN
     
       -- 커서가 열려 있으면 커서를 닫는다. 
       IF ch12_exacur_pkg.pc_depname_cur%ISOPEN THEN
          CLOSE ch12_exacur_pkg.pc_depname_cur;
       END IF;
       
       OPEN ch12_exacur_pkg.pc_depname_cur(p_parent_id);

       LOOP
         FETCH ch12_exacur_pkg.pc_depname_cur INTO dep_cur;
         EXIT WHEN ch12_exacur_pkg.pc_depname_cur%NOTFOUND;
         DBMS_OUTPUT.PUT_LINE ( dep_cur.department_id || ' - ' || dep_cur.department_name);
       END LOOP;
       
       -- 커서닫기 
       CLOSE ch12_exacur_pkg.pc_depname_cur;	     
     
     END cur_example_proc;        

   END ch12_exacur_pkg;
/

EXEC ch12_exacur_pkg.cur_example_proc(30);
