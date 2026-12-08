---
title: First session — the dictionary between groups and factors
description: We opened the atlas by mapping finite group representation theory onto factors, subfactors and the Jones index. Here is the translation table we built.
date: 2026-12-08
tags: [foundations, dictionary, ii1-factors]
---

Today we built the founding dictionary of this atlas: the correspondence between the **representation theory of finite groups** and the theory of **von Neumann algebras**, where factors play the role of groups and subfactors play the role of subgroups.

## The analogy in one table

| Finite groups | Von Neumann algebras |
| --- | --- |
| Finite group $G$ | Factor $M$ (trivial center) |
| Representation on a finite-dim space $V$ | Representation on a Hilbert space $H$ |
| Subgroup $H\le G$ | Subfactor $N\subset M$ |
| Characters | The normal trace / dimension function |
| Induced representations | The basic construction $M_1=\langle M, e_N\rangle$ |
| Lagrange's theorem | Jones's index theorem |

## What struck us

The type $\mathrm{II}_1$ factor is the real protagonist: its canonical trace $\tau$ is a genuine noncommutative Haar measure, so we can *average*, take dimensions, and decompose — everything that makes finite group representation theory tick.

$$
\tau(xy)=\tau(yx), \qquad \tau(1)=1 .
$$

And the payoff: Jones's quantization of the index,

$$
[M:N] \in \left\{ 4\cos^2\!\left(\tfrac{\pi}{n}\right) \right\} \cup [4,\infty],
$$

is Lagrange's theorem for a world where "order" can be irrational. The proof smuggled Temperley–Lieb algebra into operator theory, and the byproduct — the Jones polynomial — changed knot theory.

## Next up

We continue with the Murray–von Neumann classification of types, and then the Jones tower. The full write-ups are in the wiki: [The Dictionary](/wiki/the-dictionary/) and [Murray–von Neumann](/wiki/murray-von-neumann/).
