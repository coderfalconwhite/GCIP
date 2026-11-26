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
