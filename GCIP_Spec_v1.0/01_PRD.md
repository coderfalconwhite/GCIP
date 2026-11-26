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
