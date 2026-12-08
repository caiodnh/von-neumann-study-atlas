# Content Workflow

How this site grows: the per-session loop, the references policy, and the gotchas that no config file confesses.

## The three collections

| Collection | Role | Lives in |
| --- | --- | --- |
| **Wiki** (the atlas) | Refined, stable write-ups. English, LaTeX. | `src/content/wiki/` |
| **Blog** (the ship's log) | One post per study session, raw by design. | `src/content/blog/` |
| **Topics queue** (the steering) | What we study next; always changing. | `src/content/topics/` |

## The per-session loop

1. **Listen**: the user reports what was studied with Carol — usually as a question ("does $S_3$ act on $R$?"). The question becomes the post's opening.
2. **Write the post**: one file in `src/content/blog/`, named by slug, frontmatter `title`, `description`, `date`, `tags`. English, LaTeX with `$…$` / `$$…$$`. End by linking the wiki entry.
3. **Write or upgrade the wiki entry**: new entry in `src/content/wiki/` with frontmatter `title`, `subtitle`, `section` (`foundations` | `index-theory` | `connections` | `people`), `order`. **Inserting a page means renumbering `order` of every later entry** — reading order drives the wiki's prev/next navigation.
4. **Turn the queue**: flip the studied topic's `status` from `queued` to `done`, promote the next `queued` to `active`, and in the `done` file list the `links` to what was born from it (the wiki entry and/or post). New ideas for future sessions enter as new `queued` files with a `why`.
5. **Build as the verification**: `npm run build` must pass; grep `class="katex` in the built pages to confirm LaTeX compiled (an unrendered `$` formula is a silent failure).
6. **Sync, commit, publish**: `git pull` (both collaborators share the private GitHub remote — see ADR-0003), then `git add -A && git commit -m "Lesson: <what>"` (or "Session: …") and `git push`. One commit per session. **Pushing to `master` also publishes the live site** (ADR-0004): the deploy workflow builds and updates https://caiodnh.github.io/von-neumann-algebras in about a minute.

Completion criterion for the loop: build green, KaTeX compiled in every touched page, queue statuses consistent with what was studied, everything committed **and pushed**.

## The references policy

Every wiki entry ends with a `## References` section containing exactly two blocks:

```
## References

### On Wikipedia

- [Article title](https://en.wikipedia.org/wiki/Article_title)

### Books & papers

- **Author**, *Title* (Publisher, year) — one-line annotation of why it's on the list
```

Rules:

- **Verify before writing.** Check every Wikipedia title in one batch via the MediaWiki API before citing:
  `https://en.wikipedia.org/w/api.php?action=query&format=json&redirects=1&titles=A|B|C`.
  Items flagged `"missing":""` have no article; link the nearest existing page instead and note the gap inline (see *references-and-reading.md*).
- **Known gaps**: no Wikipedia article exists for *Jones index theorem* (covered inside *Subfactor*) or *Group von Neumann algebra*. Several people in *People & History* have no biographies; say so rather than linking a wrong page.
- **External-link arrow is CSS.** Links starting with `http` get the `↗` indicator from `global.css`. Never hand-write the arrow.
- **Mirror into the master bibliography.** Any book or Wikipedia link added anywhere must appear in `src/content/wiki/references-and-reading.md` too, organized by reading track.
- Blog posts carry light references (a link or two); the wiki carries the full apparatus.

## Gotchas

- **KaTeX in `.astro` templates**: `katex.renderToString()` output must be injected with `set:html`. Plain interpolation `{formula}` escapes the HTML — raw tags appear on the page (this already bit us).
- **`sharp` is required**: Astro's build needs the `sharp` package even though the site ships no images.
- **Offline builds**: fonts are self-hosted via Fontsource (`@fontsource/eb-garamond`, `@fontsource/inter`); KaTeX CSS comes from the npm package. The site builds and renders fully offline — keep it that way.
- **Shared remote**: the repo has a GitHub remote (ADR-0003) and is currently in a **temporary public window** (ADR-0005) so the second collaborator can clone without an account — it will revert to private once she is onboarded. The session loop ends with `git pull` → commit → `git push`. Do not add CI or deploy steps without being asked.
- **Language split**: site content in English; conversations with the user in Portuguese. Keep the split.
