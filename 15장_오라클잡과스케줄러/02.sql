/*
2. DBMS_JOB 패키지를 사용해 매일 오후 5시에 한 번씩 테이블 통계정보를 생성하는 잡을 만들어보자.
*/

DECLARE 
  v_job_no NUMBER;
BEGIN
  
  DBMS_JOB.SUBMIT  ( 
    job       => v_job_no, 
    what      => 'ch15_example1_prc;', 
    next_date =>  SYSDATE, 
    interval  => 'TRUNC(SYSDATE) + 1 + 17/24' );

  COMMIT;
  
END;
/

-- 등록 확인
SELECT job, what, next_date, interval FROM user_jobs;
