# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the negativity bound imply positive χ-reduction?

## Original statement

    Let $N,M$ be positive integers, let $\chi$ be an integer with $1\le\chi\le\min(N,M)$, and let $\rho$ be an arbitrary density matrix on $\mathbb C^N\otimes\mathbb C^M$. Define its negativity by
    $$\mathcal N(\rho)=\frac{\|\rho^\Gamma\|_1-1}{2},\qquad \|X\|_1=\operatorname{Tr}\sqrt{X^\dagger X},$$
    where $\Gamma$ is partial transposition on the second subsystem. Write $\rho_A=\operatorname{Tr}_B\rho$ and define the reduction map on the second subsystem by $\mathrm{RED}_\chi(X)=\operatorname{Tr}(X)I_M-X/\chi$.
    
    Is the following implication true for every such $N,M,\chi,\rho$?
    $$\mathcal N(\rho)\le\frac{\chi-1}{2}\quad\Longrightarrow\quad (\mathrm{id}\otimes\mathrm{RED}_\chi)(\rho)=\rho_A\otimes I_M-\frac{\rho}{\chi}\succeq 0.$$
    
    This is the non-FS inclusion raised in §5.4 of the paper. Its attained-threshold version assumes $\mathcal N(\rho)=(\chi-1)/2$. A counterexample at that threshold also settles the stated sublevel inclusion.

## Source or original work

    Jofre Abellanet-Vidal, Guillem Müller-Rigat, Albert Rico and Anna Sanpera, Bounding the entanglement of a state from its spectrum, arXiv:2604.02420v2 (9 July 2026). §5.4, p. 12, paragraph immediately after Eq. (44), ending the first sentence with “which is also unknown for the non-FS case.”

## Definitions and assumptions

    The density matrix satisfies $\rho\succeq 0$ and $\operatorname{Tr}\rho=1$. Both subsystem dimensions are finite, with $1\le\chi\le N$ and $\chi\le M$. In product-basis coordinates, $(\rho^\Gamma)_{(i,j),(k,l)}=\rho_{(i,l),(k,j)}$ and $(\rho_A)_{i,k}=\sum_{j=1}^M\rho_{(i,j),(k,j)}$. The symbol $\succeq 0$ means positive semidefinite.
