
USE sakila;

-- p228 서브쿼리 (SELECT 문 안에 다시 SELECT 문이 기술된 쿼리)
-- 상위 SELECT 문 안에 하위 SELECT 문이 포함된 형태라 중첩된(nested) 쿼리라고도 부름
-- 다른 테이블에서 데이터 값을 조회한 후 조건으로 사용할 때 사용
-- 중첩 서브쿼리는 주로 메인 쿼리의 조건을 충족시키기 위해 데이터를 필터링하는 데 사용
-- 메인쿼리(안의 서브쿼리)  서브쿼리가 먼저 실행됨


-- 서브쿼리의 종류
-- 1 중첩 서브 쿼리(Nested Subquery): WHERE 문에 나타나는 서브 쿼리
-- 중첩 서브쿼리는 주로 WHERE 조건을 충족시키기 위한 필터링 역할을 하며, 결과는 조건과 결합된다.

-- 2 인라인 뷰(Inline View): FROM 문에 나타나는 서브 쿼리
-- 인라인 뷰는 FROM 절에서 서브쿼리를 마치 테이블처럼 사용하여 메인 쿼리의 데이터 소스로 작동한다.

-- 3 스칼라 서브 쿼리(Scalar Subquery): SELECT 문에 나타나는 서브 쿼리
-- 스칼라 서브쿼리는 SELECT 절에서 하나의 값을 반환하여 각 행에 추가적인 데이터를 포함시킨다.



-- 서브 쿼리 규칙
-- 1 서브 쿼리는 괄호를 묶어서 사용
-- 2 단일 행 연산자 또는 다중 행 연산자로 서브 쿼리 연결 
-- 단일행 연산자 (=, >, >=, <, <=, <>, !=)
-- 다중 행 연산자 (IN, NOT IN, EXISTS, ANY, ALL)
-- 3 서브 쿼리 실행 후 메인 쿼리 실행
-- 4 여러 서브 쿼리를 중첩해서 사용 가능




-- p232 단일 행 서브 쿼리
-- 단일행 연산자 (=, >, >=, <, <=, <>, !=)
--  customer 테이블에서 customer_id가 1인 고객의 이메일을 검색하고, 해당 이메일을 가진 고객의 이름(first_name)과 성(last_name)을 반환
SELECT first_name, last_name
FROM customer
WHERE email = ( SELECT email
FROM customer
WHERE customer_id = 1 );



-- 두 번째 쿼리: film 테이블에서 film_id가 1인 영화의 제목을 검색하고, 해당 제목을 가진 영화의 평점(rating), 제목(title), 설명(description)을 반환
SELECT rating, title, description
FROM film
WHERE title = ( SELECT title
FROM film
WHERE film_id = 1 ); 






-- 다중 행 서브 쿼리
-- 다중 행 연산자 (IN, NOT IN, EXISTS, ANY, ALL)

--  customer 테이블에서 active 값이 0인(비활성화된) 고객들의 customer_id를 서브 쿼리로 찾아서, 해당 고객들의 이름(first_name), 성(last_name), 이메일(email)을 반환
SELECT first_name, last_name, email
FROM customer
WHERE customer_id IN ( SELECT customer_id
FROM customer
WHERE active = 0 ); 



-- customer 테이블에서 address_id가 600보다 작은 고객들의 이메일을 제외한 고객들의 이름(first_name), 성(last_name), 이메일(email)을 반환
SELECT first_name, last_name, email
FROM customer
WHERE email NOT IN (
SELECT email
FROM customer
WHERE address_id < 600 ); 





-- p235 EXISTS 연산자
-- EXISTS 연산자는 서브쿼리의 결과가 존재하면 TRUE, 그렇지 않으면 FALSE를 반환하는 논리 연산자
--  customer 테이블에 active 값이 0인(비활성화된) 고객이 존재하는 경우, 모든 고객들의 이름(first_name), 성(last_name), 이메일(email)을 반환
SELECT first_name, last_name, email
FROM customer
WHERE EXISTS ( SELECT customer_id
FROM customer
WHERE active = 0 );


-- film 테이블에 film_id가 1인 영화가 존재하는 경우, 모든 영화의 평점(rating), 제목(title), 설명(description)을 반환
SELECT rating, title, description
FROM film
WHERE EXISTS ( SELECT title
FROM film
WHERE film_id = 1 ); 



-- p236 ANY 연산자
-- ANY 연산자는 서브쿼리 결과 중 하나라도 조건을 만족하면 TRUE를 반환하는 비교 연산자
-- customer_id가 10보다 작은 고객들의 이메일 중 하나라도 일치하는 고객 정보를 조회
SELECT customer_id, first_name, last_name
FROM customer
WHERE email = ANY (
SELECT email
FROM customer
WHERE customer_id < 10 );



-- customer_id가 10인 고객의 이메일보다 작은 값이 하나라도 존재하는 고객 정보를 조회
SELECT customer_id, first_name, last_name
FROM customer
WHERE email < ANY (
SELECT email
FROM customer
WHERE customer_id = 10 );




-- p237 ALL 연산자
-- ALL 연산자는 서브쿼리 결과의 모든 값이 조건을 만족할 때 TRUE를 반환하는 비교 연산자
-- 길이가 180분을 초과하는 영화들 중에서 film_id가 가장 작은 영화들을 조회
SELECT film_id, title, description, length
FROM film
WHERE film_id < ALL ( SELECT film_id
FROM film
WHERE length > 180 ); 


-- 길이가 180분을 초과하는 영화들 중에서 film_id가 가장 큰 영화들을 조회
SELECT film_id, title, description, length
FROM film
WHERE film_id > ALL ( SELECT film_id
FROM film
WHERE length > 180 );






-- p238 인라인 뷰(Inline View)
-- 인라인 뷰는 SQL에서 SELECT 문 내에 사용되는 임시적인 서브쿼리로, 메인 쿼리에서 테이블처럼 참조할 수 있는 가상 테이블
-- FROM 절에 있는 서브 쿼리가 인라인 뷰를 생성
-- FROM 절에 직접 기술하여 효율적인 검색 가능
-- FROM 절에 있는 서브 쿼리에는 자주 별칭을 사용
-- 인라인 뷰는 서브쿼리가 마치 테이블처럼 사용되는 경우 
-- 인라인 뷰는 메인 쿼리의 데이터 소스로서 역할을 하며, 임시 테이블처럼 서브쿼리의 결과를 사용

-- Texas 지역의 주소와 고객의 정보를 조회
SELECT c.first_name, c.last_name,
a.address
FROM customer c,
( SELECT address_id, address
FROM address
WHERE district = 'Texas' ) a  -- address_id와 address 컬럼을 반환하며, 이 결과는 a라는 별칭으로 참조
WHERE c.address_id = a.address_id;  -- 외부 쿼리에서 a.address_id 또는 a.address와 같이 사용하여 서브쿼리의 결과를 참조




-- 'Action' 카테고리의 영화 제목과 관련 정보를 조회
SELECT c.name, f.title
FROM film f, film_category fc,
( SELECT category_id, name
FROM category
WHERE name = 'Action' ) c
WHERE f.film_id = fc.film_id
AND fc.category_id = c.category_id;


-- p239 스칼라 서브쿼리(Scalar Subquery)
--  SELECT 문에 나타나는 서브 쿼리
-- 전체 actor 수를 고객 정보와 함께 조회 (스칼라 서브쿼리 예시)
-- 스칼라 서브쿼리는 하나의 값만 반환하는 서브쿼리

-- 각 고객의 이름과 함께 전체 actor의 수를 표시
SELECT first_name, last_name,
( SELECT COUNT(*) FROM actor )
FROM customer; 


-- 전체 store 수를 직원 정보와 함께 조회 (스칼라 서브쿼리 예시)
SELECT first_name, last_name,
( SELECT COUNT(*) FROM store )
FROM staff; 

-- 고객의 전체 이름 중 첫 번째를 영화 정보와 함께 조회 (스칼라 서브쿼리 예시)
SELECT title, description,
( SELECT CONCAT(first_name,
' ', last_name)
FROM customer LIMIT 1 )
FROM film; 



-- 서브쿼리: 여러 행과 열을 반환할 수 있으며, 메인 쿼리의 필터링, 집계 등에 사용
-- 스칼라 서브쿼리: 단일 값만 반환하며, 메인 쿼리에서 단일 값을 추가하거나 계산하는 데 사용