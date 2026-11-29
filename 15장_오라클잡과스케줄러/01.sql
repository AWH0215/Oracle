/*
1. DBMS_STATS 패키지의 GATHER_TABLE_STATS 프로시저는 테이블과 컬럼의 통계정보를 수집하는 프로시저이다.
   테이블 통계정보란 테이블에 대한 각종 정보를 취합한 정보로 이는 오라클 내부엔진(옵티마이저)가 SQL 실행계획을 만들대 참조하는 정보이다.
   GATHER_TABLE_STATS 프로시저의 사용법은 다음과 같다.

   EXEC DBMS_STATS.GATHER_TABLE_STATS ( 소유자명, 테이블명 );

   USER_TABLES 시스템 뷰를 읽어 각 테이블에 대해 통계정보를 생성하는 프로시저를 ch15__example1_prc란 이름으로 만들어보자.
*/

CREATE OR REPLACE PROCEDURE ch15_example1_prc 
IS 
  vs_owner   VARCHAR2(30) := 'ORA_USER'; -- 오라클설치 환경에 따라 소유자명은 다름...
  vs_tab_nm  VARCHAR2(100);
BEGIN

  FOR C_TAB IN ( SELECT TABLE_NAME
                   FROM USER_TABLES 
                )
  LOOP
    vs_tab_nm := C_TAB.TABLE_NAME;
    
    DBMS_STATS.GATHER_TABLE_STATS ( vs_owner, vs_tab_nm );

  END LOOP;

END;
/
