# Exact Schur reduction, product-Haar endpoint, and coefficient repairs for the Wilson all-f SDPI/Gram target

**Labels:** `PROVED` (exact operator algebra and exact `beta_W=0` endpoint under the quoted product-Haar identity); `PROVED-CONDITIONAL` (Cor. 102 rate consequence on the quoted coarsest-scale input and A' side conditions); `OPEN` (`beta_W>0` all-f estimates). No mass-gap or Clay claim is made.

## 1. Summary

For the all-`f` level-uniform Gram/SDPI target on the actual 4D SU(2) Wilson block tower, the exact necessary-and-sufficient one-rung condition is a single coarse-subspace Schur quotient inequality. The four scalar bounds `(M1)-(M4)` used in earlier audits are a sufficient route but strictly stronger than the exact criterion. At `beta_W=0` the actual-Wilson endpoint is proved all-`f`, on every rung and every intermediate law, with sharp zero constants and the absolute Cor. 102 rate ceiling `1/2`. For `beta_W>0` the exact failing lemma is the uniform all-f summability of this Schur quotient; no proof or counterexample is supplied. Two inherited coefficient statements are repaired: the exact coefficient in the coarse-defect equivalence is `K0/(n+K0)` (not `K0/n`), and the dense-cover coefficient at `n=2` is `7/512` (not `3/512`).

## 2. Exact Schur reduction (`PROVED`)

At one dyadic rung let `mu` be the fine law, `c` the block map, `nu=c_*mu`, `Cf=E_mu[f|c]`, `Jg=g∘c`, `Pi=JC`, `T_A=I-Pi`, and `T` the Riesz operator of the fine cube form `E(f)=E'_{n'}(f)`. Let `T_B` be the Riesz operator of `B(f)=E^c_n(Cf)` with coarse block `B_c=T_B|_{H_c}`, and block-decompose
\[
T=\begin{pmatrix}T_{cc}&T_{cv}\\T_{vc}&T_{vv}\end{pmatrix},\qquad
T_A=\begin{pmatrix}0&0\\0&I\end{pmatrix},\qquad
T_B=\begin{pmatrix}B_c&0\\0&0\end{pmatrix}
\]
on `H_c⊕H_v`. Write `S(u,C_B)` for the all-`f` split inequality `A(f)/u+B(f)/C_B<=E(f)` on mean-zero functions. Put `D_A=T_{vv}-T_{vc}T_{cc}^{-1}T_{cv}>0`, `alpha=||D_A^{-1}||=||T^{-1/2}T_A T^{-1/2}||`, `beta_0=||T_{cc}^{-1/2}B_cT_{cc}^{-1/2}||`, `kappa=||T_{cc}^{-1/2}T_{cv}T_{vv}^{-1}T_{vc}T_{cc}^{-1/2}||`.

**Theorem A.** Fix `u>0`, `C_B>=0`, and put `R_u=T_{vv}-u^{-1}I`.
1. `T-T_A/u>0` iff `u>alpha`. When this holds, `R_u>0`, and positivity is equivalent to `Q_u>0` on `H_c\{0}`, where
   \[
   Q_u(g):=E'(Jg)-\langle T_{vc}Jg,\,R_u^{-1}T_{vc}Jg\rangle .
   \]
2. For `u>alpha`, the exact least constant is
   \[
   B^*(u):=\sup_{g\in H_c,\ g\ne0}\frac{E^c(g)}{Q_u(g)},\qquad
   T-\frac{T_A}{u}-\frac{T_B}{C_B}\ge0\iff C_B\ge B^*(u).
   \]
3. Hence the all-`f` Gram inequality with constants `(u,C_B)` holds iff `u>alpha` and `E^c(g)<=C_B Q_u(g)` for every coarse `g`. Along a dyadic tower with coarse sides `n_{j-1}`, the all-`f` level-uniform `1+K/n` Gram property is equivalent to existence of `u>0,K<∞` with
   \[
   u>\alpha_j,\quad Q_{j,u}(g)>0,\quad
   E_j^c(g)\le(1+K/n_{j-1})\,Q_{j,u}(g)\qquad\forall g\in H_{c,j},\ \forall j.
   \tag{E*}
   \]

**Proof.** Taking the Schur complement of `T-T_A/u` with respect to `T_cc>0` gives `D_A-u^{-1}I`, positive iff `u>alpha`; positivity also forces its principal block `R_u>0`. Taking instead the Schur complement of `T-T_A/u-T_B/C_B` with respect to `R_u>0` gives `T_cc-B_c/C_B-T_cv R_u^{-1}T_vc`, whose quadratic form on `g∈H_c` is `Q_u(g)-<g,B_cg>/C_B`. This is PSD exactly when `C_B>=B^*(u)`. ∎

Under `alpha<=u-m`, `beta_0<=1+K_0/n`, `kappa<=K_1/n` (`n>K_1`), the sharp block closure `B^*(u)<=C_B^*(n)=(1+K_0/n)(1+(u/m)K_1/(n-K_1))` recovers the sufficient `(M1)-(M3)` route. It is strictly stronger than the exact criterion: for
\[
A=\mathrm{diag}(1,1),\quad D=\mathrm{diag}(1,2),\quad
C=\mathrm{diag}(0,1/2),\quad B_c=I_2,
\]
exact arithmetic gives `alpha=1`, `beta=8/7`, `delta^2=4/49`, exact quotient `B^*(2)=6/5`, while the three-norm bound is `8/7+(4/49)/(2-1)=60/49`, a strict gap `6/245`. Scalar blocks attain equality: `(A,C,D,B_c)=(9/100,1/10,10/9,99/1000)` gives `(alpha,beta_0,kappa,beta,delta^2)=(1,11/10,1/10,11/9,11/90)` and frontier `77/60` at `u=3`. Thus the precise open target is `(E*)`, not the four scalar bounds individually.

## 3. Actual-Wilson `beta_W=0` endpoint (`PROVED`)

At `beta_W=0` the fine measure is product Haar. Each coarse link is a product of two disjoint independent Haar links, so the coarse law is product Haar; iterating, every intermediate tower law is product Haar. For product Haar the identity `A(f)+B(f)<=E(f)` (`T_A+T_B<=T`) holds at every rung. Therefore, for every `u>1`,
\[
T-\frac{T_A}{u}-T_B=(T-T_A-T_B)+\Big(1-\frac1u\Big)T_A\ge0,
\]
so `S(u,1)` holds with `C_B=1` on every rung. Taking `u=1+m` (`m>0`) gives `B^*(u)<=1` everywhere. In scalar-bound notation at `beta_W=0`: `beta_0=1`, so the coarse-defect bound holds with `K_0=0`; `kappa=0` (product-Haar `E`-orthogonality of `H_c,H_v`) and `beta=1`, so the leakage bound holds with `K_1=0`; `alpha<=1`, so the fixed-margin form holds with `a=0`; and all intermediate laws are product Haar, so the uniformity bound holds at every level. This proves the actual-Wilson all-`f` level-uniform Gram target at `beta_W=0` with sharp constants `K_0=K_1=a=0`, `C_B=1`, `Gamma=1`, and every `m>0` (optimizer `m=1,u=2`).

At `m=1,u=2,Gamma=1` the Cor. 102 objective is `Phi=min(1/2,1/2)/1=1/2`, the absolute maximum over `u>0,Gamma>=1`. Conditional only on the quoted coarsest-scale `(H1)` supply for the torus family, Cor. 102 gives rate `1/2` and gaps
\[
m_*^{\mathrm{Cor102}}=\frac{8}{625e^2\ell},\qquad
m_*^{\mathrm{imp}}=\frac{1}{32e^2\ell}=\frac{625}{256}\,m_*^{\mathrm{Cor102}}.
\]
At `ell=2`, exact rational brackets give `8.6614e-4<m_*^{Cor102}<8.6616e-4` and `2.114e-3<m_*^{imp}<2.115e-3`; the scaled ceiling values are `8/(625e^2)=1.7323e-3` and `1/(32e^2)=4.2292e-3`. The improved gap constant still requires the separate diagonal-limit/nontriviality/regularity hypotheses.

**Fixed-margin obstruction.** At product Haar the one-fine-plaquette trial gives `alpha>=n/(n+1)`. A fixed positive margin `alpha<=1-m` (`m>0`) at `C_A^0=1` would require `n/(n+1)<=1-m`, which fails for every `n>1/m-1`. This rules out a uniform margin at `C_A^0=1`; it does not rule out `a=0` with `u=1+m>1`. Similarly `alpha<=1-c/n` fails for `c>=1` since `n/(n+1)>1-1/n`; `c<1` remains open.

## 4. Exact open leaf for `beta_W>0`

The exact failing lemma is `(E*)`: uniform summability of the coarse Schur quotient `B_j^*(u)` on the actual Wilson tower, equivalently existence of one `(u,K)` (or a summable sequence `C_{B,j}`) making the displayed all-`f` coarse-subspace inequality hold at every rung. For `beta_W>0` none of `(E*)` nor the stronger scalar bounds is proved or refuted; only zero-coupling identities, trial lower bounds, and scale-independent top-step strong-coupling estimates are known. No Wilson counterexample, all-tori coarsest-scale theorem, diagonal-limit theorem, or continuum mass gap is claimed.

## 5. Coefficient repairs (`PROVED`)

1. **Coarse-defect equivalence.** The displayed equivalence `E^c-E'<=(K_0/n)E^c ⇔ beta_0<=1+K_0/n` is false. For `r=K_0/n>=0`, the exact equivalence is
   \[
   \beta_0\le1+r\iff E^c(g)-E'(Jg)\le \frac{r}{1+r}E^c(g)\quad\forall g\in H_c.
   \]
   Counterexample: `r=1/10`, `E^c=1`, `E'=181/200`; then `E^c-E'=19/200<=1/10`, but `E^c/E'=200/181>11/10`. The `K_0/n` version is sufficient and implies `beta_0<=1/(1-r)`, at most `1+2r` for `0<=r<=1/2`, so inherited conclusions survive after this factor-2 repair.
2. **Dense-cover coefficient.** Exact enumeration gives `T2=(5n+4)/(64n^3)` and `b_c=1+2/n`, hence `T2/b_c=(5n+4)/(64n^2(n+2))`. At `n=2` this is `7/512`, not `3/512`; `3/512` is `T2(n=4)` (`T2(4)/b_c(4)=1/256`). The reported formula `(n+1)/(32n^2(n+2))` agrees with `3/512` only at `n=2` and disagrees with the exact coefficient for every `n>=3`.
3. **Scope of `C_A^0=1`.** `C_A^0=1` with `a=0` is compatible with `alpha<=1` and is realized at `beta_W=0` with `u=1+m`; only a fixed positive margin at `C_A^0=1`, or `alpha<=1-c/n` with `c>=1`, is obstructed.

## 6. Reproducibility

The accompanying pure-stdlib Python script uses exact `fractions.Fraction` arithmetic, reads no files, and is deterministic. It verifies the `4x4` Schur gap `6/245`, the scalar extremizer `77/60`, the coarse-defect equivalence counterexample and repair, the `T2` table and dense-cover `7/512` value, the fixed-margin/no-margin obstructions, the `beta_W=0` ceiling arithmetic with an exact rational `e` bracket, and inherited threshold arithmetic: **31 PASS / 0 FAIL**.

**Credits and scope.** Proof inputs are the internal sharp block-algebra, exact-product optimizer, product-Haar `S(1,1)`, and exact `T2` enumeration results cited in the audit corpus; no external unlicensed material is copied. All new algebra and checks are original. Results are exact conditional-expectation/block algebra and the `beta_W=0` endpoint; no actual weak-coupling Wilson estimate is proved.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
