# Decision Register

| ID | Decision | Source | Status | Note |
|---|---|---|---|---|
| DEC-01 | Python and FastAPI as the illustrative backend | Project brief | Given constraint | ADR with alternatives due in Step 3 |
| DEC-02 | PostgreSQL as the primary relational database | Project brief | Given constraint | ADR due in Step 3 |
| DEC-03 | Qdrant as the illustrative vector database | Project brief | Given constraint | ADR must still compare alternatives |
| DEC-04 | Business discovery finishes before technology selection is finalised | Project brief | Adopted | Gate G1 |
| DEC-05 | Permission filtering is applied during retrieval, before any text reaches the model | Architect proposal | Proposed | Security review needed |
| DEC-06 | Modular monolith plus ingestion worker | Architect proposal | Proposed | See HLD |
| DEC-07 | RabbitMQ for ingestion jobs | Architect proposal | Proposed | ADR due |
| DEC-08 | One Qdrant collection filtered by tenant | Architect proposal | Proposed | Security review needed |
| DEC-09 | retrieval-service is a module inside api-service | Architect proposal | Proposed | |
| DEC-10 | PostgreSQL row-level security | Architect proposal | Proposed | |

"Given constraint" means the brief set it. It has not been evaluated yet.
