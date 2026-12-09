# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chardine’s Problem 9.2 on improving the factor-two bound for witnessed up-steps

## Original statement

    Let $u_0,\ldots,u_N$ be a finite integer walk with unit steps. An earlier time $s<t$ witnesses step $t$ if
    $$
    u_t=u_s+1 \quad\text{and}\quad \sum_{i=s}^{t-1}(u_i-u_s)=-1.
    $$
    Let $W$ count the up-steps with at least one witness and let $D$ count all down-steps, with step indices $0\le t<N$. Count a witnessed up-step once, regardless of how many witnesses it has.
    
    Prove that there is a real constant $c<2$ such that $W\le cD$ for every such walk.

## Source or original work

    Clément Chardine, Recamán’s sequence at high altitude, arXiv:2612.03291v1 (2 December 2026), DOI 10.48550/arXiv.2612.03291. §9, Problem 9.2, p. 11. Definition 3.1 on p. 4 defines witnesses, and the opening of §7 on p. 9 defines the counts for arbitrary walks. Page numbers agree with the PDF.

## Definitions and assumptions

    Each increment is $+1$ or $-1$. The length $N$ is any nonnegative integer and the starting height $u_0$ is any integer. The steps may be chosen freely.
