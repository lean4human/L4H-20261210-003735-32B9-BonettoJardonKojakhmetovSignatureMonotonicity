# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bonetto–Jardón Kojakhmetov Conjecture 1 on the signature of mixed graph matrices

## Original statement

    Prove that the signature of the mixed graph matrix $M(\varepsilon)$ defined below is nonincreasing on the positive real axis. In other words, for every such graph and edge partition and all real numbers $0<s\le t$,
    $$
    \operatorname{sig}(M(t))\le \operatorname{sig}(M(s)).
    $$

## Source or original work

    Riccardo Bonetto and Hildeberto Jardón Kojakhmetov, On the Eigenvalues of Graphs with Mixed Algebraic Structure, arXiv:2408.00487v1 (2024). Section 3, Conjecture 1, PDF p. 7.

## Definitions and assumptions

    Let $F=(V,E)$ be a finite simple undirected graph. Let $G=(V,E_G)$ and $H=(V,E_H)$ be spanning subgraphs with $E_G\cap E_H=\varnothing$ and $E_G\cup E_H=E$. For $\varepsilon>0$, set
    $$
    M(\varepsilon)=L_G+\varepsilon A_H,
    $$
    where $L_G$ is the usual combinatorial Laplacian of $G$ and $A_H$ is the $0$–$1$ adjacency matrix of $H$, both over $\mathbb{R}$.
    
    For a real symmetric matrix $Q$, set $\operatorname{sig}(Q)=N_+(Q)-N_-(Q)$, where $N_+$ and $N_-$ count positive and negative eigenvalues with algebraic multiplicity. Zero eigenvalues contribute zero.
