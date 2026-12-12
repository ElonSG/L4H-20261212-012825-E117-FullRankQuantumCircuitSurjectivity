# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does almost-everywhere full rank imply surjectivity for quantum circuits?

## Original statement

    For every circuit $F\colon\mathbb T^d\to G$ described below, suppose its real differential
    $$
    dF_\theta\colon T_\theta\mathbb T^d\longrightarrow T_{F(\theta)}G
    $$
    has rank $d$ for Haar-almost every $\theta\in\mathbb T^d$. Must $F$ be surjective onto $G$? Equivalently, must
    $$
    \forall U\in G\quad\exists\theta\in\mathbb T^d\quad F(\theta)=U
    $$
    hold?

## Source or original work

    Wierichs, Kottmann, and Killoran, Unitary synthesis with optimal brick wall circuits, arXiv version one. Section Five, pages eight and nine, and Appendix F, page fifteen.

## Definitions and assumptions

    Let $n\ge 1$, put $N=2^n$, and let $G$ be any of $\mathrm{SU}(N)$, $\mathrm{SO}(N)$, or $\mathrm{Sp}^{*}(N)$ in its fundamental matrix representation. Here $\mathrm{Sp}^{*}(N)=\mathrm{Sp}(N/2)$ is the group of unitary matrices $U$ satisfying $UJU^{\mathsf T}=J$, with $J=iY\otimes I_{N/2}$. In the three cases respectively, the real dimension $d=\dim_{\mathbb R}G$ is
    $$
    N^2-1,\qquad \frac{N(N-1)}2,\qquad \frac{N(N+1)}2.
    $$
    
    Take any $n$-qubit circuit consisting of fixed Clifford gates and exactly $d$ single-qubit rotations. Each rotation uses one independent input angle directly, with no preprocessing. Group the fixed gates into blocks $C_0,\ldots,C_d$, allowing identity blocks. For each $j$, choose a qubit $q_j$ and an axis $A_j\in\{X,Y,Z\}$. With $R_{A_j}^{(q_j)}(t)=\exp(-itA_j^{(q_j)}/2)$, where $A_j^{(q_j)}$ acts as the identity off qubit $q_j$, the evaluated matrix is
    $$
    F(\theta)=C_0 R_{A_1}^{(q_1)}(\theta_1)C_1\cdots R_{A_d}^{(q_d)}(\theta_d)C_d.
    $$
    Use $\mathbb T^d=(\mathbb R/(4\pi\mathbb Z))^d$ and require $F(\theta)\in G$ for every $\theta\in\mathbb T^d$.
