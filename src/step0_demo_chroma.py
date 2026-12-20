# Step 0 · 같은 데이터, 3가지 DB ③ Chroma (벡터 DB)
# ※ 보여주기용 예제입니다. 수업에서 실습하지 않아요.
# 같은 리뷰 데이터를 MySQL · MongoDB · Chroma가 어떻게 다르게 저장하고 찾는지 비교해 보세요.
# 글자를 숫자 목록(벡터)으로 바꿔 저장하고, "뜻이 가까운" 것을 찾아 줍니다.
# 생성형 AI가 내 자료를 찾아 답하는 RAG에서 쓰이는 방식입니다.
#
# 준비: pip install chromadb
# 처음 실행할 때 기본 임베딩 모델을 내려받으므로 인터넷 연결이 필요해요.
# 기본 모델은 영어 위주라 한국어 결과가 정확하지 않을 수 있어요.
# (실무에서는 다국어 임베딩 모델을 지정합니다)
import chromadb

db = chromadb.Client()                      # 메모리에서 바로 쓰는 Chroma
col = db.create_collection("review")

col.add(
    ids=["r1", "r2", "r3"],
    documents=["수박이 달아요",
               "참외가 시원해요",
               "배송이 늦었어요"],
)

# '여름 과일'이라는 글자는 어디에도 없지만, 뜻이 가까운 리뷰를 찾아 줌
result = col.query(query_texts=["여름 과일 추천"], n_results=2)
print(result["documents"])
