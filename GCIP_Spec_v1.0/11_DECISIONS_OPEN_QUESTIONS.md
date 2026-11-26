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
