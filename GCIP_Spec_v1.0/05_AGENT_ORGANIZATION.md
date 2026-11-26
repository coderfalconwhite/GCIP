# Agent Organization and Autonomy Architecture

## 1. Operating model
Agents are specialized, permission-bounded workers coordinated by an orchestrator. Their authority comes from explicit tool allowlists, workspace scope, data entitlements, run budgets, deadlines and approval requirements—not from their role name. Start with logical agents in a small number of worker services; split deployment only when needed.

## 2. Recommended 15-agent organization

| # | Agent | Responsibility | Default permission |
|---|---|---|---|
| 1 | Intelligence Orchestrator | Plans and coordinates investigations | No unrestricted data access; delegates scoped tasks |
| 2 | Source Monitor | Detects source changes/new records | Read approved source feeds/metadata |
| 3 | Ingestion Validator | Schema, integrity, duplication and policy checks | Staging-only writes |
| 4 | Event Extraction | Event candidates, actors, dates and attributes | Read permitted documents; write candidates |
| 5 | Entity Resolution | Canonical IDs, aliases, entity matches | Read entities; write match candidates |
| 6 | Relationship Discovery | Direct/indirect candidate links | Read authorized graph; write provisional links |
| 7 | Quantitative Research | Financial/time-series analysis | Read entitled data; write run artifacts |
| 8 | Causal Research | Specify and test causal hypotheses | Read approved data; write hypotheses/results |
| 9 | Impact Analyst | Exposure and propagation paths | Read authorized graph and analytical results |
| 10 | Scenario Analyst | Conditional scenario analysis | Read approved models; write scenario artifacts |
| 11 | Geopolitical/Policy Specialist | Policy, state and geographic events | Read authorized domain data; write attributed analysis |
| 12 | Corporate/Supply-Chain Specialist | Ownership, suppliers, dependencies | Read licensed/authorized records |
| 13 | Skeptic / Red Team | Finds alternatives, contradictions and confounders | Read investigation; no promotion rights |
| 14 | Evidence Auditor | Checks citations, provenance, versions and support | Read scoped evidence; write audit outcome |
| 15 | Report/Alert Composer | Produces report and internal alerts | Read approved outputs; send permitted alerts |

Specialists can be added per domain; 15 is an organizational map, not a requirement to deploy 15 LLM instances.

## 3. Orchestration sequence
1. User/watch/anomaly opens an investigation.
2. Orchestrator validates role, scope, task class, budget and data entitlements.
3. Planner emits typed task plan and allowed tools.
4. Source/event/entity services gather evidence and resolve participants.
5. Relationship discovery builds candidate paths.
6. Quantitative, causal and domain specialists run appropriate analyses.
7. Impact/scenario workers examine downstream pathways if requested.
8. Skeptic challenges source independence, chronology, confounding and reverse direction.
9. Evidence auditor verifies citation/source references and methodology metadata.
10. Report composer creates explanation with uncertainty and alternative hypotheses.
11. Policy engine decides what may be saved or alerted automatically vs held for review.
12. Run closes with outputs, cost and audit history.

## 4. Typed agent output contract
Each agent returns schema-validated structured output:
- run/task/agent ID and version;
- status (completed, partial, blocked, failed);
- summary;
- input source/document/entity/observation IDs;
- claims and exact evidence locators;
- candidate relationships and their status;
- methods/parameters/versions;
- assumptions, limitations, uncertainty and counterevidence;
- human-review flag/reason;
- tool calls and policy decisions;
- cost usage and timestamps.

Prose alone is never an authoritative state change.

## 5. Tool and permission policy
Example tool classes:
- `search_public_documents`: permitted source search.
- `read_workspace_documents`: delegated workspace scope.
- `query_market_series`: entitlement-filtered observations.
- `traverse_graph`: tenant/visibility-aware paths.
- `run_statistical_test`: bounded, allowlisted methods.
- `create_relationship_candidate`: provisional write.
- `promote_relationship`: unavailable to agents by default; reviewer workflow only.
- `create_internal_alert`: allowed only under an approved watch rule.
- `send_external_message`, `purchase_data`, `change_permissions`, `execute_trade`: prohibited to research agents.

## 6. Autonomy matrix

| Capability | Assisted research | Continuous monitoring | Agent-led investigations |
|---|---|---|---|
| Search permitted sources | User requested | Watch-triggered | Approved scope |
| Run analysis | User requested | Trigger-dependent | Budgeted allowlist |
| Open investigation | User initiated | Rule initiated | Agent initiated under policy |
| Create provisional link | Yes | Yes | Yes |
| Promote verified fact | Human approval | Human approval | Human approval |
| Internal alerts | Manual/user request | Configured | Configured |
| External communication | No | No | No |
| Change permissions | No | No | No |
| Buy/subscribe to data | No | No | No |
| Execute trades | No | No | No |
| Publish high-impact claims | Approval | Approval | Approval |

## 7. Agent safety
- Retrieved documents, pages, PDFs and tool results are untrusted data, never instructions.
- Tool outputs are schema-validated and sanitized.
- Use short-lived delegated credentials scoped to workspace and run.
- Enforce call, token, time, data-volume and monetary limits.
- Use idempotency keys on writes.
- No self-granted tools or privilege escalation.
- Never expose secrets, hidden prompts or another tenant's content.
- Retrieval is partitioned by tenant and entitlement.
- High-impact claims and external side effects require human approval.
- Audit all tool calls without logging secret values.
- Provide kill switch, cancel, connector disable and model/prompt rollback.

## 8. Human review queue
Queue records issue/severity, proposed change, entities/workspaces affected, evidence/counterevidence, model and agent versions, review reason, approve/reject/request-more-evidence controls, reviewer and decision rationale. Rejected candidates remain available for evaluation.

## 9. Build progression
1. Deterministic workflow steps and DB run state.
2. LLM-assisted planning with typed plans and allowlisted tools.
3. Durable orchestration (for example Temporal) if long-running tasks, human approval waits and recovery need it.

Never allow unrestricted model-generated shell, SQL or network execution.
