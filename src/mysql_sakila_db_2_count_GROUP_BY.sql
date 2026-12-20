
USE sakila;


-- p203 집계 함수 COUNT()
SELECT COUNT(actor_id) FROM actor;

SELECT COUNT(address), COUNT(address2)
FROM address;

SELECT COUNT(*) FROM category;

SELECT COUNT(customer_id) FROM customer;

-- 전체 행 수와 title 열에 값이 있는 행 수 ( NULL 값은 포함되지 않는다.)
SELECT COUNT(*), COUNT(title) FROM film;

-- payment 테이블에서 결제 날짜가 있는 레코드의 개수
SELECT COUNT(payment_date) FROM payment;

SELECT COUNT(rental_id) FROM rental;



-- p204 SUM() 열의 합계를 구하는 SUM() 함수
SELECT COUNT(*), SUM(active) FROM customer;

-- rental_duration과 length 열의 합계를 계산
SELECT SUM(rental_duration), SUM(length)
FROM film;


-- amount 열의 평균 값을 계산 (총합을 개수로 나눈 값)
SELECT SUM(amount) / COUNT(amount)
FROM payment;


-- AVG() 열의 평균을 구하는 AVG() 함수
-- actor 테이블에서 first_name의 평균 길이를 계산
SELECT AVG(LENGTH(first_name)) FROM actor;


-- film 테이블에서 length와 replacement_cost의 평균 값을 계산
SELECT AVG(length), AVG(replacement_cost)
FROM film;

-- payment 테이블에서 amount의 평균 값을 계산
SELECT AVG(amount) FROM payment;


-- p205  MIN() / MAX()
-- 열의 최솟값을 구하는 MIN() 함수,
-- 열의 최댓값을 구하는 MAX() 함수

-- film 테이블에서 rental_duration과 length의 최소값, 
-- replacement_cost와 rental_rate의 최대값을 계산
SELECT MIN(rental_duration), MIN(length),
MAX(replacement_cost),
MAX(rental_rate)
FROM film;

-- payment 테이블에서 amount의 최소값과 최대값을 계산
SELECT MIN(amount), MAX(amount)
FROM payment;


-- customer 테이블에서 first_name의 최소 및 최대 길이를 계산
SELECT MIN(LENGTH(first_name)),
MAX(LENGTH(first_name))
FROM customer;



-- p208 GROUP BY
-- 지정한 열의 데이터 값을 기준으로 그룹화하여 집계 함수 적용


-- customer 테이블에서 각 first_name 별로 고객 수를 계산
SELECT first_name, COUNT(*)
FROM customer
GROUP BY first_name;

-- address 테이블에서 각 district 별로 주소 수를 계산
SELECT district, COUNT(*)
FROM address
GROUP BY district;

-- film 테이블에서 각 rating 별로 영화 수를 계산
SELECT rating, COUNT(*)
FROM film
GROUP BY rating;

-- film 테이블에서 각 special_features 별로 영화 수를 계산
SELECT special_features, COUNT(*)
FROM film
GROUP BY special_features;




-- p210 다중 GROUP BY
-- film 테이블에서 각 rating 별로 영화 수를 계산
SELECT rating, COUNT(*)
FROM film
GROUP BY rating;

-- film 테이블에서 각 rating과 special_features 조합별로 영화 수를 계산
SELECT rating, special_features, COUNT(*)
FROM film
GROUP BY rating, special_features;

-- film 테이블에서 각 rating, special_features, rental_duration 조합별로 영화 수를 계산
SELECT rating, special_features,
rental_duration, COUNT(*)
FROM film
GROUP BY rating, special_features,
rental_duration;




-- p212  GROUP BY ~ WHERE
-- customer 테이블에서 비활성화(active = 0) 고객 수를 각 store_id 별로 계산
SELECT store_id, COUNT(*)
FROM customer
WHERE active = 0
GROUP BY store_id;

-- customer 테이블에서 비활성화(active = 0) 고객 수를 각 store_id 별로 계산 (중복 쿼리)
SELECT store_id, COUNT(*)
FROM customer
WHERE active = 0
GROUP BY store_id;


-- payment 테이블에서 2005-06-01 이전의 결제 기록을 각 staff_id 및 customer_id 별로 합계
SELECT staff_id, customer_id, SUM(amount)
FROM payment
WHERE payment_date < '2005-06-01'
GROUP BY staff_id, customer_id;




-- p213 HAVING
-- WHERE 절에서는 그룹 함수를 사용할 수 없음
-- 그룹화된 집계 결과에 조건식을 적용할 때HAVING 절 사용

-- film 테이블에서 각 rating 및 special_features 조합별로 replacement_cost의 합계를 계산하고,
-- 합계가 300 미만인 조합만 반환
SELECT rating, special_features,
SUM(replacement_cost)
FROM film
GROUP BY rating, special_features
HAVING SUM(replacement_cost) < 300;

-- rental 테이블에서 각 staff_id 및 customer_id 조합별로 대여 수를 계산하고,
-- 대여 수가 20보다 많은 조합만 반환
SELECT staff_id, customer_id, COUNT(*)
FROM rental
GROUP BY staff_id, customer_id
HAVING COUNT(*) > 20;

-- payment 테이블에서 각 staff_id 및 customer_id 조합별로 결제 금액의 합계를 계산하고,
-- 합계가 100을 초과하는 조합만 반환
SELECT staff_id, customer_id, SUM(amount)
FROM payment
GROUP BY staff_id, customer_id
HAVING SUM(amount) > 100;



