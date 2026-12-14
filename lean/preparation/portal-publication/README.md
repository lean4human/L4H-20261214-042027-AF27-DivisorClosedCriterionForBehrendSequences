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

## Source attribution

Authors: Paul Erdős

Location: Astérisque 61 (1979), printed page 77, paragraph after equation (4) on the necessary and sufficient condition for general sets of multiples to have density one.

Paul Erdős posed the question. Will Howe, Grant Huffman, Jensen Kohlmeyer and Liam Kruer state and prove the divisor-closed criterion in version 1 of their preprint, Theorem 1.1 and Definition 1.2.

Previous manuscript commit: `bd1b86e888a9f8d0efdeea3dcdbe60b045d06985`

## 中文题名

Erdős 第 691 题中的贝伦德数列判据

## 中文题面

给定正整数集合 $A\subseteq\mathbb{Z}_{>0}$，记 $M_A$ 为其中元素的所有正整数倍所组成的集合。

$$M_A=\{n\in\mathbb{Z}_{>0}:\exists a\in A,\ a\mid n\}.$$

若 $M_A$ 的自然密度为一，就称 $A$ 为贝伦德数列。这里的自然密度为一是指沿正整数 $x$ 有

$$\lim_{x\to\infty}\frac{\lvert M_A\cap\{1,\ldots,x\}\rvert}{x}=1.$$

证明 $A$ 是贝伦德数列，当且仅当对下文定义的每个容许族 $(\ell_k,S_k)_{k\ge 0}$，$A$ 都与该族的至少一层相交，即 $A\cap\bigcup_{k\ge 0}S_k\ne\varnothing$。

## 中文假设

将素数依次记作 $p_1<p_2<\cdots$。对于正整数 $n$，记 $v_p(n)$ 为 $p$ 在 $n$ 的素因数分解中的指数。对于 $j\ge0$，定义投影，保留素数表中前 $j$ 项对应的素数幂

$$\pi_j(n)=\prod_{i=1}^{j}p_i^{v_{p_i}(n)}.$$

给定 $0\le r\le s$，令 $H_{r,s}$ 为所有素因子均在指标范围 $r<i\le s$ 的 $p_i$ 中的正整数集合，并定义

$$Q_{r,s}=\prod_{r<i\le s}\left(1-\frac{1}{p_i}\right).$$

每个 $H_{r,s}$ 都包含 $1$，空积等于 $1$。

一个容许族由截点 $0\le\ell_0<\ell_1<\cdots$ 和从 $k=0$ 开始编号的正整数有限集 $S_k$ 组成，其中 $S_0=\{1\}$。每一层 $k\ge1$ 都满足以下条件。

1. $S_k$ 对取正约数封闭，且 $S_k\subseteq H_{\ell_0,\ell_k}$。
2. 投影把 $S_k$ 中的元素送到上一层，即 $\pi_{\ell_{k-1}}(S_k)\subseteq S_{k-1}$。
3. 对每个 $m\in S_{k-1}$，所允许的乘子组成有限集

$$F_k(m)=\{n\in H_{\ell_{k-1},\ell_k}:mn\in S_k\}.$$

   这些乘子的倒数和满足

$$Q_{\ell_{k-1},\ell_k}\sum_{n\in F_k(m)}\frac{1}{n}\ \ge\ 1-2^{-k-2}.$$

## 中文来源说明

Paul Erdős，《数论中的一些非常规问题》，Astérisque 61（1979），印本第 77 页式（4）之后。具体的约数封闭判据见 Will Howe、Grant Huffman、Jensen Kohlmeyer 和 Liam Kruer 预印本第 1 版的定理 1.1 与定义 1.2。
