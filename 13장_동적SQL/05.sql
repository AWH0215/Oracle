/*
5. 4 번에서 작성한 익명블록의 코드를 좀 더 간편하게 줄여보자. (힌트: BULK DML 형태로 작성할 것)
*/

SET SERVEROUTPUT ON
-- 다시 실행해도 같은 결과가 나오도록 복사본 테이블을 먼저 지운다
BEGIN EXECUTE IMMEDIATE 'DROP TABLE ch13_physicist_new PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/


DECLARE 
  vc_cur          SYS_REFCURSOR;  -- 커서변수
  vn_ids_array    DBMS_SQL.NUMBER_TABLE;
  vs_name_array   DBMS_SQL.VARCHAR2_TABLE;
  vd_dt_array     DBMS_SQL.DATE_TABLE;
  
  vs_new_table  VARCHAR2(50) := 'ch13_physicist_new';
  vs_insert_sql VARCHAR2(1000);
  vs_select_sql VARCHAR2(1000);
  
  vn_sel_cur_id NUMBER := DBMS_SQL.OPEN_CURSOR(); 
  vn_ins_cur_id NUMBER := DBMS_SQL.OPEN_CURSOR(); 
  
  vn_sel_return NUMBER;
  vn_ins_return NUMBER;

BEGIN
	-- 신규 테이블 생성
	ch13_exam_crt_table_proc ('ch13_physicist');
	-- 데이터 삭제
	EXECUTE IMMEDIATE  'TRUNCATE TABLE ' || vs_new_table;
	
	-- 먼저 원천 테이블 데이터를 선택한다. 
  vs_select_sql := 'SELECT * FROM ch13_physicist';
  
  DBMS_SQL.PARSE (vn_sel_cur_id, vs_select_sql, DBMS_SQL.NATIVE);  
  
  vn_sel_return := DBMS_SQL.EXECUTE (vn_sel_cur_id);
  
  -- DBMS_SQL.TO_REFCURSOR를 사용해 커서로 변환 
  vc_cur := DBMS_SQL.TO_REFCURSOR ( vn_sel_cur_id );
  
  -- 변환한 커서를 사용해 결과를 패치하고 결과 출력
  FETCH vc_cur  BULK COLLECT INTO vn_ids_array, vs_name_array, vd_dt_array;
  
  -- INSERT문 처리
  vs_insert_sql := 'INSERT INTO ' || vs_new_table || ' VALUES (:a, :b, :c)';
  DBMS_SQL.PARSE (vn_ins_cur_id, vs_insert_sql, DBMS_SQL.NATIVE);
  
  -- 바인드 배열 연결 
  DBMS_SQL.BIND_ARRAY ( vn_ins_cur_id, ':a', vn_ids_array);
  DBMS_SQL.BIND_ARRAY ( vn_ins_cur_id, ':b', vs_name_array);
  DBMS_SQL.BIND_ARRAY ( vn_ins_cur_id, ':c', vd_dt_array);
  
  -- INSERT문 실행
  vn_ins_return := DBMS_SQL.EXECUTE (vn_ins_cur_id);
  
  -- 커서 닫기
  
  CLOSE vc_cur; -- SELECT문 커서   
  DBMS_SQL.CLOSE_CURSOR (vn_ins_cur_id);  -- insert 문 커서
  
  COMMIT;  
  
END;
/
