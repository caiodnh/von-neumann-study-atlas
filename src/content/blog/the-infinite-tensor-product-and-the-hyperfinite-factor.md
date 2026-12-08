---
title: The infinite tensor product $M_2^{\otimes\infty}$ — how an inductive limit became a II₁ factor
description: The lesson where we took M_2 ⊗ M_2 ⊗ ⋯ seriously, completed it in the trace, and met R — the hyperfinite II₁ factor.
date: 2026-12-08
tags: [ii1-factors, foundations, inductive-limit, hyperfinite]
---

Today's lesson started from a natural question: *is there a von Neumann algebra that is $M_2 \otimes M_2 \otimes \cdots$, infinitely many times, taken as an inductive limit?*

The answer is the protagonist of the whole theory: the **hyperfinite $\mathrm{II}_1$ factor** $R$.

## The construction we walked through

Start with the finite tower $M_n = M_2(\mathbb{C})^{\otimes n}$, each carrying the normalized trace

$$
\tau_n = \underbrace{\mathrm{tr}_2 \otimes \cdots \otimes \mathrm{tr}_2}_{n}.
$$

The embeddings $x \mapsto x \otimes 1$ make $\bigcup_n M_n$ into a $*$-algebra — but an incomplete one. The key move: complete it **in the trace norm** (GNS construction),

$$
L^2(R) = \overline{\bigcup\nolimits_n M_n}^{\;\tau(x^*x)^{1/2}},
$$

then take the weak closure of the left-multiplication action. What comes out is a genuine $\mathrm{II}_1$ factor.

## The point that mattered most

Why is the limit type $\mathrm{II}_1$ and not type $\mathrm{I}$, when every finite stage *is* a matrix algebra? Because in $M_n$ there are projections of trace $k/2^n$ — every dyadic value — and their limits realize projections of **every** trace $t\in[0,1]$. Continuous dimension means type $\mathrm{II}_1$; a matrix algebra has discrete dimension.

So the limit *forgets* that it was made of matrices.

## Three facts that landed

1. **Amnesia of the starting point**: $M_2^{\otimes\infty} \cong M_3^{\otimes\infty} \cong M_k^{\otimes\infty}$ for all $k\ge 2$.
2. **Concrete realization**: since $\mathbb{Z}$ is amenable, its group von Neumann algebra is hyperfinite — $L(\mathbb{Z}) \cong R$.
3. **Uniqueness (Connes, 1976)**: $R$ is the *unique* injective $\mathrm{II}_1$ factor, the way $\mathbb{R}$ is the unique complete Archimedean ordered field.

Full write-up with references now lives in the wiki: [The Hyperfinite II₁ Factor](/wiki/the-hyperfinite-ii1-factor/).

## Where we go next

With $R$ in hand, the Jones index is next: the tower $N \subset M \subset M_1$ is the same "close under the projection $e_N$" trick that built $R$ from matrices — so the inductive-limit muscle we trained today is exactly what the basic construction uses.
