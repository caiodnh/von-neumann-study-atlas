# Von Neumann Algebras — A Study Atlas

The content domain of a bilingual study project (site in English, sessions with Carol in Portuguese): a **wiki** that keeps the refined, stable write-ups and a **blog** that records raw daily study sessions.

## Language

### Site structure

**Wiki entry**:
A stable, refined page of the atlas: a settled topic, written in English with LaTeX, living in the wiki. The unit of lasting knowledge.
_Avoid_: article, doc, note

**Post**:
A dated blog entry recording one study session — what was studied, key definitions, the formulas that carried the day. Raw by design; content that stabilizes graduates into a **Wiki entry**.
_Avoid_: article, daily note

**Study session**:
One working meeting with Carol that produces exactly one **Post** and possibly wiki upgrades. The atomic unit of work in this project.

**Section**:
One of the four thematic groups a **Wiki entry** belongs to: *Foundations*, *Index Theory*, *Connections*, *People & History*.
_Avoid_: category, area

**Tag**:
A thematic label on a **Post** (e.g. `subfactors`, `ii1-factors`), used for chronological filtering. Tags do not exist on wiki entries.

**Ship's log**:
The informal name of the blog — the chronological record, in contrast to the atlas (**wiki**).

**Queue**:
The topics collection (`src/content/topics/`) — the living steering list of what to study next. Each topic carries a `status` (**active**, **queued**, **done**); the queue is reworked every **Study session**.
_Avoid_: backlog, roadmap

**References section**:
The mandatory final section of every **Wiki entry**: an *On Wikipedia* block and a *Books & papers* block. See `docs/agents/content-workflow.md` for the full policy.
_Avoid_: bibliography (reserved for the master page)

**Verified link**:
A Wikipedia link checked against the MediaWiki API before being cited. A title flagged missing gets no link — the nearest existing page is used and the gap is noted.
_Avoid_: checked link

### Mathematics (the domain being studied)

**Factor**:
A von Neumann algebra with trivial center; the indecomposable building block, analogue of a finite group. See the wiki entry *The Dictionary*.

**Subfactor**:
An inclusion of factors $N \subset M$; the analogue of a subgroup.

**Index**:
$[M:N]$, the Jones index — the analogue of $[G:H]$, quantized by the index theorem.

**Standard invariant**:
The combinatorial object (tower limits, principal graphs, planar algebra) that plays the role of the character table of an inclusion $N \subset M$.
