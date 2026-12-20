// Step 0 · 같은 데이터, 3가지 DB ② MongoDB (NoSQL · 문서)
// ※ 보여주기용 예제입니다. 수업에서 실습하지 않아요.
// 같은 리뷰 데이터를 MySQL · MongoDB · Chroma가 어떻게 다르게 저장하고 찾는지 비교해 보세요.
// 표 대신 JSON 같은 "문서"로 저장하고, 문서마다 칸을 자유롭게 넣을 수 있습니다.
// 실행 환경: mongosh (MongoDB 셸)

use step0;

db.review.insertOne({ user: "dino", content: "수박이 달아요", photos: ["a.jpg"] });   // 사진 칸이 있는 문서
db.review.insertOne({ user: "tree", content: "참외가 시원해요" });                    // 사진 칸이 없어도 OK
db.review.insertOne({ user: "sun",  content: "배송이 늦었어요", rating: 2 });          // 별점 칸을 새로 넣어도 OK

// dino의 리뷰 찾기  (SQL: SELECT * FROM review WHERE user_id = 'dino';)
db.review.find({ user: "dino" });

// 정리
db.dropDatabase();
