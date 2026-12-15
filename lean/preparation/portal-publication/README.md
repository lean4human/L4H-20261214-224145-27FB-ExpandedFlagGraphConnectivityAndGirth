# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vertex connectivity, edge connectivity, and girth of expanded flag graphs

## Original statement

    This entry formalizes the three named invariants in Problem 4.
    
    For every finite symmetric $2$-$(v,k,1)$ design $\mathcal D$ with $k\ge 3$ and every integer $K\ge 1$, determine the vertex connectivity, edge connectivity, and girth of its expanded flag graph $G_K(\mathcal D)$.
    
    Prove the following values.
    $$
    \kappa(G_K(\mathcal D))=k,\qquad
    \lambda(G_K(\mathcal D))=\min\{k+K-1,\,k(k-1)\},\qquad
    \operatorname{girth}(G_K(\mathcal D))=3.
    $$
    
    Vertex connectivity is the minimum size of a vertex set whose deletion disconnects the graph or leaves at most one vertex. Edge connectivity is the greatest nonnegative integer threshold $n$ for which deleting any set of fewer than $n$ edges leaves the graph connected. Girth is the length of a shortest cycle.

## Source or original work

    Carlos E. Frasser, From Projective Planes to Symmetric Designs, arXiv:2612.17499v1. Section 6.5, Problem 4, page 21, the explicit questions about vertex connectivity, edge connectivity and girth.

## Definitions and assumptions

    The design has $v$ points and $v$ blocks, with $v\ge 1$. Each block contains $k$ points, and every two distinct points lie in exactly one common block. A flag is an incident pair $(p,B)$ of a point and a block.
    
    In $G_K(\mathcal D)$, each point $p$ gives a clique $C_p$ on $K$ vertices, and each flag gives one vertex. The point cliques and the flag vertices are disjoint. Each flag $(p,B)$ is adjacent to all vertices of $C_p$. Distinct flags are adjacent exactly when they share their block. These edges and the edges within the point cliques exhaust the edge set.

## Source attribution

Authors: Carlos E. Frasser

Location: Section Six, subsection Five, Problem Four, page twenty-one, the three named invariants

Carlos E. Frasser posed the three invariant questions. The fixed Trureturing theorem proves all three formulas for the original family.

Previous manuscript commit: `fbf8ac9ac3c93ecb2a81f2c4aaeb6db8da45e8e7`

## 中文题名

扩张旗图的点连通度、边连通度与围长

## 中文题面

本题形式化问题四中明列的三个图不变量。

给定任意有限对称 $2$-$(v,k,1)$ 设计 $\mathcal D$，其中 $k\ge 3$。对每个整数 $K\ge 1$，求其扩张旗图 $G_K(\mathcal D)$ 的点连通度、边连通度与围长。

证明下列等式。
$$
\kappa(G_K(\mathcal D))=k,\qquad
\lambda(G_K(\mathcal D))=\min\{k+K-1,\,k(k-1)\},\qquad
\operatorname{girth}(G_K(\mathcal D))=3.
$$

点连通度是删去后使图不连通或至多剩下一个顶点的顶点集的最小大小。边连通度是最大的非负整数阈值 $n$，使得任意删去少于 $n$ 条边后图仍连通。围长是最短圈的长度。

## 中文假设

该设计有 $v$ 个点和 $v$ 个区组，其中 $v\ge 1$。每个区组恰含 $k$ 个点，任意两个不同的点恰好同属一个区组。点和区组的关联对 $(p,B)$ 称为旗。

在 $G_K(\mathcal D)$ 中，每个点 $p$ 对应一个含 $K$ 个顶点的团 $C_p$，每个旗对应一个顶点。各点团与旗顶点两两不交。每个旗 $(p,B)$ 与 $C_p$ 中的所有顶点相邻。两个不同的旗恰在共享同一区组时相邻。上述边与各点团内部的边构成全部边。

## 中文来源说明

Carlos E. Frasser，《从射影平面到对称设计》，arXiv:2612.17499v1。第 21 页第 6.5 节问题四中明确列出的点连通度、边连通度与围长。
