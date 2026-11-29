/*
2. 다차원 컬렉션 절에서 요소의 타입이 테이블형 레코드인 중첩테이블을 선언해 사원정보를 출력하였다.
   이번에는 중첩테이블 대신 연관배열을 사용해서 사원명을 인덱스로 해서 이메일 정보를 출력하는 익명블록을 작성해보자.
*/

SET SERVEROUTPUT ON

DECLARE
    -- 연관배열 선언
    TYPE av_type IS TABLE OF employees.email%TYPE INDEX BY employees.emp_name%TYPE;

   -- 연관배열 변수선언
   vav_test  av_type;
BEGIN
  -- 커서와 연결된 for문을 돌면서 연관배열에 데이터를 넣는다. 
  FOR rec IN ( SELECT emp_name, email
                 FROM employees )
  LOOP
     -- 인덱스 키로 사원명을, 값으로 이메일을 넣는다. 
     vav_test(rec.emp_name) := rec.email;  
  END LOOP;
    
  DBMS_OUTPUT.PUT_LINE( 'Elizabeth Bates 의 이메일 주소는 ' || vav_test('Elizabeth Bates'));
  DBMS_OUTPUT.PUT_LINE( 'Kimberely Grant 의 이메일 주소는 ' || vav_test('Kimberely Grant'));  

END;
/
