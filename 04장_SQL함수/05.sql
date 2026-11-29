/*
5. 고객 테이블(CUSTOMERS)에는 고객의 출생년도(cust_year_of_birth) 컬럼이 있다. 현재일 기준으로 이 컬럼을 활용해
   30대, 40대, 50대를 구분해 출력하고, 나머지 연령대는 '기타'로 출력하는 쿼리를 작성해보자.
*/

SELECT CUST_NAME, 
       CUST_YEAR_OF_BIRTH, 
       DECODE( TRUNC((TO_CHAR(SYSDATE, 'YYYY') - CUST_YEAR_OF_BIRTH)/10), 3, '30대', 
                                                                          4, '40대',
                                                                          5, '50대',
                                                                          '기타') generation
FROM CUSTOMERS;
