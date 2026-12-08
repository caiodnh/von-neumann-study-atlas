---
title: Subfactors & the Standard Invariant
subtitle: Intermediate lattices, principal graphs, and the character table of an inclusion
section: index-theory
order: 5
---

## Inclusions as the fundamental object

Given a finite-index inclusion $N\subset M$ of $\mathrm{II}_1$ factors, one can ask for the intermediate factors

$$
N \subset P \subset M.
$$

The set of such $P$ forms a lattice — the **intermediate lattice** — the direct analogue of the lattice of intermediate subgroups $H\le K\le G$. For an inclusion coming from a finite group $G$ and subgroup $H$ (via crossed products, $N = L(H) \subset L(G) = M$), this lattice recovers the subgroup lattice of $G$.

## The tower and the standard invariant

The Jones tower

$$
N \subset M \subset M_1 \subset M_2 \subset \cdots
$$

encodes the inclusion's representation-theoretic data. The inclusions $N' \cap M_k$ form a filtered algebra of "bimodule endomorphisms", and the limit object

$$
\mathcal{G}_{N,M} = \bigcup_{k} \; (N' \cap M_k)
$$

is the **standard invariant** (in modern language: a *semi-finite depth-2-like combinatorial object*, formalized as a planar algebra or a fusion category with a generator).

It plays precisely the role of the character table for the pair $(G,H)$:

| Pair of groups | Pair of factors |
| --- | --- |
| $G, H\le G$ | $N\subset M$ |
| $\mathrm{Rep}(G)$, restriction to $H$ | The $N$–$M$ bimodule category |
| Double cosets $H\backslash G / H$ | Even part of the standard invariant |
| Character table | Principal graph pair $(\Gamma_0, \Gamma_1)$ |

## Principal graphs

The combinatorics of $\mathcal{G}_{N,M}$ is summarized by two bipartite graphs — the **principal graphs** — which record how the simple $N$–$M$ and $M$–$M$ bimodules fuse with the generator. Their vertices have norms bounded by $\sqrt{[M:N]}$, which is why the index spectrum constrains the graphs so violently.

Famous examples:

- **Index 4** — the infinite family of $A_n$ ($D_n$, $E_6$, $E_8$ graphs), classified by Jones and Ocneanu. This is the "subgroup case".
- **$E_7$** at index $\approx 7.46$ — the Haagerup subfactor's cousin world.
- **Exotic subfactors** — index $3+\sqrt3 \approx 4.732$ (the Haagerup subfactor), index $5$ (the Asaeda–Haagerup subfactor), and the first exotic fusion category (Asaeda–Yasuda, Hafting–…), around index $5+\sqrt{11}+\sqrt{13}$.

## Planar algebras

Jones's later reformulation (1999): the standard invariant is an algebra of diagrams in the plane, composed by gluing — a **planar algebra**. Diagrammatic manipulation replaces long operator-algebraic computations, and connects directly to Temperley–Lieb, knot theory, and topological quantum field theory.

## References

### On Wikipedia

- [Subfactor](https://en.wikipedia.org/wiki/Subfactor)
- [Planar algebra](https://en.wikipedia.org/wiki/Planar_algebra)
- [Temperley–Lieb algebra](https://en.wikipedia.org/wiki/Temperley%E2%80%93Lieb_algebra)
- [Fusion category](https://en.wikipedia.org/wiki/Fusion_category)
- [Vaughan Jones](https://en.wikipedia.org/wiki/Vaughan_Jones), [Sorin Popa](https://en.wikipedia.org/wiki/Sorin_Popa), [Uffe Haagerup](https://en.wikipedia.org/wiki/Uffe_Haagerup)

### Books & papers

- **V. F. R. Jones & V. S. Sunder**, *Introduction to Subfactors* (Cambridge LMS 152, 1997)
- **F. Goodman, P. de la Harpe & V. F. R. Jones**, *Coxeter Graphs and Towers of Algebras* (Springer MSRI 14, 1989) — the $A$–$D$–$E$ world
- **D. E. Evans & Y. Kawahigashi**, *Quantum Symmetries on Operator Algebras* (Oxford, 1998)
- **S. Popa**, *Classification of Subfactors: The Reduction to Type $\mathrm{III}_1$* (Riv. Mat. Univ. Parma, 1994) and his *Subfactors and Galois theory* lecture notes (MSRI, 2001)
- **V. F. R. Jones**, *Planar algebras, I* (1999, arXiv:math/9909027) — the diagrammatic reformulation
