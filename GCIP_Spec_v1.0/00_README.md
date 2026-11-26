# GCIP — Specification Package v1.0

**Date:** 27 November 2026  
**Product:** Global Connection Intelligence Platform  
**Direction:** Global multi-domain intelligence; financial markets are the first specialization.  
**Audience:** Both financial/investment users and business/research intelligence users.  
**Autonomy:** Assisted research, continuous monitoring and agent-led investigations, with bounded permissions.  
**Core boundary:** Intelligence and decision support, not brokerage, order execution or autonomous trading.

## Contents
1. `01_PRD.md` — product requirements, scope, functional requirements, personas and acceptance.
2. `02_ARCHITECTURE.md` — technology stack, system topology, data flow and evolution gates.
3. `03_INTELLIGENCE_METHODOLOGY.md` — ontology, evidence standards, causal methods and financial analysis.
4. `04_DATA_MODEL.md` — entities, source/document/claim/event model, graph and temporal semantics.
5. `05_AGENT_ORGANIZATION.md` — 15 logical agent roles, orchestration and autonomy boundaries.
6. `06_SECURITY_GOVERNANCE.md` — tenant isolation, privacy, source rights, agent security and governance.
7. `07_DATA_SOURCES.md` — candidate source registry and connector strategy.
8. `08_ROADMAP.md` — implementation phases and exit gates.
9. `09_API_EVENTS.md` — API and internal event contracts.
10. `10_TESTING_EVALUATION.md` — software, security and intelligence quality testing.
11. `11_DECISIONS_OPEN_QUESTIONS.md` — decisions, recommended defaults and unresolved matters.
12. `12_BUILD_AGENT_PROMPTS.md` — sequential prompts for a coding agent.
13. `13_initial_postgres_schema.sql` — starter database schema, not production-complete.
14. `14_RESEARCH_REFERENCES.md` — source links underlying selected architectural/methodological decisions.

## How to use
Read the PRD, architecture, methodology, data model and security documents before generating code. Use the roadmap in order. Treat the SQL as a starter migration that needs review, RLS policies, temporal history, entitlement enforcement and tests. Run coding-agent prompts sequentially; inspect diffs and tests after each.

## Non-negotiable principles
- Evidence before explanation.
- A source claim is not automatically a fact.
- Association, predictive precedence and causation are separate.
- Every material assertion is temporally versioned and traceable.
- “Global” means global ontology and progressive coverage—not a false claim of complete real-time data on day one.
- Start modular; add specialized infrastructure only when measured workloads justify it.
- Agents are bounded by least privilege, budgets, audit and human-approval gates.
- Do not assume public accessibility grants commercial storage or redistribution rights.

This is a product/engineering baseline, not legal or investment advice, a data license, or a security certification.
