---
title: Murray–von Neumann & the Classification of Types
subtitle: Factors, dimension functions, and the landscape of operator algebras
section: foundations
order: 2
---

## What is a factor?

A **von Neumann algebra** $M$ is a $*$-subalgebra of $\mathcal{B}(H)$ closed under the adjoint and equal to its double commutant:

$$
M = M''.
$$

Its **center** is $Z(M) = M \cap M'$. A von Neumann algebra with trivial center, $Z(M)=\mathbb{C}$, is a **factor**. Factors are the indecomposable building blocks of the theory — the analogue of irreducible objects.

## The dimension function

Murray and von Neumann (1936, *Trans. Amer. Math. Soc.*) discovered that projections in a factor can be compared by an equivalence relation — two projections $p,q$ are (Murray–von Neumann) equivalent when there exists $v\in M$ with

$$
p = v^*v, \qquad q = vv^*.
$$

In a factor, this induces an honest order, and one obtains a **dimension function** on projections. The possible ranges of this function produce the famous classification:

| Type | Dimension range | Flavour |
| --- | --- | --- |
| $\mathrm{I}_n$ | $\{0,\dots,n\}$ | Matrix algebras $M_n(\mathbb{C})$ — the "finite group" case |
| $\mathrm{I}_\infty$ | $\{0,1,2,\dots\}$ | $\mathcal{B}(H)$ |
| $\mathrm{II}_1$ | $[0,1]$ continuous | Continuous dimension, finite total mass — the closest analogue of a finite group |
| $\mathrm{II}_\infty$ | $[0,\infty]$ | Continuous dimension, infinite mass |
| $\mathrm{III}$ | $\{0,\infty\}$ | No trace at all — pure noncommutative probability |

## The $\mathrm{II}_1$ factor

The type $\mathrm{II}_1$ factor is the star of subfactor theory. It admits a **faithful normal tracial state** $\tau$:

$$
\tau(xy) = \tau(yx), \qquad \tau(1)=1, \qquad \tau(a^*a)\ge 0.
$$

This trace is the noncommutative Haar measure: it lets us average, take dimensions, and build the standard representation on $L^2(M,\tau)$.

> The hyperfinite $\mathrm{II}_1$ factor $R$ — the weak closure of the infinite tensor product of matrix algebras — plays the role that "the" universal object plays in other theories. Murray and von Neumann already constructed it.

## Connes's contribution

Alain Connes classified the injective factors (1976): every injective factor is hyperfinite. His 1981–85 work organized type $\mathrm{III}$ factors into subclasses ($\mathrm{III}_\lambda$, $0\le\lambda\le 1$) via the flow of weights, and introduced invariants (the $\mathrm{S}$-invariant, $\tau$-invariant) that shaped the modern classification program.
