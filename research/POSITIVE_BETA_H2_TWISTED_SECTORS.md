# Campaign C15 X3 (Adversarial Red-Team): positive-beta 4D finite-torus separation, twisted-sector frontiers, and the gauge-artifact / physical-obstruction criterion

**Role:** Adversarial/Red-Team 3 (X3), Campaign C15 (gauge compression, physical kernels, torons, gauge-invariant testbeds)
**Date:** 2026-12-23 · **Labels:** `PROVED` (finite/exact algebra or finite-volume perturbative theorem, stated explicitly), `NUMERICAL` (float centers of exact-bracketed eigenproblems), `COUNTEREXAMPLE`, `OPEN`.
**Reproducibility files (reproducible, pure Python 3 stdlib):** `checks_small_beta.py` -> `checks_small_beta.log` (ALL CHECKS PASSED), `twisted_and_blocks.py` -> `twisted_blocks.log`, `twisted_blocks_results.json`.

---

## 0. Verdict at a glance

1. **New `PROVED` finite-volume positive-beta theorem for actual 4D SU(2) Wilson.** On every fixed legal 4D torus (`b=2`, `n'=2n>=2`, proper base-link cubes) with the standard Wilson measure `dmu_beta ∝ exp(beta_W sum_p ReTr U_p) = exp((beta_W/2) sum_p chi_{1/2}(U_p))`, there is `beta_0>0` such that for every `0<beta_W<beta_0`,
   \[
   \boxed{\ C_A^{\min,gi}(\beta_W)<1<\frac1{\lambda_{\min}^{\perp}(\beta_W)}\le C_A^{\min,\mathrm{full}}(\beta_W),\qquad
   C_A^{\min,\mathrm{full}}(\beta_W)>C_A^{\min,gi}(\beta_W)\ }
   \]
   with `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)` for `C_A>=1/lambda_min^perp`. Quantitatively the single-link trial gives
   \[
   \lambda_{\min}^{\perp}(\beta_W)\le 1-\frac{3}{4n'^4}\beta_W^2+O(\beta_W^3)
   \quad\Longrightarrow\quad
   C_A^{\min,\mathrm{full}}(\beta_W)\ge 1+\frac{3}{4n'^4}\beta_W^2+O(\beta_W^3).
   \]
   This upgrades the `beta_W=0` actual-4D endpoint and the positive-beta 2D Z2 toy to **positive-beta actual 4D SU(2) Wilson on a fixed finite torus**. It is finite-volume/small-beta, not an infinite-volume, thermodynamic, or mass-gap statement.

2. **Exact twisted-flux sector H2 frontier (`PROVED` rational brackets; `NUMERICAL` centers; sub-legal TOY 2x2->1x1, n'=n=1).** Flipping one plaquette sign (`eta=(-1,1,1,1)`, nontrivial class in `H^2(T^2;Z2)`) changes the gauge-invariant H2 frontier and can reverse the `S(1,1)` verdict:

   | sector | `m=tanh beta` | `C_A^min,gi` | `C_B^min(∞)` | `C_B^min(C_A=1)` | `min eig S(1,1)` |
   |---|---:|---:|---:|---:|---:|
   | vacuum `eta=(1,1,1,1)` | 0 | 0.5 | 0.5 | 0.5 | +0.031250 |
   | vacuum | 1/2 | 0.757187 | 1.030545 | 1.737133 | -0.022610 |
   | vacuum | 4/5 | 0.973284 | 8.348448 | 196.185449 | -0.200891 |
   | twisted `eta=(-1,1,1,1)` | 0 | 0.5 | 0.5 | 0.5 | +0.031250 |
   | twisted | 1/2 | **0.649887** | **0.635593** | **0.642857** | **+0.012778** |
   | twisted | 4/5 | **0.735207** | **0.732356** | **0.734192** | **+0.002148** |

   Thus at `m=1/2` and `m=4/5`, the vacuum sector fails `S(1,1)` at `(1,1)`, while the twisted sector satisfies it. The sector-uniform constant is `max_w C^{min}(mu_{eta^w})`, here controlled by the vacuum sector; computing one flux sector is not a bound on another. Representative exact brackets at `m=1/2`, twisted: `C_A ∈ [436723597058259/671998916204240, 64989/100000]`, `C_B(∞) ∈ [213559025081997/335999532801610, 1589/2500]`, `C_B(1) ∈ [432000462657729/672000719691409, 32143/50000]`.

3. **Toron/holonomy-support block restriction is not reducing, and is only a one-sided variational bound (`PROVED` exact 2D Z2; erratum to a prior report wording).** On the 2x2->1x1 Z2 toy, `P=I-Q` is block diagonal in holonomy support (`crossP=0`), but `L'` has nonzero cross-holonomy entries (`max crossL=0.012408` at `m=1/2`, `0.002771` at `m=4/5`). Restricted diagonal-block maxima are `C_A^block=0.443000` (m=1/2) and `0.413243` (m=4/5), far below the true `0.757187` and `0.973284`. Because the subspace is non-reducing, a restricted Rayleigh quotient is a **lower bound** on the full supremum (and a negative restricted direction is a valid global counterexample); it can never be an upper bound. Correct: A prior report's claim that holonomy-support blocks give "neither upper nor lower bounds" is wrong; they give one-sided bounds and cannot be treated as sector frontiers.

4. **Hypothesis sharpness for the product-Haar frontier.** `C_A^{min,gi}=n'/(n'+2)`, `C_B^{min}=1` (a prior report) needs `d>=2`, `n'>=2`, and **proper cubes in every direction**. It fails for `d=1` (`C_A=0`, coarse holonomy is measurable), for `n'=1` (`C_A^{min,gi}=1/min(4,M)` on `MxM`: `1/2` on 2x2, `1/4` for `M>=4`; not `1/3`), and for wrapping cubes `M=n'=2` (`L'=I` on mean-zero, `C_A=1`). Exact box count in 4D: `n'^4+2n'^3=n'^3(n'+2)`.

5. **Gauge-artifact vs physical-obstruction criterion (§6).** A failure/divergence is a **gauge artifact** iff it lives in `A'^{\perp}` (pure-gauge block) and disappears after exact compression to `A'`; it is a **physical obstruction** iff it persists on the compressed operators on `A'` (or on a reducing 1-form charge sector for finite abelian plaquette-factorized laws). Examples: positive-beta full-space floor (artifact); `L^2/(4pi^2)` low-K linearized photon growth (artifact); 2D Z2 interacting `S(1,1)<0` in `A'` (physical, and flux-sector dependent); 1D H2 loss (none: `P=0`).

---

## 1. Setting and inherited exact compression

Let `Lambda_M=(Z/MZ)^d`, `M=2L`, `b=2`, `n'=2n`, straight-path coarse map `c_{y,mu}(U)=U_{2y,mu}U_{2y+e_mu,mu}`, gauge average `Pi`, `A'=L^2(mu')^{G^V}`, `A'^{perp}` its orthogonal complement. For any gauge-invariant `mu'` (including Wilson at every finite `beta_W`) the operators `P'_x`, `Q=UU^*`, `L'=n'^{-d} sum_x(I-P'_x)`, `T_c=U L_c U^*`, `P_T,M_x,D_x,S,A` commute with `Pi`, `A'=U A^c \oplus H_\perp` orthogonally, and H2 on mean-zero `A'` is exactly
\[
\frac1{C_A}P+\frac1{C_B}T_c\preceq L'\quad\text{on }A'_0,\qquad P=I-Q.
\]
On `A'^{perp}`, `Q=0`, `P=I`, `T_c=0`, hence (a prior report T1; independently re-derived here)
\[
S^{full}(n',n;C_A,C_B)\iff S^{gi}(n',n;C_A,C_B)\ \text{and}\ C_A\ge 1/\lambda_{\min}^{\perp},\quad
\lambda_{\min}^{\perp}=\lambda_{\min}(L'|_{A'^{\perp}}),
\]
\[
C_A^{\min,\mathrm{full}}=\max\!\big(C_A^{\min,gi},1/\lambda_{\min}^{\perp}\big),\qquad
C_B^{\min,\mathrm{full}}(C_A)=C_B^{\min,gi}(C_A)\ \ (C_A\ge1/\lambda_{\min}^{\perp}).
\]
Also (a prior report Thm 2.1) every mean-zero single-link function lies in `A'^{perp}` and has Rayleigh quotient `<=1`, so `lambda_min^perp<=1` and full-space H2 always costs `C_A>=1`. At `beta_W=0` with proper cubes and `n'>=2`: `lambda_min^perp=1`, `C_A^{min,gi}=n'/(n'+2)`, `C_B^{min,gi}=1`, `C_A^{min,full}=1` (a prior report, a prior report T2).

---

## 2. Theorem 1: strict positive-beta full vs gauge-invariant frontier separation on finite 4D Wilson tori

### 2.1 Statement (`PROVED`, finite-volume perturbative)

**Theorem 1.** Fix a legal 4D torus `Lambda_M` with `b=2`, `n'=2n>=2`, proper cubes, and `mu_beta(U)=Z(beta)^{-1} prod_p exp((beta/2) chi_{1/2}(U_p)) dU` (`chi_{1/2}=tr`, `ReTr U_p=chi_{1/2}(U_p)/2`, `beta=beta_W>=0`). Then:
1. `lambda_min^perp(beta) <= 1 - (3/(4n'^4)) beta^2 + O(beta^3)` as `beta downarrow 0`; consequently `C_A^{min,full}(beta) >= 1 + (3/(4n'^4)) beta^2 + O(beta^3)` and every full-space feasible pair has `C_A>1` for sufficiently small `beta>0`.
2. There exist `C_A'<1`, `C_B'>1`, `beta_0>0` such that `S^{gi}(n',n;C_A',C_B')` holds for all `0<=beta<beta_0`; hence `C_A^{min,gi}(beta)<1` there.
3. Therefore for `0<beta<beta_0`: `C_A^{min,gi}(beta)<1<1/lambda_min^perp(beta)<=C_A^{min,full}(beta)`, and the full-space and gauge-invariant Pareto frontiers differ strictly. The gap is entirely the pure-gauge floor; `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)` for `C_A>=1/lambda_min^perp`.

### 2.2 Proof of (1): single-link high-temperature lemma

Take a fine link `e=(0,direction 1)` and `h_e(U)=chi_{1/2}(U_e)=tr U_e`, normalized `||h_e||_{L^2(Haar)}^2=1`. Let `f=h_e-E_mu h_e ∈ A'^{perp}`. For any cube `x` not containing `e`, `(I-P'_x)f=0`; exactly `n'^4` cubes contain `e`. Hence
\[
\frac{\langle f,L'f\rangle}{\|f\|^2}
=1-\frac{1}{n'^4\|f\|^2}\sum_{x\ni e}\|P'_x f\|^2 .
\tag{2.1}
\]
For the cube `x=0` (base sites `{0,...,n'-1}^4`), `e` is at a corner. Expand the conditional expectation in `beta`. In `exp((beta/2)chi_p)=1+(beta/2)chi_p+O(beta^2)`, a plaquette contributes to the numerator at order `beta` iff it contains `e` and **no other** interior link. Such plaquettes are exactly `P^-_nu` based at `-e_nu` in plane `(1,nu)`, one for each `nu=2,3,4` (`d-1=3` in 4D). Each is `chi_{1/2}(U_e A_nu)` with `A_nu` the product of its three exterior Haar links. The exact SU(2) Weingarten integral is
\[
\int_{SU(2)} tr(U)\,tr(U A)\,dU=\frac12\,tr(A)
\]
(checked exactly in `checks_small_beta.py`). The conditional denominator has zero `O(beta)` term because every plaquette meeting the cube interior integrates to zero over an interior link. The exterior products `A_nu` are products of three independent Haar links (hence Haar) on pairwise disjoint link sets at `beta=0`, so `E|tr A_nu|^2=1` and cross terms vanish. With `E_mu h_e=O(beta^2)` and `||f||^2=1+O(beta^2)`,
\[
\|P'_{x=0} f\|^2=\frac{\beta^2}{4}\sum_{\nu=2}^4\mathbb E|tr A_\nu|^2+O(\beta^3)=\frac{3}{4}\beta^2+O(\beta^3).
\tag{2.2}
\]
Dropping the nonnegative contributions of the other cubes in (2.1) gives `lambda_min^perp <= 1-alpha` with `alpha=(3/(4n'^4))beta^2+O(beta^3)>0` for small `beta>0`, proving (1). (`checks_small_beta.py` verifies the `d-1` crossing-plaquette count for `d=2,3,4`, the disjointness/Haar norm, and prints `3/(4n'^4)` for `n'=2,4,6,8`. For convention `exp(gamma sum_p chi_{1/2})`, replace `beta` by `2 gamma`; the coefficient becomes `3 gamma^2/n'^4`.)

### 2.3 Proof of (2): invariant trial at small beta

At `beta=0`, the single-fine-plaquette class function `h_p=chi_{1/2}(U_p)` has `E[h_p|c]=0`, `E'_{n'}(h_p)=(1+2/n')||h_p||^2`, so its H2 ratio is
\[
R_p(0)=\frac{\mathbb E\,\mathrm{Var}(h_p\mid c)}{E'_{n'}(h_p)}=\frac{n'}{n'+2}<1
\]
(a prior report exact support lemma `N_touch=n'^3(n'+2)`; exact box count re-verified in `checks_small_beta.py`). The quadratic form `L'-(1/C_A)P-(1/C_B)T_c` at `beta=0` is positive semidefinite at `(C_A,C_B)=(n'/(n'+2),1)` (a prior report `S(n',n;n/(n'+2),1)`). Increasing both constants to `C_A'=(1+n'/(n'+2))/2<1` and `C_B'>1` makes the form strictly positive definite on mean-zero `A'` (the added terms `(C_A0^{-1}-C_A'^{-1})P+(1-C_B'^{-1})T_c` vanish only if `Pf=0` and `T_cf=0`, hence `Qf=f` and `L_c(Qf)=0`, hence `f=0` mean-zero). The quadratic form is a finite sum of analytic functions of `beta` on the finite-dimensional `A'_0`; strict positivity persists for `beta<beta_0` for some `beta_0>0`. Thus `S^{gi}(C_A',C_B')` holds and `C_A^{min,gi}<C_A'<1`. ∎

**Scope.** `PROVED` finite-volume perturbative theorem (actual 4D SU(2) Wilson at positive `beta` on fixed finite torus, fixed `n'`). It does not give uniform `beta_0`/`C_A` in `L` or `n'`, does not bound `C_A^{min,gi}` at crossover/weak coupling, and is not an infinite-volume or mass-gap result. It does **not** refute or prove `(H2)` on `A'` (which is the compressed problem and has no pure-gauge floor); it settles only the full-space-vs-invariant frontier relation at positive `beta`.

---

## 3. Exact twisted-flux-sector H2 frontiers (`PROVED` brackets; `NUMERICAL` centers; TOY geometry)

We adapted the exact Fraction orbit computation of the 2x2->1x1 Z2 gauge testbed (`M=2,L=1,n'=n=1`, 32 gauge orbits, exact orbit weights `prod_p(q+p eta_p s_p)`, exact `Q,P'_x,L'` matrices, exact rational witness/LDL brackets with width `<1e-5`). `eta=(-1,1,1,1)` has product `-1`, the nontrivial class in `H^2(T^2;Z2)`; all weights stay positive for `|m|<1` and are gauge-orbit constant (asserted in code). Vacuum rows reproduce a prior report exactly.

Full table is in §0.2; exact log is `twisted_blocks.log` / `twisted_blocks_results.json`. At `m=0` both sectors coincide (`0.5,0.5,0.5`, `S11=+1/32`). At `m>0` the twisted sector has strictly lower `C_A^min`, `C_B^min(∞)`, `C_B^min(1)` and positive `min eig S(1,1)`, while the vacuum has negative `min eig S(1,1)`. Hence:
- flux sectors are **different measures**, not subspaces of one periodic measure (a prior report twisted-sector measure lemma);
- the sector-uniform H2 constants are `sup_{w in H^2} C^{min}(mu_{eta^w})` (here vacuum dominates on all three constants at `m=1/2,4/5`), and a single-sector calculation gives neither upper nor lower bound for another sector;
- the sign reversal of `min eig S(1,1)` shows `S(1,1)` is not a sector-independent qualitative diagnostic.

---

## 4. Holonomy/toron-support blocks: non-reducing, one-sided; erratum to a prior report

On the same untwisted 2x2->1x1 exact testbed, holonomy `h in Z2^2` partitions the 32 orbits into four sectors of 8 orbits (one flat orbit + seven curved). We restrict the symmetric forms `L'` and `P=I-Q` to each sector (mean-zero within the sector) and compute:
- `P` has zero cross-holonomy entries (`crossP=0`) because coarse conditioning fixes the coarse holonomy;
- `L'` has nonzero cross-holonomy entries (`max crossL=0.012408` at `m=1/2`, `0.002771` at `m=4/5`; `0.0078125` at `m=0`), so the holonomy-support decomposition is **not reducing** for `L'`;
- restricted block maxima: `C_A^{block}=0.363636` (m=0), `0.443000` (m=1/2), `0.413243` (m=4/5), all identical over the four sectors, versus true `C_A^{min,gi}=0.5, 0.757187, 0.973284`. The restricted maxima are strictly smaller lower bounds (they miss cross-holonomy coherence and curvature states).

**Red-team erratum (`PROVED` linear algebra).** A prior report §2.3(4) says holonomy-support restriction "gives neither upper nor lower bounds for the true (charge-sector) constants." That is incorrect: any vector supported in a fixed holonomy sector is an element of `A'_0`, so every restricted Rayleigh quotient is a valid full-space quotient; a maximum over a subspace is `<=` the full maximum, and a minimum over a subspace is `>=` the full minimum. The blocks therefore give **one-sided variational bounds** (lower bounds on norms/suprema, upper bounds on infima), never upper bounds on norms/suprema. Negative restricted directions are valid global counterexamples (e.g. a negative `S(1,1)` vector). What is true is that the maximum over diagonal blocks is not equal to the full norm/spectrum and cannot certify a positive global result nor substitute for the reducing 1-form charge sectors of a prior report for finite abelian plaquette-factorized measures. The exact numbers above are the first explicit H2-block illustration.

---

## 5. Hypothesis sharpness and counterexamples for the beta=0 frontier

All exact (`PROVED` finite computations / product-Haar ANOVA):

| geometry/model | true `C_A^{min,gi}` | naive `n'/(n'+2)` | reason |
|---|---:|---:|---|
| 4D legal torus, proper cubes, IID `n'>=2` | `n'/(n'+2)` | `n'/(n'+2)` | a prior report support lemma `N'=n'^3(n'+2)`; exact count rechecked |
| 1D chain, any `n'`, product Haar | `0` | `n'/(n'+2)` | holonomy is `c`-measurable (`Q=I,P=0`; prior reports) |
| 2D `n'=1` `M x M` proper cubes | `1/min(4,M)` | `1/3` | minimal gauge-invariant cycle is `min(4,M)` links/bases: `1/2` at M=2, `1/3` at M=3, `1/4` at M>=4 |
| 2x2->1x1 `n'=2` wrap cube (`M=n'`) | `1` | `1/2` | cube is whole torus, `P'_x=Q` on mean-zero, `L'=I` (2D whole-torus identity) |

Also: `C_B^{min,gi}` on a fixed finite torus need not equal the uniform sharp `1` (it is a finite-torus ratio; a prior report's `C_B=1` is a uniform-in-torus lower bound approached at large support). The exact 2D table's `C_B` values `<1` at m=0 (`0.5`) on the `n'=1` toy are not a contradiction: `n'=1` is outside the proper legal geometry and the uniform `C_B>=1` statement concerns legal tori/arbitrary support.

---

## 6. Criterion separating gauge artifacts from physical obstructions

**Decomposition theorem (`PROVED`).** Let `Pi` be the gauge average and `A'=Ran Pi`. Every H2/BL/X_avg/Schur operator commutes with `Pi`; hence `L^2=A' \oplus A'^{perp}`, and on `A'`: `A'=U A^c \oplus H_\perp`. The exact tests are:
\[
\text{H2 full}\iff \text{H2 on }A'\ \text{and}\ C_A\ge1/\lambda_{\min}^{\perp};\qquad
\alpha_D=\max(\alpha_D^{gi},\alpha_D^{\perp}),\quad
\kappa=\max(\kappa^{gi},\kappa^{\perp}).
\]
A quantity is **gauge-variant/artifact** if it is supported on `A'^{perp}` (or on a non-reducing coordinate block whose failure vanishes on the compressed operators). It is **physical** if it survives compression to `A'` (and, for finite abelian plaquette-factorized laws, if it survives in the correct reducing `Gamma=H^1(T^d;Z_2)` charge sector).

| test | gauge artifact | physical obstruction / invariant |
|---|---|---|
| full-space H2 floor | `1/lambda_min^perp>1` at positive beta on finite 4D Wilson (Theorem 1); 2D Z2 `1/E'(f)>1`; product-Haar `C_A^{full}=1` vs `gi=n'/(n'+2)` | only `A'` compressed `C_A^{min,gi},C_B^{min,gi}` are H2 constants |
| low-K covariance | free-Maxwell linearized transverse connection grows `~L^2/(4pi^2)`; it is gauge-variant, not in compact `A'` | gauge-invariant field-strength/plaquette covariance is `O(1)`; compact-`A'` low-K critical mode `OPEN` |
| Schur/fibre | `alpha_D^perp`, `kappa^perp`, pure-gauge zero modes (e.g. `alpha_D^{full}=∞` while `alpha_D^{gi}` finite) | `alpha_D^{gi},kappa^{gi}` on `A'` |
| 2D Z2 finite-beta H2 | none: failure is inside `A'` | `S(1,1)<0`, `C_B^sep>1` on `A'` (vacuum m=1/2,4/5), sector-resolved in `Gamma` charges |
| torons/flux | raw link-angle doubling `theta->2theta` is gauge-coordinate; per-holonomy-support blocks are non-reducing (one-sided only) | gauge-invariant flat holonomy moduli; 1-form charge sectors; twisted-sector measures `mu_{eta^w}` have distinct frontiers (§3) |
| exact flat law | `Q=I`, `E'=E^c=0`, H2 vacuous; exact flat law is singular/measure-zero | near-flat toron fluctuations / nonperturbative `V_eff` and `(B°)` remain `OPEN`; 1D `P=0` means no H2 loss at all |

---

## 7. Consumer bridge and OPEN items

- **C15 / H2 consumers:** use compressed `A'` (or `Gamma`-charge reducing sectors) only; do not quote full-space `C_A` as physical. Theorem 1 fixes the exact finite-volume positive-beta relation: the full-space excess is purely the pure-gauge floor, and the invariant frontier is strictly smaller at small beta on actual 4D Wilson tori. For flux/twist sectors, state the sector-uniform quantifier `sup_{w in H^2} C^{min}(mu_{eta^w})`; the exact twisted table shows sector values differ and `S(1,1)` can change sign.
- **Torons:** flat holonomy is physical and retained, but fixed-holonomy support blocks are not reducing; `P` block diagonal is not enough. Use `Gamma`-charges for finite abelian plaquette laws; for SU(2) only the `Z_2^d` centre subgroup gives discrete charges and continuous toron moduli have no finite Fourier duality.
- **OPEN:** actual 4D SU(2) Wilson `(H2)` on `A'` at finite `beta` (all `L,n'`), uniform `beta_0`/constants in Theorem 1, uniform `lambda_min^perp` lower bound in `beta,L`, crossover/weak-coupling `C_A^{min,gi},C_B^{min,gi}`, compact-`A'` low-K critical mode, near-flat toron fluctuation control, nonperturbative `V_eff`/`(B°)`, and the mass gap. no breakthrough claim; Clay problem remains `OPEN`.

---

## 8. Reproducibility, checks, and credits

- `checks_small_beta.py` -> `checks_small_beta.log`: exact `SU(2)` Weingarten identity `∫tr(U)tr(UA)dU=(1/2)tr A`; crossing-plaquette counts `d-1` for `d=2,3,4`, `n'=2,3`; L-shape counts `n'^d+2n'^{d-1}` for `d=2,3,4`, `n'=2,3,4`; `n'=1` values `1/min(4,M)`; leading coefficients `(d-1)/(4n'^d)` (`3/64,3/1024,1/1728,3/16384` for 4D `n'=2,4,6,8`), `ALL CHECKS PASSED`.
- `twisted_and_blocks.py` -> `twisted_blocks.log`, `twisted_blocks_results.json`: exact Fraction 32-orbit construction, exact PSD checks, rational witness/LDL brackets, vacuum reproduction of a prior report, twisted-sector table, holonomy-block diagnostics.
- Internal predecessors credited: A prior report (`H2_REP` product-Haar frontier), prior reports (compression), prior reports, prior reports (Opening 26 results and errata). This report's corrections: positive-beta 4D finite-torus theorem; twisted-sector table; holonomy-block one-sided erratum to a prior report; `n'=1`/`d=1`/wrap hypothesis sharpness for prior reports T2.
- External credits (comparators only, not inputs): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; the external public package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman (cite only, no licence); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D); Misumi arXiv:2612.00849 (`R^2 x T^2` flux); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D). No external files copied; no unlicensed material reproduced; no actual-4D-Wilson overclaim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
