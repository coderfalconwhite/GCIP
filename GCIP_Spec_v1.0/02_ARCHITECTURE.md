# System Architecture and Technology Specification

## 1. Architecture goals
Support a global multi-domain ontology with financial-market specialization first; separate source evidence from normalized records, graph projections and analytical outputs; support batch/stream ingestion; make expensive analysis asynchronous; enforce tenant and source entitlements end-to-end; and allow vendors/models to be replaced through stable interfaces.

## 2. Architecture style
**Start with a modular monolith plus separately scalable workers.** Do not deploy 15 microservices because the agent chart has 15 roles. Each agent can initially be a workflow/function with separate tool permissions. Add distributed infrastructure when measured scale and failure isolation require it.

```mermaid
flowchart TD
  UI[Web Research Workstation] --> GW[API Gateway / BFF]
  API[External API / MCP Client] --> GW
  GW --> IAM[AuthN / AuthZ / Tenant Policy]
  GW --> APP[Core Application API]
  APP --> PG[(PostgreSQL System of Record)]
  APP --> OBJ[(Object Storage)]
  APP --> OUTBOX[Transactional Outbox / Job Queue]
  OUTBOX --> ING[Connector Workers]
  OUTBOX --> NLP[Extraction / Entity Resolution]
  OUTBOX --> ANA[Quant / Graph / Scenario Workers]
  OUTBOX --> AG[Agent Orchestrator]
  ING --> EXT[Approved External Sources]
  ING --> OBJ
  NLP --> PG
  ANA --> PG
  ANA --> GRAPH[(Graph Projection / Neo4j Later)]
  ANA --> TS[(Analytical Store / ClickHouse Later)]
  AG --> PG
  AG --> NLP
  AG --> ANA
  PG --> SEARCH[Search / Vector Index]
  APP --> SEARCH
  APP --> ALERTS[Notifications]
  OBS[Logs / Metrics / Traces / Audit] --- APP
  OBS --- ING
  OBS --- NLP
  OBS --- ANA
  OBS --- AG
```

## 3. Recommended stack

| Layer | Start with | Add later if justified | Reason |
|---|---|---|---|
| Web | Next.js + React + TypeScript | Dedicated specialist clients | Strong typed desktop research experience |
| UI | Tailwind + accessible component system | Internal design-system package | Consistency and speed |
| Graph UI | Cytoscape.js or Sigma.js | Custom graph renderer | Interactive paths and progressive disclosure |
| Charts | Apache ECharts | Specialized chart adapters | Broad analytical/time-series visualization |
| API | Python + FastAPI | Split read/analysis APIs | Data-science ecosystem and validation |
| Core DB | PostgreSQL | Replicas, partitioning | Canonical transactional record |
| Auth | Supabase Auth or managed OIDC | Enterprise identity broker | Supabase accelerates auth/Postgres, but authorization remains server-side |
| Storage | S3-compatible object storage | Archive tiers | Large permitted files and artifacts |
| Search | Postgres FTS + pgvector | OpenSearch/Qdrant | Avoid extra components before search requirements justify |
| Jobs | Managed queue/Redis worker + transactional outbox | Temporal for durable orchestration | Retryable async jobs without premature complexity |
| Streaming | Outbox + queue | Kafka/Redpanda | Add when independent consumers need durable high-throughput replayable streams |
| Graph | Postgres adjacency/recursive CTE | Neo4j + GDS | Add when multi-hop queries/graph algorithms become a measured bottleneck |
| Time series | Postgres partitions initially | ClickHouse / TSDB | Add for large intraday market history and scans |
| Cache | Redis | Managed distributed cache | Hot query cache; never source of truth |
| Deployment | Docker + managed containers + IaC | Kubernetes if operationally necessary | Keep operations proportional to scale |

### Supabase boundary
Supabase can host authentication, Postgres and early storage/workspace functions. Do not run the complete intelligence platform as client-side Supabase calls. Connector workers, data pipelines, quant jobs and agents belong in protected server-side services. Never expose service-role credentials to the browser. RLS is defense-in-depth, not a replacement for API authorization and cross-tenant testing.

## 4. Data flow
1. Connector registry checks source, license, coverage, schedule, cursor, quota and permitted operations.
2. Connector fetches only entitled data and records request/provider metadata.
3. Permitted raw payload or immutable source reference lands in object storage.
4. Normalizer maps provider data into canonical documents, observations, claims and event candidates.
5. Entity resolution uses canonical identifiers first; fuzzy matching creates candidates, not forced merges.
6. Evidence extraction stores exact source spans or record locators.
7. Validation handles duplicates, syndication lineage, timestamps, schema, contradictions and license policy.
8. Canonical transaction commits and emits outbox event.
9. Derived graph/search/analytical projections update asynchronously and are rebuildable.
10. Analytics consumes versioned input data and stores reproducible run results.
11. UI shows evidence status, data freshness, method version and uncertainty.

## 5. Storage responsibilities
- **PostgreSQL:** users/workspaces/roles, sources, documents metadata, entities, identifiers, claims, events, relationships, evidence, hypotheses, analyses, alerts, audit and workflow state.
- **Object storage:** permitted raw documents, large payloads, reports, snapshots and analytical artifacts. Apply encryption and source retention policy.
- **Graph projection:** optimized edges and paths; rebuildable from canonical records; never the only copy of relationship truth.
- **Analytical store:** market bars/trades, macro series and derived feature series, with instrument, venue, currency, timestamp, adjustment and source vintage.
- **Search index:** derived, rebuildable searchable text/embedding structures; entitlements must filter before returning results.

## 6. Bounded contexts
Identity/tenant; source registry/licensing; ingestion/normalization; entity/ontology; event/claim; evidence/provenance; temporal graph; quantitative research; causal investigation; impact/scenario; agent orchestration/tool gateway; search/retrieval; alerting; reporting/export; admin/audit/governance.

Each module owns domain logic. Avoid arbitrary cross-module writes; use service boundaries and versioned events.

## 7. Reliability
- Transactional outbox prevents DB commits without downstream event publication.
- Idempotency key on provider, dataset, external ID and version/content hash.
- Exponential backoff with jitter for transient failures only.
- Dead-letter queue and manual replay for poison events.
- Transactional connector cursors/checkpoints.
- Provider quotas, circuit breakers and connector health checks.
- Derived indexes are rebuildable.
- Jobs support cancellation, deadline and progress.
- Encrypted backups with restore testing.

## 8. Evolution gates
Only add infrastructure after measuring a real need:
- **ClickHouse:** when Postgres analytical scans/storage become expensive after indexing/partitioning.
- **Neo4j:** when path traversal and graph algorithms are heavy/central; retain canonical edges in Postgres.
- **Kafka/Redpanda:** when multiple independent consumers need durable high-volume replay.
- **Temporal:** when long-running agent jobs need durable timers, resumption, human approval waits and compensation.
- **OpenSearch:** when multilingual full-text retrieval exceeds Postgres FTS.
- **Kubernetes:** when managed containers are insufficient for deployment/scaling operations.

## 9. Deployment environments
Local: Docker Compose, synthetic fixtures and mock connectors. CI: ephemeral DB, migrations, unit/integration/security tests. Staging: production-like services, test credentials and approved sandbox feeds. Production: private networking, managed secrets/KMS, separate worker pools, egress restrictions, WAF/rate limits, backups and monitoring. Keep credentials, buckets, DB roles and keys separate across environments.

## 10. Observability
Every ingestion, extraction, projection, analysis and agent task receives correlation and trace IDs. Monitor provider latency/quota/errors; ingest lag/duplicates/dead letters; entity merge/unresolved rates; evidence coverage; graph projection lag; analysis cost/duration; agent tool calls/cost/policy denials; tenant usage and authorization denials. Logs must not contain secrets or full private documents.
