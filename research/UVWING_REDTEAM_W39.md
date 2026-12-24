# earlier report - Red-Team 1: adversarial audit of C16-L4 and C16-L1

## Integrator card

- **Slot:** earlier report (Adversarial/Red-Team 1, X1), Campaign C16, Wave report.
- **Exact claims / labels (scope-marked):**
  1. **C16-L1 / Gaussian barrier:** earlier report Theorem 2.1 (`E_n(f) >= (m/M) Var(f)` for every centered Gaussian with `mI <= C <= MI` and every `f in L^2`) **survives as `PROVED`**, with all proof steps and the sharp constant `m/M` independently exact-checked.
  2. **C16-L1 / bounded-density barrier:** earlier report Theorem 1.1 (`lambda_n(mu) >= a/b` for `0<a<=dmu/dnu<=b`, `nu` product or reference with constant `c`) **survives as `PROVED`**, exact finite PSD checks pass. The `a=0` parity boundary remains `COUNTEREXAMPLE` (abstract model only).
  3. **C16-L1 / smooth non-Gaussian counterexample:** earlier report's conclusion (`COUNTEREXAMPLE` to covariance/smoothness-only barriers) **survives, but its displayed witness needs a quantifier repair**: `f(x)=x_1` is unbounded while the official `lambda_n` infimum is over bounded functions. **Erratum earlier report** and bounded repair: `f_2(x)=clip(x_1,-2,2)` is bounded and 1-Lipschitz, and `lambda_1^{bounded}(mu_eps) <= (3 eps^2+eps^4)/Var(f_2(X_1)) -> 0` (analytic `Var(f_2)>=0.89` for `0<eps<=1/4`). The counterexample theorem is therefore valid for bounded test functions after this repair.
  4. **C16-L4 / averaged winding loops and shifted coarse pullback:** constants `Var(bar W_0)<=32*2^-k`, `Var(bar W_1)<=16*2^-k/2` at `n_0=2`, the coset/Cauchy-Schwarz inequality, and cube/loop incidence counts are **confirmed `PROVED-CONDITIONAL` on quoted v7 Cor. 166**; the ratio-witness loophole **E4 remains genuinely `OPEN`**.
  5. **C16-L4 / SPIN-character truncation:** the Bessel table and monotone fixed-cutoff fractions reproduce (`NUMERICAL` table; exact Bessel identities); **Erratum earlier report**: earlier report §0 line 28 mislabels the two character-ratio sequences as `j=1/2, j=1`; they are `j=1 (d=3)` and `j=2 (d=5)`, tending to `3` and `5` (matching earlier report's correct labels). No effect on the `PROVED` formulas or the obstruction conclusion.
  6. **C16-L4 / random-walk signs:** exact `P^2=(1/2)I_4`, `(P^k)_{AB}=0` for all `k>=1`, and resolvent cancellation confirmed `PROVED` exact.
  7. **C16-L4 / shifted coarse pullback wording:** **Erratum earlier report (confirms and makes explicit earlier report E3)**: earlier report still says its Lipschitz corollary covers "coarse local averages" unconditionally. False without a vanishing oscillation budget: a single coarse local plaquette observable `O_p` under `beta=0` product Haar has `Var(O_p)=1/4` and Popoviciu RHS `4` for `n_0=2`; the corrected statement is only for classes with `(2n_0^4)^-1 sum_x max_j R_x^{(j)2} -> 0` (e.g. subtorus/coset averages).
- **Scope:** all results above are model/class-level statements about Gaussian, bounded-density, smooth-mixture, or coarse-pullback classes. **No actual 4D SU(2) Wilson proof or Wilson counterexample is claimed.** Actual-Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`; Clay problem `OPEN`.
- **Constants:** `m/M`; `a/b`; `32*2^-k`, `16*2^-k/2`; `3 eps^2+eps^4`; cube incidence `n^3`, `n L^3`, `n^2`; spin identities `w_d=2d^2 I_d(beta)/(beta e^beta)`, `c_j/c_0=(2j+1)I_{2j+1}/I_1`.
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (`232 PASS / 0 FAIL`, pure Python 3 stdlib, deterministic, exit 0).
- **One-line public summary:** Independent red-team audit confirms the Gaussian and bounded-density barriers, repairs the smooth-counterexample witness to a bounded test function, confirms the winding/coset/random-walk constants, and records two label/wording errata on SPIN character indices and coarse-local Lipschitz scope.
- **Opening exploited:** Seed reports earlier report, earlier report, earlier report, earlier report (`campaigns/report/C21/DOSSIER.md`) and inherited C16-L4 threads earlier report/311/313/315/316/317.
- **Ledger items moved:** C16-L1 and C16-L4 (red-team adjudication: survival plus explicit errata/repairs; actual-Wilson frontier unchanged `OPEN`).

---

## 0. Verdict at a glance

1. **C16-L1 leading barriers are true as stated.** earlier report Theorem 2.1 is a complete proof; its key steps (precision Schur complement `K_V=(A_{VV})^{-1} >= mI`, tensor-power bound `I-P^{⊗d} >= (1/d) sum I⊗...⊗(I-P)⊗...⊗I`, reduced-density trace `Tr(P rho_1)=<h,(P⊗I)h>`, Wiener-chaos assembly) survive hostile audit, and the constant `m/M` is sharp at `C=I+eps uu^T`. earlier report Theorem 1.1 also survives: the density comparison of conditional variances and the `a/b` variance comparison are exact, with sharp `a=0` parity boundary.
2. **C16-L1 smooth counterexample: one erratum, repaired within the bounded-test class.** earlier report's theorem is stated with `f(x)=x_1`, which is not bounded; the official `lambda_n` in earlier report/earlier report ranges over bounded real gauge-invariant functions. Replacing `f` by `f_2(x)=clip(x_1,-2,2)` preserves the small conditional-variance bound (1-Lipschitz contraction) and gives `Var(f_2(X_1))->1>0`, so `lambda_1^{bounded}(mu_eps)->0`. The counterexample class is not weakened; only the displayed test function was outside the declared admissible class.
3. **C16-L4 leading claims survive with two explicit errata and one open loophole.** The averaged winding-loop bounds and shifted-coset inequality are correct conditional on quoted Cor. 166; independent exact incidence counts and constants replicate. The SPIN Bessel table replicates, but earlier report mislabels the two displayed ratio sequences (they are `j=1,2`, not `j=1/2,1`). The random-walk `-I` cancellation replicates exactly. earlier report's uncorrected "coarse local averages" wording is false without the vanishing oscillation-budget hypothesis. The ratio-witness question E4 for averaged loops remains logically `OPEN`; no variance-only argument closes it.
4. **No actual-Wilson claim is upgraded.** All audited barriers and counterexamples are class/model statements. Actual Wilson remains `OPEN`; no use of the unrefereed v7 Cor. 166 enters the Gaussian/bounded-density/smooth-mixture arguments, and the averaged-loop statements remain explicitly `PROVED-CONDITIONAL` on quoted Cor. 166.

---

## 1. C16-L1 audit: earlier report Gaussian all-chaos barrier

### 1.1 Exact statement checked

For centered Gaussian `X` with `mI <= C <= MI`, `0<m<=M<infty`, every cube family `V_x` with per-site multiplicity `n^4`, and every real `f in L^2(mu)`:
`E_n(f) := n^-4 sum_x E Var(f | X_{V_x^c}) >= (m/M) Var(f)`.

### 1.2 Proof audit (all steps pass)

- **First chaos:** `K_V=(A_{VV})^{-1}` with `A=C^{-1}`. Since `C>=mI => A<=m^-1 I`, every principal submatrix satisfies `A_{VV}<=m^-1 I`, so `K_V>=mI`; summing over anchors and using `Var(h)=a^T C a <= M||a||^2` gives `E_n(h)>=(m/M)Var(h)`. No hidden nondegeneracy beyond `m>0`.
- **Tensor-power bound:** For a projection `P` and symmetric `h`, `P^{⊗d} <= P⊗I^{⊗(d-1)}`; hence `<h,P^{⊗d}h> <= Tr(P rho_1)` with the one-body reduced density `rho_1>=0`, `Tr rho_1=1`. Averaging `P_x` with `Pbar <= lambda I`, `lambda=1-(n^4/L^4)(m/M)`, gives `(1/n^4) sum_x (I-P_x^{⊗d}) >= (m/M)I`.
- **Chaos assembly:** Conditional expectation on the `d`-th Wiener chaos is `P_x^{⊗d}`; `E_n(f_d)=d! <h, n^-4 sum_x (I-P_x^{⊗d}) h> >= (m/M) d! ||h||^2=(m/M)Var(f_d)`. Orthogonal Wiener-chaos decomposition and positivity of `E_n` on each chaos give the result for all `f in L^2`.
- **Scope:** proof uses only Gaussianity and `0<mI<=C<=MI`; it applies to gauge-invariant functions as a subspace of `L^2`, and covers all nonlinear/higher-chaos/nonlocal functions. It does **not** apply to non-Gaussian Wilson measures.

### 1.3 Exact independent checks (`checks.py` §1)

- For `C=[[1,1/2],[1/2,1]]` (`m/M=1/3`) and `f=He_k(X_1)He_l(X_2)`, `1<=k,l<=4`, exact rational ratios `2-rho^{2k}-rho^{2l}` all `>=1/3` (minimum `15/8` on tested grid); univariate `He_k(X_1)`, `1<=k<=5`, ratios `1-rho^{2k}` all `>=3/4`.
- Tensor scalar inequality `1_{q>=1}>=q/k` checked for `k=1..12`, all `q=0..k`; rational projection `P=(1/2)[[1,1],[1,1]]` satisfies `P^2=P`, `P⊗I-P⊗P=P⊗(I-P)` PSD; reduced-density trace identity exact on a rational unit vector.
- Sharpness: `C=I+eps uu^T`, `N in {4,8,16,32,1024}`, `eps in {1/2,1,5/2}`: exact ratio `N/(N+eps(N-1))=1/(1+eps-eps/N) > 1/(1+eps)=m/M`; at `eps=1`, `N/(2N-1)=1/2+1/[2(2N-1)]`.
- Parity boundary: exact enumeration for `N=3,4,6` gives mean zero, covariance `I_N`, and `E_1(X_1)=0 < Var(X_1)=1` for singleton cubes. (For `N=2` the even-parity law has covariance `[[1,1],[1,1]]`, not `I_2`; the reports use `N>=3`, so no error, but `N=2` should not be cited as an identity-covariance parity example.)

---

## 2. C16-L1 audit: earlier report bounded-density barrier

### 2.1 Proof audit

For `nu` product and `rho=dmu/dnu` with `0<a<=rho<=b<infty`:
- `E_mu Var_mu(f | F_{V^c}) = inf_{g F-meas} E_mu[(f-g)^2] >= a inf_g E_nu[(f-g)^2] = a E_nu Var_nu(f | F_{V^c})`. This infimum comparison is valid termwise and preserves the correct conditional-variance normalization.
- Product ANOVA gives `E_n^nu(g)>=Var_nu(g)`, with weight `N(A)/m >=1` because every nonempty `A` contains a site lying in exactly `m` anchors.
- `Var_mu(f) <= E_mu[(f-E_nu f)^2] <= b Var_nu(f)`. Combining yields `E_n^mu(f) >= (a/b) Var_mu(f)`; the general reference constant replaces `1` by `c`. No circularity; no Gaussianity or gauge structure used.

### 2.2 Exact finite PSD checks (`checks.py` §2)

We independently build exact `Fraction` covariance `C` and Dirichlet `Q` matrices on mean-zero bases for finite product spaces and verify `Q-(a/b)C` is PSD by exact congruence diagonalization:
- `N=2`, tilted parity `rho=1+eps x_1x_2`, `eps=1/2` (`a/b=1/3`) and `eps=3/4` (`a/b=1/7`): PSD PASS.
- `N=3`, tilted parity `rho=1+(1/2)x_1x_2x_3` (`a/b=1/3`, dim 7): PSD PASS.
- `N=2`, `eps=1/2`, `f=x_1`: exact `E_1=3/4`, `Var=1`, ratio `3/4 >= a/b=1/3` (`=1-eps^2`).
- Parity `a=0` boundary `N=2,3`: exact `Var(x_1)=1`, `E_1(x_1)=0`; `lambda_1=0`. This proves the lower bound `a>0` cannot be dropped (abstract model only).

---

## 3. C16-L1 smooth non-Gaussian counterexample: Erratum earlier report and bounded repair

### 3.1 Erratum

earlier report defines `X=Y+Z`, `Y` uniform on even-parity `{\pm1}^3`, `Z~N(0,eps^2 I_3)`, and correctly proves `Cov(X)=(1+eps^2)I_3` and the exact bound `E Var(X_1|X_2,X_3) <= E[(X_1-X_2X_3)^2] = 3 eps^2+eps^4`. However, its displayed witness is `f(x)=x_1`, which is unbounded. The official resampling-Poincare constant `lambda_n(mu)` in earlier report §1 (and the UV-wing `(GC*_1)` definition) is the infimum over **bounded** real functions. Hence the line `lambda_1(mu_eps) <= (3 eps^2+eps^4)/(1+eps^2)` does not follow as written from the displayed `f` when `lambda_1` is the bounded-class infimum. The numerical ratio table (`13/20`, `301/10100`, `30001/100010000`) is correct for the unbounded `f=x_1`.

### 3.2 Bounded repair (`PROVED`)

Let `f_2(x)=max(-2,min(2,x_1))`. Then `|f_2|<=2`, `f_2` is 1-Lipschitz, `f_2(±1)=±1`.
- Conditional variance upper bound:
  `E_1(f_2(X_1)) = E Var(f_2(X_1)|X_2,X_3) <= E[(f_2(X_1)-f_2(X_2X_3))^2] <= E[(X_1-X_2X_3)^2] = 3 eps^2+eps^4`,
  because `f_2(X_2X_3)` is a function of the conditioning variables and `f_2` is 1-Lipschitz.
- As `eps->0`, `X_1 -> Y_1` in `L^2`, and `f_2(Y_1)=Y_1`, so `Var(f_2(X_1)) -> Var(Y_1)=1`.
- Therefore `lambda_1^{bounded}(mu_eps) <= (3 eps^2+eps^4)/Var(f_2(X_1)) -> 0`.
- Explicit quantitative bound for `0<eps<=1/4`: with `delta=||X_1-f_2(X_1)||_2`, using `|X_1|>2 => |Z_1|>1` and `(|X_1|-2)_+<=|Z_1|`,
  `delta^2 <= E[Z_1^2 1_{|Z_1|>1}] <= sqrt(E Z_1^4) P(|Z_1|>1)^{1/2} <= sqrt(3) eps^2 (2 e^{-1/(2eps^2)})^{1/4}`.
  Since `|E f_2|<=delta` and `||f_2(X_1)||_2 >= ||X_1||_2-delta`, we get
  `Var(f_2(X_1)) >= 1+eps^2 - 2 delta sqrt(1+eps^2) >= 1 - 2 delta sqrt(1+eps^2)`.
  At `eps=1/4`, this lower bound is `0.890835`; at `eps=1/8`, `0.999868`; at `eps=1/10`, `0.999999`.
- Numerical check of `Var(f_2(X_1))` gives `1.231576` at `eps=0.5`, `1.062493` at `0.25`, `1.010000` at `0.1`, `1.000100` at `0.01`, with ratio bounds `(3eps^2+eps^4)/Var` equal to `0.659724, 0.180148, 0.029802, 0.000300`, tending to `0`. (These are direct Gaussian-integral evaluations in `checks.py` §3.)

**Verdict:** earlier report's **theorem/counterexample survives for bounded tests** after replacing `x_1` by `f_2`; its original printed `lambda_1` line should carry this repair.

---

## 4. C16-L4 audit

### 4.1 Averaged winding loops: constants and incidence counts

Definitions (earlier report): `bar W_{0,k}` averages time-winding Polyakov loops over `L_k^3` spatial positions; `bar W_{1,k}` averages fixed-time direction-1 spatial winding loops over `L_k^2` transverse positions (`|bar W|<=2`).

Using the standard site-cube with positive-direction internal links, exact enumeration for `(L_0,n_0)=(4,2),(4,3),(5,2)` verifies (`checks.py` §4):
- `F_0` coarse loops: `L_0^4` cubes; every cube affects exactly `n_0^3` loops; total `n_0^3 L_0^4` incidences. Popoviciu `osc(F_0)<=4n_0^3/L_0^3`, giving `E^c_{n_0}(F_0)<=4n_0^2/L_0^2`.
- `F_1` loops: exactly `n_0 L_0^3` cubes meet the fixed time slice; each affects exactly `n_0^2` loops; `osc(F_1)<=4n_0^2/L_0^2`, giving `E^c_{n_0}(F_1)<=4n_0/L_0`.
- With coarse `BP(n_0,1/2)` (quoted Cor. 166): `Var(F_0^c∘c_k)<=8n_0^2/L_0^2=8n_0^2 2^-k`, `Var(F_1^c∘c_k)<=8n_0/L_0=8n_0 2^-k/2`. At `n_0=2`: `32*2^-k`, `16*2^-k/2`. Exact Fraction checks pass at `k=12,20,40`; the earlier report improvement factors `n_0^2/4`, `n_0/2` over earlier report general-`n_0` bounds coincide at `n_0=2`.
- **Scope fidelity:** these are `PROVED-CONDITIONAL` on quoted v7 Cor. 166; they are not Wilson counterexamples. **E4 remains `OPEN`:** the time-winding fine Dirichlet bound `E'_{n_k}(bar W_{0,k})<=4n_0^2 2^-k` and the variance cap `8n_0^2 2^-k` are same order, so a ratio `E'/Var->0` is not excluded by these variance bounds. No claim in the audited reports proves or refutes such a ratio witness; preserve it as `OPEN`.
- **earlier report E3 wording erratum persists:** earlier report's corollary (iii) says the Lipschitz argument applies to "coset averages or coarse local averages" and "still forces `Var(Phi(G))->0`". This is false without a vanishing oscillation budget. At `beta=0` product Haar, the single coarse plaquette `O_p=1-1/2 ReTr U_p` is bounded gauge-invariant with `Var(O_p)=1/4` (mean `1`, `E O_p^2=5/4`), and for `n_0=2` the number of coarse cubes meeting its support is `n_0^2((n_0+1)^2-1)=32`, so `(1/(2n_0^4)) sum_x osc_x(O_p)^2 = 32*4/32=4`, which does not tend to `0`. Correct repair (already noted by earlier report E3 but not edited in earlier report): restrict the conclusion to sequences with `(2n_0^4)^-1 sum_x max_j R_x^{(j)2}->0`, e.g. the subtorus/coset averaged classes (for a `d'=1` line average of `|Phi|<=1`, the bound is `2(n_0/L_0)^{d'}->0`, checked at `k=12,20`). Main master bound (2.1) and the averaged-class conclusions are unaffected.

### 4.2 Shifted-origin coset/pullback obstruction

Exact residue partitions `Z_L = disjoint union_{r in {0..b-1}^s} (r+bZ_{L_0})` checked for `(b,L_0)=(2,4),(4,4),(2,8),(4,8)` in `s=2,3`: counts `b^s L_0^s=L^s` exactly. For any equal-variance family (`Var(g_r)=V`), exact Fraction PSD tests for identity, rank-one, and correlation-`1/2` covariance matrices verify `Var(sum_r lambda_r g_r)<= (sum_r |lambda_r|)^2 V` for uniform, signed, and large-`ell^1` weights. Thus shifted translations, bounded `ell^1` weighted/coset averages, and uniform full-torus averages have `Var->0`; the sharp boundary `lambda_r=b^{-s/2}e^{i theta·r}` with `sum|lambda|=b^{s/2}` remains outside the bound, as earlier report correctly notes.

### 4.3 SPIN/character truncation: table confirmed, Erratum earlier report in earlier report

Using 70-digit decimal series `I_d(beta)=sum_m (beta/2)^{2m+d}/(m!(m+d)!)` (pure stdlib `Decimal`), `checks.py` §5 reproduces (`NUMERICAL`, matching earlier report):
- `sum_{d=1}^{160} w_d(beta)=1` to `<1e-25` at `beta=12,14,20,40,100`, where `w_d=2d^2 I_d(beta)/(beta e^beta)`.
- `F_{d<=5}` = `0.524124, 0.457358, 0.319367, 0.139575, 0.040208` at `beta=12,14,20,40,100`; `F_{d<=10}` = `0.967486, 0.945210, 0.856838, 0.567808, 0.223326`; strictly decreasing in `beta`. Matches earlier report's table to `<2e-6`.
- `beta=14`: `d=3` ratio `2.232924`, `d=5` ratio `2.076019`, matching earlier report.

**Erratum earlier report (`ERRATUM`, exact/numeric):** earlier report §0 line 28 states that the character ratios at `beta=12,20,40,100` reproduce earlier report with sequences `(2.122,2.445,2.711,2.882)` "for `j=1/2`" and `(1.790,2.711,3.691,4.432)` "for `j=1`", "tending to `2j+1`". With `c_j/c_0=(2j+1)I_{2j+1}/I_1`, these sequences are actually:
- `d=3` (`j=1`): `2.1222, 2.4444, 2.7112, 2.8818 -> 3 = 2j+1`;
- `d=5` (`j=2`): `1.7897, 2.7109, 3.6914, 4.4320 -> 5 = 2j+1`.
For `j=1/2` (`d=2`), the ratio is `1.7557` at `beta=12` (tends to `2`), not the first sequence. Repair: relabel the sequences `j=1, j=2` (or `d=3, d=5`). earlier report's own labels are correct; only the earlier report summary bullet (and any downstream copy) is off by one half-spin. The obstruction conclusion (fixed-spin truncation loses the identity weight as `beta->infty`) is unaffected.

### 4.4 Random-walk signs: exact cancellation confirmed

Order vertices `[A,B,p,q]`, edges `A-p=+1/2`, `B-p=+1/2`, `A-q=+1/2`, `B-q=-1/2` (`SU(2)` holonomy `-I` four-cycle). Exact `Fraction` checks:
- `P` symmetric; `P^2=(1/2)I_4`;
- individual length-2 walks `A->p->B=+1/4`, `A->q->B=-1/4`; `(P^k)_{AB}=0` for `k=1..15`; truncated resolvent `sum_{k=0}^{13}(1/3)^k P^k` has `AB` entry `0`; exact `(I-tP)^-1_{AB}=0` at `t=1/3`.
This confirms `PROVED` exact cancellation and the invalid termwise-positive random-walk lower-bound route (model/class obstruction only; no Wilson claim).

---

## 5. Circularity and inherited source fidelity

- earlier report, earlier report, earlier report do **not** use quoted v7 Cor. 166, any AI-generated external source, or the target `(GC*_1)`: they are self-contained probability/Gaussian/finite-space arguments. Their labels as model barriers/counterexamples are faithful; no actual-Wilson overclaim appears.
- earlier report/earlier report averaged-loop and master bounds explicitly depend on quoted v7 Cor. 166 and remain `PROVED-CONDITIONAL`; they must not be presented as unconditional Wilson theorems.
- earlier report's SPIN/Bessel formulas are exact and its table matches independently; earlier report's spin-label bullet is the only mislabel found (E2). earlier report's uncorrected local-average wording is a wording-scope erratum (E3), not a flaw in its main master bound.
- earlier report's unbounded witness issue (E1) is a quantifier/precision error relative to the official bounded-`f` `lambda_n`; our clipped repair restores the stated counterexample for bounded functions. No target circularity: the repaired `f_2` is explicit and bounded, and the bound comes from `E[(X_1-X_2X_3)^2]` computed directly.

---

## 6. Ledger status change / consumer verdict

| Ledger item | Before (launch) | earlier report red-team adjudication | Evidence |
|---|---|---|---|
| C16-L1 | OPEN; seed claims unrefereed | Gaussian all-chaos barrier `PROVED` (survives); bounded-density barrier `PROVED` (survives); smooth non-Gaussian counterexample `COUNTEREXAMPLE` survives **after bounded-witness repair E1**; actual Wilson remains `OPEN` | `checks.py` §1-§3; this report §1-§3 |
| C16-L4 | OPEN; seed claims unrefereed | Winding-loop constants + coset inequality + random-walk cancellation confirmed (`PROVED-CONDITIONAL` on v7 for loop bounds / exact for coset+RW); SPIN table confirmed (`NUMERICAL`) with `ERRATUM E2` in earlier report spin labels; `ERRATUM E3` persistent overbroad local-average wording in earlier report; ratio-witness loophole E4 remains `OPEN` | `checks.py` §4-§6; this report §4 |

**Exact labels.** earlier report Theorem 2.1 and earlier report Theorem 1.1: `PROVED` (model classes, independent exact checks). earlier report smooth isotropic full-support family: `COUNTEREXAMPLE` (abstract non-Gaussian measure, now with bounded test `f_2`). earlier report SPIN labels: `ERRATUM`. earlier report Lipschitz local-average wording: `ERRATUM`/scope repair. Averaged winding-loop and shifted-coset bounds: `PROVED-CONDITIONAL` on quoted v7 Cor. 166. SPIN table: `NUMERICAL` (exact Bessel identities underlying it `PROVED`). Random-walk cancellation: `PROVED` exact. E4 ratio witness: `OPEN`. Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)`: `OPEN`. Clay problem: `OPEN`.

---

## 7. Files and reproducibility

- `the working archive report/CLAIM.md` - pre-work lane claim and scope/close criterion.
- `the working archive report/REPORT.md` - this report.
- `the working archive report/checks.py` - pure Python 3 stdlib deterministic checks: §1 Gaussian barrier/tensor/sharpness/parity; §2 bounded-density exact finite PSD; §3 earlier report exact variance identity, clip repair and analytic lower bound; §4 winding-loop incidence/Popoviciu/coset; §5 Bessel/SPIN table and spin-label erratum; §6 random-walk and earlier report local-average counterexample. Exit 0, **232 PASS / 0 FAIL**.
- `the working archive report/checks.log` - captured output (`python3 checks.py > checks.log 2>&1; echo $?` gives `0`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
