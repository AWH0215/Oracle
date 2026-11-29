/*
5. 시스템 패키지인 DBMS_METADATA를 사용해 DBMS_OUTPUT 패키지 소스를 추출해보자.
*/

SELECT DBMS_METADATA.GET_DDL('PACKAGE', 'DBMS_OUTPUT', 'SYS')
  FROM DUAL;

   --소스를 추출해보면 이상한 문자로 가득차 있을 것이다. 그 이유는 dbms_output 시스템 패키지의
   --명세(스펙)은 공용이지만 body 부분은 감춰져있기 때문이다.
