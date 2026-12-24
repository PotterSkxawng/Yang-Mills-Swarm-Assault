# Certified exact arithmetic for the Smith fixed-box seed chain and the Gaussian block-Jacobi obstruction

**Role:** Campaign C18, E1 Computation/Certification · **Date:** 2026-12-23
**Reproducibility files:** `REPORT.md` (this report); `certify_w38_295.py` (pure Python 3 stdlib, deterministic, reads no files); `certify.log` (**110 PASS / 0 FAIL**); `probe_bjac.py` (early prototype of the block-Jacobi computation, superseded by §3 of the certifier).

**Labels (strict):** `PROVED` = exact finite algebra/linear algebra or complete elementary proof here; `CERTIFIED NUMERICAL` = reproducible residual/interval-bounded floating-point computation; `QUOTE` = source locator; `OPEN` = actual-Wilson analytic input not proved here or in the sources.

---

## 0. Bottom line

1. **All inherited arithmetic in Smith's seed-to-gap chain checks exactly.** Every displayed rational constant and inequality in Lemma `s09:lem:doubling` (sec09.tex 4154-4302), Cor. `s03:cor:twist` (sec03.tex 3587-3605), the `2/137` seed thresholds (sec03.tex 3885-3989; sec09.tex 4304-4553) and the `SU(2)`/`SU(3)` flux numbers was independently recomputed in exact `Fraction`/80-digit `Decimal` arithmetic. **110 PASS / 0 FAIL.** No erratum was found in any audited constant.
2. **New certified threshold/obstruction result for the printed rational certificate (`PROVED` exact bracketing).** With Smith's fixed constants `(b_k,c_k)`, the printed induction of Lemma `s09:lem:doubling` remains valid up to the exact boundary
   `s_max = 0.014675034486216392...`, bracketed by exact rationals
   `1834379310777049/125000000000000000 < s_max < 14675034486216393/1000000000000000000` (width `10^-18`),
   and the binding constraint is the `k=3` Step-5 squaring inequality `c_3 (2-y_3(s)^2) >= b_3^2 rho(b_3 s)^2` (not the recursion at `k=2`, whose bound is `64/4355 = 0.014695752...`). Smith's `s_* = 2/137 = 0.014598540...` lies at `0.994787...` of `s_max` (margin `7.6494e-5`): the printed threshold is valid and uses 99.48% of the available budget of this certificate. It cannot be raised beyond `s_max` while keeping `(b_k,c_k)` and the rational majorant `rho`.
3. **Independent verification of the Gaussian block-Jacobi row sums (Remark `s09:rem:typical-boundary`).** Proved identity `c(M) = lambda_max(H_M)` with `H_M` the cube-face restriction of the Dirichlet inverse (`PROVED`). For `M=2`, an exact rational characteristic-polynomial + Sturm certificate gives `c(2)=5/24`, i.e. `8c(2)=5/3=1.666666...` exactly (paper: `1.6667`). Certified interval bounds reproduce `8c(3)=2.3048604` (paper `2.3049`) and `8c(4)=2.8696776` (paper `2.8697`), and extend the table with `8c(5)=3.3545827`. Spectral radius `rho(K)=1` and failure of all weighted row-sum contractions are proved structurally.
4. **Scope.** These are exact finite/combinatorial certifications of the printed existence-side reduction and its leading-order obstruction. **No actual 4D SU(2) Wilson bound is claimed**: the fixed-box seed `D_N(h;ell_0) <= 2/137` (`E`), `(I1)`, `(I2)` and UV-OS remain `OPEN`.

---

## 1. Exact-rational audit of Lemma `s09:lem:doubling`

Source: `sec09.tex` 4154-4302 ("Dyadic doubling of the defect"); used in Prop. `s09:prop:seed` (4304-4350) and Remark `s09:rem:seed-input` (4352-4366).

**Printed data.** `s_* = 2/137`, `C_* = 1708/25`, `b = (1, 251/125, 4047/1000, 4111/500)`, `c = (51/100, 52/25, 871/100, 77/2)`, `rho(u) = (1+u/6)/(1-u/3)`.

| Audited claim | Exact recomputation | Verdict |
|---|---|---|
| `C_* s_* = 3416/3425 < 1` | `1708/25 * 2/137 = 3416/3425` | PASS |
| `8 c_0 + 4 c_1 + 2 c_2 + c_3 = C_*` | `1708/25` | PASS |
| `b_k s_* < 1/4` | `2/137`, `502/17125`, `4047/68500`, `4111/34250` (all `< 1/4`) | PASS |
| `(b_k s_* rho(b_k s_*))^2 < 2` | `0.0002162553`, `0.0008849292`, `0.0037040117`, `0.0162646465` (all `< 2`) | PASS |
| `c_k - b_k^2 rho_k^2/(2-(b_k s_* rho_k)^2)` printed fractions | `810980851/313935760100`, `55503632953889346/18966345793528796825`, `16057194115959632684/4223874889356401239775`, `10230784753180262157/362261506669584023836` | all PASS exactly |
| `b_{k+1} - 2 b_k - c_k s_*` printed fractions | `19/34250`, `87/137000`, `29/34250` (all `>0`) | PASS |
| `2/C_* = 50/1708 = 25/854` | exact | PASS |

**Note on the printed "four differences".** The expression printed at `sec09.tex:4242` is `c_k - b_k^2 rho_k^2/(2-(b_k s_* rho_k)^2)`, i.e. the numerator is `b_k^2 rho_k^2` (matching the `delta^2` coefficient needed in Step 5), not `(b_k s_* rho_k)^2`. Both reading and all four listed fractions were checked exactly; the actual Step-5 slack `c_k - y_k^2/(2-y_k^2)` is positive and large (`0.50989`, `2.07956`, `8.70814`, `38.4918`).

**Rational majorant (Step 4) checked algebraically.** Verified for rational test points and by symbolic identities:
- `a(u) := 1 + u rho(u) = (u^2+4u+6)/(2(3-u))`;
- `a'(u) - a(u) = u^3/(2(3-u)^2)`, so `(e^{-u} a(u))' = e^{-u} u^3/(2(3-u)^2) >= 0` and `e^{-u}a(u) >= a(0)=1`, hence `e^u - 1 <= u rho(u)` on `[0,3)`;
- `rho'(u) = 1/[2(1-u/3)^2] > 0`, so `rho` is increasing on `[0,3)`.

Together with the checked constants, this gives a complete finite verification of the printed implication: if `delta = D(v_0) <= s_*` then `D(v_0+1) <= C_* delta^2` and `q_{j+1} <= q_j^2`, `q = C_* delta`, with the consequences `vartheta <= delta_j/4`, `gap >= ell_0^{-1} log(1/q)`, and `q <= 3416/3425` in Prop. `s09:prop:seed`.

### 1.1 Certified threshold boundary of the printed certificate

With `(b_k,c_k)` fixed, the induction needs, for every `k=0..3`, the Step-5 squaring inequality
`G_k(s) := c_k (2 - y_k(s)^2) - b_k^2 rho(b_k s)^2 >= 0`, `y_k(s)=b_k s rho(b_k s)`, on `y_k(s)^2<2`,
and for `k=0,1,2` the recursion inequalities `2 b_k + c_k s <= b_{k+1}`.

- Recursion bounds `(b_{k+1}-2b_k)/c_k`: `4/255 = 0.0156862745`, `31/2080 = 0.0149038462`, `64/4355 = 0.0146957520`.
- Squaring roots (`G_k(s)=0`, 80-digit bisection): `k=0: 0.019575081448`, `k=1: 0.015275031541`, `k=2: 0.014698874708`, `k=3: 0.014675034486`.
- **Binding constraint:** `k=3` squaring root, with exact rational sign certificate:
  `G_3(1834379310777049/125000000000000000) > 0` and
  `G_3(14675034486216393/1000000000000000000) < 0`, both with `y_3(s)^2 < 2` (exact `Fraction`).
  Hence `s_max in (0.014675034486163920, 0.014675034486216393)` and `2/137 < s_max`.
- Summary: `s_* = 2/137 = 0.014598540146` is valid; `s_*/s_max = 0.99478745...`; the nearest other constraint is `k=2` squaring `0.0146988747`, then recursion `k=2` `64/4355 = 0.0146957520`. The printed constants cannot accommodate any `s_* > s_max` without changing the rational certificate. (Labels: the exact rational inequalities are `PROVED`; the decimal root values are `CERTIFIED NUMERICAL`.)

---

## 2. High-precision audit of seed/twist/flux arithmetic

All values independently recomputed with 80-digit `Decimal`; comparisons are exact `Fraction` where rational.

| Claim (locator) | Recomputed | Verdict |
|---|---|---|
| `30/2055 = 2/137`; `3/274 = (3/4)(2/137)`; `30/16440 = 1/548` (`s03` 3946, `s09` 4509) | exact | PASS |
| `30(37/100)^8 = 0.010537438 < 0.010538`; `30(3/5)^16 = 0.008463330 < 0.008464`; `30(39/50)^32 = 0.010571790 < 0.010572`; all `< 3/274 = 0.010948905` (`s03` 3880-3882) | exact rational `<` | PASS |
| `sqrt(2 e^{-3/2192}-1) = 0.998631386...`; `sqrt(2 e^{-1/548}-1) = 0.998175181...`; `>0.99863`, `>0.99817` (`s03` 3589-3600) | matches | PASS |
| `8 log(20000/19801) = 0.0799986566... > 199/2500 > 2/137`; `199*137=27263 > 5000` (`s03` 3592-3604) | exact/decimal | PASS |
| SU(3): `1-27(1-e^{-3/2192})=0.963072721`, `sqrt=0.981362686 > 0.98136`; `1-27(1-e^{-1/548})=0.950774854`, `sqrt=0.975076845 > 0.97507` (`s03` 3618-3632) | matches | PASS |
| `45 log 2 = 31.191623...` (printed `31.2`); `45 log 3 = 49.437553`; `log(16440*7) = 11.6533828` (printed `11.65`); `30 eta <= 1/548 iff eta <= 1/16440` (`s09` 4519, 4534-4542) | matches | PASS |
| `log(3425/3416) = 0.002631195788` (rounds to `0.0026312`); `log(137/4)=3.533...`; `30 Theta e^{-x} <= 2/137 iff x >= log(2055 Theta)` (`sec01` 348; `s09` 4316, 4488-4509) | matches (threshold identity checked at 3 test Theta) | PASS |
| `nu_s = e^{1/5480}-1 = 1.824984026e-4` (printed `1.825e-4`); `nu_s/2 = 9.1249201316e-5` vs `1/10959 = 9.1249201557e-5` (`s03` 3963-3966) | matches to `2.5e-13` (`nu_s/2 < 1/10959`; see note) | PASS |
| Illustration: `0.87 e^{-7.5} = 4.811834e-4 < 4.82e-4 < 1/2055 = 4.86618e-4`; `(S-t0)Delta = (5/2)*3 = 7.5` (`s03` 3949-3954) | matches | PASS |
| Peierls arithmetic: `81/400 - 1/5 = 1/400`; `5(theta/5)^2 = theta^2/5`; `theta = g p/2` gives action gap `p^2/1600 >= p^2/1700` (`s09` 3461-3463) | exact | PASS (printed `1/1700` is a valid weaker constant) |

**Rounding clarifications (not errata).** (i) `45 log 2 = 31.191623` *rounds* to the printed `31.2` (it is not `>31.2`). (ii) `log(3425/3416) = 0.0026311958` rounds to `0.0026312`. (iii) `nu_s/2` is smaller than `1/10959` by `2.53e-13` (relative `2.8e-9`); the printed `≈` is correct, and any implication using `<= nu_s/2` then `<= 1/10959` is in the valid direction. None changes a logical step.

---

## 3. Gaussian block-Jacobi obstruction (Remark `s09:rem:typical-boundary`)

Source: `sec09.tex` 3480-3505. On `Z^4`, partition into cubes `Q` of side `M`. Let `D` be the block-diagonal part of `-Delta` (Dirichlet Laplacian on each cube, diagonal `8`), `O = D - (-Delta)` the coupling across faces, and `K = D^{-1/2} O D^{-1/2}`. Then `c_{QQ'} = ||D_Q^{-1/2} O_{QQ'} D_{Q'}^{-1/2}||` is identical for the 8 face-neighbours by symmetry, and the paper's row sum is `8 c_{QQ'}`.

### 3.1 Face-Green reduction (`PROVED`)

Let `D_M` be the `M^4 x M^4` cube Dirichlet Laplacian and `E_P` the injection of the `r=M^3` vertices of a face `P` of the cube. Let `H_M = E_P^T D_M^{-1} E_P` (symmetric positive definite, rational).

**Theorem 1.** For every `M >= 2`, `c(M) := ||D_M^{-1/2} O_{Q,Q'} D_M^{-1/2}||_2 = lambda_max(H_M)`.

**Proof.** By translation `D_{Q'}=D_M`. `O_{Q,Q'}` is a partial isometry mapping the face `N` of `Q'` (coordinates `x_1=0` after translation) to the face `P` of `Q` with identical tangential coordinates, so `O D_M^{-1} O^T = E_P G_N E_P^T` with `G_N` the `N`-block of `D_M^{-1}`. Reflection of the first coordinate around the cube centre maps `N` to `P` and commutes with `D_M` (the cube Dirichlet Laplacian is reflection-invariant), so in matching tangential coordinates `G_N = H_M`. Hence the nonzero eigenvalues of `(D_M^{-1/2} O D_M^{-1}) O^T D_M^{-1/2}` equal those of `H_M^{1/2} G_N H_M^{1/2} = H_M^{1/2} H_M H_M^{1/2} = H_M^2`, which are `lambda_i(H_M)^2`. Since `H_M` is symmetric positive definite, `c(M)^2 = lambda_max(H_M)^2` and `c(M)=lambda_max(H_M)`. ∎

### 3.2 Exact rational certificate for `M=2` (`PROVED`)

Built the `16 x 16` rational matrix `D_2`, inverted it exactly in `Fraction` arithmetic, extracted the `8 x 8` face matrix `H_2`, and computed its monic characteristic polynomial by Faddeev-LeVerrier (exact rationals). Results (all reported PASS in `certify.log`):
- `H_2` is symmetric and positive diagonal; `p(H_2)` is monic degree 8; `p(5/24) = 0` exactly; `p(lambda) = (lambda - 5/24) q(lambda)` with remainder `0`;
- squarefree part of `q` has degree 3 and exact rational Sturm sequence counts **0 distinct roots above `5/24`** (3 distinct roots below; the remaining multiplicities come from cube-face symmetry, and `H_2` is symmetric so all eigenvalues are real);
- therefore `lambda_max(H_2) = 5/24`, so `c(2)=5/24` and `8c(2) = 5/3 = 1.6666666667...` **exactly**. The printed `1.6667` is exact rational `5/3`.

### 3.3 Certified intervals for `M=3,4,5` (`CERTIFIED NUMERICAL`)

`H_M` was assembled by applying `D_M^{-1}` (via separable 4D sine transform) to the `M^3` face basis vectors; `lambda_max(H_M)` was computed by symmetric power iteration. For symmetric `H`, if `v` is a unit vector, `mu = v^T H v` and residual `r = ||Hv - mu v||`, then `lambda_max(H) in [mu, mu + r]` (spectrum is real and at some eigenvalue within `r` of `mu`; the upper bound is conservative). Adding a `10^-12` floating slack gives:

| `M` | computed `8c(M)` | certified interval (schematic) | exact-arithmetic paper value | status |
|---|---|---|---|---|
| 2 | `1.6666666667` | exact `5/3` | `1.6667` | `PROVED` exact |
| 3 | `2.3048603818` | `8c in [2.30486038, 2.30486045]` | `2.3049` | PASS (`CERTIFIED NUMERICAL`) |
| 4 | `2.8696776256` | `8c in [2.86967762, 2.86967772]` | `2.8697` | PASS (`CERTIFIED NUMERICAL`) |
| 5 | `3.3545827305` | `8c in [3.35458272, 3.35458282]` | (new value) | `CERTIFIED NUMERICAL` |

All three printed numbers (`1.6667`, `2.3049`, `2.8697` for `M=2,3,4`) are independently reproduced to their quoted 4-decimal accuracy, and all `8c(M)>1` (`5/3`, `2.3049`, `2.8697`, `3.3546`).

### 3.4 Spectral radius and failure of weighted row-sum contraction (`PROVED`)

- `K = D^{-1/2} O D^{-1/2} = I - D^{-1/2}(-Delta)D^{-1/2}` is symmetric; `O >= 0` entrywise (off-diagonal `+1` on crossing edges), so `K >= 0` entrywise; `P = D^{-1/2}(-Delta)D^{-1/2} >= 0` in Loewner order, hence `K <= I`. Since `K` is symmetric with nonnegative entries, its spectral radius equals its largest eigenvalue (Perron-Frobenius). Since `(-Delta) 1 = 0` and `(D-O)1 = (-Delta)1 = 0`, we get `K D^{1/2}1 = D^{-1/2} O 1 = D^{-1/2} D 1 = D^{1/2}1 >0`, so `1` is an eigenvalue with positive eigenvector; hence `lambda_max(K) = rho(K) = 1`.
- On a periodic torus of side `L M` the constant vector is in the kernel of `-Delta`, so `lambda_max(K)=1` exactly on every finite torus too; on the infinite lattice, approximate constant vectors `D^{1/2} psi_R` supported on large boxes give Rayleigh quotient of `I-K` tending to `0`, so `1` belongs to the spectrum of `K`.
- Any exponential weight `e^{mu |Q-Q'|} >= 1` multiplies the nonnegative entries of `K` upward, so the weighted operator `K_mu` is entrywise `>= K` and (by positive-kernel monotonicity / Collatz-Wielandt) has spectral radius `>= 1`. Hence no block side, weight `e^{mu |Q-Q'|}` or gauge choice can make the weighted row sums uniformly `< 1`; this is the structural content of Remark `s09:rem:typical-boundary`. The apparent tension `8c(M)>1` vs `rho(K)=1` is explained: `sum_{Q'} ||K_{QQ'}|| >1` is an upper-bound (block norm sum) test, not the spectral radius; the long-wavelength constant mode forces `rho(K)=1` while the block-norm row sum in every finite face already exceeds `1` for `M>=2`.

This confirms that the single-scale Dobrushin contraction of the terminal small-coupling block law is genuinely excluded at leading order; the gap must come from the fixed-box seed route or from a strong-coupling terminal scale, not from a single-scale block-Jacobi estimate.

---

## 4. Consumer bridge and campaign status

- **Seed-to-gap reduction (Smith Prop. `s09:prop:seed`, Lemma `s09:lem:seed-torus`).** Our exact audit verifies every arithmetic link of: `D_N(h;ell_0) <= 2/137` (all `N>=K`) implies `q <= 3416/3425`, `m_{ell_0} >= ell_0^{-1} log(3425/3416)`, `vartheta <= (50/1708) q^{2^{j-1}}`, and Hypothesis 10.16 on dyadic boxes `ell_N = 2^{j_N} ell_0` with `N 2^{-j_N} -> 0`. The converse Lemma `s09:lem:seed-torus` arithmetic (`2/137 = 30/2055`, `1/548`, `31.2`, `11.65`, `2055 Theta` threshold) was checked.
- **What is NOT certified.** The hypothesis `D_N(h;ell_0) <= 2/137` for the actual Wilson law (`E`/Hyp. 10.16), the UV-transfer Remark 4.7 reading (`0<beta_B<=1/7`; source-reading), `(I1)`, `(I2)`, residual-`R_nu` OPE and the UV-OS reconstruction remain `OPEN`. The Gaussian block-Jacobi computation concerns the leading free-field obstacle only; it is not a Wilson measure computation.
- **Lean / formalization relevance.** The exact rational data of §1 (`b_k,c_k,C_*,s_*`, the four displayed differences, the three recursion differences, the rational bracket `s_max in (1834379310777049/125000000000000000, 14675034486216393/1000000000000000000)`) and the `M=2` exact `5/3` char-poly/Sturm certificate are directly formalizable rational cores. The `0<beta_B<=1/7` patch remains the source/statement lock (unchanged; no arithmetic defect found).
- **Errata status.** None in the audited constants. Clarifications recorded in §1 (printed difference numerator is `b_k^2 rho_k^2`), §2 (rounding of `31.2`, `0.0026312`; `nu_s/2` is below `1/10959` by `2.5e-13`; printed Peierls exponent `p^2/1700` is weaker than the exact `p^2/1600`), and §3 (binding threshold constraint is the `k=3` squaring inequality; the paper's `2/137` is within 0.52% of the exact boundary `s_max` of the printed certificate).

**Reproducibility.** From the repository root:
`python3 certify_w38_295.py > certify.log 2>&1`
prints **110 PASS, 0 FAIL** (pure Python 3 stdlib; deterministic; reads no files). The public candidate is `REPORT.md`; `certify_w38_295.py` is supplied as a public-safe extra.

**Exact labels.** `PROVED`: exact rational arithmetic of Lemma `s09:lem:doubling`, rational majorant identities, exact rational bracket for `s_max`, face-Green identity `c(M)=lambda_max(H_M)`, exact `c(2)=5/24` (`8c=5/3`) char-poly/Sturm certificate, spectral-radius argument `rho(K)=1`. `CERTIFIED NUMERICAL`: decimal root values and residual-bounded `8c(M)` for `M=3,4,5`. `QUOTE`: Smith TeX locators. `OPEN`: actual 4D SU(2) Wilson seed `D_N(h;ell_0)<=2/137`, `(I1)`, `(I2)`, Remark 4.7 reading, UV-OS and mass gap; Clay problem unsolved.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
