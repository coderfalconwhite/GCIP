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
