-- 사장만 출력
SELECT *
FROM EMPLOYEES
WHERE MANAGER_ID is NULL;

-- King 이라는 사원을 출력
SELECT *
FROM EMPLOYEES
WHERE LAST_NAME = 'King';

-- 월급이 5000 이상인 사원을
----  직원번호, 직원이름, 월급, 부서정보
----  월급 많은 순서로
----    EMPLOYEE_ID (칼럼명)        직원번호(별칭 , Alias)
SELECT  EMPLOYEE_ID                직원번호,
        LAST_NAME                        성,
        FIRST_NAME                 직원이름,
        SALARY                         월급,
        DEPARTMENT_ID              부서정보
FROM EMPLOYEES
WHERE SALARY >= 5000 
ORDER BY SALARY DESC;

-- 전화번호에 010이 포함된 직원
SELECT  E.employee_id     직원번호,
        E.first_name || ' ' || E.LAST_NAME 이름,
        E.phone_number
        FROM EMPLOYEES E
        WHERE E.PHONE_NUMBER LIKE '%010%';

-- 90번 부서의 직원 직원번호, 직원이름, 부서번호
SELECT EMPLOYEE_ID,
        first_name || ' ' || LAST_NAME,
        DEPARTMENT_ID
        FROM EMPLOYEES
        WHERE DEPARTMENT_ID = '90';
        
-- 부서가 없는 직원번호, 직원이름, 월급, 상사번호, 부서번호
SELECT EMPLOYEE_ID,
       FIRST_NAME,
       LAST_NAME,
       SALARY,
       MANAGER_ID,
       DEPARTMENT_ID
FROM EMPLOYEES
WHERE DEPARTMENT_ID IS NULL;
        
-- 부서번호가 60, 90 부서의 직원정보 (번호,이름, 이메일, 부서번호)
SELECT EMPLOYEE_ID,
       first_name || ' ' || LAST_NAME   직원이름,
       EMAIL,
       DEPARTMENT_ID
FROM EMPLOYEES
WHERE DEPARTMENT_ID IN (60, 90)
ORDER BY 직원이름 ASC;

-- 월급이 12000 이상인 직원의 번호, 이름, 이메일, 월급을 월급순으로 출력
SELECT  EMPLOYEE_ID                직원번호,
        LAST_NAME                        성,
        FIRST_NAME                 직원이름,
        EMAIL                        이메일,
        SALARY                         월급,
        DEPARTMENT_ID              부서정보
FROM EMPLOYEES
WHERE SALARY >= 12000 
ORDER BY SALARY DESC;
-- 월급이 10000~15000인 직원의 번호, 이름, 월급, 부서번호
SELECT  EMPLOYEE_ID                직원번호,
        LAST_NAME                        성,
        FIRST_NAME                 직원이름,
        SALARY                         월급,
        DEPARTMENT_ID              부서정보
FROM EMPLOYEES
WHERE SALARY BETWEEN 10000 AND 15000;

-- 직원이름이 GRANT인 직원을 찾으세요
-- UPPER(), LOWER(), INITCAP()
SELECT  *
FROM EMPLOYEES
WHERE UPPER(FIRST_NAME) = 'GRANT'
OR UPPER(LAST_NAME) = 'GRANT';

-- 사번, 이름, 월급, 10% 인상한 월급
SELECT EMPLOYEE_ID                               사번,
       FIRST_NAME   || ' ' || LAST_NAME          이름,
       SALARY                                    월급,
       SALARY * 1.1    "10% 인상한 월급"
FROM EMPLOYEES;

-- 사번, 이름, 월급, 보너스 연봉, 부서
-- 보너스 : 월급 * 보너스퍼센트
-- 데이터가 NULL 일때 처리 명령 : NVL(COMMISSION_PCT, 0)
-- NULL 값이 일반값을 계산하면 결과는 NULL
-- 연봉 : 월급 * 12 + 보너스 
SELECT EMPLOYEE_ID                               사번,
       FIRST_NAME   || ' ' || LAST_NAME          이름,
       SALARY                                    월급,
    --   COMMISSION_PCT                            보너스퍼센트,
      NVL(COMMISSION_PCT, 0)                      보너스퍼센트,
       NVL(COMMISSION_PCT*SALARY, 0)                     보너스,
       DEPARTMENT_ID                             부서,
       -- 연봉
       SALARY*12+NVL(COMMISSION_PCT*SALARY, 0)           연봉
FROM EMPLOYEES
ORDER BY SALARY*12+NVL(COMMISSION_PCT*SALARY, 0) DESC;




------------- 날짜 --------------------------
ALTER SESSION SET NLS_DATE_FORMAT='YYYY-MM-DD HH24:MI:SS'

SELECT 7 / 2  FROM DUAL; -- 3.5

SELECT SYSDATE FROM DUAL; --2026-12-16-05:39:58

-- 어제, 오늘, 내일
SELECT SYSDATE -1 어제,
       SYSDATE    오늘,
       SYSDATE +1 내일
FROM DUAL;
-- 1주일전날짜, 현재, 1주일 후 날짜

SELECT SYSDATE -7 "1주일전날짜",
       SYSDATE     오늘,
       SYSDATE +7  "1주일후날짜"
FROM DUAL;


SELECT SQRT(4), ROUND(SQRT(2), 3)
from dual;

-- 변환 함수
TO_DATE(문자) -> 날짜
TO_NUMBER(문자) -> 숫자
TO_CHAR(날짜) -> 문자
TO_CHAR(문자, 포맷) -> 문자형식

반올림 ROUND(실수, 자리수)
ROUND(123.45678, 3) ->123.457

짤림 TRUNC(실수, 자리수)
TRUNC(125.22335, 3) ->125.223 



SELECT ROUND(123.45678, 3)
FROM DUAL;

SELECT SYSDATE, SYSTIMESTAMP
FROM DUAL;


-- 2027년 12월 25일 -> 내년 XMAS 까지 며칠 남았나 : 날짜1 - 날짜2
-- 날짜는 문자로 표시 '2027-12-25'
SELECT TO_DATE('2027-12-25') - SYSDATE
FROM DUAL;

-- 년도에 따른 날짜 계산법
   년 * 365.2422 일 : 윤년포함

-- 월별처리
-- 함수

ADD_MONTHS(날짜,숫자)

SELECT ADD_MONTHS(SYSDATE, 1) 한달후,
       ADD_MONTHS(SYSDATE, -1) 한달전
       FROM DUAL;
       
MONTH_BETWEEN(날짜1, 날짜2)

SELECT SYSDATE FROM DEPARTMENTS;

-- 각 직원 근무년수
SELECT  EMPLOYEE_ID                                 직원번호,
        CONCAT(CONCAT(FIRST_NAME, ' '), LAST_NAME ) 직원이름,
        HIRE_DATE                                     입사일,
        ROUND((SYSDATE - HIRE_DATE) / 365.2422)        근무연수,
        ROUND(MONTHS_BETWEEN(SYSDATE, HIRE_DATE) / 12)         근무연수
FROM EMPLOYEES
;

-- 입사월의 첫번째 날짜와 마지막 날짜
SELECT EMPLOYEE_ID     사번,
        TO_CHAR(HIRE_DATE, 'YYYY-MM-DD')      입사일,
        TO_CHAR(TRUNC(HIRE_DATE, 'MONTH'), 'YYYY-MM-DD')    "입사월의 첫번째 날짜",
        TO_CHAR(LAST_DAY(HIRE_DATE), 'YYYY-MM-DD') "입사월의 마지막 날짜"
FROM   EMPLOYEES;


SELECT NEXT_DAY(SYSDATE, '수요일')
FROM DUAL;

SELECT TO_CHAR(1234.56789, '999,999,999.000')
FROM DUAL;

SELECT TO_CHAR(123456789, '99,999')
FROM DUAL;

SELECT SUBSTRB('ABCDEFG', 1, 4), SUBSTRB('가나다라마바사', 1, 4)  
FROM DUAL;

SELECT SYSDATE
        , TO_CHAR(SYSDATE, 'AM')
       
        , TO_CHAR(SYSDATE, 'YYYY')
         , TO_CHAR(SYSDATE, 'YYY')
          , TO_CHAR(SYSDATE, 'YY')
          , TO_CHAR(SYSDATE, 'MONTH')
          , TO_CHAR(SYSDATE, 'MON')
          , TO_CHAR(SYSDATE, 'DAY') -- 수요일
          , TO_CHAR(SYSDATE, 'DY') -- 수
          , TO_CHAR(SYSDATE, 'D') -- 4
          , TO_CHAR(SYSDATE, 'DD') --16
          , TO_CHAR(SYSDATE, 'DDD') -- 365일기준 며칠
        FROM DUAL;

SELECT EMPLOYEE_ID
        , SALARY
        , COMMISSION_PCT
        , NVL(COMMISSION_PCT, 0)
       -- , NVL(COMMISSION_PCT, ' ') : ERROR - TYPE 이 다르다
       , DECODE (COMMISSION_PCT, NULL, '보너스없음'
                                    , COMMISSION_PCT * SALARY   
       )
        FROM EMPLOYEES
        ;
        
        -- 요일 한자로 출력해주세요
        -- 일월화수목금토 日月火水木金土 曜日
        
        SELECT SYSDATE               날짜
            , TO_CHAR(SYSDATE, 'DY') 요일
            , DECODE(TO_CHAR(TO_DATE('2026-12-25'), 'DY'), '일', '日',
                                                           '월', '月',
                                                           '화', '火',
                                                           '수', '水',
                                                           '목', '木',
                                                           '금', '金',
                                                           '토', '土') 한자
            FROM DUAL
            ;


문자 함수

SELECT LENGTH('대한민국 KOREA 2026')
FROM DUAL;
