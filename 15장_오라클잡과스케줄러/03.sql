/*
3. 2와 같은 작업을 만드는데 이번에는 DBMS_SCHEDULER 패키지를 사용해(잡 패키지만 사용해) 만들어보자.
*/

BEGIN DBMS_SCHEDULER.DROP_JOB('MY_EX_JOB1', TRUE); EXCEPTION WHEN OTHERS THEN NULL; END;
/

BEGIN
  DBMS_SCHEDULER.CREATE_JOB (
       job_name        => 'MY_EX_JOB1',
       job_type        => 'STORED_PROCEDURE',
       job_action      => 'ch15_example1_prc ',
       repeat_interval => 'FREQ=DAILY; INTERVAL=1; BYHOUR=17;',
       comments        => '연습문제15-3' );
END;
/

-- 등록 확인 (enabled 를 지정하지 않으면 FALSE 로 만들어진다)
SELECT job_name, enabled FROM user_scheduler_jobs WHERE job_name = 'MY_EX_JOB1';
