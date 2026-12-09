# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are completely symmetric multi-qutrit states fully separable?

## Original statement

    For every natural number $d\ge 3$, is every completely symmetric density matrix $\rho$ on $(\mathbb{C}^3)^{\otimes d}$ fully separable? Full separability requires a finite family of strictly positive real weights $p_s$ summing to one and, for every summand $s$ and every $1\le k\le d$, a unit vector $v_{s,k}\in\mathbb{C}^3$ giving the decomposition
    
    $$
    \rho=\sum_{s=1}^{m} p_s\,|\psi_s\rangle\langle\psi_s|,\qquad
    \psi_s=\bigotimes_{k=1}^{d} v_{s,k}.
    $$

## Source or original work

    Lin Chen, Delin Chu, Lilong Qian and Yi Shen, Separability of completely symmetric states in a multipartite system, Phys. Rev. A 99, 032312 (2019), DOI 10.1103/PhysRevA.99.032312. Fixed preprint arXiv:1812.04182v4 (28 December 2018). §VI, Conclusion, item 2, p. 14. “Are multi-qutrit CS states separable?” In the v4 TeX source, line 1857. See Definition 1 and Definition 2(2) on p. 3, and the separate bipartite case in §IV.B on p. 8.

## Definitions and assumptions

    A density matrix is positive semidefinite and has trace one. In the standard product basis, the row and column multi-indices $I,J$ each belong to $\{0,1,2\}^d$. Complete symmetry means $\rho_{\pi(I,J)}=\rho_{I,J}$ for every $I,J$ and every permutation $\pi$ of the combined $2d$ index positions, including permutations that exchange row and column positions. After applying $\pi$, the first $d$ positions give the new row index and the last $d$ give the new column index.
