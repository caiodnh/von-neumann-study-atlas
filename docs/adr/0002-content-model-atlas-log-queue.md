---
status: accepted
---

# Content model: atlas / log / queue

The site's content is split across three markdown collections with distinct roles: **wiki** (the atlas — refined, stable, English, LaTeX, with a mandatory verified References section), **blog** (the ship's log — one post per study session, narrating what was studied), and **topics** (the queue — a living backlog with `active`/`queued`/`done` statuses that steers the next sessions and archives, under "Covered", links to what each covered topic produced).

**Why**: the project is a study companion, not a publication. The three-way split separates *what survives* (wiki) from *how we got here* (blog) from *where we're going* (queue) — so a session's raw narration never pollutes the atlas, and the queue's status flips are the only bookkeeping needed to steer the course. The home page and navigation are built directly on this structure (grouped wiki cards, Up Next cards from the queue, chronological blog).

**Considered alternatives**: a single collection with `type` frontmatter (rejected: roles, verification rules and lifecycles differ enough that one schema muddles both); hardcoding the queue as a page-level list (rejected: status flips would mean editing page code instead of markdown).

**Consequence**: every wiki entry ends with a verified References section (see `docs/agents/content-workflow.md`); the queue is a first-class content collection, not a hardcoded list.
