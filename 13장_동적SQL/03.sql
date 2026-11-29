/*
3. ch13_physicist 테이블에 대한 복사본 테이블을 만들고 복사본 데이터를 지운 다음,
   다시 ch13_physicist 테이블의 데이터를 선택해 변수에 담은 다음 이 변수를 이용해 복사본 테이블에 데이터를 넣는 익명블록을 만들어 보자.
*/

SET SERVEROUTPUT ON
-- 다시 실행해도 같은 결과가 나오도록 복사본 테이블을 먼저 지운다
BEGIN EXECUTE IMMEDIATE 'DROP TABLE ch13_physicist_new PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/


DECLARE 
  -- 커서타입 선언
  TYPE query_physicist  IS REF CURSOR;
  -- 커서 변수 선언
  myPhysicist  query_physicist;
  -- 반환값을 받을 레코드 선언
  empPhysicist  ch13_physicist%ROWTYPE;
  
  vs_new_table  VARCHAR2(50) := 'ch13_physicist_new';
  vs_insert_sql VARCHAR2(1000);
  vs_select_sql VARCHAR2(1000);

BEGIN
	-- 신규 테이블 생성
	ch13_exam_crt_table_proc ('ch13_physicist');
	-- 데이터 삭제
	EXECUTE IMMEDIATE  'TRUNCATE TABLE ' || vs_new_table;
	
	-- 먼저 원천 테이블 데이터를 선택한다. 
  vs_select_sql := 'SELECT * FROM ch13_physicist';
  
  OPEN myPhysicist  FOR  vs_select_sql;
  
  --루프를 돌며 커서변수에 담긴 값을 출력한다.
  LOOP
    FETCH myPhysicist  INTO  empPhysicist;
    EXIT WHEN myPhysicist%NOTFOUND;	
    
    -- 새로운 테이블에 INSERT 한다. 
    vs_insert_sql := 'INSERT INTO ' || vs_new_table || ' VALUES ( ' || empPhysicist.ids || ',' || '''' || empPhysicist.names || '''' || ',' || 
                     'TO_DATE(' || '''' || empPhysicist.birth_dt || '''' ||  ' ))';
                     
    EXECUTE IMMEDIATE vs_insert_sql;                 
  END LOOP;
  -- 커서를 닫는다
  CLOSE myPhysicist;
  
  COMMIT;
  
END;
/
