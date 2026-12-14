# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 691 on a criterion for Behrend sequences

## Original statement

    Let $A\subseteq\mathbb{Z}_{>0}$, and let $M_A$ be the set of positive multiples of members of $A$.
    
    $$M_A=\{n\in\mathbb{Z}_{>0}: a\mid n \text{ for some } a\in A\}.$$
    
    The set $A$ is called a Behrend sequence if $M_A$ has natural density one, meaning that along positive integers $x$,
    
    $$\lim_{x\to\infty}\frac{\lvert M_A\cap\{1,\ldots,x\}\rvert}{x}=1.$$
    
    Show that $A$ is a Behrend sequence if and only if $A$ meets at least one level of every admissible family $(\ell_k,S_k)_{k\ge 0}$ defined below. In other words, $A\cap\bigcup_{k\ge 0}S_k\ne\varnothing$ holds for every such family.

## Source or original work

    Paul Erdős, Some unconventional problems in number theory, Astérisque 61 (1979), printed page 77 after equation (4). The explicit divisor-closed criterion is given in Theorem 1.1 and Definition 1.2 of the version 1 preprint by Will Howe, Grant Huffman, Jensen Kohlmeyer and Liam Kruer.

## Definitions and assumptions

    List the primes as $p_1<p_2<\cdots$. For a positive integer $n$, let $v_p(n)$ be the exponent of $p$ in $n$. For $j\ge 0$, define the projection onto the first $j$ primes by
    
    $$\pi_j(n)=\prod_{i=1}^{j}p_i^{v_{p_i}(n)}.$$
    
    For $0\le r\le s$, let $H_{r,s}$ be the set of positive integers whose prime factors are among the $p_i$ with $r<i\le s$, and put
    
    $$Q_{r,s}=\prod_{r<i\le s}\left(1-\frac{1}{p_i}\right).$$
    
    The integer $1$ belongs to every $H_{r,s}$, and an empty product equals $1$.
    
    An admissible family consists of cutoffs $0\le\ell_0<\ell_1<\cdots$ and finite sets $S_k$ of positive integers indexed by $k\ge 0$, with $S_0=\{1\}$. At every level $k\ge1$ the following conditions hold.
    
    1. The set $S_k$ is closed under taking positive divisors and satisfies $S_k\subseteq H_{\ell_0,\ell_k}$.
    2. The projection sends $S_k$ into the previous level, that is, $\pi_{\ell_{k-1}}(S_k)\subseteq S_{k-1}$.
    3. For each $m\in S_{k-1}$, the permitted multipliers form the finite set
    
    $$F_k(m)=\{n\in H_{\ell_{k-1},\ell_k}:mn\in S_k\}.$$
    
       Its reciprocal sum satisfies
    
    $$Q_{\ell_{k-1},\ell_k}\sum_{n\in F_k(m)}\frac{1}{n}\ \ge\ 1-2^{-k-2}.$$
