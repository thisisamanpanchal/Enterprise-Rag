# Database Design

Full DDL: [schema.sql](schema.sql). It was run on PostgreSQL 16 with a basic tenant-isolation check. Diagram: D15.

## In simple words
`postgres` keeps the records: who you are, which documents exist, who may see them, and what was asked. `object-store` keeps original files. `qdrant` keeps the searchable index.

## Tables (22)
| Group | Tables |
|---|---|
| Identity | organizations, tenants, departments, users, roles, permissions, role_permissions, user_roles |
| Documents | document_sources, documents, document_versions, document_acl, ingestion_jobs, chunks |
| Chat | conversations, messages, message_citations, feedback |
| Operations | model_configs, prompt_configs, audit_logs, evaluation_runs |

## Key choices
- **UUIDs** so IDs can be created by any process and are hard to guess.
- **Composite foreign keys** on `(tenant_id, id)` stop a row pointing at another tenant's data.
- **Row-level security** on every table with `tenant_id`. The application must connect as a non-owner, non-superuser role. `organizations`, `tenants` and `permissions` have no policy and need restricted grants.
- **One current version** per document, enforced by a partial unique index. Unset the old one and set the new one in the same transaction.
- **Citations have no foreign key to chunks**, so old conversations survive re-indexing.
- **Migrations** with Alembic; backward-compatible steps only.

## Still to do
Production grants per role, retention jobs, partitioning for `audit_logs`, and write policies review.
