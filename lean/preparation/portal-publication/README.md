# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Girard–Plagne conjecture on the fixed-support Davenport limit of integer boxes

## Original statement

    For positive integers $d$ and $m$, let $B_{d,m}=[-m,m]^d\cap\mathbb Z^d$. Let $A_{d,m}$ be the set of lengths of minimal zero-sum sequences over $B_{d,m}$ that use exactly $d+1$ distinct vectors.
    
    Prove that for every positive integer $d$, the set $A_{d,m}$ is nonempty and bounded above for every positive integer $m$, and that, writing $D^{(d+1)}(B_{d,m})=\max A_{d,m}$, the limit
    $$
    \lim_{m\to\infty}\frac{D^{(d+1)}(B_{d,m})}{m^d}
    $$
    exists in $\mathbb R$.

## Source or original work

    Benjamin Girard and Alain Plagne, The Davenport constant of low-dimensional boxes, arXiv:2610.16562v1 (12 October 2026). DOI 10.48550/arXiv.2610.16562. §2, final paragraph, printed and PDF p. 4, immediately after Theorem 5.

## Definitions and assumptions

    A sequence is finite, and repeated vectors each count toward its length. A minimal zero-sum sequence is nonempty, has vector sum zero, and has no nonempty proper subsequence with sum zero. The radius tends to infinity through positive integers.
