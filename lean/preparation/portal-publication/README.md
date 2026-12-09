# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nathanson’s Problem 3 on the least bound for restricted sumset realizations

## Original statement

    Determine, for every pair of positive integers $h,k$, the least integer $N$ such that every cardinality in the restricted sumset size set $\widehat R_{\mathbb Z}(h,k)$ is realized by a $k$-element subset of $[0,N]$.
    
    For a nonnegative integer $M$, let $S_{h,k}(M)$ be the finite set of cardinalities of restricted $h$-fold sumsets of $k$-element subsets of $[0,M]$. The Lean target asks for a proof that the least endpoint is given by the finite computation
    $$
    B(h,k)=\left|\{M\in\mathbb Z:0\le M<(k-1)!,\ S_{h,k}(M)\ne S_{h,k}((k-1)!)\}\right|.
    $$
    Specifically, prove that $[0,N]$ realizes all of $\widehat R_{\mathbb Z}(h,k)$ exactly when $N\ge B(h,k)$. This requires realization at $B(h,k)$ and, for each smaller endpoint, a cardinality that occurs over the integers and is missing from the interval.

## Source or original work

    Melvyn B. Nathanson, Problems in additive number theory, VI: Sizes of sumsets of finite sets, Acta Mathematica Hungarica 176 (2025), 498–521. DOI 10.1007/s10474-025-01559-7. Preprint arXiv:2411.02365v5. §2, printed and PDF p. 4, Problem 3, the least-bound clause inherited from Problem 2.

## Definitions and assumptions

    Let $h,k\ge1$ be integers. For a $k$-element set $A\subseteq\mathbb Z$, the restricted $h$-fold sumset is $\widehat{hA}=\{\sum_{a\in U}a:U\subseteq A,\ |U|=h\}$. Equal sums are counted once. The set $\widehat R_{\mathbb Z}(h,k)$ consists of all values of $|\widehat{hA}|$ as $A$ varies over the $k$-element subsets of $\mathbb Z$. If $h>k$, then $\widehat{hA}=\varnothing$ and its cardinality is zero. The interval $[0,N]$ is a closed integer interval. A feasible endpoint has $N\ge0$ because $k>0$.
