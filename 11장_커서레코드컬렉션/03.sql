/*
3. 사원명을 값으로 받기 위한 하는 중첩테이블 nt_ch11_emp 라는 이름으로 사용자정의 타입으로 만들어보자.
*/

-- 중첩 테이블 타입을 만든다. 
CREATE OR REPLACE TYPE nt_ch11_emp IS TABLE OF VARCHAR2(80);
/
