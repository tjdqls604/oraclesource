-- scott 데이터베이스에 접속 

-- select : read

-- EMP 테이블의 모든 내용 보기
SELECT * FROM EMP e;

-- 조회할 때 특정 행 단위로 조회(selection)
-- 조회할 때 특정 열 단위로 조회(projection)

SELECT e.ENAME, e.EMPNO ,e.MGR O  
FROM EMP e; 

-- 중복 데이터 제거
SELECT DISTINCT deptno FROM EMP e;

-- job 중복 데이터 제거
SELECT DISTINCT e.JOB  FROM EMP e;

-- as 별칭
-- "별칭" or 별칭(단, 별칭에 공백이 있다면 반드시 ""사용) 가능 
-- as 생략 가능
SELECT e.EMPNO "사원번호", e.SAL * 12 AS 연봉
FROM EMP e;

--정렬: order by
-- 오름차순(default) : asc / 내림차순 : desc
SELECT e.EMPNO,e.ENAME 
FROM EMP e
ORDER BY e.EMPNO DESC;


--e.EMPNO,e.ENAME,e.sal /sal 내림차순
SELECT e.EMPNO,e.ENAME,e.SAL  
FROM EMP e 
ORDER BY e.SAL DESC; 

--e.EMPNO,e.ENAME,e.sal /deptno 오름차순, sal 내림차순
SELECT e.EMPNO,e.ENAME,e.SAL  
FROM EMP e 
ORDER BY e.deptno ASC, e.sal DESC; 

--emp 테이블의 별칭 deptno 내림, ename 오름
-- empno(EMPLOYEE_NO), ename(EMPLOYEE_NAME), mgr(MANAGER)
-- sal(SALARY), comm(COMMISSION), DEPTNO(DEPARTMENT_NO)
SELECT  e.EMPNO "EMPLOYEE_NO",e.ENAME "EMPLOYEE_NAME",e.MGR "MANAGER",e.SAL "SALARY" ,e.COMM "COMMISSION",e.DEPTNO "DEPARTMENT_NO" 
FROM EMP e 
ORDER BY e.DEPTNO DESC, e.ENAME ASC;

-- 조건
-- 부서번호가 30번인 직원 조회
-- =: 같다
SELECT *
FROM EMP e 
WHERE e.DEPTNO = 30

-- empno가 7782 인 직원 조회
SELECT *
FROM  EMP e 
WHERE e.EMPNO =7782;

--부서번호가 30번이고 사원직책이 salesman 직원 조회
-- string = '문자(대소문자구별)'
SELECT * 
FROM  EMP e 
WHERE e.DEPTNO = 30 AND e.JOB = 'SALESMAN';
-- 사원번호가 7499 부서번호가 30인 사원 조회
SELECT * 
FROM  EMP e 
WHERE e.DEPTNO = 30 AND e.EMPNO  = 7499;

--부서번호가 30 이거나(OR) 사원직책이 CLERK 사원 조회
SELECT * 
FROM  EMP e 
WHERE e.DEPTNO = 30 OR  e.JOB   = 'CLERK';

-- sal(월급)
-- 연봉이 36000 인 사원의 전세 정보 조회
SELECT * FROM EMP e WHERE e.SAL  *12 = 36000;

-- 월급여가 3000초과인 사원의 전체 정보 조회
SELECT * FROM EMP e WHERE e.SAL > 3000;
-- 월급여가 2500이상이고 사원직책이  ANALYST 인 사원정보 조회
SELECT * FROM EMP e WHERE e.SAL >= 2500 AND e.JOB ='ANALYST';
-- 사원직책이 MANAGER, SALESMAN, CLERK 인 사원정보 조회
SELECT * FROM EMP e WHERE e.JOB = 'MANAGER' OR E.JOB = 'SALESMAN' OR E.JOB = 'CLERK'

-- ename 의 시작이 f 이후의 문자로 시작하는 사원정보를 조회
SELECT * FROM EMP e WHERE e.ENAME >= 'F';

-- =(같다) != (같지 않다)
SELECT * FROM EMP e WHERE e.SAL != 3000;
SELECT * FROM EMP e WHERE e.SAL <> 3000;
SELECT * FROM EMP e WHERE e.SAL ^= 3000;

-- IN
SELECT * FROM EMP e 
WHERE e.JOB IN('MANAGER' ,'SALESMAN', 'CLERK');

--NOT IN
SELECT * FROM EMP e 
WHERE e.JOB NOT IN('MANAGER' ,'SALESMAN', 'CLERK');
--부서번호가 10이거나 20번인 사원 조회
SELECT * FROM EMP e 
WHERE e.DEPTNO  IN(10,20);

--특정 범위 있는 값 추출할 때 사용 : BETWEEN A AND B
-- 급여가 2000 이상 3000 이하인 사원정보 조회
SELECT *
FROM EMP e 
WHERE E.SAL BETWEEN 2000 AND 3000;
--2000 이상 3000이하가 아닌 사원정보 조회
SELECT *
FROM EMP e 
WHERE E.SAL NOT BETWEEN 2000 AND 3000;

-- like : 특정 문자 또는 특정 문자열을 포함하는 데이터르 조회
-- _: 한 개의 문자 데이터를 의미
-- %: 길이와 상관없이 모든 문자 데이터를 의미

--사원 이름이 S로 시작하는 사원 정보 조회
SELECT *
FROM  EMP e
WHERE e.ENAME LIKE 'S%';

-- 사원 이름의 두번째 글자가 L인 사원 정보조회
SELECT *
FROM  EMP e
WHERE e.ENAME LIKE '_L%';
-- 사원 이름에 AM이 포함되어 있는 사원 만 조회
SELECT *
FROM  EMP e
WHERE e.ENAME LIKE '%AM%';

-- 사원 이름에 AM이 포함되어 있지 않는 사원만 조회
SELECT *
FROM  EMP e
WHERE e.ENAME NOT LIKE '%AM%';

-- IS NULL
-- comm 이 NULL 인 직원 조회
SELECT *
FROM EMP e 
WHERE e.COMM  IS null;

-- mgr이 NULL인 직원 조회
SELECT *
FROM EMP e 
WHERE e.mgr  IS null;

-- NULL 에 산술, 비교 연산시 결과값은 모두 null이다
SELECT e.SAL, e.COMM ,e.SAL * e.COMM 
FROM EMP e 

-- 집합 연산자
-- UNION, UNION ALL(중복인 결과값도 출력), MINUS, INTERSECT

SELECT e.EMPNO , e.ENAME , e.SAL, e.DEPTNO 
FROM EMP e WHERE e.DEPTNO = 10
UNION ALL 
SELECT e.EMPNO , e.ENAME , e.SAL, e.DEPTNO  
FROM EMP e WHERE e.DEPTNO = 10;

SELECT e.EMPNO , e.ENAME , e.SAL, e.DEPTNO 
FROM EMP e 
MINUS  
SELECT e.EMPNO , e.ENAME , e.SAL, e.DEPTNO  
FROM EMP e WHERE e.DEPTNO = 10;

SELECT e.EMPNO , e.ENAME , e.SAL, e.DEPTNO 
FROM EMP e 
INTERSECT   
SELECT e.EMPNO , e.ENAME , e.SAL, e.DEPTNO  
FROM EMP e WHERE e.DEPTNO = 10;

----
-- 연습문제
--1. 사원명이 S로 끝나는 사원 데이터 조회
SELECT *
FROM EMP e
WHERE e.ENAME LIKE '%S';
--2. 30번 부서에서 근무하고 있는 사원 중에서 job  이 SALESMAN인 사원의 사원번호,이름,직책,급여,부서번호 조회
SELECT e.EMPNO ,e.JOB ,e.SAL ,e.DEPTNO  
FROM EMP e 
WHERE e.DEPTNO  = 30 AND E.JOB = 'SALESMAN';   
--3. 20번,30번 부서에 근무하고 있는 사원 중 급여가 2000초과인 사원을 다음 두가지 방식의
--SELECT 문을 사용하여 사원번호,이름,직책,급여,부서번호를 출력
--집합 연산자를 사용하지 않는 방식

SELECT e.EMPNO ,e.JOB,e.SAL ,e.DEPTNO  
FROM EMP e 
WHERE e.DEPTNO IN (20,30) AND e.SAL > 2000;
--집합 연산자를 사용한 방식
SELECT e.EMPNO ,e.JOB,e.SAL ,e.DEPTNO  
FROM EMP e 
WHERE e.SAL > 2000
MINUS
SELECT e.EMPNO ,e.JOB,e.SAL ,e.DEPTNO  
FROM EMP e
WHERE e.DEPTNO = 10;

--4. NOT BETWEEN A AND B 연산자를 사용하지 않고 급여 열이 2000 이상 3000이하 범위 이외의 값을
--가진 데이터만 출력
SELECT *
FROM EMP e 
WHERE e.SAL < 2000 OR e.sal > 3000;
--5. 사원 이름에 E가 포함된 30번 부서의 사원 중 급여가 1000~2000 사이가 아닌 사원이름,사원번호,
--급여,부서번호를 출력
SELECT e.EMPNO ,e.ENAME ,e.SAL ,e.DEPTNO 
FROM EMP e 
WHERE e.ENAME LIKE '%E%' AND e.DEPTNO = 30 AND e.SAL NOT BETWEEN 1000 AND 2000;
--6. 추가수당이 존재하지 않고 상급자가 있으며, 직책이 MANAGER,CLERK 인 사원 중에서 사원 이름의
--두번째 글자가 L이 아닌 사원의 정보 출력 

SELECT *
FROM EMP e 
WHERE e.COMM IS NULL AND e.mgr IS NOT NULL AND e.job in('MANAGER','CLERK') AND e.ENAME NOT LIKE '_L%';

-- 오라클 함수
-- 1. 문자함수
-- upper(), lower(), initcap()

SELECT e.ENAME , UPPER(e.ENAME ),LOWER(e.ENAME ), INITCAP(e.ENAME)
FROM EMP e;

--job 이 salesman 인 직원조 회
='salesman'

-- length(), lengthb() 길이 구하는 함수 바이트 수 반환
SELECT e.ENAME ,LENGTH(e.ENAME ),LENGTHB(e.ENAME )
FROM EMP e;
-- dual : 더미테이블
-- 한글 한자당 3byte
SELECT LENGTH('한글'), LENGTHB('한글')
FROM dual;


-- 직책 이름이 6자리 이상인 사원 조회
SELECT *
FROM EMP e
WHERE LENGTH(e.JOB) >= 6;


--substr(문자열데이터,시작위치,추출 길이) : 부분 문자열 추출
SELECT e.job,SUBSTR(e.job,1,2),SUBSTR(e.job,3,2),SUBSTR(e.job,5)
FROM EMP e; 

SELECT e.job,SUBSTR(e.job,-LENGTH(e.JOB )),SUBSTR(e.job,-LENGTH(e.JOB ),2),SUBSTR(e.job,-3)
FROM EMP e; 


-- instr(원본문자열,찾을문자,시작위치,찾으려는 문자가 몇번째인지) : 문자열 데이터 안에서 특정 문자 위치 찾기
-- index : 1부터 시작 
SELECT INSTR('HELLO ORACLE!','L') AS INSTR_1,
INSTR('HELLO ORACLE!','L',5) AS INSTR_2,
INSTR('HELLO ORACLE!','L',2,2) AS INSTR_3
FROM dual; 

--instr() 이용해서 사원이름에 S가 있는 사원 조회
SELECT * 
FROM EMP e
WHERE INSTR(e.ENAME ,'S') > 0;

-- replace(원본,찾는문자,대체문자)
-- 010-1234-5678
SELECT '010-1234-5678', REPLACE('010-1234-5678','-')
FROM dual;

-- concat(문자1,문자2) : 두 문자열 데이터 연결
-- 7369 : SMITH
SELECT e.EMPNO ,e.ENAME, CONCAT(e.EMPNO,e.ENAME), CONCAT(e.EMPNO ,CONCAT(':',e.ENAME)) 
FROM EMP e



--||
SELECT e.EMPNO ,e.ENAME, e.EMPNO||e.ENAME, e.EMPNO ||':'||e.ENAME 
FROM EMP e

-- 데이터의 공간을 특정 문자로 채우는 LPAD, RPAD
SELECT 'Oracle',
LPAD('Oracle',10,'#'), 
RPAD('Oracle',10,'*'),
LPAD('Oracle',10),
RPAD('Oracle',10)
FROM dual;

SELECT RPAD('971225-',14,'*')
FROM dual;

-- 특정 문자를 지우는 TRIM, LTRIM, RTRIM
-- 삭제할 문자 미지정 시 공백 제거
SELECT '[' || TRIM('_'FROM '__Oracle__') || ']' AS trim,
       '[' || LTRIM('<_Oracle_>','_<') || ']' AS ltrim,
       '[' || RTRIM('<_Oracle_>','>_') || ']' AS rtrim
FROM dual;


--2.숫자함수
--round(), trunc(), cell(), floor(), mod()
SELECT ROUND(1234.5678) AS roound,
ROUND(1234.5678,0) AS round0,
ROUND(1234.5678,1) AS round1,
ROUND(1234.5678,2) AS round2,
ROUND(1234.5678,-1) AS round_minus1,
ROUND(1234.5678,-2) AS round_minus2
FROM dual;



SELECT TRUNC(1234.5678) AS TRUNC,
TRUNC(1234.5678,0) AS TRUNC0,
TRUNC(1234.5678,1) AS TRUNC1,
TRUNC(1234.5678,2) AS TRUNC2,
TRUNC(1234.5678,-1) AS TRUNC_minus1,
TRUNC(1234.5678,-2) AS TRUNC_minus2
FROM dual;

--ceil() : 지정한 숫자와 가까운 큰 정수
--floor() : 지정한 숫자와 가까운 작은 정수
SELECT ceil(3.14), FLOOR(3.14),ceil(-3.14), FLOOR(-3.14)
FROM dual;


-- mod() == % 
SELECT mod(15,6), mod(10,2), mod(11,2)
FROM dual;

--3. 날짜함수
SELECT SYSDATE, SYSDATE-1, SYSDATE +1 
FROM dual;

--현재 날짜를 기준으로 3개월 이후 날짜 조회 : add_months()
SELECT SYSDATE, ADD_MONTHS(SYSDATE,3)
FROM dual;

-- 두 날짜간의 개월 수 차이 : months_between()
SELECT e.EMPNO ,e.HIREDATE ,SYSDATE ,MONTHS_BETWEEN(e.HIREDATE ,SYSDATE ) AS month1,
MONTHS_BETWEEN(SYSDATE, e.HIREDATE) AS month2,
trunc(MONTHS_BETWEEN(SYSDATE, e.HIREDATE)) AS month3
FROM EMP e

--last_day(날짜) : 날짜가 속한 달의 마지막 날짜 출력
--next_day(날짜, 요일) : 특정 날짜를 기준으로 돌아오는 요일의 날짜 출력
SELECT SYSDATE , LAST_DAY(SYSDATE),NEXT_DAY(SYSDATE,'금요일')
FROM dual;

--형변환 함수
-- 1) to_char() : 숫자,날짜 데이터 => 문자 데이터 변환
-- 2) to_number() : 문자 데이터 => 숫자 데이터 변환
-- 3) to_date() : 문자 데이터 => 날짜 데이터 변환

SELECT SYSDATE, TO_CHAR(sysdate,'YYYY/MM/DD')
FROM dual;


SELECT SYSDATE,
TO_CHAR(sysdate, 'MM'),
TO_CHAR(sysdate, 'MON'),
TO_CHAR(sysdate, 'MONTH'),
TO_CHAR(sysdate, 'DD'),
TO_CHAR(sysdate, 'DY'),
TO_CHAR(sysdate, 'DAY')
FROM dual;


SELECT SYSDATE,
TO_CHAR(sysdate, 'HH24:MI:SS'),
TO_CHAR(sysdate, 'HH12:MI:SS AM'),
TO_CHAR(sysdate, 'HH:MI:SS P.M.')
FROM dual;


-- 문자숫자와 산술연산 시 자동으로 숫자 데이터로 형변환 발생
SELECT 1300 - '1500', '1300'+1500
FROM dual;

--SELECT '1,300' - '1,500', '1,300'+'1,500'
--FROM dual;

SELECT TO_NUMBER('1,300','999,999') - TO_NUMBER('1,500','999,999')
FROM dual;

-- 널 처리함수
-- NVL(널깂,널일때 변경힐값), NVL2(널깂,널이아닐때,널일때변경힐값)

--NULL + 숫자 = NULL
SELECT e.EMPNO ,e.ENAME,e.SAL ,e.COMM ,e.SAL + e.COMM  
FROM EMP e;


SELECT e.EMPNO ,e.ENAME,e.SAL ,NVL(e.COMM,0) ,e.SAL + NVL(e.COMM,0)  
FROM EMP e; 

SELECT e.EMPNO ,
e.ENAME,
e.SAL ,
NVL2(e.COMM,'o','x'),
NVL2(e.COMM,e.SAL * 12 + e.COMM,e.SAL * 12)  
FROM EMP e; 






































































































































