# Glossary

## Product and technical terms
| Term | Simple meaning |
|---|---|
| Knowledge Assistant | The product: ask a question, get a sourced answer |
| RAG | Find relevant pages first, then let the AI answer from them |
| LLM | The AI model that reads and writes language |
| Embedding | Numbers that represent the meaning of a piece of text |
| Vector database | Storage that finds text with a similar meaning |
| Chunk | A small, meaningful section of a document |
| Citation | The document and page an answer came from |
| Hallucination | A confident answer that the sources do not support |
| Ingestion | Preparing a document so it can be searched |
| Tenant | One organisation whose data is kept apart from others |
| RBAC / ABAC | Access by role / access by attributes such as department |

## Delivery terms
| Term | Simple meaning |
|---|---|
| BRD | What the business needs and why |
| HLD / LLD | The big picture / the detail of each part |
| POC | A small experiment to prove the idea works |
| UAT | Business users confirm it solves their problem |
| ADR | A written record of one technology decision and its reasons |
| RACI | Who is Responsible, Accountable, Consulted, Informed |

## Canonical component names (proposed, used in all later documents)
`web-app`, `api-service`, `ingestion-worker`, `retrieval-service`, `ingestion.jobs` (queue), `ingestion.jobs.dlq` (failed-job queue), `postgres` (records), `qdrant` (vectors), `object-store` (original files).
