# 🗄️ MySQL 교안 · 생성형 AI반

데이터베이스가 처음인 사람을 위한 HTML 교안입니다.
데이터베이스의 큰 그림부터 CRUD, 정규화 · JOIN, ERD · 외래키, sakila 조회 실습까지 순서대로 담았습니다.

> 👉 **바로 보기:** `https://<사용자이름>.github.io/<저장소이름>/`
> (GitHub Pages를 켠 뒤 위 주소를 실제 주소로 바꿔 주세요.)

<br>

## 📚 학습 순서

| 순서 | 교안 | 이런 내용을 배워요 |
|:---:|---|---|
| 0 | [데이터베이스 큰 그림](step0-overview.html) | DB와 DBMS · 관계형 · NoSQL(MongoDB) · 벡터 DB(Chroma) · RAG · ER 모델 · 키 |
| 1 | [수박 리뷰로 배우는 DB & CRUD](step1-crud.html) | CREATE · INSERT · SELECT · UPDATE · DELETE · WHERE · 안전 모드 |
| 2 | [dino의 쇼핑 · 정규화 & JOIN](step2-join.html) | 제1~3정규형 · INNER JOIN · GROUP BY · VIEW · 외래키 |
| 2+ | [정규화 · ERD · 외래키 쉽게 정리](step2-summary.html) | Step 2 보충 자료 · 생활 예시와 그림으로 다시 보기 |
| 3 | [sakila로 데이터 꺼내 보기 (개념편)](step3-concept.html) | WHERE · 집계 · GROUP BY · 실행 순서 · 집합 연산 · JOIN · 서브쿼리 |
| 3+ | [sakila 실습 코드편](step3-practice.html) | 실습 코드 48묶음 · 연습 문제 7개 · AI 프롬프트 예시 |

시작 페이지는 [`index.html`](index.html)입니다.

<br>

## 📥 실습 소스

각 교안 페이지 맨 위에서 그 단계의 소스를 받을 수 있고, 목차 페이지에서 전체를 한 번에 받을 수 있습니다.

| 단계 | 파일 |
|:---:|---|
| 0 | [step0_demo_mysql.sql](src/step0_demo_mysql.sql) · [step0_demo_mongodb.js](src/step0_demo_mongodb.js) · [step0_demo_chroma.py](src/step0_demo_chroma.py) — 보여주기용 (실습 X) |
| 1 | [watermelon.sql](src/watermelon.sql) |
| 2 | [userTBL_DB.sql](src/userTBL_DB.sql) · [buyTBL_DB.sql](src/buyTBL_DB.sql) |
| 2+ | [step2_board_comment_fk.sql](src/step2_board_comment_fk.sql) |
| 3 | [mysql_sakila_db_1_select.sql](src/mysql_sakila_db_1_select.sql) · [mysql_sakila_db_2_count_GROUP_BY.sql](src/mysql_sakila_db_2_count_GROUP_BY.sql) · [mysql_sakila_db_3_UNION.sql](src/mysql_sakila_db_3_UNION.sql) · [mysql_sakila_db_4_JOIN.sql](src/mysql_sakila_db_4_JOIN.sql) · [mysql_sakila_db_5_Subquery.sql](src/mysql_sakila_db_5_Subquery.sql) |
| 전체 | [mysql_lesson_sources_all.zip](src/mysql_lesson_sources_all.zip) |

> 만들고 → 지우고 → 다시 만드는 CRUD 연습이 들어 있습니다. 한꺼번에 실행하지 말고 수업 순서대로 **한 줄씩**(`Ctrl + Enter`) 실행하세요.

<br>

## 🛠 실습 환경

- **MySQL 8.0.31 이상** (Step 3에서 `INTERSECT` · `EXCEPT` 사용)
- **MySQL Workbench**
- **sakila 예제 데이터베이스** (Step 3)
  - Windows용 MySQL 설치 프로그램에서 예제(Samples and Examples)를 선택하면 함께 설치됩니다.
  - 따로 설치하려면 MySQL 공식 사이트의 예제 데이터베이스 페이지에서 내려받아 `sakila-schema.sql` → `sakila-data.sql` 순서로 실행합니다.

<br>

## 💡 교안 사용법

- 왼쪽 목차에 지금 읽고 있는 위치가 표시됩니다. (휴대폰에서는 위쪽)
- 코드 오른쪽 위 **복사** 버튼 → Workbench에 붙여 넣기 → `Ctrl + Enter`로 실행합니다.
- 오른쪽 아래 **🏠 전체 목차** 버튼, 아래쪽 **이전 / 다음** 버튼으로 이동합니다.
- 브라우저에서 바로 인쇄(`Ctrl + P`)해도 색과 그림이 그대로 나옵니다.

<br>

## 🚀 GitHub Pages로 공개하기

1. 이 폴더의 파일을 저장소 맨 위(루트)에 올립니다.
2. 저장소 **Settings → Pages**에서 아래처럼 선택하고 저장합니다.
   - Source: **Deploy from a branch**
   - Branch: **main** / 폴더: **/ (root)**
3. 1~2분 뒤 `https://<사용자이름>.github.io/<저장소이름>/`으로 접속하면 목차가 열립니다.

<br>

## 📁 파일 구성

```
├─ index.html            전체 목차 (시작 페이지)
├─ step0-overview.html   Step 0  데이터베이스 큰 그림
├─ step1-crud.html       Step 1  CRUD
├─ step2-join.html       Step 2  정규화 & JOIN
├─ step2-summary.html    Step 2+ 정규화 · ERD · 외래키 정리
├─ step3-concept.html    Step 3  개념편 (sakila)
├─ step3-practice.html   Step 3+ 실습 코드편 (sakila)
├─ src/                  실습 소스 (.sql · .js · .py) + 전체 zip
├─ README.md
└─ .nojekyll             GitHub Pages가 파일을 그대로 쓰도록 하는 빈 파일
```

<br>

## 📝 참고

- 개념 설명은 수업 교재 「MySQL 데이터베이스」(이수안 교수)를 생성형 AI반 눈높이에 맞게 풀어 쓴 것입니다.
- 모든 페이지는 HTML 파일 하나로 동작하며, 글꼴(Pretendard)만 인터넷(CDN)에서 불러옵니다. 오프라인에서는 기본 글꼴로 보입니다.
