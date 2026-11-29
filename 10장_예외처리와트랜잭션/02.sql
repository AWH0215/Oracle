/*
2. 다음과 같이 프로시저를 실행해 보고 결과가 어떻게 나왔는지 그 이유를 설명하라.
*/

SET SERVEROUTPUT ON

-- (문제에 주어진 입력)
EXEC ch10_iud_dep_proc (10, '총무기획부', 'I');


/*
ch10_departments 테이블은 department_id가 PRIMARY KEY인데 이미 존재하는 10번 부서에 대해 INSERT 작업을 하므로
시스템 오류(무결성 제약조건 위반)가 발생한다.
*/
