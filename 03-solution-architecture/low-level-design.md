# Low-Level Design (LLD)

**Status:** Proposed draft. Covers all 23 modules in outline and the three critical flows in detail. Full class designs and tests per module are still to be written.

## Module catalogue
| # | Module | Runs in | Main methods | Key failure handling |
|---|---|---|---|---|
|1|Authentication|api|`start_login`, `handle_callback`, `refresh`|Fail closed|
|2|User management|api|`sync_user`, `assign_role`|Idempotent sync|
|3|Tenant management|api|`get_tenant`, `suspend`|Block suspended tenant|
|4|Document upload|api|`upload`, `create_job`|Remove orphan object|
|5|Validation|worker|`check_type`, `check_size`, `scan`|Reject and audit|
|6|Extraction|worker|`extract(file) -> Blocks`|Retry, then FAILED|
|7|OCR|worker|`ocr(page) -> text, confidence`|Flag low confidence|
|8|Text cleaning|worker|`normalise(blocks)`|Keep page mapping|
|9|Metadata|worker|`build_metadata`|Schema validation|
|10|Chunking|worker|`chunk(blocks) -> Chunks`|Reject empty chunks|
|11|Embedding|both|`embed(texts) -> vectors`|Backoff on rate limit|
|12|Vector indexing|worker|`upsert`, `set_current`, `delete`|Deterministic IDs|
|13|Retrieval|api|`retrieve(query, principals)`|Never search unfiltered|
|14|Hybrid search|api|`rrf(dense, sparse)`|Fall back to one list|
|15|Reranking|api|`rerank(query, chunks)`|Skip on timeout|
|16|Context assembly|api|`build_context(chunks, budget)`|Drop lowest ranked|
|17|Prompt management|api|`render(version, vars)`|Keep last good version|
|18|LLM orchestration|api|`stream(prompt)`|Timeout, fallback model|
|19|Citations|api|`map`, `validate`|Remove invalid citation|
|20|Conversation|api|`add_message`, `history`|Owner-only access|
|21|Feedback|api|`submit`|One per user per message|
|22|Evaluation|job|`run(dataset, config)`|Store config with result|
|23|Monitoring|all|`trace`, `metric`, `log`|Never block requests|

## Ingestion flow
1. Upload is authorised, type, signature and size checked, SHA-256 calculated, duplicate checked.
2. Original goes to `object-store`; rows go to `documents`, `document_versions`, `document_acl`, `ingestion_jobs`.
3. Job ID is published to `ingestion.jobs`. A recovery task republishes jobs that stay UPLOADED or QUEUED too long.
4. Worker locks the job (`locked_until`), then VALIDATING → EXTRACTING → CLEANING → CHUNKING → EMBEDDING → INDEXING.
5. Points are written with `is_current=false`. When all succeed, the new version is marked current in Qdrant and `postgres`, the old one is unmarked, and the job is COMPLETED.
6. Errors: RETRYING with exponential backoff; after 5 attempts FAILED and dead-lettered. Cancel sets CANCELLED.

## Question flow
1. Validate token, rate limit and input length; assign request ID.
2. Load the user's principals: own ID, department, roles.
3. Embed the question; rewrite it first only if it is a follow-up.
4. Dense and sparse search with the permission filter; merge with RRF; take 50.
5. **Recheck in `postgres`** that each version is current, not deleted and still permitted.
6. Rerank, keep about 5, build context within the token budget.
7. If nothing is relevant enough, say so and stop.
8. Stream the answer, validate citations, store message and citations.

## Interfaces
```python
class Retriever(Protocol):
    async def retrieve(self, query: str, user: Principal, k: int = 50) -> list[Chunk]: ...

class LLMClient(Protocol):
    def stream(self, prompt: Prompt) -> AsyncIterator[str]: ...

def rrf(rankings: list[list[str]], k: int = 60) -> list[str]:
    scores: dict[str, float] = {}
    for ranking in rankings:
        for rank, chunk_id in enumerate(ranking, start=1):
            scores[chunk_id] = scores.get(chunk_id, 0.0) + 1.0 / (k + rank)
    return sorted(scores, key=scores.get, reverse=True)
```

## Starting parameters (tune in the POC)
Chunk 400–600 tokens, overlap 10–15%, structure-aware; 50 candidates; top 5 after reranking.
