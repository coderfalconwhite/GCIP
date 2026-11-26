# Data Model and Temporal Knowledge Graph

## 1. Modeling principles
- PostgreSQL is the initial canonical system of record.
- Graph, vector, search and analytical stores are derived projections and must be rebuildable.
- A document is not a claim; a claim is not a fact; a relationship candidate is not a verified edge.
- Material assertions have provenance and temporal metadata.
- Use immutable/versioned assertions rather than destructive updates.
- Separate public, licensed, tenant-private and user-private information.

## 2. Conceptual entities
```mermaid
erDiagram
  TENANT ||--o{ WORKSPACE : owns
  WORKSPACE ||--o{ INVESTIGATION : contains
  SOURCE ||--o{ DOCUMENT : publishes
  DOCUMENT ||--o{ CLAIM : supports
  DOCUMENT ||--o{ EVENT : reports
  ENTITY ||--o{ ENTITY_ALIAS : has
  ENTITY ||--o{ ENTITY_IDENTIFIER : has
  EVENT ||--o{ EVENT_PARTICIPANT : includes
  ENTITY ||--o{ EVENT_PARTICIPANT : participates
  RELATIONSHIP_ASSERTION ||--o{ RELATIONSHIP_EVIDENCE : supported_by
  CLAIM ||--o{ RELATIONSHIP_EVIDENCE : supports
  INVESTIGATION ||--o{ CAUSAL_HYPOTHESIS : studies
  CAUSAL_HYPOTHESIS ||--o{ CAUSAL_TEST_RESULT : tested_by
  INVESTIGATION ||--o{ ANALYSIS_RUN : produces
```

## 3. Canonical entity
Fields:
- UUID ID; entity type from controlled ontology; canonical name and description.
- Jurisdiction/country where relevant; status; public/licensed/private visibility.
- `valid_from`, `valid_to` for real-world validity.
- `recorded_at`, `superseded_at` for system knowledge/version history.
- Ontology version and flexible typed attributes.

One entity can have many external identifiers, aliases, former names, transliterations and venue-scoped symbols. Store these separately:
- `entity_identifiers`: namespace, identifier, scope, issuer, valid period, verification state and source.
- `entity_aliases`: alias, language, type, valid period and evidence source.

Do not fuzzy-match high-impact entities into one record without strong identifiers or human review.

## 4. Source, document and claim
**Source** represents a publisher/provider/dataset, with owner, terms URL, license reference, permitted uses, geography/language, rate limits and retention/redistribution rules.

**Document** represents an article, filing, transcript, release or provider record. Store source ID, provider document ID, URL/locator, title, language, publication/update/event/retrieval timestamps, content hash, lineage group, correction status, storage URI and license policy.

**Claim** represents one atomic proposition from a document or structured data record. Store subject/predicate/object where resolved; normalized claim text; modality, negation, quantity/unit, temporal scope, evidence span/record locator, extraction method/model, confidence and review status.

A claim is attributed to a source; the platform must not silently accept it as truth.

## 5. Event
An event record includes:
- normalized event type and taxonomy version;
- title/summary and event start/end;
- event-time precision (second/day/month/unknown);
- publication/observation/valid time;
- geography and participants with roles;
- reported/confirmed/disputed/corrected/cancelled state;
- supporting and contradicting source claims;
- parent/child and related events;
- tags/impact domains.

Multiple sources can report one event. Preserve source records separately and cluster them under an event candidate. Support event split/merge with audit history.

## 6. Relationship assertion
Each edge must store:
- subject/object IDs and predicate from versioned ontology;
- direction and polarity (positive, negative, mixed, unknown);
- mechanism/channel and context;
- basis/status: documented, observed association, predictive, inferred graph, causal hypothesis or causally supported;
- `valid_from`, `valid_to`, `recorded_at`, `superseded_at`;
- supporting and contradicting evidence IDs;
- method/model/version and extraction provenance;
- quality vector and optional calibrated probability;
- domain, population, regime, lag/horizon;
- review state, reviewer and expiry/revalidation policy;
- visibility/tenant/workspace.

A pair of entities may have multiple relations in different directions, contexts or time periods. Do not enforce uniqueness on subject/object alone.

## 7. Causal hypothesis and analysis run
**Causal hypothesis:** exposure/treatment, outcome, population, estimand, DAG reference, mechanism, confounders, mediators, moderators, horizon, assumptions, status and review state.

**Causal test result:** method/software/code version, input data snapshot, parameters, sample/frequency, transformations, diagnostics, estimate, uncertainty, p-values if relevant, multiple-testing adjustment, robustness, limitations and conclusion class.

**Analysis run:** run ID, tenant/workspace, user or agent initiator, question, run type, model/tool versions, source snapshot, parameters, cost/budget, timestamps, artifact and status.

## 8. Temporal requirements
At least two time axes:
- **Valid time:** when the assertion applied in the real world.
- **Knowledge/transaction time:** when GCIP held that assertion.

Also retain event time, source publication time, retrieval/observation time and data release/vintage time. `updated_at` is not a substitute for valid time. Do not overwrite corrections; preserve older versions.

## 9. Visibility and entitlements
- `PUBLIC`: public records permitted for broad use.
- `LICENSED`: accessible only under a provider license and possibly not redistributable.
- `TENANT_PRIVATE`: workspace/tenant-owned material.
- `USER_PRIVATE`: individual-only artifacts.

Graph/search/vector queries must enforce entitlement and visibility before returning rows. Even a graph path count or entity centrality can leak private relationships if calculated over hidden edges.

## 10. Graph projection
Graph node types: Entity, Event, Document, Claim, Observation, Hypothesis and Analysis. Edges include ontology predicates and provenance links. Store validity, knowledge time, basis, status, evidence, visibility and model version. Keep large source content outside graph nodes; reference stable evidence IDs.

## 11. Retention and lineage
Retain raw payloads only when permitted. If raw storage is prohibited, keep only allowed metadata, locator and derived values. Store transformation lineage and schema version. Support customer deletion, legal hold and source-contract termination workflows. Audit retention must be governed separately.

## 12. SQL starter
`13_initial_postgres_schema.sql` is a starter for tenants, workspaces, sources, documents, entities, claims, events, relationships, evidence, investigations, causal results, alerts, audit and outbox. It is not production-complete: add RLS, temporal version tables/triggers, source entitlement joins, partitioning and tested migrations before production.
