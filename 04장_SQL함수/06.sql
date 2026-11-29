/*
6. 4번 문제는 30~50대 까지만 표시했는데, 전 연령대를 표시하도록 쿼리를 작성하는데,
   이번에는 DECODE 대신 CASE 표현식을 사용해보자.
*/

SELECT CUST_NAME,
       CUST_YEAR_OF_BIRTH,
       CASE TRUNC((TO_CHAR(SYSDATE, 'YYYY') - CUST_YEAR_OF_BIRTH) / 10)
            WHEN 1 THEN '10대'
            WHEN 2 THEN '20대'
            WHEN 3 THEN '30대'
            WHEN 4 THEN '40대'
            WHEN 5 THEN '50대'
            WHEN 6 THEN '60대'
            WHEN 7 THEN '70대'
            ELSE '기타'
       END AS new_generation
  FROM CUSTOMERS;
