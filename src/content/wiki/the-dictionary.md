---
title: The Dictionary
subtitle: Finite groups ↔ von Neumann algebras — a working translation table
section: foundations
order: 1
---

The theory of finite factors and subfactors is, in a precise sense, the analogue of the representation theory of finite groups — but for algebras of operators on Hilbert spaces. This page is the dictionary we keep returning to.

## The correspondence

| Pair of groups | Pair of factors |
| --- | --- |
| Finite group $G$ | Factor $M$ (a von Neumann algebra with trivial center $Z(M)=\mathbb{C}$) |
| Representation $\rho:G\to U(V)$, $\dim V<\infty$ | Representation of $M$ on a Hilbert space $H$, via normal $*$-homomorphisms |
| Subgroup $H\le G$ | Subfactor $N\subset M$ |
| Characters $\chi$ | The normal trace / Murray–von Neumann dimension function |
| Group average (Haar measure) $\frac{1}{\lvert G\rvert}\sum_{g\in G}$ | The canonical trace $\tau$ on a $\mathrm{II}_1$ factor |
| Induced representation $\mathrm{Ind}_H^G$ | The basic construction $M_1=\langle M, e_N\rangle$ |
| Lagrange's theorem $\lvert G\rvert=\lvert H\rvert\,[G:H]$ | Jones's index theorem: $[M:N]$ is quantized below $4$ |
| Intermediate subgroups $H\le K\le G$ | Intermediate factors $N\subset P\subset M$ |
| The character table | The *standard invariant* of $N\subset M$ |

## Why the $\mathrm{II}_1$ factor feels like a finite group

A $\mathrm{II}_1$ factor $M$ carries a canonical faithful normal trace $\tau$ with $\tau(1)=1$. This trace plays exactly the role that averaging over the group plays in finite group theory:

$$
\tau(x) \quad\longleftrightarrow\quad \frac{1}{\lvert G\rvert}\sum_{g\in G} \rho(g).
$$

It gives us a notion of *dimension* for every Hilbert $M$-module, orthogonality, and a projection calculus — everything we quietly use when we decompose representations into irreducibles.

## Where the analogy becomes a theorem

The deep part is that the analogy is not merely poetic. Jones's index theorem (1983) showed that the "order ratio"

$$
[M:N], \qquad N\subset M \text{ a subfactor},
$$

obeys an exact quantization condition — the subfactor analogue of Lagrange's theorem — and the proof came with an invariant (the Jones tower, then the Jones polynomial) that revolutionized low-dimensional topology. See [The Jones Index](/wiki/jones-index/) and [Subfactors & the Standard Invariant](/wiki/subfactors-standard-invariant/).

## References

### On Wikipedia

- [Von Neumann algebra](https://en.wikipedia.org/wiki/Von_Neumann_algebra)
- [Subfactor](https://en.wikipedia.org/wiki/Subfactor)
- [Factor (mathematics)](https://en.wikipedia.org/wiki/Factor#Mathematics)
- [Operator algebra](https://en.wikipedia.org/wiki/Operator_algebra)
- [Hyperfinite type II factor](https://en.wikipedia.org/wiki/Hyperfinite_type_II_factor)

### Books

- **V. S. Sunder**, *An Invitation to von Neumann Algebras* (Springer GTM 127, 1987) — the best first contact with factors and traces
- **R. V. Kadison & J. R. Ringrose**, *Fundamentals of the Theory of Operator Algebras*, vols. I–II (Academic Press / AMS, 1983–86) — thorough, with exercises
- **M. Takesaki**, *Theory of Operator Algebras I* (Springer, 2002) — the professional reference
- **K. R. Davidson**, *C*-Algebras by Example* (Fields Institute, 1996) — helpful for context between $C^*$ and $W^*$ worlds
