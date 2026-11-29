/*
5. 다음과 같은 형태, 즉 지역과 각 월별 대출총잔액을 구하는 쿼리를 작성해 보자.

---------------------------------------------------------------------------------------
지역   201111   201112    201210    201211   201212   203110    201311
---------------------------------------------------------------------------------------
서울
부산
...
...
---------------------------------------------------------------------------------------
*/

SELECT REGION,
       SUM(AMT1) AS "201111",
       SUM(AMT2) AS "201112",
       SUM(AMT3) AS "201210",
       SUM(AMT4) AS "201211",
       SUM(AMT5) AS "201212",
       SUM(AMT6) AS "201310",
       SUM(AMT7) AS "201311"
  FROM (
         SELECT REGION,
                CASE WHEN PERIOD = '201111' THEN LOAN_JAN_AMT ELSE 0 END AMT1,
                CASE WHEN PERIOD = '201112' THEN LOAN_JAN_AMT ELSE 0 END AMT2,
                CASE WHEN PERIOD = '201210' THEN LOAN_JAN_AMT ELSE 0 END AMT3,
                CASE WHEN PERIOD = '201211' THEN LOAN_JAN_AMT ELSE 0 END AMT4,
                CASE WHEN PERIOD = '201212' THEN LOAN_JAN_AMT ELSE 0 END AMT5,
                CASE WHEN PERIOD = '201310' THEN LOAN_JAN_AMT ELSE 0 END AMT6,
                CASE WHEN PERIOD = '201311' THEN LOAN_JAN_AMT ELSE 0 END AMT7
           FROM KOR_LOAN_STATUS
       )
 GROUP BY REGION
 ORDER BY REGION;
