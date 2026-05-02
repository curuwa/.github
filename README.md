# curuwa/.github

Org-level defaults for the [`curuwa`](https://github.com/curuwa) GitHub organization.

## What lives here

- `profile/README.md` — public org landing page (renders on github.com/curuwa).
- `.github/CODEOWNERS` — default ownership when a repo doesn't override.
- `.github/pull_request_template.md` — default PR template applied to every repo.
- `.github/ISSUE_TEMPLATE/*.yml` — issue forms (bug, compliance finding, security incident).
- `.github/workflows/governance-lint.yml` — **reusable workflow** consumed by every repo's CI.
- `.github/workflows/audit-export.yml` — weekly cross-repo audit; posts findings as an issue here.
- `.github/dependabot.yml` — default Dependabot config.

## Reusable workflow usage

Every Curuwa repo references the governance workflow like this:

```yaml
# .github/workflows/ci.yml
on: [push, pull_request]
jobs:
  governance:
    uses: curuwa/.github/.github/workflows/governance-lint.yml@main
```

That keeps governance rules centralized — change them here once, every repo picks up the change.

## Owner

`@torpedo88` (founder). Co-founder handle: TBD — update CODEOWNERS once added.

## Audit

Weekly cross-repo audit posts to https://github.com/curuwa/.github/issues with label `audit:weekly`.
