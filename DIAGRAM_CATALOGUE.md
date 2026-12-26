# Diagram Catalogue (D01–D81)

`Draft` = the file exists. `Planned` = not created yet.

## Drafted ahead of order (system design)
D09, D15a, D15b, D18, D33: **Draft**. They show as planned in the lists below until reviewed.

## Summary
| ID | Title | Status |
|---|---|---|
| D00 | One-page summary (`diagrams/D00-summary`) | Draft |

## Part 1: Business discovery (01-business-discovery)
| ID | Title | Status |
|---|---|---|
| D01 | Overall project lifecycle | Draft |
| D02 | Stakeholder map | Draft |
| D03 | Stakeholder communication workflow | Draft |
| D04 | Business discovery process | Draft |
| D05 | As-Is business architecture | Planned (S3) |
| D06 | To-Be business architecture | Planned (S3) |
| D07 | Requirements gathering and approval | Planned (S4) |

## Architecture (02-system-architecture)
All planned: D08 System context · D09 Enterprise HLD · D10 Application architecture · D11 Authentication · D12 Authorization and RBAC · D13 Multi-tenant · D14 Data architecture · D15 PostgreSQL ER · D16 Qdrant architecture · D17 Object storage

## Document ingestion (03-document-ingestion)
All planned: D18 Complete ingestion pipeline · D19 Upload and validation · D20 Job and queue workflow · D21 Classification · D22 Extraction · D23 OCR and multimodal · D24 Cleaning and normalization · D25 Metadata · D26 Structure detection · D27 Chunking architecture · D28 Chunking comparison · D29 Embedding generation · D30 Vector indexing · D31 Update and re-indexing · D32 Deletion and cleanup

## Retrieval (04-rag-retrieval)
All planned: D33 Question-answering pipeline · D34 Query preprocessing · D35 Conversation memory · D36 Query embedding · D37 Dense retrieval · D38 Sparse and BM25 · D39 Hybrid and RRF · D40 Metadata filtering · D41 Candidates and top-K · D42 Reranking · D43 Context assembly · D44 Prompt construction · D45 LLM generation · D46 Grounding controls · D47 Citations · D48 Response and streaming · D49 End-to-end sequence

## Advanced RAG (05-advanced-rag)
All planned: D50 Agentic · D51 Corrective · D52 Self-RAG · D53 Graph · D54 Multi-hop · D55 Multi-query · D56 HyDE · D57 Parent-child · D58 Multimodal · D59 Query routing

The brief asks for a separate diagram for each of 18 advanced patterns but lists 10 diagrams. The other eight get IDs from D82 when written (adaptive, hierarchical, contextual, table-aware, long-context, metadata-aware, knowledge graph, reranking).

## Security, engineering, testing
| Folder | Planned diagrams |
|---|---|
| 06-security | D60 Security architecture · D61 Threat model · D62 Prompt injection protection |
| 07-engineering | D63 API · D64 Backend modules · D65 Workers and queues · D66 Service interaction · D67 Team allocation · D68 Development workflow · D69 CI/CD |
| 08-testing | D70 Testing architecture · D71 RAG evaluation · D72 UAT |

## Deployment and operations
| Folder | Planned diagrams |
|---|---|
| 09-deployment | D73 Development · D74 Staging · D75 Production · D76 Production network |
| 10-operations | D77 Observability · D78 AI cost · D79 Incident response · D80 Backup and DR · D81 Continuous improvement |
