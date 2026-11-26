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
