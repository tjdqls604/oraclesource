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