# Kernel-Checked Lean 4 Core for Literal L10 / (E1) / (SI+), Moving Coboundaries, Transients, and Forcing

## Integrator card

- **Exact claims and labels.**
  1. **PROVED (kernel-checked Lean 4 exact rational/algebraic core).** `Core.lean` proves 21 theorems in Lean 4 core only (`Init.Data.Rat`, no Mathlib): the unnormalized moving-CFN residual identity; the forced-CFN sign identity with `-eps/u'`; the stationary quadratic coboundary; the alternating period-2 rescue; the normalization obstruction `>= 1/4` and its attainment at `11/20`; positivity and geometric finite sums; the exact saturated block-map orbit, offsets, partial sums `4(1 - 2^{-N})`, and exact finite-prefix minimax radius `1 - 2^{-N}`; the general iterate telescoping identity in both `sumc` and `a_N` sign conventions; and the scalar constant-term algebra (every solution is initial value plus centered partial sum; center shift by `N(B-B')`).
  2. **PROVED (exact reproducibility and audit certificate).** `certify.py` independently runs 63 checks with 0 failures: strips comments and audits `Core.lean` for zero `sorry`/`admit`/`axiom`/`unsafe`/`native_decide`/`implemented_by`/`extern`/`opaque`/`partial` tokens; parses all 21 `#print axioms` reports and confirms each is a subset of `{propext, Classical.choice, Quot.sound}` with no `sorryAx`; recomputes constants; and rechecks all finite identities, 200 random and extremal Abel trials, saturated sums/minimax, telescope, and scalar algebra with exact `Fraction` arithmetic.
  3. **Not kernel-checked in Lean (paper/model-class only, honestly labeled).** Analytic bounds with log powers and explicit `C_v`; the full infinite scalar affine-quadratic classification using future-tail series `beta_k = -sum lambda^n ell_{k+n}`, `gamma_k = -sum lambda^{2n} q_{k+n}` (requires infinite series/order completeness, unavailable in Lean core without Mathlib); the stationary/asymptotic rate frontiers; and the general Abel inequality (paper proof, plus exact finite and extremal checks in `certify.py`).
  4. **Actual 4D SU(2) Wilson status: OPEN.** Nothing here proves or refutes actual-Wilson `(SI+)`, `(SI+)_as^{32}`, a bounded moving coboundary, `B_eff <= B_L`, `B_eff = B_L`, literal L10/`(E1)`, transient centering, UV transfer, existence, or mass gap. All formal statements are exact model-class/algebraic statements.
- **Scope:** exact rational-function algebra over `Rat`, finite rational sequence/sum identities, and the exact block-map/Gaussian model-class saturated transient; no analytic real-variable inequality in Lean and no actual-Wilson estimate.
- **Constants (independently recomputed):** `c_G = 11/(3 pi^2) = 0.3715110066885718...`; `c_* = 17/(3 pi^4) = 0.0581738994432112...`; `gamma_2 = c_*/c_G^2 = 51/121` exact; `B_L/A_L = 17/(11 pi^2)`; `A_L(3) = 0.408146557323525`, `B_L(3) = 0.063910560808055`, `A_L(13) = 0.952906917895741`, `B_L(13) = 0.149213105997897`; `c_* - 0.058 = 1.7389944e-4`. Normalization minimax gap `1/4`; Abel sharp constant `2M/v_{N-1} - M/v_0 <= 2M/h`; saturated partial sums `4(1 - 2^{-N})`; finite-prefix minimax `1 - 2^{-N}`.
- **Files:** `CLAIM.md`, `Core.lean`, `Core.log`, `certify.py`, `certify.log`, `REPORT.md`.
- **One-line public summary:** A Lean 4 core development kernel-checks 21 exact rational/algebraic theorems behind the moving-coboundary and forcing-sign identities, normalization obstruction, saturated transient sums and finite-prefix minimax, iterate telescoping, and scalar partial-sum algebra, with zero `sorry` and only standard Lean axioms; actual-Wilson L10/E1/(SI+) remain open.
- **Opening exploited:** The prior-wave exact-arithmetic certificate covered the moving-CFN substitution identity, forcing sign, stationary quadratic coboundary, nonlinear telescoping, scalar classification, sharp Abel lemma, normalization obstruction, and saturated transient model, but made no Lean claim because the shared Mathlib build cache was unavailable then. The pinned Lean 4 core toolchain is usable now; this report converts the rational/algebraic core into kernel-checked Lean theorems with an explicit axiom audit, and records the Lean-core boundary (no Mathlib oleans) precisely.
- **Ledger items moved:** Campaign C12 rational/algebraic core of C12-L2 (moving-CFN identity, `B` uniqueness skeleton), C12-L3 (scalar reduction algebra and constant-term classification skeleton), C12-L5 (normalization/sign errata and saturated transient identities), and C12-L7 (model-class separators including exact finite-prefix minimax), plus the C12-L8 formal-statement leaf inventory. Ledger status change claimed: these rational/algebraic sub-claims move from "paper/external-arithmetic certificate only, no kernel-checked Lean" to "kernel-checked Lean 4 certificate, exact rational/algebraic model-class scope"; no actual-Wilson target changes and all actual-Wilson leaves remain OPEN.
- **Opening -> result -> ledger status change:** prior-wave certificate without Lean kernel check -> 21 Lean 4 core theorems with `#print axioms` audit (zero `sorry`, only `propext`, `Classical.choice`, `Quot.sound`) plus 63/63 independent exact checks -> C12-L2/L3/L5/L7 rational/algebraic core certified as kernel-checked in the stated abstract/model-class scope, actual-Wilson status unchanged OPEN.

## 1. What the Lean kernel checks

All theorems live in `Core.lean` (namespace `W40237`, file header states scope). `Core.log` is the captured output of the `#print axioms` commands.

| Theorem | Statement kernel-checked | Seed correspondence / scope |
|---|---|---|
| `rat_sub_div`, `rat_last1`, `rat_last2` | Exact rational identities with nonzero denominators used in the moving-CFN algebra. | Helper algebra for the seed moving-CFN identity (2.1) and two-scale identity (2.2). |
| `movingCFN_identity` | With `u' = u - A - c/u - r`, `a' = a + c - B + theta`, `v = u + a/u`, `v' = u' + a'/u'`: `v' - v + A + B/v = theta/u' - r + (a+c-B)(A+c/u+r)/(u u') - B a/(u^2 v)`. No `a_k(0)=0` normalization is used. | Exact algebraic core of the unnormalized moving-CFN theorem and `C_v` bound derivation; model/abstract. |
| `forcedCFN_identity` | With forcing `eps` in `u' = u - A - (c+eps)/u - r` and `a' = a + c - B`: residual equals `-eps/u' - r + (a+c+eps-B)(A+(c+eps)/u+r)/(u u') - B a/(u^2 v)`. | Exact sign erratum `-eps/u'` (not `+eps/u'`); model/abstract. |
| `stationary_quadratic_coboundary` | `statPrim lam ell Q (lam*d) - statPrim lam ell Q d = ell*d + Q*d^2` for `statPrim lam ell Q d = -ell*d/(1-lam) - Q*d^2/(1-lam^2)`, with `1-lam != 0`, `1-lam^2 != 0`. | Stationary quadratic coboundary and sharpened `C_a` algebra; model/abstract. |
| `alternating_rescue` | Period-2 rescue with `c_even = 3/10 + d/4`, `c_odd = 4/5 + d/4`, `a_even = -d/2`, `a_odd = -1/4 - d/2`, `B = 11/20` satisfies both parity coboundaries for every rational `d`. | Unnormalized moving-coboundary rescue; model class. |
| `normalization_obstruction` | For every rational `B`, `1/4 <= |B - 4/5|` or `1/4 <= |B - 3/10|`. | Erratum: normalization `a_k(0)=0` forces fixed-step defect `>= 1/4`; comparison argument is paper-level. |
| `normalization_sharp` | At `B = 11/20`, both absolute deviations equal `1/4`. | Exact attainment of the minimax gap `1/4`. |
| `hp_nonneg`, `hp_le_one` | `hp k = 2^{-k}` (recursive rational) satisfies `0 <= hp k <= 1`. | Finite geometric facts for transient model. |
| `sm_hp_geometric`, `sm_two_hp` | `sm hp N = 2(1 - hp N)` and `sm (fun k => 2 hp k) N = 4(1 - hp N)` for all `N`. | Exact partial sums of saturated offsets. |
| `satOrbit_eq` | `satOrbit 0 = 0`, `satOrbit (n+1) = satOrbit n / 2 + 1` satisfies `satOrbit n = 2 - 2 hp n`. | Exact block-map orbit `R_k = 2 - 2^{1-k}`. |
| `c2Sat_orbit` | For `c2Sat BL R = BL - 2 + R`, `c2Sat BL (satOrbit n) = BL - 2 hp n`. | Saturated orbit coefficients `c_{2,k} = B_L - 2^{1-k}`. |
| `saturated_partial_sums` | `sm (fun k => |c2Sat BL (satOrbit k) - BL|) N = 4(1 - hp N)`. | Sharp averaged bound `4(1 - 2^{-N}) < 4`, `4/h` envelope. |
| `saturated_minimax_prefix` | For all `B`, either `1 - hp N <= |c_{2,N} - B|` or `1 - hp N <= |c_{2,0} - B|`; midpoint `B_L - (1 + hp N)` attains equality `1 - hp N`. | Exact finite-prefix minimax; limit radius `1` as `N -> infinity` follows from `1 - 2^{-N} -> 1` (paper observation; `certify.py` checks `N = 60`). |
| `telescope` | For arbitrary type `alpha`, `c : alpha -> Rat`, `f : alpha -> alpha`: `sumc c f N x = c x + sumc c f N (f x) - c (iter f N x)`. | Nonlinear-`F` telescoping identity for all `N`, any map. |
| `telescope_aN` | `aN c f N (f x) - aN c f N x = c x - c (iter f N x)` where `aN = -sumc`. | Paper sign convention `a_N(F x) - a_N(x) = c(x) - c(F^N x)`. |
| `scalar_constant_solution` | If `alpha (k+1) = alpha k + (b k - B)`, then `alpha N = alpha 0 + centeredSum b B N` for all `N`. | Constant-term algebraic skeleton of scalar classification and `B` uniqueness. |
| `centeredSum_shift` | `centeredSum b B' N = centeredSum b B N + N(B - B')`. | Center-shift / uniqueness drift `N(B-B')`. |

## 2. Axiom, `sorry`, and trust audit

- `Core.lean` imports only `Init.Data.Rat` (one `import` line; Lean 4 core, no Mathlib). It uses no `sorry`, `admit`, `axiom`, `unsafe`, `native_decide`, `implemented_by`, `extern`, `opaque`, or `partial` token in code (comments stripped).
- `Core.log` contains 21 lines, one per theorem, each of the form `'W40237.<name>' depends on axioms: [propext, Classical.choice, Quot.sound]`. No line contains `sorryAx`. These three are Lean's standard kernel axioms; there is no admitted theorem and no trust-compiler shortcut.
- `certify.py` verifies the theorem-name set, count 21, forbidden-token absence, import-only restriction, absence of `#eval`/`#reduce`/`run_cmd`, and every axiom report. It reports `SUMMARY PASS=63 FAIL=0` in `certify.log`.
- Toolchain detail: the workspace Mathlib package sources are present but no prebuilt Mathlib olean cache is present, so importing Mathlib would require a full build and is avoided. Core Lean 4 (`leanprover/lean4:v4.37.0-rc2`) works; this is why the Lean development targets `Init.Data.Rat` rather than Mathlib real analysis.

## 3. Independent reproducibility certificate (`certify.py`)

Run `python3 certify.py > certify.log` with `Core.lean` and `Core.log` in the same directory. The certificate has six sections:

- **A. Lean audit (30 checks):** file existence; 9 forbidden-token scans; theorem count/set; 21 parsed axiom reports; exact name set; 21 per-theorem axiom subset checks; no `sorryAx`; no trust shortcuts; single `Init.Data.Rat` import.
- **B. Constants (10 checks):** Machin-formula pi; `c_G`; `c_*`; `gamma_2 = 51/121` exact; distinctness from `0.058`; `A_L(3)`, `B_L(3)`, `A_L(13)`, `B_L(13)`; ratio `17/(11 pi^2)`.
- **C. Exact rational evaluations (6 checks):** `movingCFN_identity` on 80 tuples; `forcedCFN_identity` on 80 tuples; `stationary_quadratic_coboundary` on 72 tuples; `alternating_rescue` on 25 rationals; normalization obstruction on a 121-point grid; sharpness at `11/20`.
- **D. Sharp Abel lemma (3 checks):** exact inequality `|sum eps_j/v_j| <= 2M/v_{N-1} - M/v_0` on 200 random monotone rational sequences with partial sums bounded by `M`; extremal equality for `N = 2..64` (`eps_0 = -M`, `eps_{N-1} = 2M`, others zero); near-sharp `2M/h` envelope at `N = 10, 100, 1000`. This certifies finite instances and sharpness exactly; the general Abel inequality proof is the paper summation-by-parts argument, not a Lean theorem.
- **E. Saturated transient model (4 checks):** orbit and partial sums `4(1 - 2^{-N})` for `N = 1..60`; finite-prefix minimax `1 - 2^{-N}` at midpoint and over 2430 grid comparisons for `N = 1..30`; limit radius exceeds `1 - 10^{-15}` at `N = 60`; centered orbit restores constant `c_2 = B_L`.
- **F. Telescope and scalar algebra (2 checks):** `telescope`/`telescope_aN` on 180 exact samples; `scalar_constant_solution` and `centeredSum_shift` on 30 deterministic trials.

## 4. Statement-fidelity audit

| Claim in seed corpus | Status in this artifact | Scope / restriction |
|---|---|---|
| Unnormalized moving-CFN residual identity and explicit remainder bound | Identity **PROVED** kernel-checked; analytic `C_v` inequality paper only | Identity exact over `Rat` for nonzero denominators; log-power bounds not formalized. |
| Forced-CFN sign `-eps/u'` | **PROVED** kernel-checked | Exact rational identity; sign erratum confirmed. |
| Stationary quadratic coboundary and sharpened `C_a` algebra | **PROVED** kernel-checked | Denominator assumptions explicit; sharpened bound inequality paper only. |
| Scalar affine-quadratic classification (Theorem M2) | Constant-term algebra **PROVED** kernel-checked (`scalar_constant_solution`, `centeredSum_shift`); full iff with future-tail geometric series paper/Python only | Infinite future-tail `beta_k, gamma_k` and boundedness/limit statements require Mathlib real analysis/`tsum`, not in Lean core. |
| Normalization erratum `a_k(0)=0` and alternating rescue | **PROVED** kernel-checked (`normalization_obstruction`, `normalization_sharp`, `alternating_rescue`) | Exact rational algebra; `theta_k` decay comparison along shooting is paper-level. |
| Sharp Abel lemma `2M/v_{N-1} - M/v_0 <= 2M/h` and extremal equality | Extremal equality and 200 exact finite trials certified; general inequality paper only | Not a Lean theorem; Lean core lacks the ordered-field/real inequality library needed here. |
| Saturated block-map model `R_{k+1}=R_k/2+1`, `c_{2,k}=B_L-2^{1-k}`, partial sums `4(1-2^{-N})`, minimax | Orbit, coefficients, partial sums, and exact finite-prefix minimax **PROVED** kernel-checked; infinite radius `1` is a paper limit observation | Model class only; not actual Wilson. |
| General nonlinear-`F` telescoping identity | **PROVED** kernel-checked for arbitrary type, map, and iterate length | Fully general algebraic identity. |
| Actual 4D SU(2) Wilson `(SI+)`, bounded moving coboundary, `B_eff <= B_L`/`= B_L`, literal L10/`(E1)`, transient centering, mass gap | **OPEN** | No actual-Wilson statement is proved, refuted, or promoted here. |

No toy or model-class theorem above is presented as an actual 4D SU(2) Wilson theorem. The Lean file contains no claimed analytic estimate and no numerical approximation as theorem.

## 5. Reproducibility

Files in the working directory: `Core.lean` (source), `Core.log` (`#print axioms` capture, 21 lines), `certify.py` (pure Python 3 stdlib, deterministic), `certify.log` (`SUMMARY PASS=63 FAIL=0`), `CLAIM.md`, `REPORT.md`.

Commands (run in that directory with the pinned Lean 4 toolchain on `PATH`):

```
lean Core.lean > Core.log
python3 certify.py > certify.log
```

Both commands exit 0. `Core.lean` compiling with zero diagnostics and `Core.log` containing no `sorryAx` is the kernel/axiom gate; `certify.py` rechecks the source, axiom reports, constants, exact identities, Abel finite/extremal instances, saturated sums/minimax, telescope, and scalar algebra.

## 6. Limits and credits

- The strongest formalized result is the exact rational/algebraic and finite-sequence core in the table above; analytic estimates, real-variable limits, infinite series classification, and actual 4D SU(2) Wilson inputs remain outside this Lean development and are explicitly labeled paper/model-class or OPEN.
- No external source was used as a proof input for this artifact. The development uses only Lean 4 core (`Init.Data.Rat`) and Python 3 standard library (`fractions`, `decimal`, `re`, `os`). Internal seed reports and the prior exact-arithmetic certificate are the only inherited inputs; all their constants were independently recomputed in `certify.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
