/*
2. 다음 문장을 실행해보자.

관리자사번(manager_id)이 145번인 사원을 찾아 위 테이블에 있는 사원의 사번과 일치하면 보너스 금액(bonus_amt)에 자신의 급여의 1%를 보너스로 갱신하고,
ex3_3 테이블에 있는 사원의 사번과 일치하지 않는 사원을 신규 입력 (이때 보너스 금액은 급여의 0.5%로 한다) 하는 MERGE 문을 작성해 보자.
*/

BEGIN EXECUTE IMMEDIATE 'DROP TABLE ex3_3 PURGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

CREATE TABLE ex3_3 (
       employee_id NUMBER,
       bonus_amt   NUMBER DEFAULT 0);

DELETE ex3_3;

INSERT INTO ex3_3 (employee_id)
SELECT e.employee_id
  FROM employees e, sales s
 WHERE e.employee_id = s.employee_id
   AND s.SALES_MONTH BETWEEN '200010' AND '200012'
 GROUP BY e.employee_id;

COMMIT;


MERGE INTO ex3_3 d
     USING (SELECT employee_id, salary, manager_id
              FROM employees
             WHERE manager_id = 145) b
        ON (d.employee_id = b.employee_id)
 WHEN MATCHED THEN 
      UPDATE SET d.bonus_amt = d.bonus_amt + b.salary * 0.01
 WHEN NOT MATCHED THEN 
      INSERT (d.employee_id, d.bonus_amt) VALUES (b.employee_id, b.salary *.005) ;
