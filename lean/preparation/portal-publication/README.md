# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Phuc’s conjecture on the exact leading constant of OEIS A082489

## Original statement

    For each natural number $n\ge 0$, define the sequence OEIS A082489 by
    $$a_n=\sum_{k=0}^{n}\prod_{j=0}^{4}\binom{n+jk}{k}.$$
    
    Put
    $$P(d)=(d-1)^5-3125d^4,$$
    $$Q(d)=-72d^4+225344d^3+49360d^2+561d-193,\qquad
    C(d)=\frac{\sqrt{Q(d)/\pi^4}}{100}.$$
    
    Prove that there is a unique real number $d>1$ with $P(d)=0$. For every such $d$, prove that $C(d)>0$ and
    $$\lim_{n\to\infty}\frac{n^2a_n}{d^n}=C(d).$$
    
    This gives the exact positive constant in the asymptotic formula $a_n\sim C(d)d^n/n^2$ conjectured by Le Duy Phuc.

## Source or original work

    Le Duy Phuc, OEIS A082489, 27 November 2026, FORMULA, exact constant in the asymptotic formula of 23 September 2013.

## Definitions and assumptions

    The indices $n,k,j$ are natural numbers. The inner product runs over $j=0,1,2,3,4$, and the summation includes $k=0$ and $k=n$. The limit is along the natural numbers. The square root is the nonnegative real square root.
