---
status: accepted
supersedes: ADR-0001 (partially — the "local-only" clause)
---

# Share via private GitHub remote

The atlas now lives in a **private GitHub repository**. Both collaborators (seno and Carol) clone it, work locally with the LLM, commit once per study session, and sync with `git pull` / `git push`.

**Why**: the project became a two-person study companion, and merging two streams of study sessions requires a shared remote. A private repo keeps the content off the open web while giving standard git merging for free. Carol's side is bootstrapped by an interactive script (`setup-carol.sh`) that walks a non-expert through Node, git, clone, and the dev server — the human-in-the-loop steps a wizard covers better than instructions in a chat.

> **Update**: the private clause was temporarily relaxed by ADR-0005 (public window for onboarding).

**Considered alternatives**: `git bundle` file exchange (offline, no accounts — rejected: manual, easy to lose track of which bundle is newest); public repo (rejected: personal study notes); no remote (the previous state — rejected once sharing became the goal).

**Consequence**: ADR-0001's "local-first, no remote" clause no longer holds (Astro static at repo root still does). The per-session loop in `docs/agents/content-workflow.md` ends with pull → commit → push.
