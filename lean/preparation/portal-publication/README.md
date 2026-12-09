# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    De Bièvre’s conjecture on strong noncommutativity without complete incompatibility in every dimension at least four

## Original statement

    For every integer $d\ge 4$, show that there are two orthonormal bases $A=(a_i)_{i=1}^d$ and $B=(b_j)_{j=1}^d$ of $\mathbb C^d$ satisfying both conditions below. For $S,T\subseteq\{1,\ldots,d\}$, put $V_A(S)=\operatorname{span}_{\mathbb C}\{a_i:i\in S\}$ and $V_B(T)=\operatorname{span}_{\mathbb C}\{b_j:j\in T\}$. Let $P_A(S)$ and $P_B(T)$ be the orthogonal projections onto these subspaces.
    
    1. For every pair $S,T$ with $1\le |S|<d$ and $1\le |T|<d$,
       $$
       P_A(S)P_B(T)\ne P_B(T)P_A(S).
       $$
    2. The bases fail to be completely incompatible. That is, there exist $S,T$ with $|S|+|T|\le d$ such that
       $$
       V_A(S)\cap V_B(T)\ne\{0\}.
       $$

## Source or original work

    Stephan De Bièvre, Relating incompatibility, noncommutativity, uncertainty and Kirkwood-Dirac nonclassicality, arXiv:2207.07451v1 (2022). §5.3, p. 16, the conjecture in the discussion following Proposition 7, on the failure of (ii) ⇒ (i) in every dimension d ≥ 4. See §2, pp. 4–5 for the bases and projectors, §5.1, Definition 4, p. 14 for complete incompatibility, and the proof of Proposition 7, pp. 18–19 for the cases d = 4 and d = 6.

## Definitions and assumptions

    Use the standard Hermitian inner product on $\mathbb C^d$. The two bases are otherwise arbitrary. In the definition of complete incompatibility, the index sets range over all subsets with $|S|+|T|\le d$, including empty sets.
