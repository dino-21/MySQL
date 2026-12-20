
USE sakila;

-- p214 집합 연산자 
-- UNION 합집합 (중복 제외)
-- UNION ALL 합집합 (중복 포함)
-- INTERSECT 교집합 (mysql에서 지원안됨) ,  JOIN 또는 서브쿼리를 사용하여 교집합을 구현
-- EXCEPT  차집합 (mysql에서 지원안됨),  LEFT JOIN 또는 서브쿼리를 사용하여 차집합을 구현




-- UNION 합집합 (중복 제외)
-- special_features가 'Trailers'인 영화와 rating이 'G'인 영화에서
-- rating이 'G'인 영화를 중복을 제거하여 반환
SELECT rating, special_features, title
FROM film
WHERE special_features = 'Trailers'
AND rating = 'G'
UNION
SELECT rating, special_features, title
FROM film
WHERE rating = 'G';

-- AND 연산자는 두 조건이 모두 만족해야 하는 결과를 반환한다. 
-- 즉, special_features가 'Trailers'이고 동시에 rating이 'G'인 데이터를 찾을 때 사용한다.

-- UNION 연산자는 두 쿼리의 결과를 통합하여 중복을 제거하고 반환한다. 
-- 즉, 두 개의 서로 다른 조건을 만족하는 결과를 합치는 데 사용한다.





-- store_id가 2인 고객과 active가 0인 비활성화된 고객을 중복을 제거하여 반환
SELECT store_id, active, first_name
FROM customer
WHERE store_id = 2
UNION
SELECT store_id, active, first_name
FROM customer
WHERE active = 0;






-- UNION ALL 합집합 (중복 포함)
-- special_features가 'Trailers'인 영화와 rating이 'G'인 영화 반환
-- 중복된 결과도 포함
SELECT rating, special_features, title
FROM film
WHERE special_features = 'Trailers'
AND rating = 'G'
UNION ALL
SELECT rating, special_features, title
FROM film
WHERE rating = 'G';


-- store_id가 2이거나 active가 0인 고객을 중복 포함하여 모두 반환(0 비활성 고객)
SELECT store_id, active, first_name
FROM customer
WHERE store_id = 2
UNION ALL
SELECT store_id, active, first_name
FROM customer
WHERE active = 0;



-- INTERSECT 교집합 (MySQL에서는 INTERSECT 연산자를 직접 지원하지 않는다. 오라클지원)
-- MySQL에서 INTERSECT를 직접 지원하지 않기 때문에, 교집합을 구현하기 위해 AND 연산자를 사용할 수 있다.
-- special_features가 'Trailers'이면서 rating이 'G'인 영화를 반환
SELECT rating, special_features, title
FROM film
WHERE special_features = 'Trailers'
AND rating = 'G';


-- store_id가 2이면서 active가 0인 고객을 반환
SELECT store_id, active, first_name
FROM customer
WHERE store_id = 2
AND active = 0;



-- EXCEPT  차집합  (MySQL에서는 EXCEPT 연산자를 직접 지원하지 않는다.)
-- MySql에서는 LEFT JOIN과 WHERE 절을 사용하여 차집합(즉, 첫 번째 쿼리의 결과에서 두 번째 쿼리의 결과를 제외하는)을 구현한다.

-- 'Trailers'인 영화 중에서 rating이 'G'인 영화를 제외
-- NOT IN을 사용할 때는 NULL 값이 있는 경우 주의해야 한다.
SELECT rating, special_features, title
FROM film
WHERE special_features = 'Trailers'
AND rating NOT IN (
    SELECT rating
    FROM film
    WHERE rating = 'G'
);


-- 'Trailers'인 영화 중에서 rating이 'G'가 아닌 영화만 반환
-- NULL 값은 제외
SELECT rating, special_features, title
FROM film
WHERE special_features = 'Trailers'
AND rating IS NOT NULL
AND rating != 'G';



-- special_features가 'Trailers'인 영화 중에서
-- rating이 'G'가 아닌 영화만 반환
SELECT rating, special_features, title
FROM film
WHERE special_features = 'Trailers'
AND rating != 'G';



-- special_features가 'Trailers'이면서 rating이 'G'인 영화는 제외한 결과 반환
SELECT rating, special_features, title
FROM film
WHERE special_features = 'Trailers'
AND (rating, special_features, title) NOT IN (
    SELECT rating, special_features, title
    FROM film
    WHERE rating = 'G'
);


-- 서브쿼리와 NOT IN을 사용하는 방법
-- store_id가 2인 고객 중에서 active가 0인 고객을 제외한 결과 반환
SELECT store_id, active, first_name
FROM customer
WHERE store_id = 2
AND (store_id, active, first_name) NOT IN (
    SELECT store_id, active, first_name
    FROM customer
    WHERE active = 0
);