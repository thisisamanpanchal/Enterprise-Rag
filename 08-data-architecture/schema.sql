-- Proposed PostgreSQL schema (PostgreSQL 15+). Draft, based on assumptions.
-- Every tenant-owned row carries tenant_id. Composite foreign keys stop cross-tenant references.
CREATE TABLE organizations (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL UNIQUE,
  created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE tenants (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id uuid NOT NULL REFERENCES organizations(id),
  slug text NOT NULL UNIQUE,
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','suspended')),
  created_at timestamptz NOT NULL DEFAULT now());
CREATE TABLE departments (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenants(id),
  name text NOT NULL,
  UNIQUE (tenant_id, name), UNIQUE (tenant_id, id));
CREATE TABLE users (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenants(id),
  department_id uuid,
  idp_subject text NOT NULL,
  email text NOT NULL,
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','disabled')),
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (tenant_id, idp_subject), UNIQUE (tenant_id, email), UNIQUE (tenant_id, id),
  FOREIGN KEY (tenant_id, department_id) REFERENCES departments(tenant_id, id));
CREATE TABLE roles (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenants(id),
  name text NOT NULL,
  UNIQUE (tenant_id, name), UNIQUE (tenant_id, id));
CREATE TABLE permissions (
  code text PRIMARY KEY,
  description text NOT NULL);
CREATE TABLE role_permissions (
  tenant_id uuid NOT NULL,
  role_id uuid NOT NULL,
  permission_code text NOT NULL REFERENCES permissions(code),
  PRIMARY KEY (role_id, permission_code),
  FOREIGN KEY (tenant_id, role_id) REFERENCES roles(tenant_id, id) ON DELETE CASCADE);
CREATE TABLE user_roles (
  tenant_id uuid NOT NULL,
  user_id uuid NOT NULL,
  role_id uuid NOT NULL,
  PRIMARY KEY (user_id, role_id),
  FOREIGN KEY (tenant_id, user_id) REFERENCES users(tenant_id, id) ON DELETE CASCADE,
  FOREIGN KEY (tenant_id, role_id) REFERENCES roles(tenant_id, id) ON DELETE CASCADE);
CREATE TABLE document_sources (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenants(id),
  type text NOT NULL CHECK (type IN ('upload','sharepoint','fileserver')),
  config jsonb NOT NULL DEFAULT '{}',
  sync_cursor text,
  UNIQUE (tenant_id, id));
CREATE TABLE documents (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenants(id),
  department_id uuid NOT NULL,
  source_id uuid NOT NULL,
  owner_id uuid NOT NULL,
  title text NOT NULL,
  classification text NOT NULL DEFAULT 'internal'
    CHECK (classification IN ('public','internal','confidential','restricted')),
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active','archived','deleted')),
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (tenant_id, id),
  FOREIGN KEY (tenant_id, department_id) REFERENCES departments(tenant_id, id),
  FOREIGN KEY (tenant_id, source_id) REFERENCES document_sources(tenant_id, id),
  FOREIGN KEY (tenant_id, owner_id) REFERENCES users(tenant_id, id));
CREATE INDEX ix_documents_list ON documents (tenant_id, department_id, status, updated_at DESC);
CREATE TABLE document_versions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL,
  document_id uuid NOT NULL,
  version_no int NOT NULL CHECK (version_no > 0),
  checksum_sha256 char(64) NOT NULL,
  object_key text NOT NULL,
  mime_type text NOT NULL,
  size_bytes bigint NOT NULL CHECK (size_bytes > 0),
  is_current boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (document_id, version_no), UNIQUE (tenant_id, id),
  FOREIGN KEY (tenant_id, document_id) REFERENCES documents(tenant_id, id));
CREATE UNIQUE INDEX ux_one_current_version ON document_versions (document_id) WHERE is_current;
CREATE INDEX ix_versions_checksum ON document_versions (tenant_id, checksum_sha256);
CREATE TABLE document_acl (
  tenant_id uuid NOT NULL,
  document_id uuid NOT NULL,
  principal_type text NOT NULL CHECK (principal_type IN ('user','role','department')),
  principal_id uuid NOT NULL,
  PRIMARY KEY (document_id, principal_type, principal_id),
  FOREIGN KEY (tenant_id, document_id) REFERENCES documents(tenant_id, id) ON DELETE CASCADE);
CREATE TABLE ingestion_jobs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL,
  version_id uuid NOT NULL,
  state text NOT NULL DEFAULT 'UPLOADED' CHECK (state IN ('UPLOADED','VALIDATING','QUEUED',
    'EXTRACTING','CLEANING','CHUNKING','EMBEDDING','INDEXING','COMPLETED','FAILED','RETRYING','CANCELLED')),
  attempts int NOT NULL DEFAULT 0 CHECK (attempts >= 0),
  idempotency_key text NOT NULL,
  locked_until timestamptz,
  error_code text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (tenant_id, idempotency_key),
  FOREIGN KEY (tenant_id, version_id) REFERENCES document_versions(tenant_id, id));
CREATE INDEX ix_jobs_open ON ingestion_jobs (state, updated_at) WHERE state NOT IN ('COMPLETED','CANCELLED');
CREATE TABLE chunks (
  id uuid PRIMARY KEY,               -- same value as the Qdrant point id
  tenant_id uuid NOT NULL,
  version_id uuid NOT NULL,
  chunk_index int NOT NULL CHECK (chunk_index >= 0),
  parent_chunk_id uuid,
  page_from int, page_to int,
  section_title text,
  content text NOT NULL,
  token_count int NOT NULL CHECK (token_count > 0),
  UNIQUE (version_id, chunk_index), UNIQUE (tenant_id, id),
  FOREIGN KEY (tenant_id, version_id) REFERENCES document_versions(tenant_id, id) ON DELETE CASCADE,
  FOREIGN KEY (tenant_id, parent_chunk_id) REFERENCES chunks(tenant_id, id));
CREATE TABLE model_configs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenants(id),
  purpose text NOT NULL CHECK (purpose IN ('llm','embedding','reranker')),
  provider text NOT NULL, model text NOT NULL,
  params jsonb NOT NULL DEFAULT '{}',
  is_active boolean NOT NULL DEFAULT false,
  UNIQUE (tenant_id, id));
CREATE TABLE prompt_configs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenants(id),
  name text NOT NULL, version_no int NOT NULL,
  template text NOT NULL,
  is_active boolean NOT NULL DEFAULT false,
  UNIQUE (tenant_id, name, version_no), UNIQUE (tenant_id, id));
CREATE TABLE conversations (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL,
  user_id uuid NOT NULL,
  title text,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (tenant_id, id),
  FOREIGN KEY (tenant_id, user_id) REFERENCES users(tenant_id, id));
CREATE INDEX ix_conversations_user ON conversations (tenant_id, user_id, created_at DESC);
CREATE TABLE messages (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL,
  conversation_id uuid NOT NULL,
  role text NOT NULL CHECK (role IN ('user','assistant')),
  content text NOT NULL,
  request_id uuid NOT NULL,
  model_config_id uuid, prompt_config_id uuid,
  input_tokens int, output_tokens int, latency_ms int,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (tenant_id, id),
  FOREIGN KEY (tenant_id, conversation_id) REFERENCES conversations(tenant_id, id) ON DELETE CASCADE,
  FOREIGN KEY (tenant_id, model_config_id) REFERENCES model_configs(tenant_id, id),
  FOREIGN KEY (tenant_id, prompt_config_id) REFERENCES prompt_configs(tenant_id, id));
CREATE INDEX ix_messages_conv ON messages (conversation_id, created_at);
CREATE TABLE message_citations (
  tenant_id uuid NOT NULL,
  message_id uuid NOT NULL,
  ordinal int NOT NULL,
  chunk_id uuid NOT NULL,      -- no FK: history must survive re-indexing and deletion
  version_id uuid NOT NULL,
  page_from int,
  PRIMARY KEY (message_id, ordinal),
  FOREIGN KEY (tenant_id, message_id) REFERENCES messages(tenant_id, id) ON DELETE CASCADE);
CREATE TABLE feedback (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL,
  message_id uuid NOT NULL,
  user_id uuid NOT NULL,
  rating smallint NOT NULL CHECK (rating IN (-1,1)),
  comment text,
  created_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (message_id, user_id),
  FOREIGN KEY (tenant_id, message_id) REFERENCES messages(tenant_id, id) ON DELETE CASCADE,
  FOREIGN KEY (tenant_id, user_id) REFERENCES users(tenant_id, id));
CREATE TABLE audit_logs (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  tenant_id uuid NOT NULL REFERENCES tenants(id),
  actor_id uuid,
  action text NOT NULL,
  target_type text NOT NULL, target_id uuid,
  request_id uuid,
  detail jsonb NOT NULL DEFAULT '{}',   -- never document content or secrets
  created_at timestamptz NOT NULL DEFAULT now());
CREATE INDEX ix_audit_time ON audit_logs (tenant_id, created_at DESC);
CREATE TABLE evaluation_runs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id uuid NOT NULL REFERENCES tenants(id),
  dataset_name text NOT NULL,
  config jsonb NOT NULL, metrics jsonb NOT NULL DEFAULT '{}',
  created_at timestamptz NOT NULL DEFAULT now());

-- Row-level security: a second safety net. The application role must not be a superuser or table owner.
-- Per transaction the API runs: SELECT set_config('app.tenant_id', $1, true);
DO $$
DECLARE t text;
BEGIN
  FOR t IN SELECT table_name FROM information_schema.columns
           WHERE table_schema = current_schema() AND column_name = 'tenant_id' LOOP
    EXECUTE format('ALTER TABLE %I ENABLE ROW LEVEL SECURITY', t);
    EXECUTE format($p$CREATE POLICY tenant_isolation ON %I
      USING (tenant_id = nullif(current_setting('app.tenant_id', true), '')::uuid)$p$, t);
  END LOOP;
END $$;
