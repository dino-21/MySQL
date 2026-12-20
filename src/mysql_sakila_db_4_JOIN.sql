
USE sakila;

-- p219 조인 연산
-- 두 개 이상의 테이블을 서로 연결하는데 사용되는 기법

-- 카티션 곱 (Cartesian Product) 모든 행에 대해서 조인
-- 동등 조인 (Equi Join), 조인 조건이 정확히 일치할 때 조회
-- 비동등 조인 (Non Equi Join) 조인 조건이 정확히 일치하지 않는 경우 조회
-- 외부 조인 (Outer Join) 조인 조건이 정확히 일치하지 않아도 모두 조회
-- 자체 조인 (Self Join) 자체 테이블에서 조인하여 조회





-- 카티션 곱 (Cartesian Product) 모든 행에 대해서 조인
--  table1에 m개의 행이 있고, table2에 n개의 행이 있다면, CROSS JOIN의 결과는 m * n개의 행을 가지게 된다.
-- CROSS JOIN은 결과 집합이 급격히 커질 수 있으므로, 실제 데이터베이스에서는 신중히 사용해야 한다. 
-- 예를 들어, 100개의 행이 있는 두 테이블을 CROSS JOIN하면 결과는 10,000개의 행이 될 수 있다.


--  공통되는 컬럼 없이 조인 조건이 없어서 모든 데이터가 조회
-- 모든 address와 city의 조합을 반환 (데카르트 곱)
SELECT address, city
FROM address, city;

-- 모든 address와 city의 조합을 반환 (데카르트 곱) - CROSS JOIN 사용
SELECT address, city
FROM address CROSS JOIN city;


-- 모든 customer와 address의 조합을 반환 (데카르트 곱)
SELECT first_name, last_name, address
FROM customer, address;

-- 모든 customer와 address의 조합을 반환 (데카르트 곱) - CROSS JOIN 사용
SELECT first_name, last_name, address
FROM customer CROSS JOIN address;


-- p223 동등 조인(Equi Join) 또는 내부조인
-- 조인하는 테이블에서 조인 조건이 일치하는 것만 조회
-- address와 city 테이블을 city_id로 결합하여 모든 address, district, city를 반환
-- 이 쿼리는 암시적 조인 방식으로 데카르트 곱 후, 조건으로 필터링
-- 암시적 조인: 두 테이블을 쉼표로 나열하고 WHERE 절로 조건을 추가하여 결과를 결합한다.
SELECT address, district, city
FROM address, city
WHERE address.city_id = city.city_id;


-- address와 city 테이블을 city_id로 결합하여 모든 address, district, city를 반환
-- 명시적 조인 방식으로 INNER JOIN 사용
-- JOIN과 ON 절을 사용하여 두 테이블을 결합한다. 더 명확하게 조인 조건을 지정한다.
SELECT address, district, city
FROM address a JOIN city c
ON a.city_id = c.city_id;



-- address와 city 테이블을 city_id로 결합하여 모든 address, district, city를 반환
-- INNER JOIN을 사용하며, district가 'Texas'인 경우만 반환
-- INNER JOIN을 사용하여 두 테이블을 결합하고, 추가로 WHERE 절을 사용하여 특정 조건 (district = 'Texas')을 필터링한다.
SELECT address, district, city
FROM address AS a INNER JOIN city AS c
ON a.city_id = c.city_id
WHERE district = 'Texas';


-- customer, address, city, country 테이블을 조인하여 모든 고객 정보와 주소, 도시, 국가 정보를 반환
-- 여러 테이블을 INNER JOIN으로 결합하여 결과를 생성
-- 다중조인 
-- customer, address, city, country 테이블을 순차적으로 INNER JOIN으로 결합하여 고객 정보와 관련된 주소, 도시, 국가 정보를 모두 반환한다.
-- 1. customer와 address를 address_id로 결합
-- 2. 결합된 결과를 city와 city_id로 결합
-- 3. 결합된 결과를 country와 country_id로 결합
-- 각 JOIN은 독립적으로 작동하며, 각 조인의 결과가 다음 조인의 입력으로 사용된다.
-- [customer] → [address] → [city] → [country]  : 쿼리의 조인 순서
SELECT first_name, last_name,
       address, district, city, country
FROM customer cu 
JOIN address a
ON cu.address_id = a.address_id  -- 1
JOIN city c
ON a.city_id = c.city_id          -- 2
JOIN country co
ON c.country_id = co.country_id;  -- 3







-- p224 동등 조인(Equi Join)2
-- 영화와 영화 카테고리, 카테고리 정보를 결합하여 영화의 이름, 등급, 제목을 반환
-- [film] → [film_category] → [category]
SELECT c.name, f.rating, f.title
FROM film f JOIN film_category fc
ON f.film_id = fc.film_id  -- film과 film_category를 film_id로 결합
JOIN category c
ON fc.category_id = c.category_id; -- film_category와 category를 category_id로 결합




-- 영화와 영화 배우, 배우 정보를 결합하여 영화의 등급, 제목과 배우의 이름, 성을 반환
-- [film] → [film_actor] → [actor]
SELECT f.rating, f.title,
a.first_name, a.last_name
FROM film f JOIN film_actor fa
ON f.film_id = fa.film_id -- film과 film_actor를 film_id로 결합
JOIN actor a
ON fa.actor_id = a.actor_id;   -- film_actor와 actor를 actor_id로 결합
 
 
 
 
-- 영화, 영화 배우, 영화 카테고리, 카테고리 정보를 결합하여
-- 영화의 카테고리 이름, 등급, 제목과 배우의 이름, 성을 반환
-- [film] → [film_actor] → [actor] → [film_category] → [category]  : 쿼리의 조인 순서
SELECT c.name, f.rating, f.title,
       a.first_name, a.last_name
FROM film f 
JOIN film_actor fa
ON f.film_id = fa.film_id       -- film과 film_actor를 film_id로 결합 (영화와 배우의 관계를 가져옴)
JOIN actor a
ON fa.actor_id = a.actor_id     -- film_actor와 actor를 actor_id로 결합 (배우 정보를 가져옴)
JOIN film_category fc
ON f.film_id = fc.film_id       -- film과 film_category를 film_id로 결합 (영화와 영화 카테고리의 관계를 가져옴)
JOIN category c
ON fc.category_id = c.category_id; -- film_category와 category를 category_id로 결합 (카테고리 정보를 가져옴)











-- p225 비동등 조인(Non Equi Join)
-- 테이블의 동일한 컬럼 없이 다른 조건으로 조인하는 방법


-- city_id가 country_id보다 큰 주소와 구역, 도시 정보를 반환
SELECT address, district, city
FROM address a JOIN city c
ON a.city_id > c.country_id;  -- address와 city를 city_id와 country_id로 비교하여 결합



-- 영화 길이보다 고객 ID가 작은 영화 제목과 대여 날짜를 반환
SELECT title, rental_date
FROM film f JOIN rental r
ON f.length > r.customer_id;  -- film과 rental을 length와 customer_id로 비교하여 결합


-- 대여 반납일이 대여 날짜와 생성일 사이에 있는 고객의 대여 ID와 이름을 반환
SELECT rental_id, first_name, last_name
FROM customer JOIN rental
ON return_date BETWEEN rental_date -- customer와 rental을 return_date가 대여 날짜와 생성일 사이인 경우에 결합
AND create_date;





-- p226외부 조인(Outer Join)
-- 조인하는 테이블에서 조인 조건을 만족하지 않는 행도 출력
-- 동등 조인 조건을 만족하지 못하고 누락된 행을 출력할 때 사용
-- 동등 조인 조건을 만족하지 않는 행도 출력 (기본 조인: 내부 조인)
-- customer와 address 테이블을 조인 조건을 만족하는 행만 출력
SELECT first_name, last_name, address
FROM customer c JOIN address a
ON c.address_id = a.address_id;


-- Left Join: 왼쪽 테이블의 모든 행과 오른쪽 테이블에서 일치하는 행을 가져옴
-- address 테이블의 모든 행을 가져오고, customer 테이블에서 일치하는 행이 있으면 함께 출력
-- customer 테이블에 일치하는 행이 없으면, 해당 열은 NULL로 반환됨
SELECT address, first_name, last_name
FROM address a 
LEFT JOIN customer c
ON a.address_id = c.address_id;



-- Right Join: 오른쪽 테이블의 모든 행과 왼쪽 테이블에서 일치하는 행을 가져옴
-- customer 테이블과 address 테이블을 address_id로 조인
-- address 테이블의 모든 행을 가져오고, customer 테이블에서 일치하는 행이 있으면 함께 출력
-- customer 테이블에 일치하는 행이 없으면, 해당 열은 NULL로 반환됨
SELECT first_name, last_name, address
FROM customer c 
RIGHT JOIN address a
ON c.address_id = a.address_id;




-- 자체 조인(Self Join)
--  자기 자신의 테이블과 조인하는 방법
-- c1의 first_name과 c2의 last_name이 같은 경우의 customer 정보를 반환
SELECT c1.first_name, c2.last_name
FROM customer c1 JOIN customer c2
ON c1.first_name = c2.last_name;



-- a1의 address_id와 a2의 city_id가 같은 경우의 address 정보를 반환
SELECT a1.address,
a1.address_id, a2.city_id
FROM address a1 JOIN address a2
ON a1.address_id = a2.city_id;



-- f1의 film_id와 f2의 length가 같은 경우의 film 정보를 반환
SELECT f1.title, f1.film_id, f2.length
FROM film f1 JOIN film f2
ON f1.film_id = f2.length;
