/*
1. 다음과 같은 기능을 수행하는 프로시저를 만들어 보자.

   (1) 프로시저명 : ch13_exam_crt_table_proc
   (2) 매개변수   : 테이블명 (pv_src_table )
   (3) 내용       : - 매개변수로 넘어온 테이블과 동일한 구조의 테이블을 생성하는데, 새로 생성하는 테이블명은 기존 테이블명에 '_NEW'를 붙여 생성한다.
                    - NDS 방식으로 만든다.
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
	
END;
/
