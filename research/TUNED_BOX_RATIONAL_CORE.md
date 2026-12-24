# earlier report - F1 machine-checked rational core for tuned-box transfer and trace (Campaign C01)

## Integrator card

| Field | Entry |
|---|---|
| **Slot / role** | earlier report · Formalization/Reproducibility 1 (F1), Campaign C01 (Tuned-box actual-Wilson transfer and trace) |
| **One-line public summary** | A Lean 4 kernel-checked rational core (23 exported theorems, standard axioms only) plus a 48-check exact-`Fraction`/interval certificate for the sharp two-block compression tail, tuned-box purity sandwich, sparse-character counterexample, and tuned-box constants. |
| **Exact claims / labels** | **PROVED (Lean 4 kernel):** (1) sharp scalar two-block compression inequality `2abη(1−η)+b²η² ≤ a²b/(2a−b)` with exact completion-of-square identity and equality at `η*=a/(2a−b)`; (2) explicit rational sharpness instance `a=1,b=3/4`, `K=[[1/5,2/5],[2/5,4/5]]`, residual eigenvalue `3/5` with eigenvector `(1,2)` and exact SOS certificates `0≤K≤I`; (3) tail-ratio identity `(2s+s²)/(s/(2−s)) = 4−s²` and `rho_W36` form; (4) finite-list purity/Rényi sandwich cross-multiplied inequalities; (5) sparse `g_K` coefficients vanish through `N` for `K=N+4`, three nonzero coefficients `(-1/4,1/2,-1/4)`, norm squared `3/8`; (6) product-measure Bernoulli bound `(1+η)^P ≥ 1+Pη`. **CERTIFIED COMPUTATION (exact rational/interval):** `c=1/8192`, `δ=e^c−1 ∈ (122077/1e9, 122078/1e9)`, `a_*=log(1/δ) ∈ (9.010852311502157306, 9.010852311502157308)` (width `<1e-30`), Bessel-tail interval rows at `β=1,2`, fixed-box constants `q_T≤186/2821<a_*`, `log(60/31)>1/8192`, ratio majorant grid, exact Chebyshev polynomial identity for `g_K`. **ERRATUM (certified):** the earlier report `N_min` table at `β=2, ε=10⁻⁶` prints `14`, but true minimal integer cutoff is `13` (`rho_12>10⁻⁶≥rho_13`; earlier report scanned an `N` list omitting odd `N≥11`). **OPEN:** actual 4D SU(2) Wilson `X_N(s)≤1/8192`, `(B_tun)`, `(P)`, mass gap. |
| **Scope** | Finite rational algebra, finite-list inequalities, exact rational series enclosures, and Lean 4 kernel checks only. No statement is an actual 4D SU(2) Wilson theorem; no Toy-to-Wilson overclaim. The analytic/operator-norm steps of the compression theorem and all Wilson transfer inputs remain analytic/OPEN. |
| **Constants certified** | `c=1/8192=2⁻¹³`; `δ=e^c−1 ≈ 1.220777633837710765×10⁻⁴`; `a_*=log(1/δ) ≈ 9.01085231150215730609` (18-digit bracket); sharp bound `a²b/(2a−b)`; instance `3/5`; `q_T≤186/2821=0.065934…`; `log(60/31)>0.66`; `g_K` norm² `3/8`. |
| **Files** | `the working archive report/REPORT.md`; `earlier report.lean` (417 lines, `import Init` only); `earlier report.lean`; `earlier report.olean`; `checks.py`; `lean_compile.log` (EXIT:0); `axioms.log` (EXIT:0, 23 theorems); `checks.log` (48 PASS / 0 FAIL, EXIT:0); `CLAIM.md`. |
| **Opening exploited** | earlier report Theorem 1 + sharpness construction; earlier report polynomial-exactness/ratio-majorant algebra; earlier report exact rational `g_K` counterexample and product Bernoulli/Hellinger algebra; earlier report exact tuned-box identity and fixed-box arithmetic; earlier report/049 `Init`-only Lean package pattern. |
| **Ledger item moved** | C01-L5 primary (sharp norm-only tail ceiling finite algebra formalized and sharpness counterexample kernel-checked; Wilson-specific remainder explicitly stays OPEN); C01-L4 supporting (character-truncation finite rational core and exact sparse-character mechanism); C01-L1/L2 supporting (criterion constant dictionary certified to 18 digits and finite-sum purity inequalities). Actual-Wilson status remains OPEN for C01-L1..L8. |

---

## 1. What was done and why it moves the ledger

The C01 campaign reduces the actual-Wilson target to the tuned-box trace criterion
`X_T = log(1+S_T) ≤ c = 1/8192 ⇔ S_T ≤ δ = e^c−1 ⇔ q_T − log M_eff ≥ a_* = log(1/δ)`,
and its strongest unconditional quantitative tail results are finite/algebraic:
the sharp two-block compression bound `δ_N^♯ = e^{3β} c_0³ √r_N/(2−√r_N)` (earlier report),
the finite-list purity/Rényi sandwich (earlier report/076), the exact sparse-character
counterexample showing polynomial exactness plus positivity does not control tails
(earlier report), and the product-measure additive/Hellinger algebra (earlier report).
This slot isolates that rational/finite core, formalizes it in Lean 4 (`import Init`
only, no Mathlib, no `sorry`, no `axiom`, no `native_decide`), certifies transcendental
constants and Bessel-tail rows by exact rational interval arithmetic, and audits
statement fidelity and inherited constants. It changes C01-L5 from an informal
finite-algebra proof to a kernel-checked finite core plus an exact rational extremizer,
and it records one inherited-constant erratum (`N_min` row).

## 2. Lean 4 kernel-checked core (`PROVED`)

File `earlier report.lean` (namespace `YM.earlier report`) imports only `Init`.
It contains 36 theorems: 23 highlighted/audited main theorems and 13 rational/list helpers.
Compilation (`lean -o earlier report.olean earlier report.lean`) exits 0
with only three unused-simp-argument linter warnings. `earlier report.lean` compiles
with `LEAN_PATH=.` and prints for every one of the 23 audited theorems:
`[propext, Classical.choice, Quot.sound]` (the standard Lean kernel axioms). Token scan
of comment-stripped source finds no `sorry`, `admit`, `native_decide`, `implemented_by`,
`extern`, or `axiom` declaration, and the only import is `Init`.

### 2.1 Sharp two-block compression scalar core (earlier report Theorem 1)

- `comp_distance_identity`: for `a>0`, `b≤a`,
  `compBound a b − compQuad a b η = b (a − (2a−b)η)² / (2a−b)`,
  where `compQuad a b η = 2abη(1−η)+b²η²` and `compBound a b = a²b/(2a−b)`.
- `comp_scalar_bound`: for `0<a`, `0≤b≤a`, `0≤η≤1`, `compQuad a b η ≤ compBound a b`.
  This is exactly the scalar optimization step at the end of earlier report's proof
  (`M[2abη − (2ab−b²)η²] ≤ Ma²b/(2a−b)` with `M` normalized to 1); the earlier
  Hilbert-space steps (`‖P K ŵ‖ ≤ M√(d(1−d))`, AM-GM `(1−ζ²)(1−d) ≤ (1−η)²`) are
  analytic and are not claimed as Lean output.
- `comp_eta_star_mem` and `comp_at_eta_star`: `η*=a/(2a−b) ∈ [0,1]` and equality holds.

Explicit rational sharpness instance (kernel-checked):
- `sharp_bound_value`: `compBound 1 (3/4) = 3/5`.
- `sharp_K_psd`: `x K₁₁ x + … = (1/5)(x+2y)²`; `sharp_I_sub_K_psd`:
  `(x²+y²) − xᵀKx = (1/5)(2x−y)²`, hence `0 ≤ K ≤ I` for `K=[[1/5,2/5],[2/5,4/5]]`.
- `sharp_residual_eigenvector`: `[[0,3/10],[3/10,9/20]]·(1,2)ᵀ = (3/5)(1,2)ᵀ`.
- `sharp_attains_bound`: `compQuad 1 (3/4) (4/5) = 3/5`.
  This matches earlier report's construction with `a=1, b=3/4, ρ=4/5, q=√(ρ(1−ρ))=2/5`,
  `D=diag(1,9/16)`, `T−B = [[0,abq],[abq,b²ρ]]`.

### 2.2 Tail-ratio identity (earlier report)

`tail_ratio_cross`: `(2s+s²)(2−s) = s(4−s²)` for all `s`.
`tail_ratio_identity`: for `s≠0` and `s≠2`, `(2s+s²)/(s/(2−s)) = 4−s²`.
`rho_W36_eq`: for `s≠2`, `2s+s² = s(4−s²)/(2−s)`. With `s=√r_N`, this is exactly
`δ_N^{report}/δ_N^♯ = ρ_N^{report}/ρ_N^♯ = 4−r_N`.

### 2.3 Tuned-box finite-list purity/Rényi sandwich (earlier report/076)

Definitions `sumRat`, `sumSq` on `List Rat`. Proved:
`sumSq_le_max_mul_sum` (`∑x² ≤ m∑x` for `0≤x≤m`), `sumSq_mem_le` (`b²≤∑x²` if `b∈l`),
`sum_sq_le_length_mul_sumSq` (Cauchy-Schwarz `(∑x)²≤len·∑x²`), and
`sumSq_le_sum_mul_self` (`∑x²≤(∑x)²` for nonnegative entries).
Bundled `purity_sandwich_core`: for a nonnegative list with attained maximum `b1`,
`sumSq ≤ S·b1`, `b1² ≤ sumSq`, `S² ≤ length·sumSq`, `sumSq ≤ S²`.
When divided by positive `sumSq` and `b1` these are precisely
`M_eff=S/b1 ≤ R_2=S²/sumSq`, `R_2 ≤ M_eff²` (i.e. `√R_2≤M_eff`), `R_2≤rank`,
and `1≤R_2` - the finite rational core of the earlier report/076 sandwich.

### 2.4 Sparse-character counterexample `g_K` (earlier report C1)

`gCoef K n` is the sparse coefficient function with values `-1/4` at `K−3`,
`1/2` at `K−1`, `-1/4` at `K+1`, else `0`.
- `gCoef_zero_le`: for `K=N+4` and all `n≤N`, `gCoef (N+4) n = 0` (so `q_±=1±g_K`
  match Haar moments through degree `N`).
- `gCoef_three_values`: exact nonzero coefficients at `N+1,N+3,N+5`.
- `gK_sq_norm`: `(-1/4)²+(1/2)²+(-1/4)² = 3/8`.
Python `checks.py` additionally verifies the full Chebyshev polynomial identity
`(1−x²)U_{K−1} = −¼U_{K−3}+½U_{K−1}−¼U_{K+1}` for `K=4,5,10,17,25` in exact `Fraction`
coefficients.

### 2.5 Product-measure Bernoulli bound (earlier report Theorem 1(a) core)

`one_add_mul_le_pow`: for `η≥0` and `P∈Nat`, `1+Pη ≤ (1+η)^P`. This is the finite
algebra behind the additive product-measure error `(1+η_N)^P−1`; the full
measure/Hellinger sandwich is analytical and reported in earlier report and checked
algebraically in `checks.py` (squared sandwich and a rational blow-up instance).

## 3. Exact rational/interval certificates (`checks.py` → 48 PASS / 0 FAIL)

Pure Python 3 stdlib (`fractions`, `math.isqrt`), deterministic, no third-party
packages, fresh interval primitives adapted internally from the earlier report exact-interval
conventions (credited).

- **A. Constants.** `c=1/8192`; degree-10 positive Taylor lower bound plus geometric tail
  encloses `δ=e^c−1` with `122077/10⁹ < δ < 122078/10⁹` and
  `1.2207777×10⁻⁴ < δ < 1.2207778×10⁻⁴`; atanh-series log2 and scaled-log enclosure
  give `9.010852311 < a_* < 9.010852312`, more tightly
  `9.010852311502157306 < a_* < 9.010852311502157308` (width `<1e-30`), and direct
  `log δ` agrees with `−a_*`.
- **B. Compression/tail core.** Exact completion-of-square and inequality on 300 random
  rational samples; equality at `η*`; explicit sharpness `3/5`, SOS, eigenvector;
  ratio identity on 100 rational samples; certified Bessel intervals at `β=1` for
  `N=1..4` and at `β=2,N=4` confirm `δ_W36/δ_♯` encloses `4−r_N`, `δ_♯≤δ_W36`, and
  reproduce earlier report table values (`ρ_♯(1,4)≈3.164e−3`, `δ_♯(1,4)≈9.177e−2`,
  `ρ_♯(2,4)≈1.611e−2`, `δ_♯(2,4)≈26.16`). The ratio majorant
  `c_{n+1}/c_n ≤ β/[2(n+2)]` is interval-checked on `β∈{1/2,1,2,5}`, `N≤5`.
- **B12 erratum.** At `β=2`, true sharp `N_min` for targets `10⁻²,10⁻³,10⁻⁴,10⁻⁶,10⁻⁸`
  is `5,7,9,13,16`; in particular `ρ₁₂>10⁻⁶≥ρ₁₃`, so earlier report's table entry `14` for
  `10⁻⁶` is not minimal (its `sharp_tail.py` scanned `Nlist=[1..10,12,14,16,18,20]`,
  omitting odd `N≥11`). The sharp theorem and tail values are unaffected; only the
  `N_min` table row needs the correction `14→13`.
- **C. Counterexample algebra.** Sparse `g_K` coefficient checks for `N=0..200`;
  Chebyshev polynomial identity; Bernoulli grid; Hellinger square inequality
  `(1−B^P)² ≤ 1−B^{2P}`; rational blow-up `(99/100)¹⁰⁰⁰ < 10⁻⁴`.
- **D. Fixed-box arithmetic (earlier report).** `Tδ_T≤6/(31T)` gives `≤2/31`,
  `δ_T≤2/93`, `q_T≤(2/31)/(1−2/93)=186/2821`; exact `186/2821 < a_*`;
  interval `log(60/31)>1/8192` and `>0.66`, ratio to `c` `>1.9`.
- **E. Purity sandwich.** Direct exact-`Fraction` checks of
  `1≤√R₂≤M_eff≤R₂≤rank` on 200 random nonnegative rational lists, equivalent to the
  four cross-multiplied Lean inequalities.
- **F. Audit.** Lean source imports only `Init`; banned-token scan clean; all 23
  theorems present and all 23 `#print axioms` lines present; SHA-256 recorded
  (`earlier report.lean` = `eebbd257…610cea`, 417 lines, 36 theorems).

## 4. Statement-fidelity audit and inherited constants

| Seed claim | Formalized/certified core | Fidelity caveat |
|---|---|---|
| earlier report Thm 1 sharp two-block bound | scalar `comp_scalar_bound`, completion identity, `η*` equality, explicit `3/5` sharpness instance in Lean; random rational samples and table rows in Python | Hilbert-space Cauchy-Schwarz/operator-norm reduction is analytic, not Lean; `M` normalized to 1 in Lean |
| earlier report `δ_W36/δ_♯=4−r_N` | exact algebra `tail_ratio_identity`, `rho_W36_eq`; Bessel interval rows | Bessel functions are certified in Python by exact rational series, not Lean |
| earlier report/076 purity sandwich | `purity_sandwich_core` cross-multiplied inequalities; direct exact checks | no square-root/log in Lean; implication to `R₂, M_eff` is rational division algebra |
| earlier report C1 sparse `g_K` | `gCoef` vanishing, three coefficients, norm² `3/8`, Chebyshev identity in Python | positivity `1±g_K∈[0,2]` uses analytic range `|sinθ sin Kθ|≤1`, not Lean |
| earlier report Thm 1(a) Bernoulli input | `one_add_mul_le_pow`; Hellinger square and blow-up in Python | full measure-theoretic TV theorem not formalized |
| earlier report ratio majorant / polynomial exactness | ratio majorant interval-checked on grid; exact-zero-moment mechanism captured by `g_K` | full formal-power-series Theorem 2 not formalized |
| earlier report constants `c,δ,a_*`, fixed-box bounds | exact rational/interval certificates in Python | transcendental equalities `δ=e^c−1`, `a_*=log(1/δ)` rely on analytic series theorems stated in report; Lean contains only rational algebra |
| earlier report `N_min` table | true `N_min(2)` recertified; **erratum** `14→13` at `ε=10⁻⁶` | other β rows may share restricted-`Nlist` issue outside this audit's scope |

No conflict with earlier report/069/086/097 theorem statements was found; the only new erratum
is the earlier report `N_min(β=2, ε=10⁻⁶)` entry (14 should be 13 over all integer `N`).

## 5. What remains OPEN

- Actual 4D SU(2) Wilson `X_N(s)≤1/8192` at one pinned tuned box, `(B_tun)`, `(P)`,
  principal-box limits, and mass gap: **OPEN**.
- Operator-norm/Hilbert-space analytic bridge in earlier report (Cauchy-Schwarz and AM-GM
  steps) sits outside the `Init`-only Lean file.
- earlier report full formal-power-series polynomial-exactness theorem and general tail
  majorants are not formalized; only the ratio majorant grid and exact-zero-moment
  counterexample core are covered.
- Recertification of all `N_min` rows over all integer `N` (beyond the β=2 sample).

## 6. Reproduction

```sh
cd the working archive report
[redacted]/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean \
  -o earlier report.olean earlier report.lean > lean_compile.log 2>&1
LEAN_PATH=. [redacted]/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean \
  earlier report.lean > axioms.log 2>&1
python3 checks.py > checks.log 2>&1
```

Expected: Lean compile exit 0; axiom audit exit 0 with
`[propext, Classical.choice, Quot.sound]` for all 23 theorems; `checks.log`
48 PASS / 0 FAIL, exit 0.

## 7. Public submission

Submitted via
`python3 the release process/submit_public.py --wave report --slot earlier report --title "Lean 4 rational core for tuned-box transfer and trace" --summary "Kernel-checked sharp compression tail, purity sandwich, sparse-character counterexample, and exact tuned-box constant certificates" --theme principal --src the working archive report/REPORT.md --dest research/TUNED_BOX_RATIONAL_CORE.md`
(see `submission.log`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
