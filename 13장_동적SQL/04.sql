/*
4. 3 번에서 작성한 익명블록을 DBMS_SQL 패키지로 변환해 작성해보자.
*/

SET SERVEROUTPUT ON
-- 다시 실행해도 같은 결과가 나오도록 복사본 테이블을 먼저 지운다
BEGIN EXECUTE IMMEDIATE 'DROP TABLE ch13_physicist_new PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/


DECLARE 
  vn_ids        ch13_physicist.ids%TYPE;
  vs_names      ch13_physicist.names%TYPE;
  vd_birth_dt   ch13_physicist.birth_dt%TYPE;
  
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
  
  DBMS_SQL.DEFINE_COLUMN ( vn_sel_cur_id, 1, vn_ids);
  DBMS_SQL.DEFINE_COLUMN ( vn_sel_cur_id, 2, vs_names, 80);   
  DBMS_SQL.DEFINE_COLUMN ( vn_sel_cur_id, 3, vd_birth_dt);
  
  vn_sel_return := DBMS_SQL.EXECUTE (vn_sel_cur_id);
  
  -- INSERT문 처리
  vs_insert_sql := 'INSERT INTO ' || vs_new_table || ' VALUES (:a, :b, :c)';
  DBMS_SQL.PARSE (vn_ins_cur_id, vs_insert_sql, DBMS_SQL.NATIVE);
  
  LOOP
    -- 결과건수가 없으면 루프를 빠져나간다. 
    IF DBMS_SQL.FETCH_ROWS (vn_sel_cur_id) = 0 THEN
       EXIT;
    END IF;
    
    --  패치된 결과값 받아오기 
    DBMS_SQL.COLUMN_VALUE ( vn_sel_cur_id, 1, vn_ids);
    DBMS_SQL.COLUMN_VALUE ( vn_sel_cur_id, 2, vs_names);
    DBMS_SQL.COLUMN_VALUE ( vn_sel_cur_id, 3, vd_birth_dt);
    
    -- INSERT문 바인드 변수 처리 
    DBMS_SQL.BIND_VARIABLE ( vn_ins_cur_id, ':a', vn_ids);
    DBMS_SQL.BIND_VARIABLE ( vn_ins_cur_id, ':b', vs_names);
    DBMS_SQL.BIND_VARIABLE ( vn_ins_cur_id, ':c', vd_birth_dt);
    
    -- INSERT문 실행
    vn_ins_return := DBMS_SQL.EXECUTE (vn_ins_cur_id);
    
  END LOOP;
  
  -- 커서 닫기
  DBMS_SQL.CLOSE_CURSOR (vn_sel_cur_id);  -- select 문 커서  
  DBMS_SQL.CLOSE_CURSOR (vn_ins_cur_id);  -- insert 문 커서 
  
  
END;
/
