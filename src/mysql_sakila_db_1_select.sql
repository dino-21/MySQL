-- p140
USE sakila;

SHOW TABLES;

-- SELECT
SELECT * FROM actor;

SELECT * FROM actor_info;

SELECT * FROM address;

SELECT * FROM category;

SELECT * FROM city;

SELECT * FROM country;

-- p142 특정 컬럼만 조회
SELECT first_name, last_name
FROM actor;


SELECT first_name, last_name
FROM customer;

SELECT title, rating
FROM film;


SELECT payment_date, last_update
FROM payment;

SELECT rental_date, return_date
FROM rental;

-- p143 별칭 사용하기
SELECT last_name AS 성, first_name AS 이름
FROM actor;


SELECT title AS 제목, rating AS 평가
FROM film;

SELECT rental_date AS 대여일,
return_date AS 반납일
FROM rental;

-- p144 중복 제외
SELECT DISTINCT last_name
FROM actor;

SELECT DISTINCT category
FROM film_list;


SELECT DISTINCT rating
FROM film;


-- p149 WHERE 조건 검색
-- 비교 연산자
SELECT *
FROM customer
WHERE store_id = 1;

SELECT *
FROM film
WHERE rating = 'G';

SELECT *
FROM film
WHERE length > 100;

-- 대여 기간이 3일 이하인 영화 조회
SELECT *
FROM film
WHERE rental_duration <= 3;

SELECT *
FROM rental
WHERE rental_date < '2005-05-25';

-- p151  논리 연산자, AND 연산자 SQL 예제
-- 고객 ID가 10 이상 20 이하인 고객 조회
SELECT *
FROM customer
WHERE customer_id >= 10
AND customer_id <= 20;


-- 영화 길이가 100분 초과 110분 미만인 영화 조회
SELECT *
FROM film
WHERE length > 100
AND length < 110;

-- 대여 기간이 5일 이상 7일 이하인 영화 조회
SELECT *
FROM film
WHERE rental_duration >= 5
AND rental_duration <= 7;

SELECT *
FROM rental
WHERE rental_date > '2005-05-25'
AND rental_date < '2005-05-26';


-- 논리 연산자, OR 연산자 SQL 예제
-- 고객 성이 'DAVIS' 또는 'KING'인 행을 조회
SELECT *
FROM customer
WHERE last_name = 'DAVIS'
OR last_name = 'KING';


SELECT *
FROM address
WHERE district = 'California'
OR district = 'Texas';

SELECT *
FROM film
WHERE rating = 'G'
OR rating = 'PG';

-- 결제 금액이 1 미만이거나 10 초과인 행을 조회
SELECT *
FROM payment
WHERE amount < 1
OR amount > 10;


-- 논리연산자, NOT 연산자 SQL 예제
SELECT *
FROM film
WHERE NOT rating = 'G';

SELECT *
FROM film
WHERE NOT rating = 'G'
AND NOT rating = 'PG';


SELECT *
FROM address
WHERE NOT district = 'Alberta'
AND NOT district = 'QLD';

-- 생성 날짜가 2006-02-15 이후가 아닌 고객 조회
SELECT *
FROM customer
WHERE NOT create_date > '2006-02-15';


-- SQL 연산자와 정렬
-- p155 BETWEEN 연산자
SELECT *
FROM customer
WHERE customer_id BETWEEN 10 AND 20;


SELECT *
FROM film
WHERE length BETWEEN 100 AND 110;


SELECT *
FROM film
WHERE rental_duration BETWEEN 5 AND 7;


-- 결제 금액이 1 이상 3 이하인 결제 조회
SELECT *
FROM payment
WHERE amount BETWEEN 1 AND 3;

SELECT *
FROM rental
WHERE rental_date
BETWEEN '2005-05-25' AND '2005-05-26';

-- p156  IN 연산자
SELECT *
FROM film
WHERE rating IN ('R', 'G', 'PG');


SELECT *
FROM film
WHERE rating NOT IN ('R', 'G', 'PG');


SELECT *
FROM address
WHERE district IN ('California', 'Texas');


SELECT *
FROM address
WHERE district NOT IN ('Alberta', 'QLD');


SELECT *
FROM customer
WHERE last_name
IN ('SMITH', 'DAVIS', 'KING');



-- p157 IS NULL 연산자
-- 주소2가 NULL인 주소 조회
SELECT *
FROM address
WHERE address2 IS NULL;

-- 원본 언어 ID가 NULL인 영화 조회
SELECT *
FROM film
WHERE original_language_id IS NULL;

-- 사진이 NULL인 직원 조회
SELECT *
FROM staff
WHERE picture IS NULL;

SELECT *
FROM staff
WHERE picture IS NOT NULL;




-- p158 LIKE 연산자
SELECT *
FROM actor
WHERE first_name LIKE 'AL__';


SELECT *
FROM actor_info
WHERE last_name LIKE '__AN';


SELECT *
FROM address
WHERE address LIKE '%Drive';

SELECT *
FROM country
WHERE country LIKE 'S%';


SELECT *
FROM film
WHERE special_features LIKE '%Scenes%';


-- p161 ORDER BY 연산자
SELECT *
FROM actor
ORDER BY first_name;

-- 배우 정보에서 이름과 성을 기준으로 정렬하여 조회
SELECT *
FROM actor_info
ORDER BY first_name, last_name;

-- 국가를 내림차순으로 정렬하여 조회
SELECT *
FROM country
ORDER BY country DESC;

-- 구역을 오름차순으로, 주소를 내림차순으로 정렬하여 조회
SELECT *
FROM address
ORDER BY district ASC, address DESC;

-- 대여 요금을 내림차순으로, 대여 기간을 내림차순으로 정렬하여 조회
SELECT *
FROM film
ORDER BY rental_rate DESC,
rental_duration DESC;




