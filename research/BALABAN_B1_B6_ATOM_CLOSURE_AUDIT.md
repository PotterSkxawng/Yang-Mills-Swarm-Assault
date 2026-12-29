# Auditing the Balaban (B1)-(B6) input: load-bearing map, uniform-constant Gaussian margin, and the B5/F1 reading obstruction

**Scope.** This report is a source-locked audit of the Balaban structural theorem `(B1)-(B6)` used in the weak-coupling existence chain for four-dimensional SU(2) Wilson lattice gauge theory, together with an elementary operator-algebra closure of one derived Gaussian margin and exact rational checks of the ultraviolet-feasibility constants. It proves no new actual 4D SU(2) Wilson theorem: existence, UV-OS completeness, uniqueness, continuum mass gap, Wightman fields and the Clay problem remain **open**. All actual-Wilson leaves are unchanged and open.

## 1. Bottom line

- **Atom map.** The six atoms `(B1)-(B6)` of Smith's Balaban theorem split cleanly into printed-proved content, derived content, and reading-level content. `(B1)`, `(B3)(a)`, `(B3)(c)`, `(B3)(d)`, the printed core of `(B2)`, the printed core of `(B5)`, and the printed core of `(B6)` are printed-proved in Balaban's CMP papers. `(B1)` needs only a citation fix: the existence/uniqueness/analyticity of minimizers is in the CMP 102 variational paper, not CMP 99.
- **The unprinted `C^{-1}` clause is harmless.** The literal `(B2)` asserts a kernel bound `(3.132)` for `(QGQ*)^{-1}` that PBG print without proof (CMP 99 p. 422) and a random-walk expansion of `C^{-1}` that is not written there. It is not load-bearing: `(3.132)` occurs zero times in the current source, the operator bounds in Lemma 4.22 use only the printed PBG Theorems 3.1-3.3 and 3.11 plus the printed `(C')^{-1}` bound, and the current coupling-response proof explicitly avoids an independently added inverse-precision localization. Narrowing `(B2)` to the printed core loses nothing.
- **The `(B3)(b)` Gaussian margin closes with explicit uniform constants.** From the weighted coercivity and kernel decay `|C_{jk}| <= C_co exp(-kappa_A |r(j)-r(k)|)` one gets the row-sum bound `||C|| <= C_co M_root S_4^*(kappa_A)` with `S_4^*(kappa) = ((1+e^{-kappa/2})/(1-e^{-kappa/2}))^4`. The identity `Re C^{-1} = C^{-1}(Re C)(C^{-1})^*` then gives `Re C^{-1} >= (c_A/B_C^2) I`. Since the cubic fluctuation potential has `a(epsilon) <= C_V epsilon`, choosing `epsilon` small and setting `theta = K_0/2`, `K_0 = c_A/B_C^2`, yields `C^{-1} >= (2a+theta) 1` with constants independent of step, depth, torus, and background. Neither PBG Theorem 3.15's constant `B_0` nor `(3.132)` is needed.
- **Kill test for the printed Balaban package: met in the strict reading.** The `(B5)` clause extending the second-stage fluctuation expansion to an additional family of activities is explicitly "not part of the printed statement" and is load-bearing: the main existence theorem invokes the added-family Lemma 4.x, which is used in the marked and fixed-box constructions. Its proof rests on an unverified reading of Balaban CMP 116 estimates (2.1)-(2.41). The same status attaches, secondarily, to the linearity of the irrelevant-remainder bound (0.29) in CMP 109 Section 5 and to the `(B6)` later-birth bound (1.82), printed only for the first step with a "same computation" extension. None is implied by the Remark 4.7 coupling reading or by UV feasibility.
- **UV feasibility needs one more comparison.** The earlier consumer card states the constructibility of UV feasibility as the single bound `0 < gamma^2 <= 15/(49 D')`. The second comparison `2 E gamma^2 <= 1 - (1+beta_B)^{-2}` is missing and is not implied when `A_L/E < 20/49`. Exact witness: `A_L = 1/4`, `E = 1`, `D' = 19/8`, `gamma^2 = 120/931` gives `D' gamma^2 = 15/49` exactly but `2 E gamma^2 = 240/931 > 15/64`. The repaired choice `gamma^2 <= min{15/(49D'), 15/(128E), theta_B/(2(1+C_8)), 1/8, 1/(8E)}` is positive and satisfies all conditions; UV feasibility remains constructible. The exponent range is also corrected from `kappa_* > 6` to `kappa_* >= 7` to match CMP 119 p. 263.

## 2. Exact conditional theorem and quantifiers

Fix compact simple `G = SU(2)`, the fundamental representation, and block factor `L`. There are constants `kappa_0 > 0`, `M(kappa)`, `gamma_B in (0,1]`, positive `epsilon_0, epsilon_1, alpha_0, alpha_1, E_0, a, a', theta`, and `h_F >= h_1 = gamma^{-2}+2E`, depending only on `G, rho, L, kappa, M` and the fixed parameters, such that for `kappa >= kappa_0`, `M >= M(kappa)`, `h >= h_F`: for every sequence of admissible box sides `l_N -> infinity`, the lattice family on `(a_N Z / l_N Z)^4`, `a_N = L^{-N}`, with bare coupling `beta_N = beta_N(h)` selected by exact shooting (`u_N(beta_N) = h`, least element, independent of the box side), is admitted and all effective densities obey the `(B3)` localized bounds and the `(B4)` two-sided bound `exp[-g_k^{-2} A(U_k) - E_- |T^{(k)}|] <= rho_k <= exp[E_+ |T^{(k)}|]` with `E_pm` independent of `k`, `N`, `l`, `h`. Along a subsequence the Schwinger distributions converge to tempered distributions satisfying reflection positivity `(E2)`, symmetry `(E3)`, translation and hyperoctahedral covariance, with charged local fields, short-distance OPE and stress tensor requiring the two named open analytic inputs (OPE joining-scale norm and the increment-birth bound).

## 3. Load-bearing atom table

| Clause | Status | Load-bearing content / patch |
|---|---|---|
| `(B1)` background minimizer: existence, uniqueness, minimality, analytic/holomorphic dependence, compatibility | printed-proved | Defines the background `U_k(V)` and the fixed-box maps; citation fix to the CMP 102 variational paper. |
| `(B2)` positivity at real backgrounds, bounded inverses, kernel decay and walks for `G', G, (C')^{-1}` | printed-proved | Uses PBG Theorems 3.1-3.4, 3.9-3.11 and Corollaries 3.5-3.6. |
| `(B2)` literal `C^{-1}` bound `(3.132)`, `C^{-1}` walk, blanket Theorems 3.1-3.12/Corollaries 3.5-3.8 | not load-bearing | Zero occurrences of `3.132`; kernel decay of `C^{-1}` derived from weighted coercivity; Theorem 3.12 excludes the covariant-Laplacian inequality (3.42). Patch: narrow citation and delete the unprinted clause. |
| `(B3)(a)` localized effective action, analyticity, exponential decay, sum bound | printed-proved | Everywhere; summed activity bounds. |
| `(B3)(b)` fluctuation integral, `W = g^{-2} V_U(gB) + W_U(gB)`, margin `C^{-1} >= (2a+theta) 1` | derived; margin closed here | Packaging from CMP 109 (2.12)-(2.14) and CMP 116 Lemmas 1-2; uniform margin proved below. |
| `(B3)(c)` Gaussian factor walk expansion | printed-proved | CMP 102 (63) p. 272; CMP 116 p. 21 fixes the `1/2 E_0` normalization. |
| `(B3)(d)` increments, torus limit, decay, second moment, irrelevance | printed-proved | CMP 109 (1.20)-(1.22), (5.1)-(5.10), (5.37)-(5.43), Theorem 1. |
| `(B4)` density form and `E_pm` uniform bounds | printed-proved | CMP 122 Theorem 1 and p. 356 `E_pm` independence. |
| `(B4)` literal two-sided `(0.31)` | not printed | Replaced by the Remark 4.7 reading: comparisons (2.6) all pairs, consequences (2.7)-(2.9), summation `Sigma g_j^{kappa_*} <= theta_B g_n^{kappa_*-6}`, upper half every step, lower half on windows `m >= n_0 = ceil(8E/A_L)`, envelope. All follow from the ultraviolet-stability proposition under UV feasibility. |
| `(B5)` printed first and second stages | printed-proved | CMP 116 Lemmas 1-3, estimates (1.33)-(1.43), (2.1)-(2.41). |
| `(B5)` added-family second-stage extension | reading-level, load-bearing | Explicitly "not part of the printed statement"; proved only by the added-family lemma whose proof rests on reading (2.1)-(2.41). Not implied by the coupling reading or UV feasibility. |
| `(B6)` large-field histories `(1.71)-(1.89)`, resolution rules | printed-proved | CMP 122 Section 2, pp. 383-387. |
| `(B6)` later-birth bound `(1.82)` for `j > 1` | reading-level sketch | Printed for `j = 1` only; later steps by "same computation" from the factors of (1.79). |
| `F14` fading-memory linearity of `(0.29)` | reading-level, load-bearing | "A reading of CMP 109 Section 5; (0.29) itself is printed for the construction." Used in the fixed-box comparison invoked by the main theorem. |

## 4. Uniform-constant Gaussian margin (proof)

Let `O1` hold on the complex small-background class with constants `c_A > 0`, `C_co > 0`, `kappa_A > 0`: `Re <v, C v> >= c_A ||v||^2` and `|C_{jk}| <= C_co exp(-kappa_A |r(j)-r(k)|)`. Let `M_root` be the number of coarse components per root (at most 8 for oriented 4D bonds). Put
`S_4(kappa) = sum_{m in Z^4} exp(-kappa |m|_2) <= ((1+e^{-kappa/2})/(1-e^{-kappa/2}))^4 = S_4^*(kappa)`,
using `2|m|_2 >= |m|_1`. Then `||C|| <= C_co M_root S_4^*(kappa_A) =: B_C`. For every invertible complex `C`,
`Re(C^{-1}) = (C^{-1} + (C^{-1})^*)/2 = C^{-1} (Re C) (C^{-1})^* >= c_A C^{-1}(C^{-1})^* >= (c_A/B_C^2) I = K_0 I`.
The cubic fluctuation potential satisfies `|V_U(z)| <= C_V epsilon ||z||^2`, so `a(epsilon) <= C_V epsilon`. Choose `epsilon_1 <= K_0/(4 C_V)` and `theta = K_0/2`. Then `2a + theta <= K_0 <= lambda_min(Re C^{-1})`, giving the required margin uniformly. Exact rational checks confirm the row-sum identity (`S_4` at `e^{-kappa/2}=1/2` equals 81), the complex identity on 2x2 and 3x3 matrices, and the mock constants `B_C = 1296`, `K_0 = 1/1679616`, `a = K_0/5`, `theta = K_0/2`.

## 5. Exact rational checks and the UV-feasibility correction

- Comparison functions: `R1(beta) = beta(2+beta)`, `R2(beta) = R1(beta)/(1+beta)^2`; `R1(1/7) = 15/49`, `R2(1/7) = 15/64`, `R1(1/10) = 21/100`, `R1(1/100) = 201/10000`; `beta_B = 0` makes both zero and infeasible.
- UV-feasibility single-bound counterexample: `A_L = 1/4`, `E = 1`, `D' = 3A_L/2 + 2E = 19/8`, `gamma^2 = 15/(49D') = 120/931` gives `D' gamma^2 = 15/49` but `2 E gamma^2 = 240/931 > 15/64`. Repair: `gamma^2 <= min{15/(49D'), 15/(128E), theta_B/(2(1+C_8)), 1/8, 1/(8E)}`; at `gamma^2 = 15/128` the first is `285/1024 <= 15/49` and the second is an equality. The single bound suffices iff `A_L/E >= 20/49`. A 192-point exact rational grid confirms the repaired choice.
- Exponent fix: `kappa_* = 8` gives `C_8 = 16/(3 A_L)` (`16/3` at `A_L = 1`) and `sum g_j^8 <= g_n^8 + C_8 g_n^6 <= (gamma^2 + C_8) gamma^4 g_n^2` for `g_n <= gamma`.
- Window: `n_0 = ceil(8E/A_L)` takes values `(1, 6, 6, 28)` at `(E,A_L) = (1/100,3/2), (1,3/2), (3/4,1), (7,2)`; the bound `A_L m/2 - 2E >= A_L m/4` holds for `m >= n_0` with equality at `(E,A_L,m) = (3/4,1,6)`.
- Inherited dyadic constants: `delta_10^max > 1/8192 > delta_11^max` (exact integer arithmetic); Wall-I `C* = 1708/25`, `D* = 2/137`, `q = 3416/3425`, `1-q = 9/3425`.

## 6. Verdict on the kill test and remaining open leaves

The strict kill test ("exhibit one load-bearing `(B1)-(B6)` hypothesis neither proved in the printed package nor implied by the coupling reading and UV feasibility") is **met** by the `(B5)` added-family extension, with the `F14` linearity reading and the `(B6)` later-birth extension as secondary witnesses. If one accepts the current-paper proofs of the added-family, reserve, and `F14` lemmas as proof sketches with gaps, then the remaining source-reading leaf on the existence path is the Remark 4.7 coupling reading alone, plus the two named open analytic inputs (OPE and increment-birth) and the open actual-Wilson leaves. The minimal missing lemmas are: a line audit of CMP 116 (2.1)-(2.41) for general added activities; a line audit of the linearity of (0.29) in CMP 109 Section 5; and the Remark 4.7 coupling reading. No actual-Wilson leaf is closed.

## 7. Reproducibility

A pure Python standard-library checker with 57 deterministic checks and five negative/corruption controls covers source digests, exact block extraction, occurrence counts, exact rational and complex matrix identities, the row-sum and margin bounds, the UV-feasibility counterexample and repair, and the seed-claim checks. All 57 checks pass.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
