/*
2. 아래의 쿼리는 사원테이블에서 JOB_ID가 'SH_CLERK'인 사원을 조회하는 쿼리이다.

SELECT employee_id, emp_name, hire_date
FROM employees
WHERE job_id = 'SH_CLERK'
ORDER By hire_date;

EMPLOYEE_ID EMP_NAME             HIRE_DATE
----------- -------------------- -------------------
        184 Nandita Sarchand     2004/01/27 00:00:00
        192 Sarah Bell           2004/02/04 00:00:00
        185 Alexis Bull          2005/02/20 00:00:00
        193 Britney Everett      2005/03/03 00:00:00
        188 Kelly Chung          2005/06/14 00:00:00
....
....
        199 Douglas Grant        2008/01/13 00:00:00
        183 Girard Geoni         2008/02/03 00:00:00

사원테이블에서 퇴사일자(retire_date)는 모두 비어있는데, 위 결과에서 사원번호가 184인 사원의 퇴사일자는 다음으로 입사일자가 빠른 192번 사원의 입사일자라고 가정해서
다음과 같은 형태로 결과를 추출해낼 수 있도록 쿼리를 작성해 보자. (입사일자가 가장 최근인 183번 사원의 퇴사일자는 NULL이다)

EMPLOYEE_ID EMP_NAME             HIRE_DATE             RETIRE_DATE
----------- -------------------- -------------------  ---------------------------
        184 Nandita Sarchand     2004/01/27 00:00:00  2004/02/04 00:00:00
        192 Sarah Bell           2004/02/04 00:00:00  2005/02/20 00:00:00
        185 Alexis Bull          2005/02/20 00:00:00  2005/03/03 00:00:00
        193 Britney Everett      2005/03/03 00:00:00  2005/06/14 00:00:00
        188 Kelly Chung          2005/06/14 00:00:00  2005/08/13 00:00:00
....
....
        199 Douglas Grant        2008/01/13 00:00:00  2008/02/03 00:00:00
        183 Girard Geoni         2008/02/03 00:00:00
*/

SELECT employee_id, emp_name, hire_date,
       LEAD(hire_date) OVER ( PARTITION BY JOB_ID ORDER BY HIRE_DATE) AS retire_date
FROM employees
WHERE job_id = 'SH_CLERK'
ORDER BY hire_date;
