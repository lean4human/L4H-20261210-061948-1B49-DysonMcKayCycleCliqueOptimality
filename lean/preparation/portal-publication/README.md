# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dyson–McKay conjecture on optimal cycle–clique unions

## Original statement

    For every prime $p\ge 13$, among all finite disjoint unions of lexicographic products $C_r[K_s]$ with $r\ge 3$ and $s\ge 1$ that contain no induced regular subgraph on exactly $p$ vertices, prove that the maximum possible number of vertices equals 
    $$B(p)=\begin{cases}
    9(p-1)^2/8,&p\equiv 1,5\pmod{12},\\
    (p-1)(9p-7)/8,&p\equiv 7\pmod{12},\\
    (p-1)(9p-11)/8,&p\equiv 11\pmod{12}.
    \end{cases}$$
    In other words, every such union has at most $B(p)$ vertices and at least one such union has exactly $B(p)$ vertices. The graphs $G_p$ constructed in Theorem 4.2 of the source attain the proposed bounds.

## Source or original work

    Paul W. Dyson and Brendan D. McKay, Ramsey numbers for regular induced subgraphs, arXiv:2604.08215v3 (2026), doi:10.48550/arXiv.2604.08215. §4, printed/PDF p. 12, paragraph immediately after the proof of Theorem 4.2, beginning “Although we won’t prove it, we believe the graphs in Theorem 4.2 are optimal for p ≥ 13”; the graph orders are specified in Theorem 4.2(a)–(d), p. 11.

## Definitions and assumptions

    All graphs are finite, simple and undirected. Here $C_r$ is the cycle on $r$ vertices and $K_s$ is the complete graph on $s$ vertices. In $C_r[K_s]$, each cycle vertex is replaced by a clique of size $s$; two distinct vertices are adjacent exactly when they belong to the same clique or to cliques corresponding to adjacent cycle vertices. In a disjoint union there are no edges between different components. A regular induced subgraph is obtained by selecting a vertex subset and retaining every edge between selected vertices, with every selected vertex having the same degree in that induced graph. The degree is unrestricted, including zero, and the induced subgraph need not be connected. For $r=3$, the product is $K_{3s}$. The residue cases exhaust all primes $p\ge 13$.
