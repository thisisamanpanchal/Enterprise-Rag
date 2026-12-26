# High-Level Design (HLD)

**Status:** Proposed draft. Written before discovery approval (gate G1), on the assumptions in the register. Diagrams: D09, D18, D33.

## In simple words
There are two jobs. **Preparing documents** happens in the background: read each file, split it into small sections and index them. **Answering questions** happens live: find the sections this person may see, then let the AI answer from them.

## Architecture style
A modular monolith (`api-service`) plus a separately scaled `ingestion-worker` (DEC-06). One team of five can run this. Split a module into its own service only if it needs independent scaling or separate ownership. `retrieval-service` is a module inside `api-service`, not a separate deployment (DEC-09).

## Layers
| Layer | Components | Scales by | If it fails |
|---|---|---|---|
| Presentation | `web-app` | Static hosting / CDN | Users cannot reach the UI |
| API and application | `api-service` (FastAPI) | More stateless copies | Health check replaces the copy |
| Authentication and authorization | Corporate identity provider (OIDC), permission module | Provider managed | No new logins; fail closed |
| Document management | Documents module | With API | Uploads pause |
| Ingestion and processing | `ingestion-worker` | Queue depth | Jobs wait, retry, then dead-letter |
| AI and RAG | Retrieval module, embedding, reranker, LLM adapters | Provider limits | Skip reranker; if LLM is down, show sources only |
| Data | `postgres`, `qdrant`, `object-store` | Replicas, shards | Restore from backup |
| Background | RabbitMQ: `ingestion.jobs`, `ingestion.jobs.dlq` | Consumers | Messages are durable |
| Integration | SharePoint, file-server connectors | Per source | Sync resumes from cursor |
| Observability | OpenTelemetry, Prometheus, Grafana | Retention tuning | No user impact |
| Infrastructure | Containers on a managed container service | Autoscaling | Redeploy from image |

## Security boundaries
Internet or office network → gateway (TLS) → private application network → private data network. External model providers are outside the trust boundary: send only the minimum text, and only if A-10 is confirmed.

## Proposed targets (unapproved, see A-15)
95% of answers start within 5 s; 99.5% availability in business hours; 100 concurrent users (A-03).

## Proposed decisions (need ADRs)
| ID | Decision | Alternative considered | Trade-off |
|---|---|---|---|
| DEC-06 | Modular monolith plus worker | Microservices | Simpler to run; less independent scaling |
| DEC-07 | RabbitMQ for jobs | Redis streams, cloud queue | Built-in dead-lettering; one more system to operate |
| DEC-08 | One Qdrant collection, filtered by tenant | Collection per tenant | Efficient; isolation depends on correct filters |
| DEC-10 | PostgreSQL row-level security | Application filters only | Extra safety; every transaction must set the tenant |
