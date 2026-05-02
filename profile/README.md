# Curuwa

> Healthcare service for the Nepali diaspora. Families abroad subscribe; a dedicated care professional visits and cares for their aging parent in Nepal.

**Status**: MVP in active development. Pre-launch. No real patient data.

## Repos

| Repo | Purpose |
|---|---|
| [`curuwa`](https://github.com/curuwa/curuwa) | Turborepo monorepo: `apps/web` (Next.js 16), `apps/api` (Fastify + tRPC), shared packages, Terraform `infra/`. |
| [`curuwa-mobile`](https://github.com/curuwa/curuwa-mobile) | Expo React Native — iOS + Android + tablets. |
| [`curuwa-compliance`](https://github.com/curuwa/curuwa-compliance) | GDPR + Nepal IPA policies, DPAs, ROPA, runbooks. **Access-restricted.** |
| [`curuwa-planning-docs`](https://github.com/curuwa/curuwa-planning-docs) | ADRs, brand, plans, design handoff. Canonical decisions live here. |
| [`curuwa-bootstrap`](https://github.com/curuwa/curuwa-bootstrap) | One-command onboarding for new engineers. |
| [`curuwa-ops-log`](https://github.com/curuwa/curuwa-ops-log) | Per-engineer Claude Code session log (private). |

## Compliance

**HIPAA does NOT apply.** Curuwa is not a US covered entity. Binding regimes: GDPR + Nepal IPA + state-US (CA CMIA/CCPA, WA MHMDA) + AU APPs + UK-GDPR + FTC HBNR.

Public framing: **"HIPAA-grade security + GDPR-compliant"**, never "HIPAA-compliant".

## Engineering

- TypeScript strict everywhere. Node 20.11+. pnpm 9+.
- Trunk-based; squash-merge; small focused PRs.
- Conventional Commits. **No AI co-author tags** — enforced by hook + CI.
- Tenant isolation via `db.forFamily()` / `db.forProOrg()` (ADR-0022). Required.
- PHI redaction: Pino redact paths, Sentry `beforeSend`, PostHog allowlist, FCM payload templates.

## New engineers

Run `git clone https://github.com/curuwa/curuwa-bootstrap && bash curuwa-bootstrap/bin/bootstrap-claude.sh` to set up Claude Code, plugins, hooks, tokens, and clone all repos.
