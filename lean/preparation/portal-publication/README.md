# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    First-site density in the thermodynamic limit of the open fermion chain with type-one staggering

## Original statement

    Fix a real coupling $y$ and consider the open $M_1$ fermion chain on $N=3n$ sites for each integer $n\ge 1$, with the first staggering pattern $(y,1,y)$ repeated along the chain. Let $\Psi_n(y)$ be a nonzero zero-energy state in the sector with $n$ particles. At $y=0$ take the uniform kink superposition specified below. Write $\rho_n^{(1)}(y)$ for the normalized probability that the first site is occupied.
    
    Prove Beccaria and Hagendorf's conjecture that for each fixed $y$ the limit of $\rho_n^{(1)}(y)$ as $n\to\infty$ exists and has the following value, with $r=|y|$:
    $$
    \lim_{n\to\infty}\rho_n^{(1)}(y)=
    \begin{cases}
    1, & r=0,\\[4pt]
    \dfrac{1+44r^2-8r^4-(1+8r^2)^{3/2}}{32r^2}, & 0<r\le 1,\\[8pt]
    \dfrac{1+12r^2-8r^4+8r(r^2-1)^{3/2}}{16r^2}, & r>1.
    \end{cases}
    $$
    The two nonzero-coupling formulas agree at $r=1$ and give $5/16$. The value at $r=0$ uses the state selected by continuity from nonzero coupling and equals the removable value of the weak-coupling formula.

## Source or original work

    Matteo Beccaria and Christian Hagendorf, A staggered fermion chain with supersymmetry on open intervals, Journal of Physics A, Mathematical and Theoretical, volume 45 (2012), article 365201. The cited locations follow the second arXiv version. Page ten, subsection Three dot One dot Three, the two conjectural limits for occupation of the first site at strong and weak coupling. The occupation probability is defined on page nine. The open chain and type-one staggering are defined on pages two to four. The zero-coupling state is selected on pages seven and eight.

## Definitions and assumptions

    The orthonormal occupation basis consists of binary words $\alpha=(\alpha_1,\ldots,\alpha_N)$ satisfying $\alpha_j\alpha_{j+1}=0$ for $1\le j<N$. The two virtual sites $0$ and $N+1$ are empty. On the full occupation space the annihilator $c_j$ is zero on a basis word with $\alpha_j=0$. Otherwise it clears site $j$ and multiplies the resulting word by $(-1)^{\sum_{k<j}\alpha_k}$. Use the number operator $\widehat n_j=c_j^\dagger c_j$, the projectors $P_j=1-\widehat n_j$ and $P_0=P_{N+1}=1$, and $d_j=P_{j-1}c_jP_{j+1}$ restricted to the admissible occupation space. Dagger denotes the Hilbert adjoint. Set
    $$
    \lambda_{3p-2}=\lambda_{3p}=y,\qquad \lambda_{3p-1}=1
    \quad (1\le p\le n),\qquad
    Q_y=\sum_{j=1}^{N}\lambda_j d_j,\qquad
    H_y=Q_yQ_y^\dagger+Q_y^\dagger Q_y.
    $$
    For $y\ne0$, the paper cites existence and uniqueness up to a scalar of a nonzero state with $n$ particles and $H_y\Psi_n(y)=0$. The convergence applies to every sequence of such nonzero state representatives. For $y=0$, the selected state is proportional to
    $$
    \sum_{m=0}^{n}\bigl|(100)^m(001)^{n-m}\bigr\rangle,
    $$
    where powers of the three-bit words denote repetition. In either case use
    $$
    \rho_n^{(1)}(y)=
    \frac{\langle\Psi_n(y),\widehat n_1\Psi_n(y)\rangle}
         {\langle\Psi_n(y),\Psi_n(y)\rangle}.
    $$
    Multiplying an occupation word by $(-1)^{\sum_{p=1}^n \alpha_{3p-1}}$ conjugates $Q_y$ to $-Q_{-y}$ and preserves the number operators. This gives the $\lvert y\rvert$ form of the weak and strong branches for real couplings.
