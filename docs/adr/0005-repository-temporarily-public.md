---
status: accepted (temporary — revert to private when onboarding is done)
---

# Repository temporarily public (collaborator onboarding)

The source repository `caiodnh/von-neumann-study-atlas` was switched to **public** temporarily, so that the second collaborator (Carol) can clone it with zero friction — no account, no token, no invitation round-trip — from another timezone.

**Why**: sending a pre-approved credential (a fine-grained PAT) through chat was the previous plan (Plan B); making the repository public achieves the same *clone* result with no secrets to create, send, and eventually revoke. Cloning and editing require no GitHub account; `git push` remains authenticated, so the collaborator's access is still credentials-gated when she wants to publish back.

**Accepted risks**: the study notes' source is world-readable while this window is open; anyone can clone/fork. No secrets live in the repo to leak (checked: no tokens, keys or credentials are committed — the `DEPLOY_KEY` GitHub secret is outside the repository).

**Revert**: `gh repo edit caiodnh/von-neumann-study-atlas --visibility private --accept-visibility-change-consequences` once Carol has an account and has been invited (or on any agreed date).

**Consequence**: ADR-0003's assumption ("private repository") holds again after the revert; this ADR documents the temporary exception. The site deployment (ADR-0004) is unaffected — it was already public-by-build.
