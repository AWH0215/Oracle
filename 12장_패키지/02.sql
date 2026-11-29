/*
2. 오라클에서는 채번을 할 때, 보통 시퀀스 객체를 사용한다.
   예를 들어, 신규 사원 입력 시 사번을 가져와야 하는데, 이 때 사번 시퀀스를 생성해 놓으면 "사번시퀀스.NEXTVAL"로 다음 순번의 사번을 가져올 수 있다.
   ch12_seq_pkg란 이름의 패키지에 시퀀스 처럼 동작하도록 get_nextval 이란 함수를 만들어보자.
   이 함수는 세션별 시퀀스 값을 가져와야 하며 초기값은 1, 1씩 증가하고 세션이 달라지면 다시 초기값을 가져와야 한다.
*/

SET SERVEROUTPUT ON

CREATE OR REPLACE PACKAGE ch12_seq_pkg IS
   -- 다음 시퀀스 번호 반환 함수 
    FUNCTION get_nextval RETURN NUMBER;
END ch12_seq_pkg;
/


CREATE OR REPLACE PACKAGE BODY ch12_seq_pkg IS
    -- 시퀀스 번호를 가진 내부(PRIVATE) 변수 선언 
    cv_seq NUMBER := 0;
    
    -- 다음 시퀀스 번호 반환 함수 
    FUNCTION get_nextval RETURN NUMBER
    IS     
    BEGIN
       -- 1을 증가시킨다. 
       cv_seq := cv_seq + 1;
       -- 시퀀스 번호 반환 
       RETURN cv_seq;
    END get_nextval;
END ch12_seq_pkg;
/

-- 같은 세션에서 호출할 때마다 1, 2 로 증가한다
SELECT ch12_seq_pkg.get_nextval AS nextval FROM dual;
SELECT ch12_seq_pkg.get_nextval AS nextval FROM dual;
