-- ------------------------------------------------------------
-- MySQL Step 2 보충 · 게시판 댓글 외래키 실습
-- 교안: step2-summary.html
-- 실습 환경: MySQL 8.0.31 이상 + MySQL Workbench
-- ※ 한 문장씩(Ctrl+Enter) 실행하세요. 외래키 오류(1452, 1451)를 일부러 내 봅니다.
-- ------------------------------------------------------------

-- 게시판(board, 부모)과 댓글(comment, 자식)을 외래키로 연결해 봅니다.
-- Step 1에서 만든 watermelon DB를 사용합니다. (없으면 아래에서 새로 만듭니다)
CREATE DATABASE IF NOT EXISTS watermelon CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE watermelon;

-- 실습을 처음부터 다시 할 수 있게 자식 → 부모 순서로 지우기
DROP TABLE IF EXISTS comment;
DROP TABLE IF EXISTS board;

-- ① 부모: 게시글
CREATE TABLE board (
    BOARD_ID      INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    BOARD_TITLE   VARCHAR(30),
    BOARD_CONTENT VARCHAR(500),
    REGISTER_ID   VARCHAR(20)
);

-- ② 자식: 댓글 (노란 세 줄 = 외래키)
CREATE TABLE comment (
    COMMENT_ID      INT AUTO_INCREMENT PRIMARY KEY,
    BOARD_ID        INT NOT NULL,              -- 몇 번 글의 댓글?
    COMMENT_CONTENT VARCHAR(200),
    REGISTER_ID     VARCHAR(20),
    FOREIGN KEY (BOARD_ID)                     -- ← 이 칸은
      REFERENCES board(BOARD_ID)               -- ← board의 글 번호만 OK
      ON DELETE CASCADE                        -- ← 글 지우면 댓글도
);

-- ③ 글 2개, 댓글 3개
INSERT INTO board (BOARD_TITLE, REGISTER_ID) VALUES ('수박 후기', '공룡'), ('배송 문의', '사슴');
INSERT INTO comment (BOARD_ID, COMMENT_CONTENT, REGISTER_ID) VALUES
  (1, '저도 샀어요', '토끼'),
  (1, '당도 어때요?', '사슴'),
  (2, '내일 도착 예정입니다', '판매자');
SELECT * FROM comment;

-- ④ 없는 9번 글에 댓글 달기 → Error 1452 (외래키가 막아 줌)
INSERT INTO comment (BOARD_ID, COMMENT_CONTENT) VALUES (9, '없는 글에 댓글');

-- ⑤ 댓글이 달린 글 번호 바꾸기 → Error 1451
UPDATE board SET BOARD_ID = 5 WHERE BOARD_ID = 2;

-- ⑥ 1번 글 삭제 → ON DELETE CASCADE라서 1번 글의 댓글 2개도 함께 삭제
DELETE FROM board WHERE BOARD_ID = 1;
SELECT * FROM comment;   -- 2번 글의 댓글 1개만 남음

-- ⑦ 정리: 지울 때는 자식 → 부모 순서
DROP TABLE comment;
DROP TABLE board;
