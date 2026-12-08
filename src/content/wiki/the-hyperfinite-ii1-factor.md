---
title: The Hyperfinite II₁ Factor
subtitle: $M_2 \otimes M_2 \otimes \cdots$ — the inductive limit that became the most important factor
section: foundations
order: 3
---

Take infinitely many copies of the two-by-two matrices:

$$
M_2(\mathbb{C}) \otimes M_2(\mathbb{C}) \otimes M_2(\mathbb{C}) \otimes \cdots
$$

Interpreted naively this is just a big algebra. Interpreted as a **trace-preserving inductive limit** and then closed weakly, it produces $R$ — the **hyperfinite $\mathrm{II}_1$ factor** (Murray–von Neumann, 1943), the single most important object in the theory.

## The construction, carefully

**Step 1 — the finite tower.** Let $M_n = M_2(\mathbb{C})^{\otimes n}$ with the normalized trace

$$
\tau_n = \underbrace{\mathrm{tr}_2 \otimes \cdots \otimes \mathrm{tr}_2}_{n}, \qquad \mathrm{tr}_2 = \tfrac{1}{2}\,\mathrm{Tr}.
$$

**Step 2 — the algebraic inductive limit.** Embed $M_n \hookrightarrow M_{n+1}$ by $x \mapsto x\otimes 1$. The union

$$
\mathcal{A} = \bigcup_n M_n
$$

is a $*$-algebra — the algebraic infinite tensor product — but it is **not complete**: its elements are finite tensors, and the interesting limits are missing.

**Step 3 — the trace completion.** The traces $\tau_n$ are compatible, so $\tau := \lim_n \tau_n$ is a faithful tracial state on $\mathcal{A}$. Complete in the GNS norm:

$$
L^2(R,\tau) = \overline{\mathcal{A}}^{\;\|x\|_{2} = \tau(x^*x)^{1/2}} ,
$$

and take the weak closure of $\mathcal{A}$ acting by left multiplication:

$$
R = \mathcal{A}'' \subset \mathcal{B}(L^2(R,\tau)).
$$

**Step 4 — what we get.** $R$ is a factor of type $\mathrm{II}_1$ with trace $\tau$.

## Why it is $\mathrm{II}_1$ and not $\mathrm{I}$

The whole surprise is here: $R$ is "built from matrices", yet it is not a matrix algebra. The reason is the trace.

Inside $M_n$ there are projections of trace $k/2^n$ for every $0\le k\le 2^n$ — dyadic values. Taking norms-limiting sequences of such projections, one constructs projections in $R$ of trace **any** $t\in[0,1]$. The dimension function is continuous, and a von Neumann algebra with a trace and continuously many projection-traces is exactly type $\mathrm{II}_1$.

If $R$ were $\mathrm{I}_N$ for some $N$, its projection traces would be the discrete set $\{0,\frac1N,\dots,1\}$ — contradiction.

(The center is trivial for a different reason: elements of $\mathcal{A}$ that approximately commute with everything have trace-norm close to $\tau(x)\cdot 1$, by a uniform approximation argument — matrices mix everything up.)

## The remarkable properties

**Forget which algebra you started from.** The same construction with $M_3$, $M_4$, … gives the *same* factor:

$$
M_2^{\otimes\infty} \cong M_3^{\otimes\infty} \cong M_k^{\otimes\infty}, \qquad k \ge 2.
$$

**Concrete realizations.** For any amenable group $G$, the group von Neumann algebra is injective, hence hyperfinite. In particular

$$
L(\mathbb{Z}) \cong R.
$$

So $R$ is simultaneously an infinite tensor product of matrices and the group von Neumann algebra of the integers — the atlas in miniature.

**Uniqueness (Connes, 1976).** $R$ is the *unique* injective $\mathrm{II}_1$ factor: every hyperfinite/injective/amenable $\mathrm{II}_1$ factor is isomorphic to $R$. Like $\mathbb{R}$ among Archimedean complete ordered fields, the construction has no choices in it.

**Why the atlas needs $R$.** It is the base camp of the classification program: rigidity results (Popa) are all statements of the form *"this exotic factor is NOT $R$"*; group-measure-space constructions land near it; and the infinite tensor product trick behind its construction — comparing an object to its own tensor with a matrix algebra — is exactly what the basic construction of [subfactor theory](/wiki/subfactors-standard-invariant/) generalizes.

## References

### On Wikipedia

- [Hyperfinite type II factor](https://en.wikipedia.org/wiki/Hyperfinite_type_II_factor) — this exact construction
- [Von Neumann algebra](https://en.wikipedia.org/wiki/Von_Neumann_algebra) — the type classification context
- [Factor (mathematics)](https://en.wikipedia.org/wiki/Factor#Mathematics)
- [Alain Connes](https://en.wikipedia.org/wiki/Alain_Connes) — the uniqueness/injectivity theorem

### Books & papers

- **V. S. Sunder**, *An Invitation to von Neumann Algebras* (Springer GTM 127, 1987), Ch. 1 — builds $R$ almost exactly this way
- **M. Takesaki**, *Theory of Operator Algebras I* (Springer, 2002), Ch. V — the infinite tensor product and injectivity in full
- **F. J. Murray & J. von Neumann**, *On Rings of Operators IV*, Ann. of Math. **44** (1943), 726–800 — where $R$ was born
- **A. Connes**, *Classification of injective factors*, Ann. of Math. **104** (1976), 73–115 — the uniqueness theorem
