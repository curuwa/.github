#!/usr/bin/env bash
# Apply standard branch protection to all Curuwa repos.
# Run once after repos are created on GitHub. Idempotent.
#
# Requires: gh CLI authenticated as an org admin (gh auth login).
#
# Standard rule applied to main:
# - Require 1 approving review
# - Require status check 'governance' (the reusable workflow's job name)
# - Require CODEOWNERS review on touched paths
# - Require linear history
# - Require conversation resolution
# - Block force push + branch deletion

set -euo pipefail

REPOS=(curuwa curuwa-mobile curuwa-compliance curuwa-planning-docs)
# Bootstrap + ops-log are append-only conveniences — lighter rules below.

apply_strict() {
  local repo="$1"
  echo "→ applying STRICT protection to curuwa/$repo:main"
  gh api -X PUT "repos/curuwa/$repo/branches/main/protection" \
    -F "required_status_checks[strict]=true" \
    -F "required_status_checks[contexts][]=governance" \
    -F "enforce_admins=false" \
    -F "required_pull_request_reviews[required_approving_review_count]=1" \
    -F "required_pull_request_reviews[require_code_owner_reviews]=true" \
    -F "required_pull_request_reviews[dismiss_stale_reviews]=true" \
    -F "restrictions=null" \
    -F "required_linear_history=true" \
    -F "allow_force_pushes=false" \
    -F "allow_deletions=false" \
    -F "required_conversation_resolution=true" \
    > /dev/null
  echo "  ✓ done"
}

apply_light() {
  local repo="$1"
  echo "→ applying LIGHT protection to curuwa/$repo:main"
  gh api -X PUT "repos/curuwa/$repo/branches/main/protection" \
    -F "required_status_checks=null" \
    -F "enforce_admins=false" \
    -F "required_pull_request_reviews=null" \
    -F "restrictions=null" \
    -F "allow_force_pushes=false" \
    -F "allow_deletions=false" \
    > /dev/null
  echo "  ✓ done"
}

for r in "${REPOS[@]}"; do
  apply_strict "$r" || echo "  ! failed (repo may not exist yet — skipping)"
done

# Bootstrap repo: light protection (collaborators may push without PR for setup tweaks).
apply_light curuwa-bootstrap || true

# Ops-log: append-only by design — no PR gating.
apply_light curuwa-ops-log || true

# Org .github repo: strict (defaults affect everyone).
apply_strict .github || true

echo ""
echo "Branch protection applied. Verify at:"
for r in "${REPOS[@]}" curuwa-bootstrap curuwa-ops-log .github; do
  echo "  https://github.com/curuwa/$r/settings/branches"
done
