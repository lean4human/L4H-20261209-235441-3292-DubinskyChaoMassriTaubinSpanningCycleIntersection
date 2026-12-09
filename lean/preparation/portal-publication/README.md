# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dubinsky–Chao–Massri–Taubin Conjecture 17 on minimum spanning tree cycle intersection

## Original statement

    Let $G$ and $H$ be finite simple undirected graphs with the same number $n\ge 2$ of vertices and the same number $m$ of edges. Put $\nu=m-n+1$. If $G$ is $\nu$-regular and $H$ is connected, prove that
    $$
    \cap(G)\le \cap(H).
    $$

## Source or original work

    Manuel Dubinsky, Kun-Mao Chao, César Massri and Gabriel Taubin, Lower Bounds for the Minimum Spanning Tree Cycle Intersection Problem, arXiv:2404.17428v1, 26 April 2024. §4, Conjecture 17, printed and PDF p. 9. Definitions 14–15 are on pp. 7–8. The fundamental cycles and intersection number are defined in §2.1, p. 3.

## Definitions and assumptions

    Write $2\nu=q(n-1)+r$ with $0\le r<n-1$. The graph $G$ is $\nu$-regular if it has a vertex $u$ adjacent to every other vertex, and each vertex other than $u$ has degree $q+1$ or $q+2$ in $G$.
    
    For either graph $X$ and any spanning tree $T$ of $X$, each edge outside $T$ gives a fundamental cycle by adjoining the edge to the unique path in $T$ between its endpoints. The score $\cap_X(T)$ is the number of unordered pairs of distinct fundamental cycles that share a tree edge. Each pair is counted once, regardless of how many edges the cycles share. Define $\cap(X)=\min_T\cap_X(T)$ over all spanning trees $T$ of $X$.
