/*
4. 3번 문제를 이용해 월별로 판매금액이 가장 하위에 속하는 대륙 목록을 뽑아보자.
   ( 대륙목록은 countries 테이블의 country_region에 있으며, country_id 컬럼으로 customers 테이블과 조인을 해서 구한다.)

---------------------------------
매출월    지역(대륙)  매출금액
---------------------------------
199801    Oceania      xxxxxx
199803    Oceania      xxxxxx
...
---------------------------------
*/

WITH basis AS ( SELECT c.country_region, s.sales_month, SUM(s.amount_solD) AS amt
                  FROM sales s, 
                       customers b,
                       countries c
                 WHERE s.cust_id = b.CUST_ID
                   AND b.COUNTRY_ID = c.COUNTRY_ID
                 GROUP BY c.country_region, s.sales_month
              ),
     real_data AS ( SELECT sales_month, 
                           country_region,
                           amt,
                           RANK() OVER ( PARTITION BY sales_month ORDER BY amt ) ranks
                      FROM basis
                   )
 select *
 from real_data
 where ranks = 1;
