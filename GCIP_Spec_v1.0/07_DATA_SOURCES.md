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
