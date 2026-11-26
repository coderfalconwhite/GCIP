# Global Connection Intelligence Platform (GCIP)
## Full specification and kickoff package — v1.0

This archive contains the expanded product and engineering specification plus Prompt 0 for a repository/specification audit.

## Contents

- `GCIP_Spec_v1.0/`: Individual specification files, initial PostgreSQL schema, build-agent prompts, references, and manifest.
- `GCIP_EXPANDED_PRODUCT_SPECIFICATION_v1.0.md`: Combined readable specification.
- `Prompts/00_SPECIFICATION_AUDIT.md`: The first prompt to run with a repository-aware coding agent.

## Recommended use

1. Create or open the GCIP repository and initialize Git.
2. Copy `GCIP_Spec_v1.0/` into the repository, preferably under `docs/spec/GCIP_Spec_v1.0/`.
3. Read `README.md` / `00_README.md` and the full specification.
4. Give the agent `Prompts/00_SPECIFICATION_AUDIT.md` and ask it to inspect before coding.
5. Do not begin application implementation until the audit, threat model, data-rights register, and architecture decisions have been reviewed.
6. After the audit is approved, proceed to the staged prompts in `GCIP_Spec_v1.0/12_BUILD_AGENT_PROMPTS.md`.

## Important scope boundaries

GCIP is a global, multi-domain intelligence and decision-support platform, initially specializing in financial markets connected to macroeconomics, geopolitics, companies, commodities, and supply chains. It is not a brokerage or autonomous trading system. Global source coverage, data rights, real-time availability, and causal conclusions must be validated rather than assumed.

## Package status

This is a specification and implementation-planning package. It is not a deployed application and does not certify data-provider licenses, security, legal compliance, or production readiness.
