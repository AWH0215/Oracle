/*
2. ch13_exam_crt_table_proc 프로시저에서 생성할 테이블이 이미 있으면 생성하지 않도록 수정해 보자.
*/

SET SERVEROUTPUT ON

CREATE OR REPLACE PROCEDURE ch13_exam_crt_table_proc ( pv_src_table IN VARCHAR2 )
IS
  vs_sql       VARCHAR2(1000);
  vs_new_table VARCHAR2(100) := pv_src_table || '_NEW';
BEGIN
	
	-- 테이블 생성
	vs_sql := 'CREATE TABLE ' || vs_new_table || ' AS SELECT * FROM ' || pv_src_table;
	
	EXECUTE IMMEDIATE vs_sql;
	
EXCEPTION WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE(SQLERRM);
	
END;
/
