# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sun–Luo–Ye Conjecture 3.1 on the arithmetic–geometric mean inequality for projection matrices

## Original statement

    Let $S_n$ be the set of all permutations of $\{1,\ldots,n\}$. Does the following inequality hold for every such family of projections?
    
    $$
    \frac{1}{n!}\sum_{\sigma\in S_n}P_{\sigma(n)}P_{\sigma(n-1)}\cdots P_{\sigma(1)}
    \preceq
    \left(\frac{1}{n}\sum_{i=1}^{n}P_i\right)^n.
    $$
    
    The product for $\sigma$ has $P_{\sigma(1)}$ as its rightmost factor. Here $X\preceq Y$ means that $Y-X$ is positive semidefinite.

## Source or original work

    Ruoyu Sun, Zhi-Quan Luo, and Yinyu Ye, On the Efficiency of Random Permutation for ADMM and Coordinate Descent, arXiv:1503.06387v3 (1 January 2019). §3.3, Conjecture 3.1, equation (37), PDF p. 20. The semidefinite order is defined in §1.3, p. 7.

## Definitions and assumptions

    Let $n\ge 1$ be an integer and $N$ the common matrix dimension. For each $1\le i\le n$, let $P_i\in\mathbb{R}^{N\times N}$ be an orthogonal projection, so $P_i^\top=P_i$ and $P_i^2=P_i$.
