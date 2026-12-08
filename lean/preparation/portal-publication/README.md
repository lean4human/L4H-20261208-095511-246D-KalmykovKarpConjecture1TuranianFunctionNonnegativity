# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kalmykov–Karp Conjecture 1 on Nonnegativity of the Generalized Hypergeometric Turanian

## Original statement

    For vectors $\mathbf a$ and $\mathbf b$ as in the assumptions, define the shifted Gamma-normalized hypergeometric function by equation (10).
    
    $$
    f(\mu;x)=\sum_{n=0}^{\infty}
     \frac{\prod_{i=1}^{p}\Gamma(a_i+\mu+n)}{\prod_{j=1}^{q}\Gamma(b_j+\mu+n)}
     \frac{x^n}{n!}.
    $$
    
    Does the generalized Turanian of equation (9) satisfy the following inequality for every such $\mathbf a,\mathbf b$ and all real $\mu\ge 1$ and $\alpha,\beta,x\ge 0$?
    
    $$
    \Delta_f(\alpha,\beta;x)
    =f(\mu+\alpha;x)f(\mu+\beta;x)-f(\mu;x)f(\mu+\alpha+\beta;x)
    \ge 0.
    $$

## Source or original work

    S. I. Kalmykov and D. B. Karp, Log-concavity and Turán-type inequalities for the generalized hypergeometric function. arXiv:1611.06724v1 (21 November 2016), §3, Conjecture 1 (p. 6), extending the first conclusion of Theorem 3 (p. 5) under (13), with (9) and (10) on p. 5. Journal version: Analysis Mathematica 43(4) (2017), 567–580, DOI 10.1007/s10476-017-0503-z.

## Definitions and assumptions

    Let $p,q$ be integers with $1\le p\le q$, and let $\mathbf a=(a_1,\ldots,a_p)$ and $\mathbf b=(b_1,\ldots,b_q)$ have strictly positive real entries. Write $e_k(\mathbf c)$ for the elementary symmetric polynomial of degree $k$ in the entries of $\mathbf c$, with $e_0(\mathbf c)=1$. Assume the consecutive inequalities of (13).
    
    $$
    \frac{e_{q-j}(\mathbf b)}{e_{p-j}(\mathbf a)}
    \le \frac{e_{q-j-1}(\mathbf b)}{e_{p-j-1}(\mathbf a)}
    \qquad (j=0,\ldots,p-1).
    $$
    
    Section 2 (p. 2) uses a nonempty shifted numerator vector. This formulation takes that convention in §3, where the unshifted vectors are empty. The bound $\alpha\le\beta+1$ in Theorem 3 is attached to its Taylor coefficient conclusion.
