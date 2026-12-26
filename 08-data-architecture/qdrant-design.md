# Qdrant Design (Vector Database)

## In simple words
Each small section of a document is stored with numbers describing its meaning, plus labels saying who may see it.

## Collection `chunks`
| Setting | Proposal |
|---|---|
| Vectors | named `dense` (size set by the chosen embedding model, cosine) and sparse `bm25` |
| Point ID | same as `chunks.id` |
| Payload indexes | `tenant_id` (marked as tenant key), `acl_principals`, `is_current`, `department_id`, `document_id`, `classification` |
| HNSW | defaults first; tune from recall tests |
| Quantization | off until memory requires it |
| Replication and backup | 2 replicas in production; scheduled snapshots; can also be rebuilt from `postgres` |

## Payload
```json
{"tenant_id":"t1","document_id":"d1","version_id":"v3","is_current":true,
 "department_id":"hr","classification":"internal",
 "acl_principals":["department:hr","role:manager"],"page_from":4,"section_title":"Leave"}
```
Chunk text is read from `postgres`, so it is not duplicated in the payload.

## Search filter (always applied)
```json
{"must":[
  {"key":"tenant_id","match":{"value":"t1"}},
  {"key":"is_current","match":{"value":true}},
  {"key":"acl_principals","match":{"any":["user:u7","department:hr","role:employee"]}}
]}
```
Permission changes must update payloads; the `postgres` recheck covers the delay.

## Alternatives to compare in the ADR
pgvector (one database, fewer moving parts), OpenSearch (strong keyword search), managed vector services (less operation, data leaves your control).

## Sizing
500,000 pages (A-04) may give roughly 1 to 1.5 million chunks. This is an estimate; measure in the POC.
