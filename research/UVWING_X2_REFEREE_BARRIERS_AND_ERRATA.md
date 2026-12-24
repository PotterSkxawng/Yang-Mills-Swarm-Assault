# Independent Referee Report: Gaussian, Bounded-Density, and Smooth Non-Gaussian Resampling-Poincaré Barriers

## Integrator card

- **Exact claims/labels:** (i) bounded-spectrum Gaussian all-chaos barrier `E_n(f) >= (m/M) Var(f)` - **PROVED** (proof audit PASS; independent exact checks PASS); (ii) smooth isotropic non-Gaussian counterexample `lambda_1 <= (3 eps^2 + eps^4)/(1+eps^2) -> 0` - **COUNTEREXAMPLE** (abstract model; exact identities PASS); (iii) bounded-density barrier `E_n(f) >= (a/b) Var(f)` - **PROVED** (proof audit PASS; exact PSD checks PASS); (iv) two wording/scope errata in the bounded-density report, theorem unaffected; (v) actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` - **OPEN**.
- **Scope:** model classes only (centered Gaussian with `0<mI<=C<=MI`; finite product spaces with `0<a<=dmu/dnu<=b<infty`; an explicit smooth mixture law). Nothing here is an actual 4D SU(2) Wilson theorem or counterexample.
- **Constants:** `m/M` (Gaussian); `a/b` (bounded density); `(3eps^2+eps^4)/(1+eps^2)` (smooth counterexample, sharper values `13/20`, `301/10100`, `30001/100010000`); Wilson density-ratio lower bound `a/b >= exp(-24 beta L^4)` (vacuous on the UV wing; `exp(-336*2^72)` at `k=12`).
- **Files:** `checks.py` (pure Python 3 stdlib, exact `Fraction`), `checks.log` (**114 PASS / 0 FAIL**), `seed_W38-341.log`, `seed_W38-488.log`.
- **One-line public summary:** Clean-room referee replication confirms the Gaussian all-chaos, bounded-density, and smooth isotropic counterexample results with 114 exact checks, and corrects two scope/wording errors in the bounded-density report while leaving actual Wilson open.
- **Opening exploited:** seed theorems and check suites of the UV-wing campaign (Gaussian all-chaos barrier, smooth isotropic non-Gaussian counterexample, bounded-density `a/b` barrier).
- **Ledger item moved:** C16-L3 (all-chaos bounded-density/resampling barriers; smooth non-Gaussian/covariance counterexamples); cross-referee inputs for C16-L1/C16-L2.

---

## 0. Verdict card

| Seed result | Labels claimed | Referee verdict | Evidence |
|---|---|---|---|
| Gaussian all-chaos resampling-Poincaré barrier, `E_n(f) >= (m/M)Var(f)` for all `f in L^2` | `PROVED` (Gaussian model class) | **PASS** - proof complete, constants and quantifiers correct; independent operator and polynomial checks pass | §1, `checks.log` A1-A5 |
| Sharpness `m/M` and rank-one exact law `m/M + m(M-m)/(M(MN-(M-m)))`; `N/(3N-2)` at `m=1,M=3` | `PROVED` | **PASS** - exact rational inverse for `N<=8` and closed form at `N=1024` match | §1.1 |
| Parity `C=I`, `E_1=0`; degenerate Gaussian `m=0`; `Var=2, E_1=0` | `COUNTEREXAMPLE` (abstract boundary) | **PASS** - exact enumeration `N=3,4,5,6,8`; degenerate identity exact | §1.5 |
| Smooth isotropic non-Gaussian law `X=Y+Z`, `Cov=(1+eps^2)I_3`, `lambda_1 <= (3eps^2+eps^4)/(1+eps^2) -> 0` | `COUNTEREXAMPLE` (abstract model) | **PASS** - symbolic `3t+t^2` identity (`t=eps^2`), exact ratios and monotonicity verified; scope wording clarified (`inf` likelihood ratio `0`) | §2 |
| Bounded-density `a/b` barrier `E_n(f) >= (a/b)Var(f)` | `PROVED` | **PASS** - proof complete; all reported finite cases independently verified on the full state space by exact Schur/LDL and all-principal-minors tests, plus two extra cases | §3 |
| Product boundary `a=b=1`; parity `a=0` boundary | `PROVED` / `COUNTEREXAMPLE` | **PASS** for `lambda_1=1` and `a=0` counterexample; **ERRATUM E2**: report's `(Q=C)` is false as a matrix identity (`Q != C`; only `Q >= C` and single-site `f` attains `lambda_1=1`) | §3.4 |
| Actual-Wilson non-applicability explanation | scope note | **ERRATUM E1 (scope/wording):** standard compact Wilson action is bounded, so the density ratio to product Haar **is** bounded at each finite `(beta,L)`; only uniformity fails (`a/b >= exp(-24 beta L^4)` is vacuous on the UV wing). Conclusion “actual Wilson OPEN” is unchanged | §3.5 |
| Inherited `earlier report` E1 (`Var=1/3`) and E2 (`d^{A+2}>2k^A`, bit-length) | `ERRATUM` confirmed | **PASS** - exact replication | §4 |

**Overall:** 114 PASS / 0 FAIL; 2 wording/scope errata, 0 mathematical failures of the three seed theorems. Actual 4D SU(2) Wilson targets remain **OPEN**.

---

## 1. Gaussian all-chaos barrier (proof audit and independent checks)

### 1.1 Statement audited

Let `X` be centered Gaussian with covariance `C` satisfying `mI ⪯ C ⪯ MI`, `0<m<=M<infty`, on a finite coordinate family (in particular a finite torus `Lambda_L`), and for `1<=n<=L` let `V_x` be anchored cubes of side `n`, `P_x f = E[f | X_{V_x^c}]`, and

\[
E_n(f)=\frac{1}{n^4}\sum_{x\in\Lambda_L}\mathbb E\big[\operatorname{Var}(f\mid X_{V_x^c})\big].
\]

Then `E_n(f) >= (m/M) Var(f)` for every real `f in L^2`; equivalently `lambda_n >= m/M`.

### 1.2 Proof audit (PASS)

1. **First chaos.** For `h=a·X`, `E[(h-P_x h)^2] = a_V^T K_V a_V` with `K_V = Cov(X_V|X_{V^c}) = ((C^{-1})_{VV})^{-1}`. From `C ⪰ mI` one gets `C^{-1} ⪯ m^{-1}I`, hence `(C^{-1})_{VV} ⪯ m^{-1}I` and `K_V ⪰ mI`. Each site lies in exactly `n^4` anchored cubes on the torus (`n<=L`, wraparound included), so `E_n(h) >= m||a||^2 >= (m/M)||h||^2`. Thus `B := n^{-4} sum_x (I-P_x) ⪰ (m/M) I` on the first chaos. Quantifiers (`n<=L`, finite family, positive definite `C`) are all respected; the constant is exactly `m/M`.
2. **Tensor lemma.** For an orthogonal projection `T` and `k>=1`, on a tensor basis vector with `q` factors in `ker T`, `I-T^{⊗k}` has eigenvalue `1_{q>=1} >= q/k`, the eigenvalue of `k^{-1} sum_j I⊗...⊗(I-T)⊗...⊗I`. Averaging over cubes and using `B ⪰ (m/M)I` in one factor at a time yields `n^{-4}sum_x(I-T_x^{⊗k}) ⪰ (m/M)I` on `H^{⊗k}`. Correct.
3. **Higher chaos and assembly.** Gaussian conditioning acts on the `k`-th Wiener chaos as `T_x^{⊗k}`; the alternative one-body reduced-density proof `P_x^{⊗k} <= P_x⊗I^{⊗(k-1)}`, `Tr(P_x rho_1)`, `rho_1>=0`, `Tr rho_1=1` also closes with the same constant. Wiener-chaos orthogonality and chaos preservation by every `P_x` give the result for all `f in L^2`. No linearity, locality, boundedness, or smoothness is assumed. Correct.

**Minor reproducibility caveat (not a mathematical error):** the seed check script for the Gaussian theorem contains a few illustration-only lines in its projection section that compare literal constants (tautological PASS entries), and its final section is a placeholder with dead code. These inflate the “59 PASS” count but are not used in the proof. The referee's independent checks below replace them with genuine operator-matrix PSD tests.

### 1.3 Independent exact checks (`checks.py` A1-A5)

- **Rank-one sharpness (A1).** For `C = mI + (M-m)/N J`, exact matrix inversion for `N=4,8,3,5,6` and several `(m,M)` verifies `A C = I`, constant diagonal `A_ii`, exact ratio `mN/(MN-(M-m)) = m/M + m(M-m)/(M(MN-(M-m)))`, strict excess over `m/M`, and closed-form `N=1024, m=1, M=3 -> 512/1535`. The `eps` form `1/(1+eps-eps/N)` agrees identically with the general formula.
- **First-chaos operator PSD on tori (A2).** For explicit rational covariances on a 4-site 1D torus (`L=4`, `n=1,2,3`), a `2x2` torus (`n=1,2`, including full-cover cubes), a near-rank-one covariance `eps I+vv^T` (`eps=1/10`, bound `1/11`), and an 8-site `2x2x2` torus (`n=1`, bound `1/2`), the code builds each conditional projection `P_x` from `C`, verifies `P_x^2=P_x` and `C`-self-adjointness, forms `B=n^{-d}sum_x(I-P_x)`, and verifies `CB-(m/M)C` is PSD by exact Schur/LDL and by all principal minors (up to `8x8`). All pass; e.g. ratios for `a=(1,...,1)` are `4/7` at `n=1`, `4/5` at `n=2`, `5/6` at `n=3`, all above `1/3`; `2/17` above `1/11`; `408/577` above `1/2`.
- **Tensor-power lemma (A3).** Exact matrix checks for rational projections in `R^2` (`k=1,2,3,4`; dimensions up to 16) and `R^3` (`k=2`; dimension 9; three distinct projection types) verify both `I-P^{⊗k} >= k^{-1}sum_j I⊗...(I-P)⊗...I` and `P^{⊗k} <= P⊗I^{⊗(k-1)}` by LDL and, where dimension `<=9`, by all principal minors. All pass.
- **Bivariate Gaussian ratios (A4).** An independent Isserlis/Wick moment engine and conditional-polynomial integrator at `rho=1/2` (`m/M=1/3`) reproduce all 18 test-polynomial ratios `>=1/3`, minimum exactly `1/2`; exact values `X_0 -> 3/4`, `X_0+X_1 -> 1/2`, `X_0X_1 -> 6/5`, `Var(X_0X_1)=5/4`, one-site conditional variance `3/4`. At `rho=0` every ratio is `>=1` with minimum exactly `1`; the degenerate `rho=1` boundary gives `Var(H_2)=2`, `E_1=0`.
- **Parity boundary (A5).** Exact enumeration for `N=3,4,5,6,8`: zero means, covariance `I_N`, `Var(X_0)=1`, and `E_1(X_0)=0` from singleton fibers. Abstract boundary model only.

---

## 2. Smooth isotropic non-Gaussian counterexample (independent replication)

The audited result: `Y` uniform on the four even-parity points of `{±1}^3`, `Z ~ N(0, eps^2 I_3)` independent, `X=Y+Z`, `f(x)=x_1`, singleton cubes.

- **Density/covariance:** mixture of four strictly positive Gaussians, hence `C^infinity` and full support; `E Y=0`, `Cov(Y)=I_3` (exact enumeration), so `Cov(X)=(1+eps^2)I_3`, condition number `1`.
- **Residual identity (exact, symbolic in `t=eps^2`):** for every even-parity state `y_1=y_2y_3`, so `X_1-X_2X_3 = Z_1 - y_2 Z_3 - y_3 Z_2 - Z_2 Z_3`; an independent Gaussian-polynomial expansion over all four states gives `E[(X_1-X_2X_3)^2] = 3t + t^2` coefficientwise. Because `X_2X_3` is a function of the conditioning variables, `E Var(X_1|X_2,X_3) <= E[(X_1-X_2X_3)^2] = 3eps^2+eps^4`; anchors that condition on `X_1` contribute zero, so `E_1(f) <= 3eps^2+eps^4`. `Var(f)=1+eps^2`. Hence `lambda_1 <= (3eps^2+eps^4)/(1+eps^2) -> 0`.
- **Exact values:** `eps=1/2 -> 13/20`, `eps=1/10 -> 301/10100`, `eps=1/100 -> 30001/100010000`; all match; `d/dt [(3t+t^2)/(1+t)] = (3+2t+t^2)/(1+t)^2 > 0`, so the bound decreases as `eps -> 0`.
- **Consistency with bounded-density theorem:** relative to the same-covariance Gaussian `N(0,(1+t)I_3)`, along `x=s e_1` the log-ratio has leading quadratic coefficient `1/(2(1+t)) - 1/(2t) = -1/(2t(1+t)) < 0`, so the likelihood ratio tends to `0`; its infimum is `0` (`a=0`). Thus the example does not contradict the `a>0` hypothesis of the bounded-density barrier. The seed report's phrase “finite Gaussian density ratio” is imprecise: the ratio is finite pointwise and bounded above, but is not bounded below by a positive constant.
- **Verdict:** proof and arithmetic **PASS**; `COUNTEREXAMPLE` valid for abstract probability laws (smooth, full-support, isotropic covariance), not an actual Wilson model.

---

## 3. Bounded-density `a/b` barrier (proof audit and independent matrix replication)

### 3.1 Proof audit (PASS)

For `mu << nu` on a finite product space with density `rho=dmu/dnu` in `[a,b]` (`0<a<=b`), and any cube family with each site in exactly `m=n^4` anchored cubes:
1. Conditional-variance comparison: `E_mu Var_mu(f|F) = inf_g E_mu[(f-g)^2] >= a inf_g E_nu[(f-g)^2] = a E_nu Var_nu(f|F)`, so `E_n^mu(f) >= a E_n^nu(f)`.
2. Product ANOVA: for `f = sum_A f_A`, `E_n^nu(f) = m^{-1} sum_A N(A)||f_A||^2` with `N(A)=#{x: V_x cap A != emptyset} >= m` (pick `i in A`; exactly `m` anchors contain `i`). Hence `E_n^nu(f) >= Var_nu(f)`.
3. Variance comparison: `Var_mu(f) <= E_mu[(f-E_nu f)^2] <= b Var_nu(f)`.
Combining gives `E_n^mu(f) >= (a/b) Var_mu(f)`. The general reference-constant `c` version follows identically. Quantifiers and constants are correct.

### 3.2 Independent full-state-space checks (`checks.py` C)

Unlike the seed script (mean-zero coordinate basis), the referee builds the full `2^N` state-space matrices `C = diag(w) - w w^T` and `Q = sum_x D_x^T diag(w) D_x` with `D_x = I - P_x`, exact `Fraction` arithmetic, and checks `Q-(a/b)C` PSD both by an own pivoted Schur/LDL routine and independently by all principal minors (`n<=8`). Results:

| Law | `a` | `b` | `a/b` | PSD (LDL + minors) |
|---|---|---|---|---|
| product `N=2` | `1/4` | `1/4` | `1` | PASS |
| tilted parity `N=2`, `eps=1/2` | `1/8` | `3/8` | `1/3` | PASS |
| tilted parity `N=2`, `eps=3/4` | `1/16` | `7/16` | `1/7` | PASS |
| general tilt `N=3`, `eps=+1/2` | `1/96` | `23/96` | `1/23` | PASS |
| general tilt `N=3`, `eps=-1/2` | `1/96` | `23/96` | `1/23` | PASS |
| tilted parity `N=3`, `eps=1/2` | `1/16` | `3/16` | `1/3` | PASS |
| **extra:** tilted parity `N=4`, `eps=1/2` (`16x16`) | `1/32` | `3/32` | `1/3` | PASS (LDL) |
| **extra:** generic multi-term tilt `N=3` | `47/1680` | `37/210` | `47/296` | PASS |

- **`a=0` boundary:** uniform even-parity measure on `{±1}^N` has density `2*1_even` relative to uniform (`a=0,b=2`); direct fiber calculation for `N=2,3,4` gives `Var(x_1)=1`, `E_1(x_1)=0`, hence `lambda_1=0`. PASS.

### 3.3 Erratum E2 (wording only): product boundary `Q=C` is false

The seed report (§1.4(4)) states “product measure N=2, a=b=1/4, a/b=1: PASS (Q=C)”, and its check-script docstring says “product boundary: Q should equal C -> lambda=1”. As matrices on the full two-site space, `Q != C`: for the product interaction component `f(x)=x_1x_2`, `Var=1` while `E_1=2` (ratio `2`). What is true and what the code checks is `Q-C PSD` (`Q >= C`); `lambda_1=1` is attained by a single-site function `f=x_1` (`E_1/Var=1`). The theorem and the PSD check are unaffected; only the parenthetical/comment should be corrected.

### 3.4 Erratum E1 (scope/explanation): Wilson action is bounded; density ratio is bounded but degenerates

The seed report (§1.4(5)) writes that no actual Wilson measure has bounded density ratio to product Haar because “the action is unbounded and weight concentrates”. For the standard compact `SU(2)` Wilson action `S(U)=beta sum_p (1 - (1/2)Tr U_p)`, each plaquette term lies in `[0,2]`; with `P=6L^4` plaquettes, `0<=S<=2 beta P`, `Z in [e^{-2 beta P},1]`, and `rho(U)=e^{-S}/Z` satisfies

\[
e^{-2\beta P}\ \le\ \rho(U)\ \le\ e^{2\beta P},\qquad a/b\ \ge\ e^{-4\beta P}=e^{-24\beta L^4}.
\]

So at every finite `(beta,L)` the density ratio **is** bounded and the bounded-density theorem applies with the positive constant `e^{-24 beta L^4}`. What fails is uniformity: on the UV wing (`beta_k=k+2`, `L_k=2^{3k/2}`) this constant is `exp(-24(k+2)2^{6k})`: at `k=12`, `exp(-336*2^72)`, with `log10 = -6.89e23`. The resulting lower bound is vacuous and does not obstruct `(GC*_1)`. The phrases “action is unbounded” and “no bounded density ratio” should be corrected to “bounded at each finite `(beta,L)`, but `a/b -> 0` super-exponentially on the UV wing”. Actual Wilson remains `OPEN`; this is a scope-correction erratum, not a failure of the theorem.

---

## 4. Inherited errata replication (`checks.py` D)

- `earlier report` E1: `u=(1,1,-2)/sqrt6`, `v=(1,-1,0)/sqrt2` are mean-zero orthonormal in the weighted `L^2`; for unit-norm mixtures at weights `w=1/3,1/2,2/5`, the uniform 3-state variance is `1/3`, not `1`. **PASS**.
- `earlier report` E2: at `(k,A,B,d)=(12,10,20,46340)`, `d^2=2,147,395,600 <= 2k^A=123,834,728,448` (old strict condition fails), while `d^{12} > 2*12^{10}` and `d+1=46341 >= bit_length(k^A d^B)=346`. **PASS**.

---

## 5. Final scope verdict

1. The three seed results survive clean-room replication: Gaussian all-chaos barrier **PROVED** (Gaussian class), bounded-density barrier **PROVED** (bounded positive density ratio relative to a product/reference product measure), smooth isotropic non-Gaussian example **COUNTEREXAMPLE** (abstract law).
2. These results sharpen the C16 target map: any Gaussian witness must have divergent covariance condition number; any bounded-density witness must have degenerating `a/b`; bounded upper density, smoothness, full support, and isotropic covariance alone do not imply a positive resampling constant.
3. They do **not** settle actual 4D SU(2) Wilson: Wilson is non-Gaussian (so the Gaussian theorem does not apply), the finite-volume density bound degenerates as `e^{-24 beta L^4}` (vacuous), and the smooth counterexample has `a=0`. Actual `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)`, mass gap, and the Clay problem remain **OPEN**.

**Reproduce:** `cd` to this report's directory; `python3 checks.py > checks.log 2>&1; echo $?` -> exit 0, **114 PASS / 0 FAIL**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
