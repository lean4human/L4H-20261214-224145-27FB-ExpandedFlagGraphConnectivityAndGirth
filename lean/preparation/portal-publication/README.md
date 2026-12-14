# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vertex connectivity, edge connectivity, and girth of expanded flag graphs

## Original statement

    For every finite symmetric $2$-$(v,k,1)$ design $\mathcal D$ with $k\ge 3$ and every integer $K\ge 1$, determine the vertex connectivity, edge connectivity, and girth of its expanded flag graph $G_K(\mathcal D)$.
    
    Prove the following values.
    $$
    \kappa(G_K(\mathcal D))=k,\qquad
    \lambda(G_K(\mathcal D))=\min\{k+K-1,\,k(k-1)\},\qquad
    \operatorname{girth}(G_K(\mathcal D))=3.
    $$
    
    Vertex connectivity is the minimum size of a vertex set whose deletion disconnects the graph or leaves at most one vertex. Edge connectivity is the greatest nonnegative integer threshold $n$ for which deleting any set of fewer than $n$ edges leaves the graph connected. Girth is the length of a shortest cycle.

## Source or original work

    Carlos E. Frasser. From Projective Planes to Symmetric Designs. First arXiv version, 2026. Section Six, subsection Five, Problem Four, page twenty-one.

## Definitions and assumptions

    The design has $v$ points and $v$ blocks, with $v\ge 1$. Each block contains $k$ points, and every two distinct points lie in exactly one common block. A flag is an incident pair $(p,B)$ of a point and a block.
    
    In $G_K(\mathcal D)$, each point $p$ gives a clique $C_p$ on $K$ vertices, and each flag gives one vertex. The point cliques and the flag vertices are disjoint. Each flag $(p,B)$ is adjacent to all vertices of $C_p$. Distinct flags are adjacent exactly when they share their block. These edges and the edges within the point cliques exhaust the edge set.
