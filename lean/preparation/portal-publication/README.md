# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s parity and modulo-four conjectures for the Jacobi theta generating equation (OEIS A379764)

## Original statement

    Prove that the normalized generating equation below has a solution $A(x)\in\mathbb{Q}[[x]]$. For every normalized solution, write $a(n)=[x^n]A(x)$. Prove that for each integer $n>0$, $a(n)$ is the image of an integer $m$ in $\mathbb{Q}$ and that this integer satisfies both conjectures.
    
    1. $m$ is odd if and only if $n$ is a perfect square.
    2. $m\equiv(-1)^{n-1}\pmod 4$ if and only if $n$ is a perfect square. If $n$ is a nonsquare, then $4\mid m$.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A379764. Both conjectures are in COMMENTS. The entry title and FORMULA (1) give the generating equation, and OFFSET and EXAMPLE specify the initial term.

## Definitions and assumptions

    The normalization is $[x^0]A(x)=0$ and $[x^1]A(x)=1$. Define the Jacobi theta series and the summand by
    $$\theta_4(x)=\sum_{j\in\mathbb{Z}}(-x)^{j^2},\qquad S_j(A)=\bigl(4^j A(x)^j-4A(x)\bigr)^{j+1}.$$
    The integer powers in $S_j(A)$ are taken in the field of rational Laurent series $\mathbb{Q}((x))$. Read the bilateral equation coefficientwise. For every $N,K\in\mathbb{N}$ with $K\ge N+1$, require
    $$\sum_{j=-K}^{K}[x^N]S_j(A)=2[x^N]\theta_4(x).$$
