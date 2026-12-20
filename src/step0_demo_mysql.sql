-- Step 0 · 같은 데이터, 3가지 DB ① MySQL (관계형 · 표)
-- ※ 보여주기용 예제입니다. 수업에서 실습하지 않아요.
-- 같은 리뷰 데이터를 MySQL · MongoDB · Chroma가 어떻게 다르게 저장하고 찾는지 비교해 보세요.
-- 칸(열)을 미리 정해 두고, 한 줄(행)씩 저장합니다.

CREATE DATABASE IF NOT EXISTS step0 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE step0;

CREATE TABLE IF NOT EXISTS review (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id   VARCHAR(20),
    content   VARCHAR(200)
);

INSERT INTO review (user_id, content) VALUES ('dino', '수박이 달아요');
INSERT INTO review (user_id, content) VALUES ('tree', '참외가 시원해요');
INSERT INTO review (user_id, content) VALUES ('sun',  '배송이 늦었어요');

-- 글자 '수박'이 들어 있는 리뷰만 찾음 (글자가 똑같아야 찾음)
SELECT * FROM review WHERE content LIKE '%수박%';

-- '여름 과일'로 찾으면? → 0건 (글자가 다르면 못 찾음)
SELECT * FROM review WHERE content LIKE '%여름 과일%';

-- 정리
DROP DATABASE step0;
