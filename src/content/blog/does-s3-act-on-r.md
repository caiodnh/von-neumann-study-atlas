---
title: Does $S_3$ act on $R$? Three flavours of symmetry on the hyperfinite factor
description: The lesson where we asked whether the symmetric group on three letters acts on the hyperfinite II1 factor — and found Lagrange's theorem waiting inside the answer.
date: 2026-12-08
tags: [ii1-factors, group-actions, crossed-products, subfactors]
---

Last session we built $R$ from $M_2^{\otimes\infty}$. Today's question came straight from that: **does the symmetric group $S_3$ act on $R$?**

The answer is *yes, in at least three inequivalent ways* — and one of them hands us Lagrange's theorem inside the algebra.

## Flavour 1: the inner action

Automorphisms of $M_2$ are all inner (Skolem–Noether), so $\mathrm{Aut}(M_2) = \mathrm{PU}(2) \cong SO(3)$. And $S_3$ is the dihedral group $D_3$ — the symmetries of a triangle — sitting right inside $SO(3)$. Using $R \cong M_2 \otimes R$:

$$
\sigma_g(x \otimes y) = \alpha_g(x) \otimes y .
$$

The $\alpha_g$ are implemented by unitaries *inside* $R$: an **inner** action, respectable but algebraically quiet.

## Flavour 2: the Bernoulli shift

Index the tensor product by the group elements themselves, $\bigotimes_{h\in S_3}(M_2,\mathrm{tr}_2) \cong R$, and let $S_3$ permute the coordinates by left translation:

$$
\sigma_g\!\left(\bigotimes_h x_h\right) = \bigotimes_h x_{g^{-1}h}.
$$

A faithful, **properly outer** action — the direct descendant of $S_3$ acting on its own probability space, and the prototype of Popa's group-measure-space constructions.

## Flavour 3: crossed products and the index-$6$ subfactor

Trace-preserving means the crossed product $R \rtimes S_3$ is tracial, injective, and finite — hence:

$$
R \rtimes S_3 \cong R .
$$

But the real payoff is the fixed-point algebra $R^{S_3}$: a $\mathrm{II}_1$ **subfactor** with

$$
[R : R^{S_3}] = |S_3| = 6 .
$$

That is Lagrange's theorem realized inside $R$ — the group-type subfactor of our dictionary, whose standard invariant encodes $\mathrm{Rep}(S_3)$.

## Next: the spectrum of legal indices

$6$ is legal. But which numbers can $[M:N]$ be at all? The Jones index theorem answers — $\{4\cos^2(\pi/n)\} \cup [4,\infty]$ — and the answer is far stranger than "just $|G|$ values". That is next session. The write-up is already live: [Finite Group Actions on $R$](/wiki/finite-group-actions-on-r/).
