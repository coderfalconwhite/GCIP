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
