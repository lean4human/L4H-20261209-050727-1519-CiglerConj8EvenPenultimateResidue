# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture 8 on the degree and Bernoulli leading coefficient for residue k − 1

## Original statement

    For every integer $k\ge 3$, does there exist a polynomial $p_k\in\mathbb{Q}[X]$ such that
    
    $$
    p_k(n)=(-1)^{n\binom{k}{2}+\binom{k+2}{2}} D_{2k,0}(kn+k-1)
    $$
    
    for every integer $n\ge 0$, with exact degree $3(k-2)$ and leading coefficient
    
    $$
    -\frac{B_{2k-4}}{(2k-4)!}(2k)^{2k-4}.
    $$

## Source or original work

    Johann Cigler. Some experimental observations about Hankel determinants of convolution powers of Catalan numbers. arXiv:2308.07642v2 (2023). DOI 10.48550/arXiv.2308.07642. §2.1, Conjecture 8, equations (23) and (24), p. 6. Definitions in §1, equations (1) and (2), p. 1.

## Definitions and assumptions

    For integers $r\ge 1$ and $j\ge 0$, let $C_{r,j}$ be the coefficient of $x^j$ in the $r$th power of the Catalan generating series. Equation (1) gives
    
    $$
    C_{r,j}=\frac{r}{2j+r}\binom{2j+r}{j}.
    $$
    
    For an integer $N\ge 0$, use the unshifted Hankel determinant
    
    $$
    D_{r,0}(N)=\det\bigl(C_{r,i+j}\bigr)_{0\le i,j<N},\qquad D_{r,0}(0)=1.
    $$
    
    The even-index Bernoulli numbers follow the convention
    
    $$
    (B_{2s})_{s\ge 0}=\left(1,\frac16,-\frac1{30},\frac1{42},-\frac1{30},\ldots\right).
    $$
