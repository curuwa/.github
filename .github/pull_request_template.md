<!--
Curuwa PR template. Default org-wide. Per-repo template overrides this.
-->

## Summary

<!-- 1–2 sentences. The "why", not the "what". -->

## What changed

- ...

## Compliance + safety checklist

- [ ] No AI co-author tags in any commit (`Co-Authored-By: Claude/AI/Anthropic/GPT/Copilot` — banned org-wide)
- [ ] No secrets, no real PHI, no real patient data
- [ ] If `.claude/` changed: CLAUDE.md sections regenerated (or auto-regen workflow will run)
- [ ] If `.mcp.json` changed: setup spec at `curuwa-planning-docs/docs/superpowers/specs/2026-05-01-claude-code-setup-design.md` updated
- [ ] If schema migration: `drizzle-migrator` subagent reviewed (ADR-0022 tenant column, soft-delete, NOT NULL backfill, RLS)
- [ ] If `apps/api` or `packages/shared` changed: `tenant-isolation-auditor` subagent run (`/tenant-audit`)
- [ ] If logging / Sentry / PostHog / FCM / webhooks / email touched: `phi-redaction-auditor` subagent run (`/redact-check`)
- [ ] If new vendor added: `compliance-reviewer` subagent run; DPA + SCC + subprocessor list updated in `curuwa-compliance/`
- [ ] If new architectural decision: ADR drafted (`/adr <slug>`)

## Test plan

- [ ] ...

## Linked issues

Closes #
