# Exact Dirichlet-Form Realization of the Sharp SDPI Gram Scalar Extremizer on a Four-State Reversible Block Split

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` (finite Dirichlet-form algebra): for every `alpha>0`, `beta0>0`, `kappa in (0,1)` there is an explicit four-state reversible Dirichlet-form block split whose SDPI Gram invariants are exactly `(alpha, beta0, kappa)` with `beta=beta0/(1-kappa)` and `delta^2=alpha*beta*kappa`; `PROVED`: the scalar saturation threshold `C_B^*(n)` is attained exactly by this measure/Dirichlet block and the split inequality fails strictly below it; `OPEN`: actual 4D SU(2) Wilson leaves `(M1)-(M4)`, all-tori `(H1)`, and the diagonal-limit/regularity/nontriviality package. |
| Scope | Finite probability spaces with a coarse partition and finite reversible Dirichlet-form Riesz operators `(T,T_A,T_B)` where `T_A=I-Pi` for the orthogonal conditional-expectation projection and `B_c` is a coarse two-state Dirichlet form; the coarse form rate is a free positive scalar. This is an operator/testbed theorem, not an actual 4D SU(2) Wilson statement; the four-state law is non-Wilson and is not claimed to arise from geometric torus cube resampling with a fixed common prefactor. |
| Constants | `a=1/(2*alpha)`, `p=kappa/[alpha*(1-kappa)]`, `b_c=2*beta0*kappa/[alpha*(1-kappa)]`; block matrix `A=2p`, `C=sqrt(2)*p`, `d=2a+p=1/[alpha*(1-kappa)]`; `D_A=diag(1/alpha, 1/[alpha*(1-kappa)])`, `S=2p(1-kappa)=2*kappa/alpha`; thresholds `C_B^{min}(u)=beta+delta^2/(u-alpha)=C_B^*(n)=(1+K_0/n)(1+r*K_1/(n-K_1))` with `r=u/m=1+u_0/m`; rational benchmark `alpha=1,beta0=1,kappa=1/2` gives `C_B^{min}(2)=3`. |
| Files | `REPORT.md`, `checks.py`, `checks.log`. |
| One-line public summary | Every admissible sharp SDPI Gram scalar triple is realized exactly by a four-state reversible Dirichlet-form block split, so the scalar extremizer is genuine measure/Dirichlet operator data rather than an abstract `2x2` artifact. |
| Opening exploited | Prior exact-block Gram algebra: the sharp closure `C_B^*(n)` is sharp over arbitrary positive Hilbert blocks and is saturated by a scalar `2x2` block; it was not known whether the conditional-expectation projection `T_A=I-Pi`, the Dirichlet/Markov structure of `T`, and the coarse Dirichlet form `B_c` impose extra constraints on `(alpha,beta0,kappa)` or prevent exact saturation in an actual finite probability-space block split. |
| Ledger item moved | Finite-n/Gram testbeds and separators (L7), with secondary impact on cross-leakage and `(K_0,K_1)` sharpness (L2): the scalar sharpness is realized exactly by a measure/Dirichlet block split, and no invariant-only improvement using Dirichlet structure exists in this class. Actual-Wilson items `(M1)-(M4)`, all-tori `(H1)`, and the diagonal-limit package remain `OPEN`. |

## 1. SDPI block data and the question

Let `(X,mu)` be a finite probability space with a coarse map `c:X->Y`, `nu=c_*mu`, `Pi` the orthogonal projection onto functions measurable with respect to `c`, `T` the positive Riesz operator of a fine Dirichlet form on mean-zero `L^2_0(mu)`, `T_A=I-Pi`, and `T_B` the lifted coarse Dirichlet-form Riesz operator supported on `H_c=Ran Pi`. Write the block decomposition with respect to `H_c oplus H_v` (`H_v=(I-Pi)L^2_0`):

\[
T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix},\qquad
T_A=\begin{pmatrix}0&0\\0&I\end{pmatrix},\qquad
T_B=\begin{pmatrix}B_c&0\\0&0\end{pmatrix}.
\]

The SDPI coefficients are

\[
\alpha=\|T^{-1/2}T_AT^{-1/2}\|=\|D_A^{-1}\|,\quad D_A=D-C^*A^{-1}C,
\]
\[
\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|,\quad \beta_0=\|A^{-1/2}B_cA^{-1/2}\|,\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,
\]
\[
S=A-CD^{-1}C^*,\qquad \delta^2=\|T_AT^{-1}T_B^{1/2}\|^2.
\]

The exact Gram criterion is `S(n',n;C_A,C_B)` iff `C_A>alpha` and `C_B>=beta(C_A)`, with `beta(C_A)<=beta+delta^2/(C_A-alpha)` and equality for scalar blocks. Under `alpha<=u_0=u-m`, `beta_0<=1+K_0/n`, `kappa<=K_1/n`, `n>K_1`, and `r=u/m`, the sharp closure is `C_B^*(n)=(1+K_0/n)(1+r*K_1/(n-K_1))`. The question addressed here is whether the extra structure `T_A=I-Pi` (projection onto the vertical subspace of an actual conditional expectation), `T` a finite Dirichlet-form/Markov Riesz operator, and `B_c` a coarse Dirichlet form restrict the admissible triples `(alpha,beta0,kappa)` or prevent a genuine finite probability-space block split from saturating `C_B^*(n)`.

## 2. Theorem 1: exact four-state realization

**Theorem 1 (`PROVED`).** Fix any real `alpha>0`, `beta0>0`, and `0<kappa<1`. There exist a four-state probability space with uniform measure, a two-block coarse partition, a finite reversible Dirichlet-form Riesz operator `T` (a nonnegative combination of elementary conditional-expectation variance operators), and a coarse two-state Dirichlet form `B_c` such that the block data of Section 1 satisfy exactly

\[
\alpha(T)=\alpha,\qquad \beta_0=\beta_0,\qquad \kappa(T)=\kappa,\qquad
\beta=\frac{\beta_0}{1-\kappa},\qquad \delta^2=\alpha\beta\kappa .
\]

**Construction.** Let `X={0,1,2,3}` with `mu=1/4` on each state, coarse blocks `{0,1}` and `{2,3}`, coarse space `Y` two equiprobable atoms. Then `H_c` is one-dimensional, spanned by `h=(1/2,1/2,-1/2,-1/2)` in the `y=sqrt(mu)*f` orthonormal coordinates, and `H_v` is two-dimensional with orthonormal basis `v_1=(1,-1,0,0)/sqrt(2)`, `v_2=(0,0,1,-1)/sqrt(2)`. Set

\[
a=\frac{1}{2\alpha},\qquad p=\frac{\kappa}{\alpha(1-\kappa)},\qquad
b_c=\frac{2\beta_0\kappa}{\alpha(1-\kappa)}.
\]

Define `T` in the state `y`-coordinates by the nonnegative edge weights `a` on `(0,1)` and `(2,3)`, and `p` on `(0,2)` and `(0,3)`:

\[
T=M:=\sum_{(i,j)\in\{(0,1),(2,3),(0,2),(0,3)\}} c_{ij}(e_i-e_j)(e_i-e_j)^T .
\]

Equivalently `T` is the Riesz operator of the finite Dirichlet form `E(f)=(1/4)\sum c_{ij}(f_i-f_j)^2` on `L^2_0(mu)`. Let `T_A=I-Pi` with `Pi=h h^T` the block-constant projection on mean-zero functions, and let `B_c=b_c` on the one-dimensional `H_c` (the unique two-state uniform coarse Dirichlet form up to its positive rate `b_c`), lifted to `T_B=b_c h h^T`.

**Dirichlet/cube-form verification.** The matrix `M` has zero row sums and nonpositive off-diagonal entries, so `T` is positive semidefinite with kernel constants. For each edge, `P_{ij}` denoting the conditional-expectation projection that averages coordinates `i,j`, one has `(e_i-e_j)(e_i-e_j)^T=2(I-P_{ij})`. Hence with `W=2a+2p` and `K'=(1/W)\sum c_{ij}P_{ij}`, the projection `K'` is a convex combination of symmetric idempotent conditional-expectation projections and

\[
T=M=2W(I-K').
\]

Thus `T` is exactly a positive multiple of `I` minus an average of conditional-expectation projections (the finite cube-form Riesz structure), not merely an arbitrary positive matrix. Also `Pi=h h^T` is a symmetric idempotent, `T_A=I-Pi`, and `T_B=b_c Pi` is supported on `H_c=Ran Pi`.

**Block computation.** In the orthonormal basis `(h,v_1,v_2)`, the edge outer products give

\[
T=\begin{pmatrix}A&C&0\\ C&d&0\\ 0&0&d\end{pmatrix},\qquad
A=2p,\quad C=\sqrt{2}\,p,\quad d=2a+p=\frac{1}{\alpha(1-\kappa)},
\]

together with `T_A=diag(0,1,1)` and `T_B=diag(b_c,0,0)`. Therefore

\[
D_A=D-C^2/A=\operatorname{diag}\left(d-\frac{C^2}{A},\,d\right)
=\operatorname{diag}\left(\frac{1}{\alpha},\,\frac{1}{\alpha(1-\kappa)}\right),
\]
so `alpha(T)=||D_A^{-1}||=max(alpha,alpha(1-kappa))=alpha` (the decoupled second vertical mode has `1/(alpha(1-kappa))<alpha`, so it does not increase the norm). Next,

\[
S=A-\frac{C^2}{d}=2p(1-\kappa)=\frac{2\kappa}{\alpha},\qquad
\kappa(T)=\frac{C^2}{A d}=\frac{2p^2}{2p\,d}=\frac{p}{d}=\kappa,
\]
\[
\beta_0=\frac{b_c}{A}=\frac{b_c}{2p}=\beta_0,\qquad
\beta=\frac{b_c}{S}=\frac{b_c}{2p(1-\kappa)}=\frac{\beta_0}{1-\kappa},
\]
\[
\delta^2=\frac{b_c\,C^2}{d^2S^2}
=\frac{b_c\cdot 2p^2}{d^2S^2}
=\frac{\alpha\beta_0\kappa}{1-\kappa}
=\alpha\beta\kappa .
\]

All identities are exact rational equalities in the field `Q(sqrt(2))` (with `C=sqrt(2)p`), and all weights are nonnegative for every admissible `(alpha,beta0,kappa)`. This proves the theorem. ∎

**Remark (scalar saturation with `dim H_v=2`).** The construction has `dim H_c=1` and `dim H_v=2`; the scalar identities `beta=beta_0/(1-kappa)` and `delta^2=alpha*beta*kappa` still hold exactly because the Schur-complement eigenvalue producing `alpha` lies in the coupled vertical mode while the second vertical mode is decoupled at larger Schur complement. Thus exact scalar saturation is not an artifact of a `2x2` block with one-dimensional vertical space.

## 3. Corollary 2: exact sharpness and no invariant-only improvement

**Corollary 2 (`PROVED`, finite Dirichlet block class).** Fix rational or real `a>=0` (`u_0=1+a`), `K_0>=0`, `K_1>0`, `n>K_1`, and `m>0`; put `u=u_0+m`, `r=u/m=1+u_0/m`. Set

\[
\alpha=u_0,\qquad \beta_0=1+\frac{K_0}{n},\qquad \kappa=\frac{K_1}{n},
\]

and apply Theorem 1. Then for `C_A=u` and every `C_B>0`,

\[
C_B^{min}(u)=\beta+\frac{\delta^2}{u-\alpha}
=\frac{\beta_0}{1-\kappa}\left(1+\frac{\alpha\kappa}{m}\right)
=\left(1+\frac{K_0}{n}\right)\left(1+\frac{rK_1}{n-K_1}\right)=C_B^*(n),
\]

and the split inequality `S(2n,n;u,C_B)` holds if and only if `C_B>=C_B^*(n)` for this block. Hence no universal closure for finite Dirichlet-form block splits that uses only the hypotheses `alpha<=u_0`, `beta_0<=1+K_0/n`, `kappa<=K_1/n` can lower `C_B^*(n)`. Every step of the scalar saturation chain has equality on the four-state block.

**Rational benchmark.** Take `u_0=1`, `K_0=0`, `K_1=1`, `n=2`, `m=1` (`u=2`, `r=2`). Then `alpha=1`, `beta_0=1`, `kappa=1/2`, so `a=1/2`, `p=1`, `b_c=2`, `A=2`, `C=sqrt(2)`, `d=2`. Here `beta=2`, `delta^2=1`, and `C_B^{min}(2)=2+1/(2-1)=3=C_B^*(2)`. Directly at `C_A=2`, the Schur complement of `T-T_A/2` in its lower block `R=(3/2)I` is `S_A=2-2/(3/2)=2/3`; the remaining condition is `b_c/C_B=2/C_B<=2/3`, i.e. `C_B>=3`. The split inequality holds at `C_B=31/10`, holds with equality at `C_B=3` (with explicit null vector `h-(2sqrt(2)/3)v_1`), and fails strictly at `C_B=299/100`.

## 4. Checks and reproducibility

`checks.py` is pure Python 3 standard library, deterministic, and uses exact `Fraction` arithmetic together with a small exact `Q(sqrt(2))` field for the orthonormal basis `(h,v_1,v_2)`. It does not use floating point. It certifies:

- the state Laplacian `M` has zero row sums, nonpositive off-diagonals, and equals `2W(I-K')` with `K'` a convex combination of symmetric idempotent conditional-expectation projections `P_{ij}`;
- the basis pullbacks of `I-Pi` and `b_c Pi` equal `diag(0,1,1)` and `diag(b_c,0,0)`;
- exact recovery of `alpha`, `beta0`, `kappa`, `beta=beta0/(1-kappa)`, `delta^2=alpha*beta*kappa`, and `D_A` for six rational target triples across the full range `kappa in (0,1)`;
- the sharpness identity `C_B^{min}(u)=C_B^*(n)` on a rational grid including the benchmark, `K_0=1`, `a=1/2`, `u_0=2`, and the finite-versus-infinite data;
- the explicit benchmark block values, Schur margin signs at `C_B=31/10, 3, 299/100`, and the null-vector quadratic-form identity at `C_B=3`.

`checks.log` records the exact PASS/FAIL lines and summary (130 PASS / 0 FAIL). The script is self-contained and writes `checks.log` in its own directory.

## 5. Scope, labels, and non-claims

- `PROVED`: Theorem 1 and Corollary 2 for the finite Dirichlet-form block class with `T` a nonnegative combination of elementary conditional-variance projections, `T_A=I-Pi` a genuine conditional-expectation projection, and `B_c` a positive coarse two-state Dirichlet form of arbitrary rate. The construction gives exact scalar saturation and exact failure below `C_B^*(n)`.
- This is a finite measure/Dirichlet testbed theorem only. It does not prove, and does not purport to prove, any estimate for actual 4D SU(2) Wilson measures or their intermediate blocked laws. In particular the fine form here is a non-Wilson four-state chain; it is not claimed to be a geometric torus cube form with the common fine/coarse torus prefactor. Whether the geometric cube-form normalization additionally constrains the realizable `(alpha,beta0,kappa)` region remains `OPEN`.
- Actual 4D SU(2) Wilson inputs `(M1)-(M4)`, all-tori `(H1)`, diagonal-limit existence/nontriviality/regularity, mass gap, and continuum existence remain `OPEN`. No Wilson or Clay claim is made.
- Opening credit: this report exploits the prior exact-block SDPI Gram algebra (sharp cross-leakage/Gram closure, scalar saturation and the `C_B^*(n)` threshold) and the SDPI block dictionary; no files from prior work are copied. The finite reversible Markov-chain/Dirichlet-form representation used here is standard (nonnegative combinations of elementary conditional-variance forms).

## 6. Exact labels

- `PROVED`: Theorem 1 (four-state exact realization of every `(alpha,beta0,kappa)` triple with exact `beta,beta0,kappa,delta^2` and Dirichlet/cube-form structure); Corollary 2 (exact attainment of `C_B^*(n)` and strict failure below it in the finite Dirichlet block class); exact rational benchmark and certificates.
- `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, the diagonal-limit/regularity/nontriviality package, and exact realization under a fixed common geometric fine/coarse cube-form prefactor.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
