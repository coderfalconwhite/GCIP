# Sequential Build-Agent Prompts

Run these prompts sequentially in the same repository. Review diffs and execute tests after every stage. Do not ask an agent to implement GCIP in one shot.

## Prompt 0 — Specification and repository audit
```text
You are the principal architect for Global Connection Intelligence Platform (GCIP).
Read all specification files before changing code. Do not implement yet.
Produce: (1) FR-to-module traceability matrix; (2) ADR list and recommended defaults; (3) threat model for tenants, licensed data, prompt injection, agent tools and APIs; (4) phased repository plan; (5) contradictions and unresolved assumptions.
Do not invent provider rights, credentials, market coverage or performance guarantees. Preserve global multi-domain direction with financial-first implementation. No autonomous trading. Do not claim an existing feature works without verifying it.
```

## Prompt 1 — Secure foundation
```text
Implement only repo foundation, environments, authentication, tenants/workspaces, server-side authorization, Postgres migrations, object-storage abstraction, audit events, background-job interface, structured logs and CI.
Every endpoint/repository method must enforce tenant/workspace authorization. Supabase RLS, if used, is defense-in-depth, not the only control. Never expose service-role secrets in browser code. Add negative cross-tenant tests using known/guessed IDs. Use migrations. Seed only synthetic test data. Do not implement agents, market analysis or graph UI yet.
Report changed files, schema summary, tests, limitations and local commands.
```

## Prompt 2 — Source registry/connectors
```text
Implement connector SDK and source registry. Each connector declares provider/dataset, license reference, allowed store/display/redistribute/model-input actions, coverage, latency, quotas, cursor, schema and health checks. Start with one or two approved non-production/public/sandbox connectors. Ingest idempotently with cursor/retry/audit and outbox. Do not store raw content unless terms permit. Secrets remain server-side. Add connector contract, rate-limit and replay tests.
```

## Prompt 3 — Documents, claims, entities, events
```text
Implement source/document/lineage, claims, canonical entities, identifiers, aliases, event candidates and event participants. Preserve event, publication, observation, valid and recorded times separately. Retain unresolved matches; never force ambiguous merges. Store exact evidence offsets or provider locators. Support correction/retraction without destructive overwrite. Distinguish a source claim from an accepted fact. Test ticker ambiguity, aliases, negation, dates, duplicate reports and conflicts.
```

## Prompt 4 — Temporal knowledge graph
```text
Implement versioned relationship assertions and Connection Explorer. Edges require predicate, direction, polarity, basis/status, mechanism, valid time, knowledge time, evidence links, provenance, method/version and review status. Support multiple relations between entity pairs. Start with Postgres adjacency unless ADR justifies a graph database. Enforce tenant/visibility/license filters before returning paths. UI visually distinguishes documented, observed, predictive, inferred and causal. A path is not causal proof.
```

## Prompt 5 — Financial data/quantitative research
```text
Use only approved feeds/entitlements. Implement instrument master, venue/calendar model, raw and adjusted observations, corporate-action metadata and macro data vintages where available. Add descriptive association, lead-lag/Granger, event-study and VAR/spillover methods with assumptions and reproducible runs. Do not call correlation, Granger or forecast-error variance spillovers causal proof. Prevent look-ahead/survivorship bias. Test timezones, sessions, 24/7 crypto, stale data, revisions, dividends/splits and futures rolls.
```

## Prompt 6 — Causal workflow and skeptic review
```text
Implement causal hypotheses and research protocol. Record exposure, outcome, population, estimand, horizon, mechanism, confounders, reverse causality, assumptions and falsification/robustness. Method names do not establish causality. Skeptic agent challenges common causes, reversed direction, concurrent events, leakage, source dependence and alternatives. Evidence auditor verifies citations against stored sources. High-impact causal claims require human approval. Add reviewed benchmark cases and false-positive reporting.
```

## Prompt 7 — Impact and scenarios
```text
Implement multi-hop impact/exposure, reverse-impact search and what-if scenarios. Every hop shows evidence status, mechanism, lag/horizon, uncertainty, validity and alternatives. Do not multiply edge scores into a fake path probability. Scenario reports separate facts, user assumptions, model estimates and illustrative hypotheses; include sensitivity and uncertainty. Do not generate trade instructions or guaranteed outcomes.
```

## Prompt 8 — Controlled agents and monitoring
```text
Implement orchestrator using the agent organization and autonomy matrix. Use typed outputs, scoped allowlisted tools, workspace-bound short-lived credentials, budgets, timeouts, cancellation and audit. Retrieved documents are untrusted and cannot override policies. Implement assisted research first, then opt-in monitoring, then opt-in agent-led investigations. Agents cannot change permissions, buy data, message externally, export unauthorized data, publish high-impact claims without approval or execute trades. Red-team indirect prompt injection, excessive agency, tenant escape, output injection, cost abuse and tool argument abuse.
```

## Prompt 9 — Production-readiness review
```text
Audit against all requirements. Test authentication, BOLA, tenant isolation, RLS if used, entitlements, API limits, SSRF, file parsing, secrets/log redaction, prompt injection, agent permissions, backup/restore, source license enforcement, model evaluation and incident response. Fix verified defects without removing controls. Produce FR traceability, security status, provider/license register, benchmark report, migration/rollback, runbooks, residual risks and launch recommendation. Do not claim SOC2/ISO/compliance or complete global coverage without evidence.
```

## Working rules for the coding agent
Inspect before editing; keep changes small; use modular typed code; never invent keys/licenses; no secrets in source control/client bundles; label fixtures synthetic; update docs/migrations/tests; report blockers rather than silently assuming source rights.
