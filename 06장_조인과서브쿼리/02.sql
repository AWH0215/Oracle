/*
2. 아래의 쿼리를 수행하면 오류가 발생한다. 오류의 원인은 무엇인가?
(실행하면 ORA-01416 오류가 납니다. 이 화면을 캡처하세요.)
*/

select a.employee_id, a.emp_name, b.job_id, b.department_id
  from employees a,
       job_history b
 where a.employee_id      = b.employee_id(+)
   and a.department_id(+) = b.department_id;

/*
외부 조인의 경우, 조인조건에서 데이터가 없는 테이블의 컬럼에만 (+)를 붙여야 한다.
따라서 위 쿼리의 경우, and a.department_id(+) = b.department_id 가 아닌 and a.department_id = b.department_id(+)로 고쳐야 한다.
*/
