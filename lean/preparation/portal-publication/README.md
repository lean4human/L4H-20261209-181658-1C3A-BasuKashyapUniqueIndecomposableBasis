# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Basu–Kashyap unique indecomposable basis conjecture for linear subspace codes

## Original statement

    For every prime power $q$, every $n\ge 0$, and every linear subspace code $(\mathcal U,\boxplus)$ in $\mathbb P_q(n)$, the code has a unique indecomposable basis if and only if it is closed under intersection. Intersection closure means that $X\cap Y\in\mathcal U$ for all $X,Y\in\mathcal U$.

## Source or original work

    Pranab Basu and Navin Kashyap, The Lattice Structure of Linear Subspace Codes, arXiv:1911.00721v1 (2019). §6, Conjecture 6.1, p. 23. See Definition 1 (pp. 4–5), Definition 9 (p. 15), and Definition 11 (p. 19).

## Definitions and assumptions

    Here $\mathbb P_q(n)$ is the set of all subspaces of $\mathbb F_q^n$. A linear subspace code consists of a subset $\mathcal U$ containing the zero subspace and an abelian group law $\boxplus$ on $\mathcal U$ with zero subspace as identity and $X\boxplus X=\{0\}$ for every $X\in\mathcal U$. Every translation by $\boxplus$ preserves the distance $d_S(X,Y)=\dim X+\dim Y-2\dim(X\cap Y)$. Thus $d_S(X\boxplus Y,X\boxplus Z)=d_S(Y,Z)$ for all $X,Y,Z\in\mathcal U$.
    
    A nonzero codeword $X$ is indecomposable if no $Y,Z\in\mathcal U$ satisfy $X=Y\boxplus Z$, $\dim Y<\dim X$, and $\dim Z<\dim X$. Dimensions are taken over $\mathbb F_q$. An indecomposable basis is a finite set of indecomposable codewords such that every codeword is the $\boxplus$-sum of a unique subset of that basis. The empty sum is the zero subspace. The basis is for the $\mathbb F_2$-vector space determined by the code's group law.
