-- =====================================================================
--  수박 쇼핑몰 - 상품 후기(댓글) 게시판
--  상황: 수박을 산 고객들이 후기 댓글을 남긴다. 이 댓글을 저장할 DB와 테이블을 만들어 보자!
--
--  [DDL] 구조를 만든다      : CREATE / ALTER / RENAME / DROP / TRUNCATE
--  [DML] 데이터를 다룬다    : CRUD
--        C (Create)  등록   → INSERT
--        R (Read)    조회   → SELECT
--        U (Update)  수정   → UPDATE
--        D (Delete)  삭제   → DELETE
--
--  ※ 위에서부터 순서대로 실행하세요.
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1. [DDL] 데이터베이스(스키마) 만들기  - CREATE DATABASE
-- ---------------------------------------------------------------------

-- 수박 DB 스키마를 만들어라
CREATE DATABASE watermelon;

-- 백틱을 사용하는 경우 (공백, 특수문자, 예약어 관련)
-- 공백이 포함된 이름
CREATE DATABASE `my watermelon db`;

-- 테이블은 DB를 선택한 뒤에 만들 수 있고, 컬럼이 최소 1개는 있어야 한다
USE watermelon;
-- 특수문자 포함
CREATE TABLE `order#1` (id INT);
-- 예약어인 경우 백틱 필요
CREATE TABLE `order` (id INT);

-- 백틱 실습용으로 만든 것들 정리
DROP DATABASE `my watermelon db`;
DROP TABLE `order#1`;
DROP TABLE `order`;

-- 같은 이름의 DB가 이미 있으면 다시 만들 수 없으므로(Error 1007) 지우고 다시 만든다
DROP DATABASE watermelon;

-- 수박 DB 스키마를 만들어라
-- 문자 세트는 utf8mb4가 사실상 표준 (한글, 이모지까지 저장 가능)
-- utf8mb4_unicode_ci 콜레이션도 많이 사용함 (MySQL 8.0 기본값은 utf8mb4_0900_ai_ci)
CREATE DATABASE watermelon CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 데이터베이스 확인
SHOW DATABASES;

-- 수박 DB를 사용하겠다
USE watermelon;


-- ---------------------------------------------------------------------
-- 2. [DDL] 후기 게시판 테이블 만들기  - CREATE TABLE
-- ---------------------------------------------------------------------

-- board 테이블이 있다면 삭제
DROP TABLE IF EXISTS board;

-- board 테이블을 생성
-- ~~이런이런 조건(데이터 타입)으로 만들어라
CREATE TABLE board (
    BOARD_ID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,  -- 게시물 ID (자동 증가)
    BOARD_TITLE VARCHAR(30),  -- 게시물 제목 (최대 30자)
    BOARD_CONTENT VARCHAR(500),  -- 게시물 내용 (최대 500자)
    REGISTER_ID VARCHAR(20),  -- 등록자 ID (최대 20자)
    REGISTER_DATE DATETIME DEFAULT CURRENT_TIMESTAMP,  -- 등록일자 (기본값: 현재 날짜와 시간)
    UPDATER_ID VARCHAR(20),  -- 수정자 ID (최대 20자)
    UPDATER_DATE DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP  -- 수정일자 (수정될 때마다 현재 날짜와 시간으로 자동 변경)
);

-- board 테이블의 컬럼을 조회
SHOW COLUMNS FROM board;

-- 축약 문법
DESC board;


-- ---------------------------------------------------------------------
-- 3. [DDL] 테이블 수정하기  - RENAME / ALTER
-- ---------------------------------------------------------------------

-- 테이블 이름 변경
RENAME TABLE board TO product;
DESC product;

-- 테이블 이름 확인하기
SHOW TABLES;

-- 원래대로 테이블 이름 복원
RENAME TABLE product TO board;

-- 열 이름과 타입, NOT NULL 제약조건 추가
ALTER TABLE board CHANGE BOARD_TITLE BOARD_TITLENAME VARCHAR(50) NOT NULL;

-- 열 수정 확인
DESC board;

-- 원래대로 열 이름 복원
ALTER TABLE board CHANGE BOARD_TITLENAME BOARD_TITLE VARCHAR(30);


-- =====================================================================
--  여기서부터 CRUD (데이터 다루기)
-- =====================================================================


-- ---------------------------------------------------------------------
-- 4. [C] Create : 후기 등록하기  - INSERT
-- ---------------------------------------------------------------------

-- 데이터 삽입 (BOARD_ID, 날짜는 자동으로 채워짐)
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('수박', '수박이 신선해요', '공룡');      -- 1번
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('수박2', '수박이 신선해요', '공룡');     -- 2번
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('수박5', '수박이 신선해요', '공룡5');    -- 3번

-- 영구적으로 저장
-- MySQL은 자동커밋(autocommit)이 기본이라 INSERT 순간 이미 저장됨
-- COMMIT은 START TRANSACTION으로 트랜잭션을 시작했을 때 의미가 있다
COMMIT;

-- 데이터 조회
SELECT * FROM board;

-- 추가 데이터 삽입
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('수박이 안와요', '3일이나 기다렸어요', '사슴');   -- 4번
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('파손', '수박이 깨져서 왔어요', '토끼');          -- 5번


-- ---------------------------------------------------------------------
-- 5. [R] Read : 후기 조회하기  - SELECT ... WHERE
-- ---------------------------------------------------------------------

-- 전체 조회
SELECT * FROM board;

-- 특정 조건으로 데이터 검색
-- BOARD_ID가 1인 것 찾기
SELECT * FROM board WHERE BOARD_ID = 1;

-- TITLE이 '파손'인 것 찾기
SELECT * FROM board WHERE BOARD_TITLE = '파손';

-- REGISTER_ID에 '5'가 포함된 값 검색
SELECT * FROM board WHERE REGISTER_ID LIKE '%5%';

-- REGISTER_ID가 '사슴'인 것 찾기
SELECT * FROM board WHERE REGISTER_ID = '사슴';

-- BOARD_ID가 1부터 3까지인 레코드 선택
SELECT * FROM board WHERE BOARD_ID BETWEEN 1 AND 3;

-- 또는
SELECT * FROM board WHERE BOARD_ID >= 1 AND BOARD_ID <= 3;

-- BOARD_CONTENT가 '3'으로 시작하는 레코드 검색
SELECT * FROM board WHERE BOARD_CONTENT LIKE '3%';

-- REGISTER_ID가 '공'으로 시작하는 레코드 검색
SELECT * FROM board WHERE REGISTER_ID LIKE '공%';


-- ---------------------------------------------------------------------
-- 6. [U] Update : 후기 수정하기  - UPDATE
--    ※ UPDATE는 반드시 WHERE와 함께! 없으면 모든 행이 바뀐다
-- ---------------------------------------------------------------------

-- BOARD_ID가 1인 레코드 업데이트
UPDATE board
SET BOARD_TITLE = '수박말고 생선', BOARD_CONTENT = '생선은 어디서 팔아요?'
WHERE BOARD_ID = 1;

-- BOARD_ID가 4인 레코드 업데이트 (작성자 '사슴' → '공룡할아버지'로 바뀜)
UPDATE board
SET BOARD_TITLE = '수박말고 멜론', BOARD_CONTENT = '멜론도 먹고싶어요', REGISTER_ID='공룡할아버지'
WHERE BOARD_ID = 4;

-- REGISTER_ID가 '공룡5'인 레코드 업데이트
UPDATE board
SET BOARD_TITLE = '우왕', BOARD_CONTENT = '내수박은 어디에 있나?'
WHERE REGISTER_ID = '공룡5' AND BOARD_ID = 3;

-- 데이터 조회 (UPDATER_DATE가 바뀐 것도 확인)
SELECT * FROM board;


-- ---------------------------------------------------------------------
-- 7. [D] Delete : 후기 삭제하기  - DELETE
--    ※ DELETE도 반드시 WHERE와 함께! 없으면 모든 행이 지워진다
-- ---------------------------------------------------------------------

-- BOARD_ID가 1인 레코드 삭제
DELETE FROM board WHERE BOARD_ID = 1;


-- ---- [안전 모드 체험] ------------------------------------------------
-- 안전 모드(Safe Update Mode) : MySQL Workbench는 기본으로 켜져 있음
-- 키(PRIMARY KEY 또는 INDEX) 컬럼이 없는 WHERE로 UPDATE/DELETE 하는 것을 막아준다
SET SQL_SAFE_UPDATES = 1;   --  0이 off, 1이 on

-- BOARD_TITLE이 '파손'인 레코드 삭제
-- 주석을 풀고 실행해 보세요 → Error Code: 1175 (안전 모드에 걸림)
-- DELETE FROM board WHERE BOARD_TITLE = '파손';

-- UPDATE 또는 DELETE 쿼리에 PRIMARY KEY 또는 INDEX가 설정된 열을 사용하여 안전 모드를 통과할 수 있다.
DELETE FROM board WHERE BOARD_TITLE = '파손' AND BOARD_ID = 5;

-- 특정 조건으로 정확한 레코드 삭제 (4번의 작성자는 위에서 '공룡할아버지'로 바뀌었음)
DELETE FROM board WHERE REGISTER_ID = '공룡할아버지' AND BOARD_ID = 4;

-- 안전 모드 해제 (필요한 경우만 사용)
SET SQL_SAFE_UPDATES = 0;   --  0이 off, 1이 on

-- REGISTER_ID가 '공룡5'인 레코드 삭제 (키 컬럼 없이도 삭제됨)
DELETE FROM board WHERE REGISTER_ID = '공룡5';

-- 작업 후 안전 모드 다시 켜기
SET SQL_SAFE_UPDATES = 1;


-- ---- [여러 건 삭제] --------------------------------------------------
-- BOARD_ID가 1과 2인 레코드 삭제
DELETE FROM board WHERE BOARD_ID IN (1, 2);

SELECT * FROM board;   -- 전부 지워진 것 확인

-- 삭제 실습을 위해 데이터 다시 삽입 (6, 7, 8번이 됨 → 지워진 번호는 다시 쓰지 않는다)
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('수박', '수박이 신선해요', '공룡');
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('수박이 안와요', '3일이나 기다렸어요', '사슴');
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('파손', '수박이 깨져서 왔어요', '토끼');
SELECT * FROM board;

-- BOARD_ID가 1부터 8까지인 레코드 삭제 (키 컬럼 조건이라 안전 모드도 통과)
DELETE FROM board WHERE BOARD_ID BETWEEN 1 AND 8;


-- ---------------------------------------------------------------------
-- 8. 전체 데이터 삭제 : [D] DELETE  vs  [DDL] TRUNCATE
-- ---------------------------------------------------------------------

-- 다시 데이터 삽입 (9, 10번이 됨)
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('수박', '수박이 신선해요', '공룡');
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('파손', '수박이 깨져서 왔어요', '토끼');

-- [DELETE] board 테이블의 모든 데이터 삭제 (테이블 구조는 남기고 데이터만 삭제)
-- 데이터를 한 줄씩 삭제함, 롤백이 가능함 (트랜잭션을 사용할 경우)
-- MySQL의 "Safe Update Mode"(안전 모드)에서 DELETE 또는 UPDATE 명령을 실행할 때 WHERE 절이 없으면 전체 데이터를 삭제하는 것을 방지하기 때문에
-- 주석을 풀고 실행해 보세요 → Error Code: 1175
-- DELETE FROM board;

SET SQL_SAFE_UPDATES = 0;
DELETE FROM board;
SET SQL_SAFE_UPDATES = 1;  -- 작업 후 안전 모드 다시 켜기

-- 다시 데이터 삽입 → 번호가 1번이 아니라 11번부터 이어짐 (DELETE는 AUTO_INCREMENT를 초기화하지 않음)
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('수박', '수박이 신선해요', '공룡');
SELECT * FROM board;

-- [TRUNCATE] 데이터를 빠르게 한 번에 삭제함.
-- 롤백이 불가능함 (일부 DBMS에서 예외가 있음), AUTO_INCREMENT 값이 초기화됨
TRUNCATE TABLE board;

-- 다시 데이터 삽입 → 번호가 1번부터 다시 시작
INSERT INTO board (BOARD_TITLE, BOARD_CONTENT, REGISTER_ID) VALUES ('수박', '수박이 신선해요', '공룡');
SELECT * FROM board;


-- ---------------------------------------------------------------------
-- 9. [DDL] 데이터베이스 삭제  - DROP DATABASE
-- ---------------------------------------------------------------------

-- Watermelon DB를 삭제 (DB가 없어도 에러 없이 넘어감)
DROP DATABASE IF EXISTS watermelon;

-- Watermelon DB를 삭제 (IF EXISTS가 없으면 DB가 없을 때 에러)
-- 주석을 풀고 실행해 보세요 → Error Code: 1008 (이미 위에서 삭제했으므로)
-- DROP DATABASE watermelon;
