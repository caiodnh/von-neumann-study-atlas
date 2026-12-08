---
title: Finite Group Actions on $R$
subtitle: Does $S_3$ act on the hyperfinite factor? Yes — three ways, and one of them is Lagrange's theorem in the flesh
section: foundations
order: 4
---

The hyperfinite $\mathrm{II}_1$ factor $R$ is so "roomy" that any countable group acts on it — and for the smallest non-abelian example, $S_3$, one can see *three inequivalent flavours* of action. Each one opens a different door in the theory.

## Flavour 1 — the inner action

Automorphisms of $M_2$: by Skolem–Noether, every automorphism is inner, so

$$
\mathrm{Aut}(M_2) = \mathrm{PU}(2) \cong SO(3) .
$$

The symmetric group $S_3$ is exactly the symmetry group of a triangle: $S_3 \cong D_3$, the dihedral group, embedded in $SO(3)$. Since $R \cong M_2 \otimes R$ (matrix absorption), define for $g \in S_3$:

$$
\sigma_g(x \otimes y) = \alpha_g(x) \otimes y, \qquad \alpha_g \in \mathrm{Aut}(M_2).
$$

Skolem–Noether hands us unitaries $U_g \in M_2 \subset R$ implementing $\alpha_g$ — so this action is **inner**: $\sigma_g = \mathrm{Ad}_{U_g}$, conjugation by elements of the algebra itself. Inner actions are "already inside" and produce no new algebraic phenomena.

## Flavour 2 — the Bernoulli shift action

Index the infinite tensor product by the group itself:

$$
\bigotimes_{h \in S_3} (M_2, \mathrm{tr}_2) \;\cong\; R ,
$$

and let $S_3$ act by permuting coordinates via left translation:

$$
\sigma_g\!\left(\bigotimes_{h} x_h\right) = \bigotimes_{h} x_{g^{-1}h}.
$$

This is the **Bernoulli shift** of $S_3$ — the direct operator-algebra analogue of $S_3$ acting on its own probability space $(S_3, \text{uniform})$. The action is faithful and **properly outer** (no fixed unitary conjugations), and it is the prototype of Popa's group-measure-space constructions.

## Flavour 3 — crossed products, fixed points, and Lagrange

Both actions above preserve the trace $\tau$. That makes the **crossed product** $R \rtimes S_3$ a tracial von Neumann algebra, and since $S_3$ is finite (amenable), crossed-product theory gives:

$$
R \rtimes S_3 \;\text{is injective } \mathrm{II}_1 \;\Longrightarrow\; R \rtimes S_3 \cong R .
$$

$R$ *absorbs its own crossed product* — the matrix-absorption trick from its construction, replayed with symmetry.

Now the treasure. The fixed-point algebra

$$
R^{S_3} = \{x \in R : \sigma_g(x) = x \text{ for all } g\}
$$

is a $\mathrm{II}_1$ **subfactor** of $R$, and the trace computation

$$
\mathrm{Tr}_{\text{matrix}} = \sum_{g \in S_3} \tau(\cdots)
$$

shows the index is exactly the group order:

$$
[R : R^{S_3}] = |S_3| = 6 .
$$

**This is Lagrange's theorem happening inside $R$** — the "group-type" subfactor from [The Dictionary](/wiki/the-dictionary/). Via crossed-product duality, its standard invariant encodes the representation data of $S_3$: the character table is the standard invariant, exactly as promised.

## Why this matters next

The inclusion $R^{S_3} \subset R$ has index $6$ — a perfectly legal value. The next lesson in the atlas, [The Jones Index](/wiki/jones-index/), asks the general question: *which values can $[M:N]$ take?* — and the answer $\{4\cos^2(\pi/n)\} \cup [4,\infty]$ shows how restrictive (and how surprising) the spectrum is. Every finite-group action on $R$ produces indices $|G|$; the exotic values beyond $4$ are where subfactors stop being group theory.

## References

### On Wikipedia

- [Crossed product](https://en.wikipedia.org/wiki/Crossed_product) — the algebraic construction; the von Neumann version is its closure
- [Inner automorphism](https://en.wikipedia.org/wiki/Inner_automorphism) and [Skolem–Noether theorem](https://en.wikipedia.org/wiki/Skolem%E2%80%93Noether_theorem)
- [Dihedral group](https://en.wikipedia.org/wiki/Dihedral_group) ($S_3 \cong D_3$) · [Symmetric group](https://en.wikipedia.org/wiki/Symmetric_group)
- [3D rotation group](https://en.wikipedia.org/wiki/3D_rotation_group) — where $\mathrm{PU}(2) \cong SO(3)$ lives
- [Bernoulli scheme](https://en.wikipedia.org/wiki/Bernoulli_scheme) — the measure-space ancestor of the shift action
- [Hyperfinite type II factor](https://en.wikipedia.org/wiki/Hyperfinite_type_II_factor)

### Books & papers

- **V. S. Sunder**, *An Invitation to von Neumann Algebras* (Springer GTM 127, 1987) — matrix absorption $M_k \otimes R \cong R$
- **M. Takesaki**, *Theory of Operator Algebras II* (Springer, 2003) — crossed products and duality in full
- **S. Popa**, *Subfactors and Galois theory* — MSRI notes, 2001; the properly-outer/free dichotomy and the index of fixed-point inclusions
- **D. Bisch**, *A note on intermediate subfactors* — the lattice side of finite-index inclusions
