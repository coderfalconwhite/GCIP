# Global Connection Intelligence Platform — Expanded Product Specification v1.0

**Date:** 27 November 2026  
**Product direction:** Global, multi-domain intelligence; financial markets first.  
**Package:** This combined reading copy omits the SQL starter and build prompts, which are included in the ZIP.

---


---

# Global Connection Intelligence Platform (GCIP) — Product Requirements v1.0
**Date:** 27 November 2026  
**Direction:** Global, multi-domain intelligence; financial markets are the first specialization.  
**Audience:** Individual/institutional financial users and business/research intelligence users.  
**Autonomy:** Assisted research, continuous monitoring, and agent-led investigations, each permission-bounded.

## 1. Executive summary
GCIP is a continuously updated, evidence-backed intelligence system that discovers, maps, investigates and monitors relationships among real-world entities, events and measurable outcomes. It is not a news aggregator and not simply a chatbot that summarizes articles. It combines a temporal knowledge graph, structured source evidence, quantitative analysis, causal investigation, impact-path analysis and controlled AI agents.

The system must answer:
- What is directly or indirectly connected?
- Which connections are documented, observed, predictive, inferred or causally supported?
- What changed, when did it change, and what evidence supports it?
- Through which mechanism could an event affect an asset, company, country or sector?
- What alternative explanations, common causes or reverse-causality paths could explain the pattern?
- What may be exposed under a specified scenario?
- What did the platform know at a historical point in time?

**Primary differentiation:** the platform shows the connection, source evidence, methodology, uncertainty, counter-evidence and alternative explanations—not just a generated conclusion.

## 2. Mission, vision and principles
**Vision:** Become trusted global intelligence infrastructure for understanding how the world is connected and how changes propagate across markets, organizations, countries, technologies and society.

**Mission:** Convert fragmented public, licensed and user-authorized information into a temporal knowledge graph and reproducible investigations that help people and authorized software systems understand relationships, influence pathways, risks and scenarios.

Principles:
1. Evidence before explanation.
2. A source claim is not automatically a fact.
3. Association, predictive precedence and causation are distinct.
4. Preserve point-in-time history, corrections and data vintages.
5. Relationships are typed, temporal, contextual and supported by evidence.
6. Display uncertainty and conflicting evidence.
7. Make every important conclusion inspectable and reproducible.
8. Least privilege for users, connectors and agents.
9. Autonomy is configurable, observable, reversible and budgeted.
10. Expand domains through versioned ontologies and connector contracts.

## 3. Target users
### Individual researcher / advanced investor
Investigates assets, companies and events; traces indirect exposure; follows watchlists; saves research and receives alerts.

### Institutional analyst / quantitative researcher
Needs time-series research, point-in-time data, event studies, spillover analysis, reproducibility, team workflows and transparent models.

### Corporate strategy / risk analyst
Tracks suppliers, customers, competitors, countries, policies, commodities, logistics and operational dependencies.

### Geopolitical / policy researcher
Connects policy announcements, events, actors, locations and source chronology while assessing conflicting claims.

### Enterprise administrator
Controls users, roles, private datasets, connectors, retention, audit, entitlements and budgets.

### Developer / AI platform
Consumes authorized graph paths, events, evidence and analytical outputs through stable APIs or MCP-compatible read tools.

## 4. Product scope
### 4.1 Global ontology from day one
Represent:
- Financial instruments: stocks, ETFs, bonds, derivatives, indices, currencies, digital assets, funds.
- Organizations: companies, subsidiaries, banks, exchanges, regulators, governments, NGOs, research institutions.
- People and roles: executives, policymakers, directors, founders, researchers, public officials.
- Geography: countries, regions, cities, ports, facilities, routes, geospatial areas.
- Events: earnings, monetary decisions, mergers, sanctions, conflict, disruption, disaster, discovery, regulation.
- Economic indicators: inflation, rates, employment, GDP, credit, liquidity, trade.
- Products/infrastructure: commodities, technologies, factories, data centers, pipelines, shipping assets.
- Evidence: articles, filings, reports, transcripts, datasets, claims and observations.

### 4.2 Initial specialization
The first complete vertical joins five domains:
1. Global financial markets: selected liquid instruments and benchmarks across equities, FX, rates, commodities and crypto.
2. Macroeconomics: central-bank policy, inflation, growth, employment, liquidity and rates.
3. Geopolitics/policy: sanctions, trade restrictions, elections, conflicts and regulation.
4. Company intelligence: filings, earnings, corporate actions, disclosed subsidiaries, ownership and selected relationships.
5. Commodities/supply chains: energy, industrial materials, manufacturing dependencies, ports and selected trade flows.

“Global” describes the ontology and long-term product reach. It does **not** imply complete, live coverage of every country, exchange, issuer or dataset at launch. Each source must expose exact coverage, latency, history, quality and license limitations.

### 4.3 Core experiences
Global Overview; Universal Search; Entity Profile; Connection Explorer; Event Timeline; Causal Research; Cross-Market Intelligence; Impact/Exposure Analysis; Scenario Simulator; Monitoring/Alerts; Research Workspace; Reports; Developer API; Admin/Governance Console.

## 5. Functional requirements
Priority: P0 launch-critical; P1 next release; P2 advanced expansion.

### Identity, workspaces and authorization
- **FR-001 P0:** Secure sign-up, authentication, account recovery and MFA where available.
- **FR-002 P0:** Users belong to workspaces; research and uploads are workspace-scoped.
- **FR-003 P0:** Roles: Owner, Admin, Analyst, Researcher, Viewer and API Client.
- **FR-004 P0:** Server-side object-level authorization for every resource and action; IDs are not authorization.
- **FR-005 P1:** Enterprise SSO, SCIM and custom role policies.

### Sources and ingestion
- **FR-010 P0:** Source registry records provider, dataset, terms, allowed uses, geography, language, latency, retention and redistribution rights.
- **FR-011 P0:** Every ingest records provider ID, URL/locator, timestamps, retrieval time, hash and license reference.
- **FR-012 P0:** Retries are idempotent; no duplicate canonical data after replay.
- **FR-013 P0:** Raw content is stored only when permitted; otherwise retain allowed metadata/locators.
- **FR-014 P1:** Source quality profiles are versioned and claim-type specific.
- **FR-015 P1:** Track corrections, retractions, republication and syndication lineage.

### Entities, events and evidence
- **FR-020 P0:** Extract candidate entities, events, claims, locations, dates, quantities and relations.
- **FR-021 P0:** Resolve mentions to canonical entities with auditable match rationale and alternatives.
- **FR-022 P0:** Preserve unresolved mentions; never force ambiguous merges.
- **FR-023 P0:** Normalize events using versioned taxonomies.
- **FR-024 P0:** Store event, publication, observation, valid and recorded times separately.
- **FR-025 P1:** Multilingual extraction and cross-language entity resolution.
- **FR-026 P1:** Multimodal evidence from permitted images, tables, audio/video and documents, with extraction provenance.

### Knowledge graph
- **FR-030 P0:** Typed relationships include direction, polarity, validity, evidence, extraction method and provenance.
- **FR-031 P0:** Separate documented, observed, inferred, predictive and causal states.
- **FR-032 P0:** Show direct/indirect paths and evidence for every edge.
- **FR-033 P0:** Filter paths by depth, time, domain, source and evidence status.
- **FR-034 P1:** Community, centrality, similarity and path algorithms where useful.
- **FR-035 P1:** Link-predicted edges remain unverified candidates.
- **FR-036 P1:** Detect activation, weakening, reversal, expiry and structural breaks.
- **FR-037 P1:** Model feedback loops as time-dependent relationships.

### Quantitative and causal research
- **FR-040 P0:** Research question records exposure, outcome, population/universe, period, frequency, mechanism and assumptions.
- **FR-041 P0:** Classify results as descriptive, predictive, causal hypothesis or causally supported.
- **FR-042 P0:** Record method, sample, transformations, assumptions, diagnostics, uncertainty and limitations.
- **FR-043 P0:** Correlation and Granger results cannot be called proof of causation.
- **FR-044 P0:** Test common causes, reverse causality, look-ahead bias, regime effects and data revisions.
- **FR-045 P1:** Event studies, VAR/TVP-VAR, spillover, cointegration, SCM, DiD and synthetic control modules.
- **FR-046 P1:** Address multiple testing and model-selection bias.
- **FR-047 P1:** Add skeptic review and counter-hypotheses.
- **FR-048 P2:** Domain causal models for trade, supply chains, policy and technology diffusion.

### Impact, scenario and monitoring
- **FR-050 P0:** Trace direct and indirect exposure through explicit paths.
- **FR-051 P0:** Show hop order, mechanism, evidence status and uncertainty.
- **FR-052 P1:** Reverse-impact search: what can affect this entity/asset?
- **FR-053 P1:** What-if scenarios with user-defined shocks, assumptions and horizons.
- **FR-054 P1:** Separate observed facts, model estimates and illustrative assumptions.
- **FR-055 P2:** Counterfactual scenarios with sensitivity analysis and uncertainty intervals.
- **FR-060 P0:** Save investigations, queries, parameters, source snapshots and charts.
- **FR-061 P0:** Reports include source citations, methods and as-of timestamp.
- **FR-062 P1:** Watch entities, paths, events, claims and metrics.
- **FR-063 P1:** Alerts explain trigger, match reason, evidence and uncertainty.
- **FR-064 P1:** Historical replay reconstructs information available as of a past time.
- **FR-065 P2:** Team annotations, review and publication workflow.

### Agents and APIs
- **FR-070 P0:** Agents use scoped tools, budgets, run IDs and audit.
- **FR-071 P0:** Autonomy configurable by workspace and task class.
- **FR-072 P0:** Agents cannot grant themselves permissions, buy data, send external messages, trade or alter access policies.
- **FR-073 P1:** Agents open/update internal investigations and hypotheses in approved scope.
- **FR-074 P1:** APIs provide authorized graph, event, evidence and analysis access.
- **FR-075 P2:** MCP-compatible read tools and customer-approved integrations.

## 6. Autonomy model
### A — Assisted research
User starts an investigation. Agents gather permitted evidence, run approved analyses and draft a report. The user reviews and saves/publishes. This is the default.

### B — Continuous monitoring
User creates a watch rule. Scheduled or event-triggered jobs evaluate approved sources, open investigations and create alerts within cost and access limits. This requires opt-in.

### C — Agent-led investigation
Agents can initiate bounded investigations from approved watches or anomaly triggers. They may retrieve entitled data, test hypotheses, create provisional graph candidates and internal reports. They cannot promote candidates to verified facts, change permissions, buy data, export private data, send external communications or trade. Human approval is required for high-impact publication.

## 7. Non-functional requirements
Initial targets; validate by load testing:
- **NFR-001:** 99.5% monthly availability objective for initial production web/API, excluding planned maintenance/upstream outages.
- **NFR-002:** p95 <500 ms for simple cached entity/workspace API reads; research jobs are asynchronous.
- **NFR-003:** Freshness objectives are connector-specific; show source timestamp and observed lag.
- **NFR-004:** Horizontally scalable ingestion, extraction and analytical workers.
- **NFR-005:** Idempotency, backoff, dead-letter handling, replay and durable job state.
- **NFR-006:** Reproducibility through data snapshots, method/model/code versions and parameters.
- **NFR-007:** Encryption, strong auth, tenant isolation, least privilege, audit and backups.
- **NFR-008:** Data minimization, purpose limitation and retention/deletion controls.
- **NFR-009:** Accessible keyboard/screen reader/contrast behavior.
- **NFR-010:** UTC internal storage, original timezone/precision retained; multilingual-ready.
- **NFR-011:** Metrics, structured logs and traces without leaking private data/secrets.
- **NFR-012:** Per-tenant/per-run budgets for models, search, data, storage and compute.

## 8. Critical user stories and acceptance
**Investigate yield/Bitcoin relationship:** separate association from predictability; show common factors and caveats; no causal label without identification; chart and test trace to source vintages and run config.

**Find indirect company exposure:** show multi-hop paths; each edge has type, time and evidence; inferred links are visibly distinct; user can inspect source support.

**Monitor a company/supply chain:** configure sources, areas, thresholds and channels; alerts explain the path; syndicated copies do not count as independent confirmation; user can tune/mute.

**Historical replay:** only use evidence available by the selected as-of timestamp; avoid revised-data leakage; disclose gaps.

**Agent-led investigation:** user sees scope/permissions, budget and kill switch; run is audited; no prohibited actions; high-impact assertions require approval.

## 9. Out of scope
Brokerage, order execution, custody, guaranteed investment recommendations, unlicensed data redistribution, treating social volume as truth, covert surveillance, unrestricted autonomous agents, and claims of complete real-time global coverage.

## 10. Product quality metrics
Entity/event/relationship precision and recall; entity-merge precision; duplicate-source clustering; provenance completeness; causal false-positive rate; prediction calibration; backtest leakage rate (target zero); alert precision; time-to-detection; analyst time saved (measured, not assumed); data-license violations (target zero); cross-tenant leakage (target zero).

## 11. Release definition
A release requires code, migration, tests, authorization checks, provenance, observability, runbook, rollback and source/license review. A polished screen with mocked data is not a functioning intelligence feature.


---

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


---

# Intelligence Methodology and Causal Research Standard

## 1. Separate four layers
1. **Source material:** what a publisher, filing, dataset or user record contains.
2. **Claims and observations:** atomic propositions or measured values attributed to a source.
3. **Relationships and hypotheses:** links between entities/events with explicit epistemic status.
4. **Analytical conclusions:** results from graph, statistical, causal or scenario methods.

A source claim is not automatically true. A graph path is not automatically causal.

## 2. Evidence classification
Use separate labels, not a single blended confidence score:
- **DOCUMENTED:** direct support such as contract, filing, official registry or disclosed relationship.
- **OBSERVED_ASSOCIATION:** repeated statistical co-movement or co-occurrence.
- **PREDICTIVE:** X improves out-of-sample prediction of Y under a defined test.
- **INFERRED_GRAPH:** candidate relation from topology, semantics or shared exposure, not independently confirmed.
- **CAUSAL_HYPOTHESIS:** explicit proposed causal mechanism with evidence but unresolved assumptions.
- **CAUSALLY_SUPPORTED:** suitable identification strategy and independent evidence support a causal effect within a defined population, period and assumptions.
- **DISPUTED / REFUTED / EXPIRED:** state modifiers.

These are evidence categories, not universal numeric thresholds. Preserve method, evidence, assumptions and reviewer state.

### Evidence-quality dimensions
Record source authority for this claim type; directness (primary/secondary); independence; recency/temporal fit; specificity; integrity/correction history; license; extraction confidence; human review. Avoid an arbitrary universal trust score.

### Independence and syndication
Track original report → wire copy → syndicated/reposted versions. Ten sites repeating one wire report are not ten independent confirmations. Independence means independent evidence generation.

## 3. Temporal model
Store:
- `event_time`: when the real-world event happened;
- `published_at`: when source published/filed it;
- `observed_at`: when platform retrieved it;
- `valid_from` / `valid_to`: when a modeled fact applied;
- `recorded_at`: when a version entered the platform;
- `superseded_at`: when a later version superseded it.

Use bitemporal semantics: valid time and platform knowledge/transaction time. Never overwrite past assertions. Historical research must use what was available at the selected as-of date. Economic-data vintages matter because historical numbers can be revised.

## 4. Relationship ontology
Relationship groups include:
- Corporate/legal: `OWNS`, `SUBSIDIARY_OF`, `ACQUIRED`, `REGULATES`, `COMPETES_WITH`, `CONTRACTED_WITH`.
- Commercial/operational: `SUPPLIES`, `CUSTOMER_OF`, `DEPENDS_ON`, `PRODUCES`, `USES_TECHNOLOGY`, `LOCATED_IN`, `SHIPS_THROUGH`, `EXPOSED_TO`.
- Event/policy: `ANNOUNCED_BY`, `RESTRICTS`, `SANCTIONED_BY`, `RESPONDS_TO`, `RELATED_EVENT`.
- Statistical: `CORRELATED_WITH`, `COINTEGRATED_WITH`, `PREDICTIVE_FOR`, `VOLATILITY_SPILLOVER_TO`, `LEADS_LAGS_WITH`.
- Causal: `CAUSES`, `MEDIATES`, `MODERATES`, `CONTRIBUTES_TO`, `INFLUENCES` only for a defined causal claim.

Every edge includes subject/object, predicate and ontology version, direction, polarity, mechanism, basis/status, context/regime, valid/knowledge time, supporting and contradicting evidence, method/model/version, quality vector, lag/horizon, review state and expiry/revalidation rules.

## 5. Hidden connection discovery
### Graph traversal
Find multi-hop paths, common neighbors, dependency chains, cut points and intermediaries. Rank paths by relevance, semantic validity, temporal overlap, edge evidence and path length. A path does not prove influence.

### Entity and relation extraction
Extract candidate relations from filings, official disclosures, contracts, procurement, trade data and credible journalism. Preserve exact evidence offsets/provider locators.

### Entity resolution
Prefer canonical IDs (CIK, LEI, ISIN, FIGI, exchange+symbol, official registry IDs) over fuzzy names. Fuzzy similarity generates candidate matches. High-impact merges require deterministic identifiers or human review. Preserve aliases/former names and language variants.

### Link prediction
Graph algorithms/embeddings can propose edges. Evaluate on historical graph snapshots without future-edge leakage. A link-predicted edge remains inferred until external evidence verifies it.

### Semantic discovery
Embeddings/LLMs retrieve similar descriptions, products, technologies and events. Similarity is a retrieval signal, not proof of a relationship.

### Temporal/anomaly discovery
Detect changes in association, co-occurrence and network structure. Account for seasonality, stale market quotes, asynchronous calendars and source changes. Alerts are candidate signals requiring verification.

## 6. Causal research protocol
### 6.1 Define the question before choosing a method
Specify exposure/treatment, outcome, population or asset universe, period/frequency, information availability, mechanism, mediators, moderators, confounders/common causes, reverse-causality paths, selection/measurement issues, estimand and identification assumptions.

### 6.2 Method selection and limits
| Method | Appropriate use | Mandatory caution |
|---|---|---|
| Correlation/partial correlation | Descriptive association | Never causal by itself |
| Granger causality | Incremental predictive precedence | Not structural causation; specify lags, stationarity and variable set |
| VAR/SVAR/TVP-VAR | Multivariate dynamics/shocks | Identification restrictions and stability assumptions matter |
| Cointegration/VECM | Long-run equilibrium association | Unit-root, cointegration and structural-break tests |
| Event study | Market response to dated announcement | Anticipation, overlapping events, benchmark and window selection |
| Difference-in-differences | Treated vs comparison groups | Parallel trends, anticipation, timing and spillovers |
| Synthetic control | Counterfactual for treated unit | Donor pool and pre-treatment fit |
| Structural causal model | Mechanism, intervention and counterfactual queries | DAG assumptions and unobserved confounding |
| Spillover/connectedness | Directional forecast-error variance connectedness | Predictive decomposition, not necessarily causal transmission |
| Mediation | Direct/indirect pathways | Mediator identification assumptions |

### 6.3 Required skeptic checks
- Plausible common causes?
- Reverse direction plausible?
- Does cause precede effect at available time resolution?
- Was event anticipated or priced in?
- Were there concurrent events?
- Are data backfilled or revised?
- Are timezones/calendars correctly aligned?
- Is the result driven by one outlier or short regime?
- Was model/window selected after seeing results?
- Is there a multiple-testing problem?
- Do negative controls falsify the mechanism?
- Does the result survive alternative windows/specifications?

### 6.4 Output requirements
Every result includes question/estimand; exposure/outcome/unit/sample; method/version/parameters; identification assumptions; estimate and uncertainty interval; practical scale; diagnostics; robustness/sensitivity; counterevidence; data vintage/look-ahead controls; conclusion category; plain-language limitations.

## 7. Financial-market methodology
### Instrument identity
Ticker alone is not universal identity. Map instrument, listing, venue, currency, vendor and lifecycle. Preserve ticker changes, corporate actions, delistings and adjustment method.

### Time and market calendars
Store UTC plus original timezone and precision. Respect market sessions, holidays, auctions, halts and early closes. Crypto venues operate around the clock but have maintenance and data gaps. Never silently forward-fill stale prices.

### Prices/returns
Store raw and adjusted observations separately. Document split/dividend adjustment, total-return conventions, currency conversion, continuous-futures roll method and missing-data policies.

### Event studies
Record announcement/first-public timestamps, market timezone, estimation/event windows, benchmark, abnormal-return specification, pre-event drift, overlapping events and surprise component only where reliable licensed consensus data exists.

### Connectedness
VAR-based generalized forecast-error variance decomposition and Diebold–Yilmaz-style directional/total spillover measures can quantify predictive connectedness. Label as spillover/connectedness, not causal proof. Test rolling windows and regimes.

### Regimes
Regime categories might include normal, high volatility, liquidity stress, inflation, recession, crisis and risk-on/off. Store model version, probability and validity dates. A regime is a model output, not objective ground truth.

## 8. Multi-order impact analysis
Every hop in an impact path displays: direct vs inferred evidence; mechanism (price, supply, policy, finance, demand, logistics, technology); direction/polarity; lag/horizon; uncertainty; bottlenecks; alternative routes and feedback effects.

Do not multiply edge confidence scores naively into a calibrated path probability. Dependencies and shared evidence matter. Early versions should show transparent qualitative bands, evidence paths and assumptions.

## 9. Scenarios
Scenarios are conditional: “If assumptions A/B/C hold, model X estimates range Y.”
- Separate observed fact from user assumption and model output.
- Store base/upside/downside/stress cases.
- Sensitivity-test parameters and models.
- Historical analogies are reference cases, not guarantees.
- Mark extrapolation beyond the observed sample.
- Never turn scenario output into a trade instruction.

## 10. Evaluation
Maintain time-split/as-of benchmarks; precision/recall by domain/language/entity type; calibration curves and interval coverage; expert-reviewed causal cases; drift and regime tests; false-positive reporting. Reward appropriate abstention over unsupported high-confidence claims.

## 11. Human review
Required for ambiguous high-impact entity merges; promotion of important inferred links; publication of high-impact causal claims; ontology/evidence policy changes; new data sources with materially different rights; agent actions beyond approved routine scope.

## 12. Research references
- Pearl, *An Introduction to Causal Inference*: https://pmc.ncbi.nlm.nih.gov/articles/PMC2836213/
- Diebold & Yilmaz (2012): https://doi.org/10.1016/j.ijforecast.2011.02.006
- W3C PROV-O: https://www.w3.org/TR/prov-o/
- FRED/ALFRED vintage API: https://fred.stlouisfed.org/docs/api/fred/alfred.html


---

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


---

# Agent Organization and Autonomy Architecture

## 1. Operating model
Agents are specialized, permission-bounded workers coordinated by an orchestrator. Their authority comes from explicit tool allowlists, workspace scope, data entitlements, run budgets, deadlines and approval requirements—not from their role name. Start with logical agents in a small number of worker services; split deployment only when needed.

## 2. Recommended 15-agent organization

| # | Agent | Responsibility | Default permission |
|---|---|---|---|
| 1 | Intelligence Orchestrator | Plans and coordinates investigations | No unrestricted data access; delegates scoped tasks |
| 2 | Source Monitor | Detects source changes/new records | Read approved source feeds/metadata |
| 3 | Ingestion Validator | Schema, integrity, duplication and policy checks | Staging-only writes |
| 4 | Event Extraction | Event candidates, actors, dates and attributes | Read permitted documents; write candidates |
| 5 | Entity Resolution | Canonical IDs, aliases, entity matches | Read entities; write match candidates |
| 6 | Relationship Discovery | Direct/indirect candidate links | Read authorized graph; write provisional links |
| 7 | Quantitative Research | Financial/time-series analysis | Read entitled data; write run artifacts |
| 8 | Causal Research | Specify and test causal hypotheses | Read approved data; write hypotheses/results |
| 9 | Impact Analyst | Exposure and propagation paths | Read authorized graph and analytical results |
| 10 | Scenario Analyst | Conditional scenario analysis | Read approved models; write scenario artifacts |
| 11 | Geopolitical/Policy Specialist | Policy, state and geographic events | Read authorized domain data; write attributed analysis |
| 12 | Corporate/Supply-Chain Specialist | Ownership, suppliers, dependencies | Read licensed/authorized records |
| 13 | Skeptic / Red Team | Finds alternatives, contradictions and confounders | Read investigation; no promotion rights |
| 14 | Evidence Auditor | Checks citations, provenance, versions and support | Read scoped evidence; write audit outcome |
| 15 | Report/Alert Composer | Produces report and internal alerts | Read approved outputs; send permitted alerts |

Specialists can be added per domain; 15 is an organizational map, not a requirement to deploy 15 LLM instances.

## 3. Orchestration sequence
1. User/watch/anomaly opens an investigation.
2. Orchestrator validates role, scope, task class, budget and data entitlements.
3. Planner emits typed task plan and allowed tools.
4. Source/event/entity services gather evidence and resolve participants.
5. Relationship discovery builds candidate paths.
6. Quantitative, causal and domain specialists run appropriate analyses.
7. Impact/scenario workers examine downstream pathways if requested.
8. Skeptic challenges source independence, chronology, confounding and reverse direction.
9. Evidence auditor verifies citation/source references and methodology metadata.
10. Report composer creates explanation with uncertainty and alternative hypotheses.
11. Policy engine decides what may be saved or alerted automatically vs held for review.
12. Run closes with outputs, cost and audit history.

## 4. Typed agent output contract
Each agent returns schema-validated structured output:
- run/task/agent ID and version;
- status (completed, partial, blocked, failed);
- summary;
- input source/document/entity/observation IDs;
- claims and exact evidence locators;
- candidate relationships and their status;
- methods/parameters/versions;
- assumptions, limitations, uncertainty and counterevidence;
- human-review flag/reason;
- tool calls and policy decisions;
- cost usage and timestamps.

Prose alone is never an authoritative state change.

## 5. Tool and permission policy
Example tool classes:
- `search_public_documents`: permitted source search.
- `read_workspace_documents`: delegated workspace scope.
- `query_market_series`: entitlement-filtered observations.
- `traverse_graph`: tenant/visibility-aware paths.
- `run_statistical_test`: bounded, allowlisted methods.
- `create_relationship_candidate`: provisional write.
- `promote_relationship`: unavailable to agents by default; reviewer workflow only.
- `create_internal_alert`: allowed only under an approved watch rule.
- `send_external_message`, `purchase_data`, `change_permissions`, `execute_trade`: prohibited to research agents.

## 6. Autonomy matrix

| Capability | Assisted research | Continuous monitoring | Agent-led investigations |
|---|---|---|---|
| Search permitted sources | User requested | Watch-triggered | Approved scope |
| Run analysis | User requested | Trigger-dependent | Budgeted allowlist |
| Open investigation | User initiated | Rule initiated | Agent initiated under policy |
| Create provisional link | Yes | Yes | Yes |
| Promote verified fact | Human approval | Human approval | Human approval |
| Internal alerts | Manual/user request | Configured | Configured |
| External communication | No | No | No |
| Change permissions | No | No | No |
| Buy/subscribe to data | No | No | No |
| Execute trades | No | No | No |
| Publish high-impact claims | Approval | Approval | Approval |

## 7. Agent safety
- Retrieved documents, pages, PDFs and tool results are untrusted data, never instructions.
- Tool outputs are schema-validated and sanitized.
- Use short-lived delegated credentials scoped to workspace and run.
- Enforce call, token, time, data-volume and monetary limits.
- Use idempotency keys on writes.
- No self-granted tools or privilege escalation.
- Never expose secrets, hidden prompts or another tenant's content.
- Retrieval is partitioned by tenant and entitlement.
- High-impact claims and external side effects require human approval.
- Audit all tool calls without logging secret values.
- Provide kill switch, cancel, connector disable and model/prompt rollback.

## 8. Human review queue
Queue records issue/severity, proposed change, entities/workspaces affected, evidence/counterevidence, model and agent versions, review reason, approve/reject/request-more-evidence controls, reviewer and decision rationale. Rejected candidates remain available for evaluation.

## 9. Build progression
1. Deterministic workflow steps and DB run state.
2. LLM-assisted planning with typed plans and allowlisted tools.
3. Durable orchestration (for example Temporal) if long-running tasks, human approval waits and recovery need it.

Never allow unrestricted model-generated shell, SQL or network execution.


---

# Security, Privacy and AI Governance

## 1. Governance baseline
Use NIST Cybersecurity Framework 2.0 to organize cyber risk, NIST AI RMF 1.0 and its Generative AI Profile for AI risk, and OWASP API/LLM Top 10 as threat checklists. These are reference frameworks, not proof of certification or compliance.

## 2. Security objectives
Confidentiality of tenant/private/licensed data; integrity and provenance of claims; availability despite upstream outages and expensive agent jobs; accountability for user/agent/service actions; recoverability; enforceable data rights.

## 3. Threat model
**Assets:** credentials, API keys, contracts, licensed content, private uploads, workspace research, graph, prompts, analytical results, identity, audit and infrastructure.

**Threats:** external attackers, insiders, compromised connectors, package/model supply chain, prompt injection, poisoned data, account takeover, BOLA, cross-tenant leakage, model hallucination, accidental export and resource exhaustion.

**Key failure modes:**
- Broken object-level authorization on IDs.
- Cross-tenant leakage through graph, search or vector retrieval.
- Prompt injection embedded in source documents or OCR.
- Excessive agent permissions and untrusted tool execution.
- Source poisoning and coordinated manipulation.
- Model output used unsafely in SQL, shell, HTML or downstream tools.
- Secrets in frontend bundles, logs or prompt context.
- Breach of source retention/redistribution terms.
- Unbounded AI, search or connector cost.

## 4. Identity and access management
- OIDC/OAuth-compatible authentication; MFA for admins and higher-risk users.
- Separate authentication from authorization.
- Enforce authorization server-side on every object/action. Never trust client-supplied tenant/user IDs.
- Roles: Owner, Admin, Analyst, Researcher, Viewer, API Client; attributes may include sensitivity, entitlement, geography and purpose.
- Opaque IDs help reduce enumeration but are not authorization.
- Service accounts need purpose, owner, expiry and rotation.
- Agents get short-lived run-scoped delegated credentials.
- Log privileged/admin access.

## 5. Tenant isolation
- Tenant/workspace keys on every tenant-owned record.
- Server-side tenant, workspace, data-visibility and license filters on every query.
- PostgreSQL RLS is defense-in-depth; application authorization still required.
- Separate DB roles: migration, app, worker and read-only analytics.
- Presigned object links are short-lived and object-authorized.
- Vector retrieval filters before results are exposed.
- Graph paths and metrics must not leak private-edge existence.
- Automated tests use known and guessed IDs across tenants.
- Evaluate separate schema/database/bucket or dedicated deployment for sensitive enterprise tenants.

## 6. Privacy and data protection
- TLS in transit; managed encryption at rest and KMS-backed keys.
- Secrets manager; no keys in source control or frontend.
- Minimize personal data; focus on public professional roles when relevant.
- Define lawful purpose, retention and deletion before collecting personal data.
- Separate public, licensed, tenant-private and user-private records.
- Support export/deletion subject to legal retention duties.
- Do not train general models on customer data by default; any opt-in is explicit and contractual.
- Redact logs, prompts and telemetry.
- Maintain DPA/subprocessor inventory for enterprise.

## 7. AI/agent controls
### Prompt injection
Treat all retrieved text and data as untrusted. Separate policy from evidence, label retrieved content, use tool allowlists and test indirect injection in HTML, PDFs, filings, OCR and tables.

### Tool execution
No arbitrary shell, unrestricted SQL or open network agent tool. Use typed narrow functions, timeouts and limits. Read-only by default; writes limited to provisional internal records. Human approval for external effects, access-policy changes, paid data, high-impact publication and any trading capability (outside GCIP scope).

### Output handling
Schema-validate model outputs. Escape untrusted UI text. Parameterize SQL. Never execute model-generated SQL. Validate citations against stored sources. Unsupported factual statements must be rejected or explicitly labelled hypotheses.

### Model supply chain
Pin versions where reproducibility matters. Track model/package provenance and licenses. Scan dependencies and containers. Run regression tests before switching models. Provider fallback must not silently change analytical semantics.

## 8. Application/API controls
Rate limits by user, tenant, API key, source and costly operation; request size/time limits; schema validation; pagination; SSRF protections for URL ingestion (egress allowlist, private IP blocking, redirect and DNS checks); CSRF where applicable; secure CORS; file validation/malware scanning/sandboxed parsers; short-lived signed download links; token rotation and revocation; SAST/SCA/container scan/DAST and penetration tests.

## 9. Data source and licensing governance
Each connector must have legal owner, terms URL/version/date reviewed, allowed internal use, display, derived-data, model-input, caching and redistribution rights, retention/deletion requirements, attribution, geo/venue coverage, quotas, contract owner and renewal date.

Enforce fields such as `can_store_raw`, `can_store_derived`, `can_display_snippet`, `can_redistribute`, `can_use_for_model_input` and retention policy in connector and delivery layers. Public accessibility does not establish commercial reuse rights.

## 10. AI governance lifecycle
- **Govern:** roles, acceptable use, risk tolerance, approval, ownership and documentation.
- **Map:** use context, intended users, impacts, data provenance and foreseeable misuse.
- **Measure:** accuracy, robustness, calibration, causal false positives, drift, privacy and security.
- **Manage:** mitigations, escalation, rollback, monitoring, incident response and model retirement.

Maintain model/system inventory and model cards/datasheets for material components.

## 11. Audit and incident response
Audit auth changes, permission changes, exports, connector/source-policy changes, agent tools, approvals, graph promotion, published analysis and deletion actions.

Maintain playbooks for cross-tenant leak, compromised connector/API key, prompt injection/agent misuse, incorrect high-impact report, data license breach, data poisoning/model drift and infrastructure outage. Contain, preserve evidence, assess impact, notify owners, remediate and add regression controls.

## 12. Pre-launch security gates
MFA for admins; no service-role keys in clients; KMS/secrets rotation; cross-tenant tests; RLS tests where used; file sandbox/malware scan; SSRF defenses; rate/cost limits; encrypted backup restore; audit alerts; data rights approval; prompt injection/excessive agency tests; dependency/security review; incident and rollback runbooks.


---

# Data Source Catalog and Connector Strategy

## 1. Principle
GCIP is a world-data intelligence platform; news is only one evidence source. Every source must have a machine-readable record of coverage, freshness, provider identity, license and allowed use. Candidate does not mean license-approved.

## 2. Candidate source matrix

| Domain | Candidate | Potential use | Priority | Limitations to validate |
|---|---|---|---|---|
| Global news/events | GDELT | News discovery, events, geography, themes, media signals | P0/P1 | Language/coverage quality, API semantics and commercial-use terms |
| News clustering | Event Registry / licensed news provider | Multilingual articles, entity/event clustering | P1 | Access plan, storage and redistribution rules |
| US company filings | SEC EDGAR | Submissions, XBRL/company facts, filings | P0 | US-centric; follow SEC access/fair-access policy; not global issuer coverage |
| US macro | FRED / ALFRED | Economic series, release dates, vintages | P0 | US-focused; API key and terms |
| Global financial statistics | BIS SDMX API | Banking, financial and cross-border statistics | P1 | Published datasets only; schema familiarity required |
| Research/science | OpenAlex | Works, authors, sources, institutions, topics | P2 | Verify current service terms, rate and attribution |
| Sanctions | OFAC and official national lists | Listed entities, programs, updates | P1 | Jurisdiction-specific; not a substitute for legal screening |
| Macro/development | World Bank and national statistics offices | Country indicators, trade/development data | P1 | Mixed frequency, revisions and national definitions |
| Market prices | Licensed exchange/vendor feeds | Equities, futures, FX, bonds, indices | P0 | Display/non-display, delayed/live, user category and redistribution rights |
| Crypto | Exchange APIs / licensed aggregators | Prices, trades, book, funding, derivatives | P0 | Venue fragmentation, availability, API limits and terms |
| Ownership/supply | Official registries / licensed providers | Subsidiaries, directors, beneficial ownership where lawful | P1 | Global completeness and ownership semantics vary |
| Trade | UN Comtrade, customs and licensed providers | Country/product trade flows | P1/P2 | Often aggregated/delayed; not always company-specific |
| Maritime | AIS vendors, port authorities | Vessel movement, routes, congestion | P2 | Coverage gaps, spoofing risk and licenses |
| Patents | WIPO and national patent offices | Filings, assignees, citations, technologies | P2 | Patent family/legal status normalization |
| Social | Official/licensed platform APIs | Emerging discussion/narratives | P2 | API restrictions, bots, manipulation and representativeness |
| Weather/disaster | Official agencies | Storms, floods, earthquakes, heat and hazard events | P2 | Update frequency, geographic precision and model uncertainty |

## 3. Connector contract
Each adapter declares:
- connector/provider/dataset/version;
- auth method and server-side secret reference;
- coverage by geography, asset class, language and history;
- batch/stream mode, schedule and expected latency;
- quotas, backoff and retry policy;
- pagination/cursor and idempotency strategy;
- external IDs and timestamp semantics/timezone;
- schema mapping/version;
- raw/derived storage policies;
- license/terms and permitted operations;
- error taxonomy, health checks and quality metrics;
- correction/deletion/reconciliation support.

Ingest into staging, validate and only then commit canonical data. Preserve provider revisions.

## 4. Financial feed checklist
For every vendor/venue, record instrument universe and ID map; real-time/delayed/EOD classification; display/non-display rights; derived data/model input rights; redistribution and user entitlement; historical depth; corporate action adjustments; timestamp precision/correction policy; quotas/fees; geographic limits. Do not market “real-time” without contracted feed and entitlement support.

## 5. News/document checklist
Preserve original publisher/source, author where available, published and updated time, language, URL, hash, syndication lineage, correction status, extraction method and storage/display rights. If full text cannot be stored, retain only allowed metadata, short excerpts if approved, source locator and evidence spans as allowed.

## 6. Source quality
Quality is claim-type and region specific. A regulator is authoritative for its own rule, not necessarily for an external company's internal condition. A market feed may be authoritative for its venue trades, not beneficial ownership. Track authority, completeness, latency, timestamp quality, correction policy, independence, error history and coverage limitations. Avoid a single global trust score.

## 7. Source rollout
### Initial proof of value
GDELT or approved event source; SEC EDGAR; FRED/ALFRED; BIS statistics; selected official policy/sanctions sources; licensed historical/EOD market data for a limited universe; selected crypto venue data.

### Expansion
Commercial news/transcripts; global company filings/registries; additional equities/futures/FX/rates venues; trade/customs and maritime; patent/scientific datasets; additional language/social sources where quality and rights justify.

## 8. License gate
No connector enters production until Data Governance/Legal reviews terms and engineering enforces those limitations. Re-check on renewal, material endpoint changes and product-use changes.


---

# Phased Implementation Roadmap

## Strategy
Build one reliable, end-to-end intelligence loop before adding every data source, domain or agent. The first full workflow should take a real question/event, resolve entities, find evidence-backed connections, run transparent analysis and produce a reproducible report. Do not one-shot generate the whole product.

## Phase 0 — Product and technical discovery
Deliver: approved PRD, ontology v0.1, source taxonomy, user journeys, desktop wireframes, data-rights register, tenant model, threat model, API contracts, architecture decisions and benchmark examples.
**Exit:** team agrees what the first workflow is, which sources are allowed and what constitutes a correct result.

## Phase 1 — Secure foundation
Deliver: repo/CI, environments, auth, workspaces/membership/roles, Postgres migrations, object storage, source registry, connector SDK, audit, secrets handling, observability, queue/outbox, synthetic fixtures.
**Exit:** cross-tenant tests pass; APIs enforce server-side authorization; one connector ingests idempotently with provenance.

## Phase 2 — Evidence and entity/event pipeline
Deliver: source/document/claim/event schema, first adapters, normalization, deduplication and syndication lineage, identifiers/aliases, entity resolution, event clustering, correction handling, evidence viewer and review queue.
**Exit:** benchmark meets agreed baseline; ambiguous matches remain unresolved; claims have provenance.

## Phase 3 — Temporal knowledge graph
Deliver: relationship ontology, versioned edge assertions, valid/knowledge time, graph exploration and path traversal, evidence filters, graph projection reconciliation.
**Exit:** users inspect multi-hop paths and verify each edge; historical graph replay works on a test date.

## Phase 4 — Financial data and quantitative research
Deliver: instrument master, venue/calendar model, raw/adjusted observations, corporate actions, macro series/vintages, correlation/lead-lag/volatility, event studies and VAR/spillover tests.
**Exit:** data rights enforced; time alignment and look-ahead tests pass; outputs are labelled descriptive/predictive, not causal by default.

## Phase 5 — Causal research and impact analysis
Deliver: causal hypothesis schema and protocol, structured DAG/assumption capture, confounder/reverse-causality and robustness checks, skeptic/auditor workflows, exposure tracing and scenario workspace.
**Exit:** reviewed benchmark indicates acceptable false-positive performance; high-impact causal statements require assumptions and approval.

## Phase 6 — Assisted agents and monitoring
Deliver: orchestrator, typed task schemas, scoped tools, assisted research, watchlists, alert rules, budgets/timeouts/cancellation/audit, prompt-injection tests.
**Exit:** agents cannot cross tenants, escalate permissions, execute prohibited actions or publish unreviewed high-impact findings.

## Phase 7 — Agent-led workflows and historical replay
Deliver: user policy controls, trigger-based investigations, durable state, human approval queues, replay using historical evidence and model versions, feedback evaluation.
**Exit:** runs stay within scope/budget, survive restart, can be cancelled and are fully audited.

## Phase 8 — Multi-domain expansion
Deliver: corporate ownership and suppliers, geopolitics/policy/sanctions, commodities/trade/logistics, multilingual extraction, patent/science and geospatial modules as sources permit.
**Exit:** each new domain has ontology, source contract, benchmark, policy and customer use case.

## Phase 9 — Enterprise/API/scale
Deliver: SSO/SCIM, private datasets, API tiers/quotas, MCP read tools, dedicated isolation options, additional graph/search/analytical infrastructure, DR and SLA.
**Exit:** security, load, licensing and operational readiness reviews pass.

## First flagship workflow
**Question:** “Which documented and statistically supported pathways could connect a Federal Reserve policy surprise to Bitcoin volatility?”
1. Identify event and announcement time.
2. Retrieve macro and market series with exact timestamps/vintages.
3. Define proposed mechanisms: rates, USD, liquidity, risk appetite, licensed flows where available.
4. Build documented and hypothesized graph paths.
5. Run descriptive and predictive tests.
6. Test regimes and alternative common causes.
7. Run skeptic review.
8. Publish evidence, uncertainty and limitations.

This workflow exercises event extraction, entity resolution, graph, market time-series, causal caution and explainability.

## Suggested team
Product/domain owner; technical lead; backend/data-platform engineer; frontend engineer; quantitative researcher; ML/NLP engineer (may initially be shared); security/DevOps owner; data licensing/legal advisor before commercial feeds.

A solo developer can prototype, but should narrow source coverage and autonomy rather than remove evidence, security or test requirements.

## Repository suggestion
```text
/apps/web
/apps/api
/workers/connectors
/workers/nlp
/workers/analytics
/workers/agents
/packages/contracts
/packages/ontology
/packages/authz
/packages/observability
/infra
/docs
/migrations
/tests/unit
/tests/integration
/tests/security
/tests/evaluation
```

## Definition of done
Each feature has requirement ID, schema/API docs, tenant tests, unit/integration/failure tests, provenance, observability/audit, UI error/loading/empty states, accessibility, license/privacy review and rollback plan. No critical/high security findings remain unresolved.

## Key delivery risks
Data licensing cost; entity resolution difficulty; market calendars/instrument IDs/corporate actions; agent hallucinations; infrastructure over-complexity; historical data leakage; graph visual clutter. Mitigate with narrow high-quality universe, measured evaluation and sequential expansion.


---

# API and Event Contracts

## API rules
- Version endpoints (`/api/v1`); use typed request/response schemas.
- Authenticate and authorize every resource/action on the server.
- Apply tenant, workspace, visibility and source entitlements before returning data.
- Use cursor pagination; long research is asynchronous (`run_id` and status polling).
- Include `as_of`, freshness, evidence status and method version where relevant.
- Use idempotency keys for retried writes.
- Do not expose secrets or unrestricted database access.

## Initial endpoint groups
**Identity/workspaces:** `GET /me`, `GET/POST /workspaces`, `GET /workspaces/{id}/members`, `POST /workspaces/{id}/invitations`.

**Search/entities:** `GET /search`, `GET /entities/{id}`, `GET /entities/{id}/relationships`, `GET /entities/{id}/events`, `GET /entities/{id}/exposures`.

**Graph:** `POST /graph/paths`, `POST /graph/neighborhood`, `GET /relationships/{id}`, `GET /relationships/{id}/evidence`.

**Research:** `POST /investigations`, `GET /investigations/{id}`, `POST /investigations/{id}/runs`, `GET /runs/{id}`, `POST /runs/{id}/cancel`, `GET /runs/{id}/artifacts`.

**Monitoring:** `POST /watchlists`, `POST /watch-rules`, `GET /alerts`, `POST /alerts/{id}/feedback`.

**Governance:** `GET /admin/sources`, `POST /admin/sources/{id}/disable`, `GET /admin/audit-events`, `GET /admin/data-entitlements`.

## Example investigation request
```json
{
  "workspace_id": "uuid",
  "question": "Investigate possible pathways between US Treasury yields and Bitcoin volatility.",
  "scope": {
    "domains": ["financial_markets", "macroeconomics"],
    "geographies": ["US", "GLOBAL"],
    "time_range": {"from": "2020-01-01T00:00:00Z", "to": "2026-11-27T00:00:00Z"}
  },
  "analysis_preferences": {
    "frequency": "daily",
    "include_descriptive": true,
    "include_predictive_tests": true,
    "causal_claims_allowed": true,
    "require_skeptic_review": true
  },
  "autonomy": {
    "mode": "assisted_research",
    "max_cost_units": 100,
    "max_runtime_seconds": 900
  }
}
```
The server validates scope, date limits, entitlements and budget. The client cannot self-assert permissions.

## Internal event envelope
```json
{
  "event_id": "uuid",
  "event_type": "document.normalized.v1",
  "schema_version": "1.0.0",
  "occurred_at": "2026-11-27T00:00:00Z",
  "recorded_at": "2026-11-27T00:00:01Z",
  "producer": "connector-worker",
  "tenant_id": null,
  "workspace_id": null,
  "correlation_id": "uuid",
  "idempotency_key": "provider:dataset:external-id:revision",
  "payload_ref": "authorized object/database reference",
  "data_classification": "public",
  "license_policy_id": "license-record-id"
}
```
Do not place large documents or secrets directly in queue events; pass authorized references.

## Core event types
`source.document.discovered.v1`; `source.document.normalized.v1`; `source.document.corrected.v1`; `claim.extracted.v1`; `entity.match_candidate.created.v1`; `entity.resolved.v1`; `event.candidate.created.v1`; `event.cluster.updated.v1`; `relationship.candidate.created.v1`; `relationship.reviewed.v1`; `market.observation.ingested.v1`; `analysis.run.requested.v1`; `analysis.run.completed.v1`; `agent.run.started.v1`; `agent.policy.denied.v1`; `alert.triggered.v1`.

## Error codes
`AUTHENTICATION_REQUIRED`, `PERMISSION_DENIED`, `RESOURCE_NOT_FOUND`, `DATA_NOT_ENTITLED`, `SOURCE_LICENSE_RESTRICTS_OPERATION`, `VALIDATION_ERROR`, `RATE_LIMITED`, `RUN_BUDGET_EXCEEDED`, `RUN_CANCELLED`, `UPSTREAM_UNAVAILABLE`, `CONFLICT_VERSION_MISMATCH`. Avoid revealing private resource existence to unauthorized callers.

## Future-proofing
Version event and API schemas independently. Publish OpenAPI specs and SDKs. Use signed webhooks with retry/replay protection. MCP tools should be read-oriented initially and enforce the same authorization policy as REST.


---

# Testing, Benchmarking and Intelligence Evaluation

## 1. Two quality obligations
1. Software correctness and security.
2. Intelligence validity and epistemic honesty.

Passing API tests does not prove relationship discovery is correct. A plausible report does not prove its evidence or analysis is sound.

## 2. Software test layers
**Unit:** normalization, identifier mapping, timezone parsing, temporal validity, policy checks, license rules, statistical transforms and schemas.

**Integration:** connector pagination/cursors/retries, idempotent ingest/replay, database/outbox transactions, graph consistency, vector/search tenant filtering, job cancellation and alert deduplication.

**Security:** cross-tenant access; BOLA with guessed IDs; RLS/service-role behavior; prompt injection; SSRF/file uploads; secret leakage; token revocation; cost/rate abuse; dependencies and container scans.

**UI:** loading/empty/error states, graph paths/filters, source evidence inspection, accessibility, responsive workstation behavior and permission states.

## 3. Intelligence benchmark data
Maintain human-reviewed cases for entity resolution (same/distinct/ambiguous), event type/time, syndication/source independence, relation extraction/evidence spans, correction/contradiction, corporate ownership/supply relationships, financial event studies, market connectedness and causal claims with known limitations. Confirm benchmark data rights.

## 4. Metrics
**Extraction/graph:** precision, recall and F1 by class/region/language; entity merge precision; unresolved rate; evidence-span accuracy; syndication clustering; graph-edge precision by publication threshold; stale-edge rate; path evidence coverage.

**Causal/quant:** false causal claim rate; out-of-sample performance vs baseline; probability calibration (Brier/log loss/reliability plots); interval coverage; robustness across windows/regimes; sensitivity to confounders and alternative specifications; multiple-testing controls; look-ahead/revision leakage.

**Monitoring/product:** alert precision/usefulness; event-to-alert latency by source; analyst time saved measured through user study; report citation validity; reproducibility/trust; cost per completed useful investigation.

## 5. Historical replay and leakage prevention
- Freeze point-in-time snapshots or reproduce provider vintages.
- Use publication/observation time, not only event date.
- Recreate macro values as known at historical test date, including revisions.
- Include delisted securities/historical index constituents where relevant to avoid survivorship bias.
- Avoid overlapping train/test event windows without controls.
- Split by time and, where needed, entity/event family.
- Prevent graph link prediction from seeing future graph edges.
- Fix model/feature versions per evaluation run.

## 6. Human evaluation
Domain experts review samples across regions, source types, languages, regimes, relation classes and uncertainty bands—not only high-confidence easy cases. Record disagreement and adjudication.

## 7. Release gate
Publish dataset version/rights, coverage/sample size, method/metrics, failure examples, regressions, uncertainty/calibration, limitations and rollback recommendation. Establish numeric thresholds only after the first baseline; do not invent them before measurement.


---

# Decisions and Open Questions

## 1. Product decisions confirmed
| Decision | Direction |
|---|---|
| Audience | Both financial/investment users and business/research intelligence users |
| Autonomy | Assisted research + continuous monitoring + agent-led investigations, with guardrails |
| Coverage | Global ontology and progressive global source coverage |
| First specialization | Financial markets connected to macro, geopolitics, companies and supply chains |
| Ambition | Multi-domain connection and causal intelligence infrastructure |

## 2. Recommended technical defaults
| Topic | Default | Rationale |
|---|---|---|
| Client | Desktop-first web; mobile read/alerts later | Graph and research work best on larger screens |
| Frontend | Next.js/React/TypeScript | Typed web ecosystem |
| Backend | Python/FastAPI | Analytics and ML ecosystem |
| System of record | PostgreSQL; Supabase acceptable early for managed auth/Postgres | Reliable core data model |
| Graph | Postgres adjacency first; Neo4j if measured need | Avoid premature graph infrastructure |
| Analytics | Postgres partitions first; ClickHouse if scale needs it | Separate only when justified |
| Jobs | Outbox + queue; Temporal later | Durable and simple start |
| LLMs | Provider abstraction | Avoid provider lock-in |
| Agent outputs | Typed JSON + deterministic validation | Prevent prose-only state mutation |
| Trading | No execution in GCIP core | Separate intelligence from execution risk |
| Initial source set | GDELT, SEC EDGAR, FRED/ALFRED, BIS, official sources, licensed selected market/crypto feeds | Cross-domain vertical |

## 3. Open decisions before commercial production
### Product/commercial
1. First paying segment: independent professionals, funds, corporate risk teams or mixed beta?
2. Commercial motion: B2C subscription, B2B SaaS, enterprise, API-first or staged mix?
3. Required launch markets/instruments: US equities, global indices, FX, rates, commodities, crypto?
4. Is Bangladesh the initial company/customer market or only the developer location? This affects company setup, payments and legal review.
5. Which languages at launch?

### Data/legal
6. Initial budget for licensed news and market data?
7. What can be stored, displayed, exported and sent to model providers?
8. Are user-uploaded private company documents needed in first release?
9. Which customer geographies and data-residency rules apply?

### Tech/operations
10. Cloud provider and deployment region?
11. Expected user count, concurrent investigations, ingestion volume and freshness objectives?
12. Which model providers may handle public vs private content?
13. Required retention, backup RPO/RTO and paid-plan uptime?
14. Which coding agent will implement it and should the repository be a monorepo?

### Autonomy
15. Which alerts may be auto-delivered and which require review?
16. Who may approve high-impact causal or relationship findings?
17. Should agent-led mode be opt-in? Recommended: yes, per workspace/watch policy, not on by default.

## 4. Architecture Decision Records
ADR-001 tenant authorization; ADR-002 entity identity; ADR-003 graph storage; ADR-004 market-data provider/rights; ADR-005 point-in-time data; ADR-006 queue/workflow engine; ADR-007 model-provider/private-data policy; ADR-008 ontology versioning; ADR-009 retention/deletion; ADR-010 autonomy/human approval.

## 5. Decision rule
If implementation speed conflicts with evidence integrity, tenant privacy, source licensing or auditability, reduce scope rather than weaken those controls.


---

# Research References and Architecture Rationale

Accessed/reviewed on 27 November 2026. Verify current endpoint versions, rate limits, terms and licensing at implementation time.

## Data sources and point-in-time integrity
- GDELT data and APIs: https://www.gdeltproject.org/data.html — candidate global news/event discovery source.
- SEC EDGAR APIs: https://www.sec.gov/search-filings/edgar-application-programming-interfaces — SEC states its public data APIs provide submissions and XBRL/company facts; check SEC access policy and coverage.
- FRED API: https://fred.stlouisfed.org/docs/api/fred/ — macroeconomic series.
- ALFRED: https://fred.stlouisfed.org/docs/api/fred/alfred.html — archival vintages that preserve historical values as known before revisions.
- FRED real-time periods: https://fred.stlouisfed.org/docs/api/fred/realtime_period.html — source-specific real-time/knowledge periods.
- BIS SDMX API v2: https://stats.bis.org/api-doc/v2/ — programmatic access to published BIS statistics.
- OpenAlex API: https://help.openalex.org/api/ — connected scholarly graph of works, authors, sources, institutions and topics.
- OFAC Sanctions List Service: https://ofac.treasury.gov/sanctions-list-service — US-specific official sanctions dataset; not a global screening solution.

## Provenance and knowledge graph
- W3C PROV-O: https://www.w3.org/TR/prov-o/ — interoperable representation of entities, activities, agents and provenance chains.
- Neo4j Graph Data Science: https://neo4j.com/docs/graph-data-science/current/ — graph algorithms include centrality, community detection, similarity, pathfinding and link prediction. Candidate for later graph analytics, not required on day one.
- Apache Kafka documentation: https://kafka.apache.org/documentation/ — durable event streaming; introduce only when throughput/replay and independent consumers justify it.
- Temporal durable execution: https://docs.temporal.io/durable-execution — useful for resumable long-running workflows and human approval waits; later-stage option.

## Causal and financial connectedness research
- Pearl, “An Introduction to Causal Inference”: https://pmc.ncbi.nlm.nih.gov/articles/PMC2836213/ — emphasizes assumptions, causal models, interventions and counterfactuals.
- Diebold & Yilmaz, “Better to Give than to Receive: Predictive Directional Measurement of Volatility Spillovers” (2012): https://doi.org/10.1016/j.ijforecast.2011.02.006 — generalized VAR forecast-error variance decomposition for total and directional spillover measures. These measure predictive connectedness and should not automatically be interpreted as structural causality.
- BIS working paper on cross-border financial spillovers: https://www.bis.org/publ/work764.htm — discusses two-way financial spillovers and transmission channels.

## Security and AI governance
- NIST AI Risk Management Framework 1.0: https://nvlpubs.nist.gov/nistpubs/AI/NIST.AI.100-1.pdf — Govern, Map, Measure and Manage functions.
- NIST Generative AI Profile (NIST AI 600-1): https://www.nist.gov/publications/artificial-intelligence-risk-management-framework-generative-artificial-intelligence — GenAI-specific risk considerations.
- NIST Cybersecurity Framework 2.0: https://www.nist.gov/cyberframework — Govern, Identify, Protect, Detect, Respond and Recover.
- OWASP Top 10 for LLM Applications: https://owasp.org/www-project-top-10-for-large-language-model-applications/ — prompt injection, sensitive information disclosure, excessive agency and other LLM risks.
- OWASP API Security Top 10: https://owasp.org/www-project-api-security/ — includes Broken Object Level Authorization and other API risks.
