# API Catalogue (draft)

Base path `/api/v1`. All routes need a valid token except login and callback. Errors: `{"code","message","request_id"}`.

| Method and path | Purpose | Who | Success | Main errors | Notes |
|---|---|---|---|---|---|
|GET /auth/login|Start SSO (OIDC)|Anyone|302|429|Replaces password POST; passwords stay with the identity provider|
|GET /auth/callback|Finish SSO|Anyone|302|401|Validate state and nonce|
|POST /auth/refresh|Renew session|Session|200|401|Rotate token|
|POST /auth/logout|End session|Session|204|401||
|POST /documents|Upload|`document.upload`|202|400, 403, 413, 415|`Idempotency-Key` required|
|GET /documents|List|`document.read`|200|401|Permission filtered, paged|
|GET /documents/{id}|Details|`document.read`|200|404|404 if not permitted|
|DELETE /documents/{id}|Remove|`document.delete`|202|403, 404|Hide first, then clean up|
|POST /ingestion/jobs|Reprocess|`ingestion.manage`|202|409|Idempotent|
|GET /ingestion/jobs/{id}|Job state|`ingestion.manage`|200|404||
|POST /ingestion/jobs/{id}/retry|Retry failed job|`ingestion.manage`|202|409|Only from FAILED|
|POST /conversations|New chat|User|201|429||
|GET /conversations|My chats|User|200|401|Own only|
|GET /conversations/{id}/messages|History|Owner|200|404||
|POST /chat|Ask a question|User|200 (SSE stream)|400, 404, 429, 503|Recheck access to citations|
|POST /feedback|Rate answer|Owner|201|404, 409||
|GET /admin/analytics|Usage and cost|Admin|200|403||
|GET /admin/ingestion|Job overview|Admin|200|403||
|GET /admin/evaluations|Quality runs|Admin|200|403||

## Chat request and stream
```json
{"conversation_id":"…","question":"How many casual leaves do I get?"}
```
Events: `token`, `citations`, `done`, `error`. Proposed limit: 20 questions per minute per user.

## Still to do
Full request and response schemas, FastAPI code and sequence diagrams.
