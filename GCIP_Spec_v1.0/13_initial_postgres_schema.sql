-- GCIP PostgreSQL starter schema v0.1
-- Review and split into ordered migrations before production.
-- This is NOT production-complete: add RLS, temporal versioning, entitlement enforcement,
-- partitioning, source-specific policies and tested rollback migrations.
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE tenants (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active','suspended','closed')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE workspaces (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  visibility TEXT NOT NULL DEFAULT 'tenant_private' CHECK (visibility IN ('tenant_private','shared')),
  created_by UUID,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (tenant_id, id)
);
CREATE INDEX idx_workspaces_tenant ON workspaces(tenant_id);

CREATE TABLE workspace_members (
  tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  workspace_id UUID NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  user_id UUID NOT NULL,
  role TEXT NOT NULL CHECK (role IN ('owner','admin','analyst','researcher','viewer','api_client')),
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('invited','active','suspended','removed')),
  joined_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (workspace_id, user_id)
);
CREATE INDEX idx_workspace_members_user ON workspace_members(user_id,status);

CREATE TABLE sources (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  provider_key TEXT NOT NULL,
  dataset_key TEXT NOT NULL,
  display_name TEXT NOT NULL,
  source_class TEXT NOT NULL,
  terms_url TEXT,
  license_reference TEXT,
  policy JSONB NOT NULL DEFAULT '{}'::jsonb,
  coverage JSONB NOT NULL DEFAULT '{}'::jsonb,
  quality_profile JSONB NOT NULL DEFAULT '{}'::jsonb,
  status TEXT NOT NULL DEFAULT 'pending_review' CHECK (status IN ('pending_review','approved','disabled','expired')),
  terms_reviewed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE(provider_key,dataset_key)
);

CREATE TABLE source_connectors (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  source_id UUID NOT NULL REFERENCES sources(id),
  connector_version TEXT NOT NULL,
  config JSONB NOT NULL DEFAULT '{}'::jsonb,
  secret_reference TEXT,
  cursor_state JSONB NOT NULL DEFAULT '{}'::jsonb,
  schedule TEXT,
  last_success_at TIMESTAMPTZ,
  last_error_at TIMESTAMPTZ,
  last_error_code TEXT,
  enabled BOOLEAN NOT NULL DEFAULT false,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_connectors_source ON source_connectors(source_id,enabled);

CREATE TABLE documents (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  source_id UUID NOT NULL REFERENCES sources(id),
  provider_document_id TEXT,
  canonical_url TEXT,
  title TEXT,
  language_code TEXT,
  document_type TEXT,
  published_at TIMESTAMPTZ,
  source_updated_at TIMESTAMPTZ,
  event_time TIMESTAMPTZ,
  observed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  content_hash TEXT,
  storage_uri TEXT,
  storage_policy JSONB NOT NULL DEFAULT '{}'::jsonb,
  lineage_group_id UUID,
  correction_status TEXT NOT NULL DEFAULT 'current'
    CHECK (correction_status IN ('current','corrected','retracted','superseded','unknown')),
  visibility TEXT NOT NULL DEFAULT 'public'
    CHECK (visibility IN ('public','licensed','tenant_private','user_private')),
  tenant_id UUID REFERENCES tenants(id) ON DELETE CASCADE,
  workspace_id UUID REFERENCES workspaces(id) ON DELETE CASCADE,
  metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE(source_id,provider_document_id)
);
CREATE INDEX idx_documents_source_published ON documents(source_id,published_at DESC);
CREATE INDEX idx_documents_observed ON documents(observed_at DESC);
CREATE INDEX idx_documents_tenant_workspace ON documents(tenant_id,workspace_id);
CREATE INDEX idx_documents_metadata_gin ON documents USING GIN(metadata);

CREATE TABLE document_lineage (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  document_id UUID NOT NULL REFERENCES documents(id) ON DELETE CASCADE,
  related_document_id UUID NOT NULL REFERENCES documents(id) ON DELETE CASCADE,
  relation_type TEXT NOT NULL CHECK (relation_type IN
    ('syndicated_from','updates','corrects','retracts','republishes','translated_from','duplicate_of')),
  evidence JSONB NOT NULL DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE(document_id,related_document_id,relation_type),
  CHECK (document_id <> related_document_id)
);

CREATE TABLE entities (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  entity_type TEXT NOT NULL,
  canonical_name TEXT NOT NULL,
  description TEXT,
  jurisdiction TEXT,
  country_code CHAR(2),
  status TEXT NOT NULL DEFAULT 'active',
  visibility TEXT NOT NULL DEFAULT 'public'
    CHECK (visibility IN ('public','licensed','tenant_private','user_private')),
  tenant_id UUID REFERENCES tenants(id) ON DELETE CASCADE,
  workspace_id UUID REFERENCES workspaces(id) ON DELETE CASCADE,
  valid_from TIMESTAMPTZ,
  valid_to TIMESTAMPTZ,
  recorded_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  superseded_at TIMESTAMPTZ,
  ontology_version TEXT NOT NULL DEFAULT '0.1',
  attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK (valid_to IS NULL OR valid_from IS NULL OR valid_to > valid_from)
);
CREATE INDEX idx_entities_type_name ON entities(entity_type,canonical_name);
CREATE INDEX idx_entities_visibility_tenant ON entities(visibility,tenant_id,workspace_id);
CREATE INDEX idx_entities_attributes_gin ON entities USING GIN(attributes);

CREATE TABLE entity_identifiers (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  entity_id UUID NOT NULL REFERENCES entities(id) ON DELETE CASCADE,
  namespace TEXT NOT NULL,
  identifier_value TEXT NOT NULL,
  scope TEXT,
  issuer TEXT,
  valid_from TIMESTAMPTZ,
  valid_to TIMESTAMPTZ,
  verification_status TEXT NOT NULL DEFAULT 'unverified'
    CHECK (verification_status IN ('unverified','verified','disputed','expired')),
  source_id UUID REFERENCES sources(id),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE(namespace,identifier_value,scope)
);
CREATE INDEX idx_entity_identifiers_entity ON entity_identifiers(entity_id);

CREATE TABLE entity_aliases (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  entity_id UUID NOT NULL REFERENCES entities(id) ON DELETE CASCADE,
  alias TEXT NOT NULL,
  language_code TEXT,
  alias_type TEXT,
  valid_from TIMESTAMPTZ,
  valid_to TIMESTAMPTZ,
  source_id UUID REFERENCES sources(id),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_entity_aliases_alias ON entity_aliases(lower(alias));

CREATE TABLE entity_match_candidates (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  document_id UUID REFERENCES documents(id) ON DELETE CASCADE,
  mention_text TEXT NOT NULL,
  entity_type TEXT,
  candidate_entity_id UUID REFERENCES entities(id),
  match_features JSONB NOT NULL DEFAULT '{}'::jsonb,
  match_score DOUBLE PRECISION,
  status TEXT NOT NULL DEFAULT 'pending'
    CHECK (status IN ('pending','accepted','rejected','ambiguous')),
  reviewed_by UUID,
  reviewed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_entity_match_pending ON entity_match_candidates(status,created_at);

CREATE TABLE claims (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  document_id UUID NOT NULL REFERENCES documents(id) ON DELETE CASCADE,
  subject_entity_id UUID REFERENCES entities(id),
  predicate TEXT,
  object_entity_id UUID REFERENCES entities(id),
  claim_text TEXT NOT NULL,
  modality TEXT,
  polarity TEXT,
  quantity JSONB,
  temporal_scope JSONB,
  evidence_locator JSONB NOT NULL DEFAULT '{}'::jsonb,
  extraction_method TEXT,
  model_version TEXT,
  extraction_confidence DOUBLE PRECISION,
  review_status TEXT NOT NULL DEFAULT 'unreviewed'
    CHECK (review_status IN ('unreviewed','accepted','rejected','disputed')),
  recorded_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_claims_document ON claims(document_id);
CREATE INDEX idx_claims_subject_predicate ON claims(subject_entity_id,predicate);

CREATE TABLE events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  event_type TEXT NOT NULL,
  taxonomy_version TEXT NOT NULL DEFAULT '0.1',
  title TEXT NOT NULL,
  summary TEXT,
  event_start TIMESTAMPTZ,
  event_end TIMESTAMPTZ,
  time_precision TEXT NOT NULL DEFAULT 'unknown',
  published_at TIMESTAMPTZ,
  observed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  valid_from TIMESTAMPTZ,
  valid_to TIMESTAMPTZ,
  status TEXT NOT NULL DEFAULT 'reported'
    CHECK (status IN ('reported','confirmed','disputed','corrected','cancelled','retracted')),
  visibility TEXT NOT NULL DEFAULT 'public'
    CHECK (visibility IN ('public','licensed','tenant_private','user_private')),
  tenant_id UUID REFERENCES tenants(id) ON DELETE CASCADE,
  workspace_id UUID REFERENCES workspaces(id) ON DELETE CASCADE,
  geography JSONB NOT NULL DEFAULT '{}'::jsonb,
  attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
  recorded_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  superseded_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_events_type_time ON events(event_type,event_start DESC);
CREATE INDEX idx_events_observed ON events(observed_at DESC);
CREATE INDEX idx_events_geo_gin ON events USING GIN(geography);

CREATE TABLE event_documents (
  event_id UUID NOT NULL REFERENCES events(id) ON DELETE CASCADE,
  document_id UUID NOT NULL REFERENCES documents(id) ON DELETE CASCADE,
  relation_type TEXT NOT NULL DEFAULT 'reports'
    CHECK (relation_type IN ('reports','confirms','contradicts','corrects','announces')),
  PRIMARY KEY(event_id,document_id,relation_type)
);

CREATE TABLE event_participants (
  event_id UUID NOT NULL REFERENCES events(id) ON DELETE CASCADE,
  entity_id UUID NOT NULL REFERENCES entities(id) ON DELETE CASCADE,
  participant_role TEXT NOT NULL,
  evidence_claim_id UUID REFERENCES claims(id),
  PRIMARY KEY(event_id,entity_id,participant_role)
);

CREATE TABLE relationship_assertions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  assertion_version INTEGER NOT NULL DEFAULT 1,
  subject_entity_id UUID NOT NULL REFERENCES entities(id),
  object_entity_id UUID NOT NULL REFERENCES entities(id),
  predicate TEXT NOT NULL,
  direction TEXT NOT NULL DEFAULT 'directed' CHECK (direction IN ('directed','undirected')),
  polarity TEXT NOT NULL DEFAULT 'unknown'
    CHECK (polarity IN ('positive','negative','mixed','unknown','not_applicable')),
  basis TEXT NOT NULL CHECK (basis IN
    ('documented','observed_association','predictive','inferred_graph','causal_hypothesis','causally_supported')),
  status TEXT NOT NULL DEFAULT 'candidate'
    CHECK (status IN ('candidate','active','disputed','refuted','expired','superseded')),
  mechanism TEXT,
  context JSONB NOT NULL DEFAULT '{}'::jsonb,
  valid_from TIMESTAMPTZ,
  valid_to TIMESTAMPTZ,
  recorded_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  superseded_at TIMESTAMPTZ,
  method_name TEXT,
  method_version TEXT,
  quality_dimensions JSONB NOT NULL DEFAULT '{}'::jsonb,
  confidence_value DOUBLE PRECISION,
  confidence_type TEXT,
  review_status TEXT NOT NULL DEFAULT 'pending'
    CHECK (review_status IN ('pending','approved','rejected','needs_more_evidence')),
  reviewer_user_id UUID,
  reviewed_at TIMESTAMPTZ,
  ontology_version TEXT NOT NULL DEFAULT '0.1',
  visibility TEXT NOT NULL DEFAULT 'public'
    CHECK (visibility IN ('public','licensed','tenant_private','user_private')),
  tenant_id UUID REFERENCES tenants(id) ON DELETE CASCADE,
  workspace_id UUID REFERENCES workspaces(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK (subject_entity_id <> object_entity_id OR predicate IN ('feedback_loop','self_exposure')),
  CHECK (valid_to IS NULL OR valid_from IS NULL OR valid_to > valid_from)
);
CREATE INDEX idx_relationship_subject ON relationship_assertions(subject_entity_id,predicate,status);
CREATE INDEX idx_relationship_object ON relationship_assertions(object_entity_id,predicate,status);
CREATE INDEX idx_relationship_time ON relationship_assertions(valid_from,valid_to);
CREATE INDEX idx_relationship_tenant ON relationship_assertions(visibility,tenant_id,workspace_id);

CREATE TABLE relationship_evidence (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  relationship_id UUID NOT NULL REFERENCES relationship_assertions(id) ON DELETE CASCADE,
  claim_id UUID REFERENCES claims(id) ON DELETE CASCADE,
  document_id UUID REFERENCES documents(id) ON DELETE CASCADE,
  evidence_role TEXT NOT NULL CHECK (evidence_role IN ('supports','contradicts','contextualizes')),
  independence_group TEXT,
  evidence_locator JSONB NOT NULL DEFAULT '{}'::jsonb,
  quality_dimensions JSONB NOT NULL DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK (claim_id IS NOT NULL OR document_id IS NOT NULL)
);
CREATE INDEX idx_relationship_evidence_rel ON relationship_evidence(relationship_id);

CREATE TABLE investigations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  workspace_id UUID NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  created_by UUID,
  title TEXT NOT NULL,
  question TEXT NOT NULL,
  scope JSONB NOT NULL DEFAULT '{}'::jsonb,
  status TEXT NOT NULL DEFAULT 'draft'
    CHECK (status IN ('draft','queued','running','review_required','completed','failed','archived')),
  visibility TEXT NOT NULL DEFAULT 'workspace',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_investigations_workspace ON investigations(workspace_id,updated_at DESC);

CREATE TABLE causal_hypotheses (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  investigation_id UUID NOT NULL REFERENCES investigations(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  exposure JSONB NOT NULL,
  outcome JSONB NOT NULL,
  population_scope JSONB NOT NULL DEFAULT '{}'::jsonb,
  estimand TEXT,
  mechanism JSONB NOT NULL DEFAULT '{}'::jsonb,
  confounders JSONB NOT NULL DEFAULT '[]'::jsonb,
  mediators JSONB NOT NULL DEFAULT '[]'::jsonb,
  moderators JSONB NOT NULL DEFAULT '[]'::jsonb,
  assumptions JSONB NOT NULL DEFAULT '[]'::jsonb,
  dag_reference TEXT,
  status TEXT NOT NULL DEFAULT 'proposed'
    CHECK (status IN ('proposed','testing','supported','not_supported','inconclusive','rejected')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE analysis_runs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  investigation_id UUID REFERENCES investigations(id) ON DELETE SET NULL,
  tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  workspace_id UUID NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  initiated_by UUID,
  initiator_type TEXT NOT NULL DEFAULT 'user' CHECK (initiator_type IN ('user','agent','system')),
  run_type TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'queued'
    CHECK (status IN ('queued','running','completed','partial','failed','cancelled')),
  input_snapshot JSONB NOT NULL DEFAULT '{}'::jsonb,
  source_snapshot JSONB NOT NULL DEFAULT '{}'::jsonb,
  method_versions JSONB NOT NULL DEFAULT '{}'::jsonb,
  model_versions JSONB NOT NULL DEFAULT '{}'::jsonb,
  budget JSONB NOT NULL DEFAULT '{}'::jsonb,
  usage JSONB NOT NULL DEFAULT '{}'::jsonb,
  output_uri TEXT,
  error_code TEXT,
  started_at TIMESTAMPTZ,
  completed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_analysis_runs_workspace ON analysis_runs(workspace_id,created_at DESC);

CREATE TABLE causal_test_results (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  hypothesis_id UUID NOT NULL REFERENCES causal_hypotheses(id) ON DELETE CASCADE,
  analysis_run_id UUID NOT NULL REFERENCES analysis_runs(id) ON DELETE CASCADE,
  method_name TEXT NOT NULL,
  method_version TEXT NOT NULL,
  sample_definition JSONB NOT NULL,
  parameters JSONB NOT NULL DEFAULT '{}'::jsonb,
  diagnostics JSONB NOT NULL DEFAULT '{}'::jsonb,
  estimate JSONB NOT NULL DEFAULT '{}'::jsonb,
  uncertainty JSONB NOT NULL DEFAULT '{}'::jsonb,
  robustness JSONB NOT NULL DEFAULT '{}'::jsonb,
  limitations JSONB NOT NULL DEFAULT '[]'::jsonb,
  conclusion_class TEXT NOT NULL CHECK (conclusion_class IN
    ('descriptive','predictive','causal_hypothesis','causally_supported','inconclusive')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE watch_rules (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  workspace_id UUID NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  created_by UUID,
  name TEXT NOT NULL,
  rule_definition JSONB NOT NULL,
  autonomy_mode TEXT NOT NULL DEFAULT 'monitoring'
    CHECK (autonomy_mode IN ('assisted_research','monitoring','agent_led')),
  budget JSONB NOT NULL DEFAULT '{}'::jsonb,
  enabled BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_watch_rules_enabled ON watch_rules(enabled,workspace_id);

CREATE TABLE alerts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  watch_rule_id UUID REFERENCES watch_rules(id) ON DELETE SET NULL,
  tenant_id UUID NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  workspace_id UUID NOT NULL REFERENCES workspaces(id) ON DELETE CASCADE,
  alert_type TEXT NOT NULL,
  title TEXT NOT NULL,
  summary TEXT,
  trigger_reference JSONB NOT NULL DEFAULT '{}'::jsonb,
  evidence_references JSONB NOT NULL DEFAULT '[]'::jsonb,
  status TEXT NOT NULL DEFAULT 'new' CHECK (status IN ('new','read','dismissed','actioned')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_alerts_workspace_created ON alerts(workspace_id,created_at DESC);

CREATE TABLE audit_events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id UUID REFERENCES tenants(id) ON DELETE SET NULL,
  workspace_id UUID REFERENCES workspaces(id) ON DELETE SET NULL,
  actor_type TEXT NOT NULL CHECK (actor_type IN ('user','agent','service','system')),
  actor_id TEXT,
  action TEXT NOT NULL,
  resource_type TEXT,
  resource_id TEXT,
  decision TEXT NOT NULL DEFAULT 'allowed' CHECK (decision IN ('allowed','denied','failed')),
  correlation_id UUID,
  metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_audit_tenant_created ON audit_events(tenant_id,created_at DESC);
CREATE INDEX idx_audit_resource ON audit_events(resource_type,resource_id,created_at DESC);

CREATE TABLE outbox_events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  aggregate_type TEXT NOT NULL,
  aggregate_id UUID NOT NULL,
  event_type TEXT NOT NULL,
  schema_version TEXT NOT NULL,
  payload JSONB NOT NULL,
  published_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_outbox_unpublished ON outbox_events(created_at) WHERE published_at IS NULL;

-- Before production:
-- * Add RLS policies and automated policy tests to all tenant-owned tables.
-- * Enforce server-side tenant/workspace authorization in every repository/query.
-- * Add separate migration, application, worker and read-only DB roles.
-- * Add immutable temporal version tables/triggers for entities and relationship assertions.
-- * Add entitlement joins/policies to every retrieval and export path.
-- * Partition high-volume observations/events after measuring actual volume.
-- * Add encrypted backups, restore verification and retention/deletion procedures.
-- * Review identifier uniqueness where nullable scope requires explicit NULL handling.
