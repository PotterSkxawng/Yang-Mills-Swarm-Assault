# Ritz-holonomy dominance, Ritz-trace-matched completions, and defect-scale separation for the restricted-flat / toron-Ritz bridge

## Integrator card

- **Ledger item moved:** C18-L2 (exploit the restricted-flat phase boundary, the K=210/238 Ritz trace certificates, and the local-chart failure toward an actual-4D-SU(2)-Wilson obstruction).
- **Opening exploited:** the restricted-flat finite-group phase boundary (`1027 < q < 1028`, `D(1027) > 2/137 > D(1028)`); the certified K=210/238 constant-mode torus-Ritz cluster traces (`a=6/5` and `a=1`); the local-chart versus free-holonomy transfer and escape-window analysis; and the certified defect map from a principal-box trace pass to `D <= Phi_MAC(1/8192)`.
- **Exact claims and labels:**
  1. **Ritz-holonomy dominance (`PROVED`, exact rational computation from the published cluster brackets).** Let `B238_lb(beta) = sum_{j=1}^{237} exp(-beta^(-1/3) h_j)` be the certified K=238 Ritz trace lower bound built from the 36 even (210-state) and 8 odd (28-state) `a=6/5` cluster upper endpoints `h_j`, and let `theta_free(x) = (theta_3(x)^3 - 1)/2` with `x = 1/(4 beta)`. Then for every `beta >= 22053/250000 = 0.088212`,
     `theta_free(1/(4 beta)) > 5 * B238_lb(beta)`.
     The certified minimum ratio of the interval proof is `5.6779` on `[0.3, 0.5]`, and the ratio is unbounded on the final interval `[10, infinity)`. Consequently the non-adiabatic Ritz allowance
     `A_R(beta) = log(B238_lb(beta)/delta)` is strictly below the free-holonomy transfer allowance
     `Omega_crit(beta) = log(theta_free(1/(4 beta))/delta)` on the entire Ritz-positive range. The K=238 Ritz pillar therefore adds no oscillation-budget exclusion beyond the holonomy-transfer pillar anywhere.
  2. **Ritz-trace-matched completions (`COUNTEREXAMPLE`, abstract positive transfer-spectrum class only).** Two explicit families in the positive transfer-spectrum class, with principal convergence `(P)` holding exactly at every finite `N`, reproduce the entire certified 237-level Ritz trace curve on all boxes with `beta_eff >= 0.21`; one satisfies `(B^0)` at a large box (hence `(B_tun)` and the defect bound `D <= Phi_MAC(1/8192)`), while the other fails `(B^0)` at every box (hence fails `(B_tun)`). This improves the earlier one-excitation independence models by matching the exact Ritz data, not merely a failure surrogate, on the whole reduced transfer domain.
  3. **Defect-scale separation (`PROVED`, exact rational).** With
     `Phi_MAC(1/8192) = 2 sum_{i=0}^3 2^(3-i) log(1 + (exp(2^(3+i)/8192) - 1)^2)`,
     one has the certified strict upper bound `Phi_MAC(1/8192) < 2302/10^7` (actual bracket around `2.3014909716e-4`), and
     `(2/137) / Phi_MAC(1/8192) > 63.4308 > 63`.
     Thus the sharp restricted-flat `E`-failing layer `D = 2/137` is more than 63 times larger than the only certified defect value implied by a `(B^0)`-passing principal box.
  4. **Inherited-constant re-derivation (`PROVED`, exact rational cross-check).** The boundary constants are reproduced (`1027.000081103... < q < 1028`, `15 log(1028/1027) > 2/137 > 15 log(1029/1028)` with excess `> 1.152295e-9` and deficit `> 1.419286e-5`), the threshold certificate `X^3 beta >= 1` is verified at `X = 112321/50000`, `beta = 22053/250000`, and the embedded cluster table gives `B238_lb(1)/delta_ub = 684.827802 > 684.8` with `237` excited states and minimum excited endpoint `4805153/1000000`.
  5. **Route verdict (`PROVED` obstruction; actual Wilson `OPEN`).** The three openings do not yield an actual 4D SU(2) Wilson obstruction. The exact obstructions are: (a) Ritz-holonomy dominance; (b) Ritz-trace-matched completions with opposite `(B_tun)` outcomes; (c) the flat-support singularity of the restricted-flat measures (finite-beta Wilson measures are not flat-supported); and (d) the `> 63` defect-scale separation. The exact missing input is an unconditional nonzero-mode/principal-holonomy transfer (or actual-Wilson control of the large-box, small-`beta_eff` dynamics); actual-Wilson `(B^0)`, `(B_tun)`, `E`, mass gap and Clay remain `OPEN`.
- **Scope:** all positive results are exact finite-group, reduced constant-mode/local-chart, or abstract positive-spectrum statements. No actual 4D SU(2) Wilson existence, uniqueness, mass-gap, `(B^0)`, `(B_tun)` or `E` statement is made; the counterexample is in the abstract positive transfer-spectrum class only.
- **Constants:** `delta = e^(1/8192) - 1 = 1.2207776338377108e-4`; `beta0 = 22053/250000 = 0.088212`; minimum Ritz endpoint `m = 4805153/1000000 = 4.805153`; `237` excited states; `B238_lb(1)/delta_ub = 684.827802`; `theta_free(1) = 21.7733119873`; `Phi_MAC(1/8192) = 2.3014909717e-4`; `(2/137)/Phi_MAC(1/8192) > 63.4308`; minimum certified dominance ratio `5.6779`.
- **Files:** `REPORT.md` (this report), `CLAIM.md`, `checks.py`, `checks.log` (**31 PASS / 0 FAIL**, pure Python 3 standard library, exact `Fraction` and integer fixed point, deterministic, reads no files).
- **Reproduce:** `python3 checks.py > checks.log`.
- **One-line public summary:** Exact rational comparison shows the K=238 torus-Ritz oscillation allowance is strictly dominated by the free-holonomy trace bound on the whole Ritz-positive range, two trace-matched positive spectra realize opposite large-box outcomes while sharing the full Ritz curve, and the restricted-flat `2/137` defect sits more than 63 times above the certified `(B^0)`-implied defect.

## 1. Setup and inherited certificates

The certified K=238 reduced-model trace lower bound uses the K=210 even `G`-monomial trial space (degree at most 4 in the six entries of `G = V V^T`, `210` states) plus the odd `det(V)` times degree at most 2 space (`O28`, `28` states), with Gaussian weight `exp(-a Tr G)` at `a = 6/5`. The 36 even clusters (multiplicities summing to `210`) and 8 odd clusters (multiplicities summing to `28`) are embedded verbatim in `checks.py`; contiguous indices and ordered endpoints are re-verified. Excluding the even ground cluster leaves `209 + 28 = 237` excited states, all with certified rational upper endpoints `h_j >= m = 4805153/1000000 = 4.805153`. With `delta = e^(1/8192) - 1` one has the certified bracket `122077/10^9 < delta < 122078/10^9`, and exact fixed-point exponential lower bounds give

`B238_lb(1) / delta_ub = 684.827802 > 684.8`.

At any `beta > 0` the exact dilation scaling of the reduced Hamiltonian gives

`B238_lb(beta) = sum_{j=1}^{237} exp(-beta^(-1/3) h_j)`,

a lower bound on the reduced-model trace `theta_cl(beta)`. The companion `a = 1` K=238 certificate supplies the certified failure threshold `beta0 = 22053/250000`; `checks.py` verifies the rational cube-root certificate `X^3 beta0 >= 1` at `X = 112321/50000`.

The compact free-holonomy trace on `SU(2)^3 / Ad(SU(2))` is

`theta_3(x) = sum_{n in Z} exp(-x n^2)`,  `theta_free(x) = (theta_3(x)^3 - 1)/2`,  `x = 1/(4 beta)`.

Because every term of `theta_3` decreases with `x`, `theta_free(1/(4 beta))` increases strictly in `beta`; the Ritz lower bound `B238_lb(beta)` likewise increases strictly in `beta`.

## 2. Ritz-holonomy dominance theorem

**Theorem 1 (`PROVED`, exact rational).** For every `beta >= 22053/250000 = 0.088212`,

`theta_free(1/(4 beta)) > 5 * B238_lb(beta)`.

**Proof.** Since every excited endpoint satisfies `h_j >= m`, one has the monotone upper bound on the certified Ritz lower bound:

`B238_lb(beta) = sum_j exp(-beta^(-1/3) h_j) <= 237 exp(-m beta^(-1/3)) =: B_ub(beta)`.

For the free trace, two independent lower bounds are used.

1. From `theta_3(x) >= 1 + 2 exp(-x)`,
   `theta_free(x) >= 3 exp(-x) + 6 exp(-2x) + 4 exp(-3x) =: L1(beta)`.
2. Since `t -> exp(-x t^2)` decreases on `[0, infinity)`, summing the integrals over unit intervals gives
   `theta_3(x) >= integral_R exp(-x t^2) dt = sqrt(pi/x)`,
   hence `theta_free(x) >= (pi^(3/2) x^(-3/2) - 1)/2 = 4 pi^(3/2) beta^(3/2) - 1/2 =: L2(beta)`.

Both bounds are evaluated with exact rational arithmetic: alternating Taylor lower bounds for `exp(-x)` after exact dyadic range reduction and integer fixed-point squaring (`Q = 10^30`, odd partial sum of order 41); `pi^(3/2) > (314159/100000) * sqrt_lower(314159/100000) > 5.568`; and rational lower square roots of the left endpoint. On an interval `[a,b]`, monotonicity gives

`theta_free(1/(4 beta)) >= theta_free(1/(4 a)) >= max(L1(a), L2(a))`,

while `B238_lb(beta) <= B238_lb(b) <= 237 exp(-m X_b)` for any rational `X_b` with `X_b^3 b >= 1`; the upper exponential is evaluated by an even alternating Taylor partial sum after range reduction. Exact integer comparisons on the partition

`[0.088212,0.1]`, `[0.1,0.15]`, `[0.15,0.21]`, `[0.21,0.3]`, `[0.3,0.5]`, `[0.5,0.7]`, `[0.7,1]`, `[1,1.5]`, `[1.5,2]`, `[2,3]`, `[3,5]`, `[5,7]`, `[7,10]`

give certified lower ratios strictly above `5`; the worst is `5.6779` on `[0.3,0.5]`. The full interval table is printed in `checks.log`. On `[10, infinity)`, `theta_free >= L2(10) > 703.8 > 237 >= B238_lb(beta)`. This proves the claimed factor `5`. QED.

**Corollary 1 (no Ritz extension of the transfer allowance).** Wherever `B238_lb(beta) > delta` (in particular on every box where the K=238 Ritz certificate certifies failure), `theta_free(1/(4 beta)) > 5 B238_lb(beta) > B238_lb(beta)`, so

`A_R(beta) = log(B238_lb(beta)/delta) < log(theta_free(1/(4 beta))/delta) = Omega_crit(beta)`.

The local-chart Ritz allowance is pointwise strictly below the free-holonomy transfer allowance on the entire Ritz-positive range. Combining the two conditional bridges therefore excludes no box, and permits no larger oscillation budget, beyond what the free-holonomy bridge already excludes.

## 3. Ritz-trace-matched completions

Let `beta_eff(s) = 1/s` be the abstract box normalization and `s_c = 100/21`, so `beta_eff >= 21/100` exactly for `0 < s <= s_c`. For each box `s` define a positive spectrum with `237` levels; at finite `N` set transfer eigenvalues `r_0 = 1`, `r_j = exp(-E_j(s)/N)`, so `r_j^(N s) = exp(-s E_j(s))` and the finite-`N` spectral identity holds exactly for every `N`, hence `(P)` holds.

Write `c_j(s) = s E_j(s)`. For `0 < s <= s_c` define `c_j(s) = beta_eff(s)^(-1/3) h_j`, i.e. `c_j(s) = s^(1/3) h_j`. Then the continuum trace equals

`log(1 + sum_j exp(-c_j(s))) = log(1 + B238_lb(beta_eff(s))) > log(1 + delta) = 1/8192`,

because `beta_eff(s) >= 0.21` and the first excited cluster alone gives `5 exp(-beta_eff^(-1/3) h_1) > 1.54e-3 > delta` (verified exactly at `beta = 0.21` in `checks.py`; monotonicity gives it for all larger `beta_eff`). Thus both families below reproduce the exact certified Ritz trace curve on all boxes with `beta_eff >= 0.21`.

**Passing completion `P`.** Keep the above definition for `0 < s <= s_c`. Since the largest exponent at `s_c` is `s_c^(1/3) * max_j h_j = 29.6012 < 40`, interpolate linearly on `s_c <= s <= 20` from `c_j(s_c) = s_c^(1/3) h_j` to `c_j(20) = 40` for every `j`, and set `c_j(s) = 40` for `s >= 20`. Every exponent is positive and nondecreasing, so the trace decreases to `237 exp(-40) < 1.1e-15 < delta/2`; at the witness box `s_1 = 20` one has `X_cont(20) < log(1 + delta) = 1/8192`, so `(B^0)` holds there and the principal family satisfies `(B_tun)`. Under the cited positive-system defect algebra, a `(B^0)`-passing box also carries the defect bound `D <= Phi_MAC(1/8192) < 2/137`.

**Failing completion `F`.** Again match the Ritz curve for `0 < s <= s_c`. For `s_c < s <= s_c + 1`, keep all `c_j` (`j >= 2`) at their values at `s_c`, and interpolate `c_1` linearly downward from `c_1(s_c) = s_c^(1/3) h_1` to `1/2`; for `s >= s_c + 1` set `c_1(s) = 1/2`. Then for every `s >= s_c`,

`sum_j exp(-c_j(s)) >= exp(-1/2) > 0.606 > delta`,

so `X_cont(s) > 1/8192` at every box; `(B^0)` and `(B_tun)` fail. (The trace is even monotone in `s` after `s_c`: the `j = 1` term rises and all other terms stay fixed.)

Both spectra therefore share the identical exact Ritz trace curve for all `beta_eff >= 0.21`, yet one satisfies `(B_tun)` and the other fails it. Even an exact determination of the full certified 237-level Ritz curve on the reduced transfer domain cannot decide actual-Wilson `(B_tun)` or `E`; an independent input controlling the large-box, small-`beta_eff` regime (or actual Wilson dynamics) is indispensable. This is a counterexample in the abstract positive transfer-spectrum class only, not a counterexample to actual 4D SU(2) Wilson.

## 4. Defect-scale separation

The defect map from a `(B^0)`-passing positive torus system gives `D <= Phi_MAC(1/8192)` with

`Phi_MAC(1/8192) = 2 sum_{i=0}^3 2^(3-i) log(1 + (exp(2^(3+i)/8192) - 1)^2)`.

Exact rational Taylor bounds for `exp` (positive series with geometric tail) and `log(1+u)` (alternating series) give

`Phi_MAC(1/8192) < 2302/10^7 = 2.302e-4`

with the sharp decimal preview `2.3014909716e-4`. Therefore

`(2/137) / Phi_MAC(1/8192) > (2/137) / (2302/10^7) = 10000000/157687 > 63`

and numerically `> 63.4308`. The sharp restricted-flat separator at order `1027` has defect `D(1027) = 15 log(1028/1027) > 2/137` exceeding the threshold `2/137` by only `1.152295e-9`, while a `(B^0)`-passing box's certified defect is at most `2.301491e-4`. The two quantities differ by more than a factor `63` and have no common variable or scale; no bridge inequality from the three openings can identify them.

## 5. Restricted-flat boundary and inherited-constant re-derivation

Exact rational positive Taylor bounds on `exp(2/2055) - 1` give

`1027.000081103... < q = 1/(exp(2/2055) - 1) < 1028`.

With the alternating logarithm certificates `S4(1/1027) = u - u^2/2 + u^3/3 - u^4/4` (lower bound) and `S3(1/1028) = u - u^2/2 + u^3/3` (upper bound),

`15 S4(1/1027) > 2/137 > 15 S3(1/1028)`,

with certified excess `> 1.152295e-9` and deficit `> 1.419286e-5`. Cyclic realizations are admissible because `1028 <= 1027^4` and `1029 <= 1028^4`. These constants are inherited and re-verified, not claimed as new; the new content is their separation from the `(B^0)` defect scale and their placement outside the Wilson Gibbs class (flat-support measures are singular with respect to every finite-beta Wilson Gibbs measure, since the latter has positive density off the flat locus).

## 6. Exact obstruction statement and missing lemma

**Obstruction (route verdict).** Let the C18-L2 data consist of (i) the exact restricted-flat boundary `1027 < q < 1028`, `D(1027) > 2/137 > D(1028)`; (ii) the full certified 237-level K=238 Ritz trace curve on `beta_eff >= 0.21` (and its `a = 1` sharpened constants); (iii) the local-chart and free-holonomy transfer statements. Then no implication from (i)-(iii) alone decides actual 4D SU(2) Wilson `(B^0)`, `(B_tun)` or `E`:

1. The restricted-flat separator measures are flat-supported pure-link laws, not finite-beta Wilson Gibbs measures; no lift or embedding makes them Wilson measures.
2. On the entire Ritz-positive range, the Ritz allowance is strictly dominated by the free-holonomy allowance (`theta_free > 5 B238_lb`, hence `A_R < Omega_crit`), so the Ritz pillar extends no oscillation budget.
3. Two positive transfer-spectrum completions match the full Ritz curve on all boxes with `beta_eff >= 0.21` and realize opposite `(B_tun)` outcomes; even exact reduced-model spectral data cannot decide the large-box regime.
4. The sharp flat-layer defect `2/137` exceeds the certified `(B^0)`-implied defect by more than a factor `63`.

**Minimal missing lemma (`OPEN`).** An unconditional actual-Wilson transfer or lower bound controlling the constant-mode/nonzero-mode decomposition at all boxes, specifically either (a) `(P)+(P_hol)` with a bounded residual potential of oscillation below the certified allowance on the whole `beta_eff >= beta0` range plus the large-box escape window `beta_eff < beta0`, or (b) an actual-Wilson spectral comparison `theta_actual >= theta_cl` and a nonzero-mode/holonomy potential oscillation bound. Both are open; actual 4D SU(2) Wilson `(B^0)`, `(B_tun)`, `E`, mass gap and Clay remain `OPEN`.

## 7. Checks, files, negative controls

`checks.py` uses only the Python 3 standard library, exact `Fraction` and integer fixed-point arithmetic, is deterministic, reads no files, and prints `SUMMARY PASS=31 FAIL=0`:

- **S0:** `delta` bracket; cube-root certificate for `beta0 = 22053/250000`; exact upper bound for `Phi_MAC(1/8192) < 2302/10^7 < 2/137`.
- **S1:** `1027 < q < 1028`; `D(1027) > 2/137 > D(1028)`; cyclic size feasibility.
- **S2:** cluster multiplicity sum, contiguity and ordering; `237` excited endpoints with minimum `4805153/1000000`; independent exact recomputation `B238_lb(1)/delta_ub = 684.827802 > 684.8`; `pi^(3/2) > 5.568`; interval proof of `theta_free > 5 B238_lb` on `beta >= 0.088212`, including the final `[10, infinity)` interval.
- **S3:** exact check that the Ritz trace at `beta = 0.21` and `beta = 1` exceeds `delta`; passing completion trace `237 exp(-40) < delta/2`; failing completion trace `exp(-1/2) > delta`; maximal Ritz exponent at `s_c` is `29.6012 < 40`.
- **S4:** `(2/137)/Phi_MAC(1/8192) > 63.4308 > 63` and exact rational `10000000/157687 > 63`.
- **S5 (negative controls):** shifting the threshold above the razor margin `2/137 + 2e-9` fails the 1027 certificate; swapping the 1027/1028 log inequalities fails; a strictly sub-cube-root `X` fails `X^3 beta >= 1`; an absurd dominance margin `10^6` fails; an inflated `Phi = 2.4e-4` fails the factor-63 separation; a too-small passing exponent (`5`) fails the `237 exp(-5) < delta/2` bound.

**Label ledger.** `PROVED` (exact rational from published cluster brackets): Theorem 1 and Corollary 1; inherited-constant checks; defect-scale separation; boundary re-derivation. `COUNTEREXAMPLE` (abstract positive transfer-spectrum class only): trace-matched passing and failing completions. `OPEN`: actual 4D SU(2) Wilson `(B^0)`, `(B_tun)`, `E`, mass gap, Clay; unconditional principal-holonomy/nonzero-mode transfer.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
