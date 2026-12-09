# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Aceska–Kaczanowski Conjecture 41 on the Welch bound for dual frames

## Original statement

    For a frame $F=(f_i)_{i=1}^k$ and a dual frame $G=(g_i)_{i=1}^k$, write $\operatorname{Gr}(F,G)$ for the matrix with entries $\langle f_i,g_j\rangle$. Does every such pair satisfy
    $$
    \mu(\operatorname{Gr}(F,G))
    =\max_{1\le i,j\le k,\ i\ne j}|\langle f_i,g_j\rangle|
    \;\ge\; \sqrt{\frac{nk-n^2}{k^2(k-1)}}\,?
    $$

## Source or original work

    Roza Aceska and McKenna Kaczanowski, Cross-Frame Potential, arXiv:2205.05613v3 (2022), journal DOI 10.1080/01630563.2022.2128818. arXiv:2205.05613v3, §4.2, printed and PDF p. 17, Conjecture 41, equation (21).

## Definitions and assumptions

    The space is $\mathbb R^n$ or $\mathbb C^n$, with $k\ge n$ and $k\ge 2$ so that the maximum is over a nonempty set. The families $F$ and $G$ both span the space and satisfy the dual reconstruction identities
    $$
    x=\sum_{i=1}^k\langle x,g_i\rangle f_i=\sum_{i=1}^k\langle x,f_i\rangle g_i
    $$
    for every $x$, with inner products written in the convention linear in the first argument.
