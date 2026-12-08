---
status: accepted
---

# Astro static site, local-first, at the repo root

The study atlas is a static Astro site (markdown content collections + KaTeX via remark-math/rehype-katex) living at the root of this repository, versioned with local git only — no remote, no deploy for now.

**Why**: the site is a companion to thesis study sessions, not a product; local-only keeps it zero-exposure and zero-cost while `npm run dev`/`build` remain trivial. Deploying later (GitHub Pages or similar) requires no code changes, only a remote and a CI step.

**Considered alternatives**: Hugo (faster but less design-flexible), Next.js (overkill for a content site), plain HTML (manual index upkeep), subfolder `site/` (rejected to keep "the project IS the site" simple).

**Consequence**: fonts are self-hosted via Fontsource so the site builds and renders fully offline.
