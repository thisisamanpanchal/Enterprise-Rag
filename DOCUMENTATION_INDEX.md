# Documentation Index

## Folder structure
Folders are created when their content is written. Empty placeholders are not shipped.

```
enterprise-rag-architecture/
├── README.md, PROJECT_OVERVIEW.md, DOCUMENTATION_INDEX.md, DIAGRAM_CATALOGUE.md
├── GLOSSARY.md, ASSUMPTIONS_REGISTER.md, DECISION_REGISTER.md, PROGRESS_TRACKER.md
├── 01-business-discovery/
│   ├── stakeholder-register.md, discovery-meeting-framework.md      (done, draft)
│   ├── discovery-questionnaire.md, meeting-examples.md              (S2)
│   ├── existing-systems-assessment.md, as-is-architecture.md, to-be-architecture.md (S3)
│   └── business-problem.md, project-charter.md, communication-plan.md,
│       meeting-minutes-template.md, business-requirements.md, project-scope.md,
│       out-of-scope.md, business-process-flow.md, success-criteria.md,
│       cost-and-roi.md, approval-process.md                         (S4)
├── 02-requirements/          functional, non-functional, acceptance criteria, constraints, risk register, traceability matrix
├── 03-solution-architecture/ principles, context, HLD, technology selection, ADRs, integration
├── 04-rag-ingestion/         sources, upload, extraction, OCR, cleaning, metadata, chunking, embeddings, indexing, lifecycle
├── 05-rag-retrieval/         query processing, rewriting, memory, dense, sparse, hybrid, reranking, context, prompt, generation, citations
├── 06-advanced-rag/          agentic, corrective, self, graph, multi-hop, multimodal, comparison
├── 07-security/              architecture, authn, authz, multi-tenancy, threat model, AI security, data protection
├── 08-data-architecture/     database, ER, Qdrant, object storage, data lifecycle
├── 09-backend-design/        FastAPI, API catalogue, service design, DB contracts, errors
├── 10-poc/                   plan, dataset, experiments, results template, go/no-go
├── 11-engineering/           team, WBS, tickets, standards, repository, roadmap
├── 12-testing/               strategy, API, RAG evaluation, security, performance, UAT
├── 13-deployment/            infrastructure, Docker, CI/CD, environments, readiness, rollback
├── 14-operations/            monitoring, observability, cost, incidents, DR, improvement
├── diagrams/                 01-business-discovery … 10-operations
└── explanations/             one Markdown file per diagram ID
```

## Additions to the requested structure
The brief lists 15 Part 1 business documents, but its folder tree has no file for several of them (charter, communication plan, minutes template, out-of-scope, process flow, success criteria, ROI, approval process). They are added above. The risk register stays in `02-requirements/` and is started in Part 1.

## How consistency is managed
1. **One source of truth per fact.** Assumptions live only in the assumptions register, decisions in the decision register, names in the glossary. Other files refer to IDs.
2. **Stable IDs.** `A-` assumption, `DEC-` decision, `ADR-` architecture decision record, `D` diagram, `BR-` business requirement, `FR-`/`NFR-` requirement, `R-` risk, `Q-` open question, `TC-` test case. IDs are never reused.
3. **Traceability.** BR → FR → component → API/service → database → test case → acceptance criteria.
4. **Change rule.** A changed decision or assumption means searching its ID and every affected component name, then updating those documents and diagrams in the same change.
5. **Status labels.** Draft → Reviewed → Approved. Only a named stakeholder can move something to Approved.
6. **Phase-end review.** Missing requirements, diagram/text match, index, tracker, open questions, dependencies on later phases.
