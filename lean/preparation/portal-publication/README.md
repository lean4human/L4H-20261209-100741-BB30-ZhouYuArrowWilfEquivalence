# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Arrow-Wilf equivalence of (12; 3 → 3) and (23; 1 → 1)

## Original statement

    For a positive integer $n$, let $S_n(\alpha)$ be the set of permutations of $[n]=\{1,\ldots,n\}$ that avoid the arrow pattern $\alpha$. Are $(12;3\to3)$ and $(23;1\to1)$ arrow-Wilf-equivalent? In other words, does
    $$
    \bigl|S_n(12;3\to3)\bigr|=\bigl|S_n(23;1\to1)\bigr|
    $$
    hold for every integer $n\ge1$?

## Source or original work

    Robin D.P. Zhou and Xinyang Yu, “Arrow-Wilf equivalences and enumerative results for short arrow patterns,” arXiv:2609.29392v1, 24 September 2026. §7, p. 17, third paragraph, beginning “We also record an intriguing observation.” The inverse Foata transformation and arrow-pattern containment are defined in §1, pp. 1–3.

## Definitions and assumptions

    Write $\pi$ in one-line notation. Cut the word immediately before each left-to-right maximum and read each block as a cycle, with its last entry mapping back to its first. This defines $\widehat{\pi}=\theta^{-1}(\pi)$, the inverse of Foata's first fundamental transformation.
    
    The pattern $(12;3\to3)$ occurs if there are values $x_1<x_2<x_3$ in $\pi$ such that $(x_1,x_2)$ occurs as a subsequence of the one-line word and $\widehat{\pi}(x_3)=x_3$. The pattern $(23;1\to1)$ occurs if there are values $x_1<x_2<x_3$ in $\pi$ such that $(x_2,x_3)$ occurs as a subsequence and $\widehat{\pi}(x_1)=x_1$. A permutation avoids a pattern if it has no occurrence of that pattern.
