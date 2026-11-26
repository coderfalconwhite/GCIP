# API and Event Contracts

## API rules
- Version endpoints (`/api/v1`); use typed request/response schemas.
- Authenticate and authorize every resource/action on the server.
- Apply tenant, workspace, visibility and source entitlements before returning data.
- Use cursor pagination; long research is asynchronous (`run_id` and status polling).
- Include `as_of`, freshness, evidence status and method version where relevant.
- Use idempotency keys for retried writes.
- Do not expose secrets or unrestricted database access.

## Initial endpoint groups
**Identity/workspaces:** `GET /me`, `GET/POST /workspaces`, `GET /workspaces/{id}/members`, `POST /workspaces/{id}/invitations`.

**Search/entities:** `GET /search`, `GET /entities/{id}`, `GET /entities/{id}/relationships`, `GET /entities/{id}/events`, `GET /entities/{id}/exposures`.

**Graph:** `POST /graph/paths`, `POST /graph/neighborhood`, `GET /relationships/{id}`, `GET /relationships/{id}/evidence`.

**Research:** `POST /investigations`, `GET /investigations/{id}`, `POST /investigations/{id}/runs`, `GET /runs/{id}`, `POST /runs/{id}/cancel`, `GET /runs/{id}/artifacts`.

**Monitoring:** `POST /watchlists`, `POST /watch-rules`, `GET /alerts`, `POST /alerts/{id}/feedback`.

**Governance:** `GET /admin/sources`, `POST /admin/sources/{id}/disable`, `GET /admin/audit-events`, `GET /admin/data-entitlements`.

## Example investigation request
```json
{
  "workspace_id": "uuid",
  "question": "Investigate possible pathways between US Treasury yields and Bitcoin volatility.",
  "scope": {
    "domains": ["financial_markets", "macroeconomics"],
    "geographies": ["US", "GLOBAL"],
    "time_range": {"from": "2020-01-01T00:00:00Z", "to": "2026-11-27T00:00:00Z"}
  },
  "analysis_preferences": {
    "frequency": "daily",
    "include_descriptive": true,
    "include_predictive_tests": true,
    "causal_claims_allowed": true,
    "require_skeptic_review": true
  },
  "autonomy": {
    "mode": "assisted_research",
    "max_cost_units": 100,
    "max_runtime_seconds": 900
  }
}
```
The server validates scope, date limits, entitlements and budget. The client cannot self-assert permissions.

## Internal event envelope
```json
{
  "event_id": "uuid",
  "event_type": "document.normalized.v1",
  "schema_version": "1.0.0",
  "occurred_at": "2026-11-27T00:00:00Z",
  "recorded_at": "2026-11-27T00:00:01Z",
  "producer": "connector-worker",
  "tenant_id": null,
  "workspace_id": null,
  "correlation_id": "uuid",
  "idempotency_key": "provider:dataset:external-id:revision",
  "payload_ref": "authorized object/database reference",
  "data_classification": "public",
  "license_policy_id": "license-record-id"
}
```
Do not place large documents or secrets directly in queue events; pass authorized references.

## Core event types
`source.document.discovered.v1`; `source.document.normalized.v1`; `source.document.corrected.v1`; `claim.extracted.v1`; `entity.match_candidate.created.v1`; `entity.resolved.v1`; `event.candidate.created.v1`; `event.cluster.updated.v1`; `relationship.candidate.created.v1`; `relationship.reviewed.v1`; `market.observation.ingested.v1`; `analysis.run.requested.v1`; `analysis.run.completed.v1`; `agent.run.started.v1`; `agent.policy.denied.v1`; `alert.triggered.v1`.

## Error codes
`AUTHENTICATION_REQUIRED`, `PERMISSION_DENIED`, `RESOURCE_NOT_FOUND`, `DATA_NOT_ENTITLED`, `SOURCE_LICENSE_RESTRICTS_OPERATION`, `VALIDATION_ERROR`, `RATE_LIMITED`, `RUN_BUDGET_EXCEEDED`, `RUN_CANCELLED`, `UPSTREAM_UNAVAILABLE`, `CONFLICT_VERSION_MISMATCH`. Avoid revealing private resource existence to unauthorized callers.

## Future-proofing
Version event and API schemas independently. Publish OpenAPI specs and SDKs. Use signed webhooks with retry/replay protection. MCP tools should be read-oriented initially and enforce the same authorization policy as REST.
