/*
4. 3과 동일한 잡을 만드는데 이번에는 프로그램 객체, 스케줄 객체를 사용해 만들어보자.
*/

BEGIN DBMS_SCHEDULER.DROP_JOB('MY_EX_JOB2', TRUE); EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN DBMS_SCHEDULER.DROP_PROGRAM('MY_EX_PRG1', TRUE); EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN DBMS_SCHEDULER.DROP_SCHEDULE('MY_EX_SCH1', TRUE); EXCEPTION WHEN OTHERS THEN NULL; END;
/

BEGIN
   DBMS_SCHEDULER.CREATE_PROGRAM (
        program_name   => 'MY_EX_PRG1',
        program_type   => 'STORED_PROCEDURE',
        program_action => 'ch15_example1_prc ',
        comments       => '연습문제15-4');
END;
/

BEGIN
   DBMS_SCHEDULER.CREATE_SCHEDULE (
        schedule_name   => 'MY_EX_SCH1',
        start_date      => NULL,
        repeat_interval => 'FREQ=DAILY; INTERVAL=1; BYHOUR=17;',
        end_date        => NULL,
        comments        => '연습문제15-4');
END;
/


BEGIN
  DBMS_SCHEDULER.CREATE_JOB (
       job_name            => 'MY_EX_JOB2',
       program_name        => 'MY_EX_PRG1',
       schedule_name       => 'MY_EX_SCH1',
       comments            => '연습문제15-4' );
END;
/

-- 등록 확인
SELECT job_name, program_name, schedule_name, enabled FROM user_scheduler_jobs WHERE job_name = 'MY_EX_JOB2';
