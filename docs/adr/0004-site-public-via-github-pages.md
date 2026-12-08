---
status: accepted
---

# Site public via GitHub Pages; repository stays private

The built site deploys to **https://caiodnh.github.io/von-neumann-algebras/** — free — while the source repo stays **private**. A GitHub Actions workflow (`.github/workflows/deploy.yml`) builds on every push to `master` and publishes `dist/` to the public repository `caiodnh/von-neumann-algebras` (branch `gh-pages`), which serves GitHub Pages.

**Why**: the compiled HTML exposes no source, so world-readable site and private repository are independent — the atlas is readable anywhere without `npm`, and the study notes' source stays off the open web. Everything stays inside the GitHub account already in use; no third-party service.

**Deployment plumbing** (recorded because it is invisible in the site code):

- Astro's `base` does not rewrite hand-written URLs, so `scripts/add-base.mjs` prefixes root-relative `href`/`src` in `dist/` when `BASE_PREFIX=1` (set only in the workflow). Local dev and `npm run preview` remain at `/` — unchanged for local use.
- The private repo's `GITHUB_TOKEN` cannot write to another repository, so an SSH deploy key scoped to the public repo (write access) is stored as the `DEPLOY_KEY` secret. Rotating it means regenerating the key and re-running `gh secret set DEPLOY_KEY`.

**Considered alternatives**: Cloudflare Pages (rejected: extra account, third-party dependency for the same result), Netlify Drop (rejected: manual, not per-commit), making the source repo public for native Pages (rejected: study notes stay private), user-site repo `caiodnh.github.io` (rejected: would occupy the account's user-site slot and change the agreed URL).

**Consequence**: the per-session loop now also publishes the site — push to `master` and the live atlas updates in about a minute.
