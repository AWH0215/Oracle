/*
1. 101번 사원에 대해 아래의 결과를 산출하는 쿼리를 작성해 보자.
---------------------------------------------------------------------------------------
사번   사원명   job명칭 job시작일자  job종료일자   job수행부서명
---------------------------------------------------------------------------------------
*/

select a.employee_id, a.emp_name, d.job_title, b.start_date, b.end_date, c.department_name
  from employees a,
       job_history b,
       departments c,
       jobs d
 where a.employee_id   = b.employee_id
   and b.department_id = c.department_id
   and b.job_id        = d.job_id
   and a.employee_id = 101;
