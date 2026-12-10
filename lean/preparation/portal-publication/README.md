# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bonato–Marbach–Marcoux–Mishura large-hypercube liminal burning conjecture (fixed capacity k ≥ 2)

## Original statement

    Prove that for every fixed integer $k\ge 2$ there is a natural-number dimension threshold $N_k$ such that for every $n\ge N_k$ the persistent-reveal $k$-liminal burning number of the hypercube satisfies
    $$b_k(Q_n)=n-1.$$
    In other words, find a sufficient dimension threshold depending only on $k$.

## Source or original work

    Anthony Bonato, Trent G. Marbach, John Marcoux and Teddy Mishura, Between Burning and Cooling: Liminal Burning on Graphs, arXiv:2505.10727v1 (15 May 2025). §2, p. 7, conjecture after Corollary 7 (fixed capacity k ≥ 2).

## Definitions and assumptions

    Let $Q_n$ be the Boolean hypercube with vertex set $\mathcal P(\{1,\ldots,n\})$, where two vertices are adjacent when their symmetric difference has size one. The capacity $k$ is a fixed integer with $k\ge 2$. Initially no vertices are burned or revealed. In each round, fire first spreads to every neighbor of a previously burned vertex. If every vertex is burned, the round completes the game. Otherwise the Saboteur reveals $\min(k,f)$ fresh vertices, where $f$ is the number of unburned, unrevealed vertices after propagation. The Arsonist must ignite one unburned vertex from all vertices revealed so far, including the new reveals. The Saboteur maximizes and the Arsonist minimizes the number of rounds required to burn every vertex. Write $b_k(Q_n)$ for this optimal number, equivalently the least horizon within which the Arsonist can guarantee that every vertex is burned. The paper's Theorem 3 gives $b_1(Q_n)=n$ for $n\ge 2$, so the large-dimension conjecture is restricted to $k\ge 2$.
