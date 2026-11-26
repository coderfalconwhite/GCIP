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
