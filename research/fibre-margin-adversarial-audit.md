# Adversarial audit of hidden-layer/common-mode counterexamples and the actual-Wilson fibre-margin boundary

## Integrator card

- **Role and target.** Adversarial red-team audit of two connected ledger targets: (i) the hidden-layer product-Wilson, dense reflection-positive common-mode, and layered pure-link counterexamples and their exact scope; (ii) the actual 4D SU(2) Wilson uniform lower bound for `lambda_min(D_block) = 1/alpha_D > 0` along the dyadic tower.
- **Verdicts and labels.**
  1. **SURVIVES, `PROVED` in the stated model class.** The local product `SU(2) x Z2` hidden-layer theorem is correct: with a Z2 noncontractible loop `f_gamma`, `E[f_gamma | c] = 0`, `||f_gamma||^2 = 1`, cube-hit count `M n'^3 = r n'^4`, per-cube failure probability at most `24 n'^4 (1-m)/2`, and
     `E'_{n'}(f_gamma) <= 48 r n'^4 (1-tanh beta_2) <= 96 r n'^4 e^{-2 beta_2}`,
     hence `lambda_min(D_block) <= 96 r n'^4 e^{-2 beta_2} -> 0` on a fixed torus and along a legal dyadic tower. Label: `PROVED` (local product gauge-Gibbs class) / `COUNTEREXAMPLE` to any generic locality + reflection-positivity + Wilson-form route; not actual 4D SU(2) Wilson.
  2. **SURVIVES, `PROVED` exact / `COUNTEREXAMPLE` in a nonlocal Gaussian class.** The dense reflection-positive common-mode Gaussian gives `R_coh = 3 M (N - V)/(3 N - V)`; values `36/11` at `(4,1,4)`, `720/47` at `(16,1,16)`, `155520/121` at `(1296,16,1296)`, and `R_coh/n'^4 = 45/47` at fixed aspect `L = n' = 2n`, so `R_coh/n'^3 = (45/47) n' -> infinity`. Label: `PROVED` exact finite algebra / `COUNTEREXAMPLE` to incidence + reflection-positivity-only routes; nonlocal and not Wilson.
  3. **SURVIVES, `PROVED` exact / aspect-varying counterexample.** The reflection-positive all-to-all Gaussian constant sector has `D(rho) = (5 rho + gamma)/6`, `gamma = rho^2/(3 - 2 rho)`; at `rho = 1/16`, `D = 77/1472`, `alpha_D = 1472/77`, `kappa = 675/3619`; as `rho = (n/L)^4 -> 0`, `D -> 0` and `alpha_D -> infinity` while `kappa -> 1/5`. Label: `PROVED` exact model-class obstruction; nonlocal, aspect-varying, not actual Wilson.
  4. **SURVIVES, `PROVED` exact / `COUNTEREXAMPLE` in the constrained pure-link layered class.** The deterministic common-mode layered separator has `BP_loc(n',1)` with `epsilon = (n'/M)^4 = (n_0/L_0)^4`, `E + FVC + (H1) + RP/rank-one transfer`, and hidden holonomy `f_4` with `E'_{n'}(f_4) = 0`, `Var(f_4) = v > 0`, `E[f_4 | c_b] = 0`, hence `C_A = +infinity`. The nonabelian ordering repair (conjugation `U_e = g_x U^0_e g_y^{-1}` instead of literal right multiplication) is valid. Label: `PROVED` class theorem / `COUNTEREXAMPLE` in constrained pure-link layered class; not finite-beta 4D Wilson.
  5. **ERRATUM to the literal `(W) <=> M2` "iff".** The statement that uniform `(W) => M2` over a block-operator class holds iff `sup alpha_D < infinity` is false for restricted classes: the class `C = 0`, `D = 1/n'^2`, or the hidden-channel block `diag((1,1/n'),(1/n',1/n'^2),epsilon)`, has `W`, `kappa` bounded while `alpha_D -> infinity`. The corrected per-block constant is `c_* = kappa n'^2/W` with `kappa = c_* W/n'^2`; the hidden sector in `ker C*` is invisible to `W`, `kappa`, `c_*`. Cross-reference: companion coupled-channel correction theorem.
  6. **ERRATUM to the product-Haar `beta_W = 0` gauge-invariant baseline.** A unit plaquette's four links have **three** distinct positive-orientation base sites (`x` twice, `x+e_0`, `x+e_1`), not the four vertices of a 2x2 square. The exact cube-hit union is `n'^2 ((n'+1)^2 - 1) = n'^3(n'+2)`, giving `T`-eigenvalue `1 + 2/n'`, not `(n'+1)^2 n'^2` and `(1+1/n')^2`. At `n' = 2,4,8`, the correct values are `2, 3/2, 5/4` (old: `9/4, 25/16, 81/64`). The full-space single-link value `1` is unchanged. Cross-reference: companion product-Haar count erratum, independently confirmed here.
  7. **ERRATUM notes.** (a) The hidden-layer tower text `n'_j = n_j` should be `n'_j = 2 n_j`; the numeric beta schedule is correct for `n' = 4,8,16,32` with `epsilon = 1/2,1/4,1/8,1/16` at `r = 4`. (b) The S1 witness with `c_0 = 1` violates `T <= c_0 I` (`lambda_max(T) = 1 + 1/n'^2 > 1`), but every legal torus has `c_0 = (L/n)^4 > 1 + 1/n'^2`, so S1 remains admissible in the legal cube-Dirichlet class; the legal-torus scope must be stated with `c_0 = (L/n)^4`. (c) The weighted-coherence identity `R_w = n'^6 W` in the coherence/fibre audit is a symbol typo; the formulas used give `R_w = W = R_coh L/n'^2`, and the final four-star bound is unchanged. (d) The ordered-phase companion report still repeats the old product-Haar count `(n'+1)^2 n'^2` in its spectrum discussion and checks; its flat-limit theorem is unaffected. (e) The inherited 2D Z2 `4x2` table is uncertified pending a clean-room rerun (flagged by companion scout/rerun work; not independently re-enumerated here).
  8. **ACTUAL 4D SU(2) WILSON UNIFORM FIBRE MARGIN: `OPEN`.** No proof and no actual-Wilson counterexample is present in the audited sources. A companion ordered-phase theorem proves the flat/ordered full-space value `lambda_min(D_block^flat) = (1 - 1/n')^3 < 1`, attained by non-gauge-invariant single-link characters, with global infimum `1/8` and limit `1` as `n' -> infinity`, and (by finite-torus continuity) `lambda_min(D_block^{beta_W}) < 1` at sufficiently large finite `beta_W`. This refutes the heuristic `D_block >= 1` at all positive coupling in full space, but does **not** refute uniform positivity because `(1 - 1/n')^3 >= 1/8` and tends to `1`; the gauge-invariant flat fibre sector is trivial. Label: `PROVED` model-class flat/ordered theorem; actual-Wilson uniform positivity `OPEN`.
- **Scope.** Every result above is finite-dimensional block algebra, an exact finite-torus computation, or a theorem for a specified non-Wilson model class. No actual 4D SU(2) Wilson continuum theorem, mass gap, or toy-to-Wilson promotion is claimed.
- **Constants.** `E' <= 48 r n'^4 (1 - tanh beta_2) <= 96 r n'^4 e^{-2 beta_2}`; `M n'^3 = r n'^4`; `24 n'^4` touching plaquettes; schedule betas `6.0945, 7.8274, 9.5602, 11.2931`; `720/47 = 15.319148...`; `45/47`; `77/1472`, `1472/77`, `675/3619`; `W_actual = 64 n'^3 - 216 n'^2 + 248 n' - 97` (`47,1535,7439,20831`); per-offset `R_w = (n'-1)^4 - (n'-2)^4` (`1,65,369,1105`); raw union `2145` at `n'=4`; product-Haar hit `n'^3(n'+2)`, eigenvalue `1+2/n'`; flat-limit `(1-1/n')^3` (`1/8, 27/64, 343/512`); Schur bracket scalar family `alpha_D = 1`, `alpha_SDPI = 1/(1-c^2)`.
- **Files.** `CLAIM.md`, `checks.py`, `checks.log` (`181 PASS / 0 FAIL`, exit 0, pure Python 3 stdlib, exact `Fraction`/integer plus deterministic `random`), `REPORT.md`, internal `SOURCE_MAP.md` (source-line mapping for the campaign ledger, not a public candidate).
- **One-line public summary.** Adversarial audit confirms the local hidden-layer, dense reflection-positive common-mode, and layered hidden-holonomy counterexamples in their true model classes, records explicit errata on the `(W) <=> M2` "iff", the product-Haar unit-plaquette count, and S1 admissibility, and fixes the actual 4D SU(2) Wilson uniform fibre-margin target as open.
- **Opening exploited.** 4D hidden-layer product-Wilson counterexample theorem; dense reflection-positive common-mode Gaussian; deterministic common-mode layered pure-link separator; coupled-channel correction; product-Haar count erratum; ordered-phase flat-limit theorem; exact Schur-bracket certificate.
- **Ledger item moved.** Hidden-layer/common-mode counterexample scope line-locked with explicit errata; actual-Wilson uniform fibre-margin target remains `OPEN` with a sharpened evidence boundary.

---

## 1. Opening -> result -> ledger status change

**Opening.** The campaign seeds left two linked questions: whether generic locality, reflection positivity, Wilson-form plaquette weights, or incidence counting can force a uniform fibre margin, and whether any of the resulting counterexamples touches the actual 4D SU(2) Wilson dyadic tower. They also carried an over-strong "iff" criterion, an over-counted product-Haar unit-plaquette hit formula, and an S1 block whose `c_0 = 1` normalization violates the automatic `T <= c_0 I` bound.

**Result.** This audit re-derives the hidden-layer decay bound step by step, verifies every count, constant, table, and schedule, checks the dense reflection-positive common-mode and all-to-all constant-sector values, audits the layered separator's ordering repair and seam potential, exposes the exact `(W) <=> M2` and product-Haar count errata, and audits the emerging ordered-phase flat-limit and Schur-bracket claims. It confirms that none of these model-class obstructions is an actual 4D SU(2) Wilson counterexample, and that no actual-Wilson proof of uniform positivity exists in the audited material.

**Ledger status change.** Model-class counterexample scope is line-locked; errata are registered for campaign integration; the actual-Wilson uniform fibre-margin target remains `OPEN` and its missing estimate is isolated: an SU(2)-specific, curvature-coupled, common-mode-aware lower bound for `lambda_min(D_block)` that excludes forgotten or exterior-visible hidden/holonomy sectors.

---

## 2. Local product `SU(2) x Z2` hidden-layer audit

### 2.1 Re-derivation

Fine 4D torus side `M = 2L`, legal `n' < M`, fine links `(U_e, sigma_e) in SU(2) x Z2`, product Wilson-type weight
`d mu proportional to prod_p exp(beta_1 s(U_p)) exp(beta_2 sigma_p) dU`.
The block map `c` is the straight-path `b = 2` block map on the SU(2) layer only. The Z2 layer is independent of `U`, so `c_* mu` is the SU(2) Wilson law.

Let `gamma` be a fixed noncontractible loop in direction 0 at fixed transverse `y`, and `f_gamma = prod_{e in gamma} sigma_e`.

1. **Odd time-slice twist.** Multiply `sigma_{x,0}` by `s_{x,0} = -1` on all direction-0 links based at time slice `x_0 = 0` and by `+1` elsewhere. Every plaquette product `sigma_p` is unchanged (each 0-mu plaquette contains two direction-0 links at the same time slice, or none); `f_gamma` flips sign (gamma has one direction-0 link based at time slice 0). Thus `E_Z2[f_gamma] = 0`, hence `E[f_gamma | c] = 0` by product independence, and `||f_gamma||^2 = 1`, so `f_gamma in H_v`.
2. **Cube error bound.** On the event `B_x` that every plaquette touching a link whose base site lies in cube `V_x` has `sigma_p = +1`, any change of links inside `V_x` gives a Z2 1-cochain `h` supported on `V_x` with `d h = 0` globally; on the torus `h = d phi` is exact, so `prod_{e in gamma} sigma_e` is unchanged. Hence `f_gamma` is measurable from exterior links on `B_x`, and comparing with the exterior-measurable extension gives
   `E[(f_gamma - P'_x f_gamma)^2] <= 4 P(B_x^c)`.
   At most `4 n'^4` links are based in `V_x` (4 direction links per site), each lies in 6 plaquettes, so at most `24 n'^4` plaquettes touch `V_x`. The ferromagnetic Z2 GKS bound gives `P(sigma_p = -1) <= (1-m)/2` with `m = tanh beta_2`. Union bound:
   `P(B_x^c) <= 24 n'^4 (1-m)/2 = 12 n'^4 (1-m)`, so `E[(f_gamma - P'_x f_gamma)^2] <= 48 n'^4 (1-m)`.
3. **Cube count.** Cubes meeting the loop: in the three transverse coordinates, the cube anchor must lie in an interval of length `n'` ending at `y`, giving `n'^3` choices; the time coordinate of every cube anchor meets the loop because the loop spans all `M` time slices. Total `M n'^3 = (M/n') n'^4 = r n'^4` with `r = M/n' = L/n`.
4. **Summation.** Since `T = n'^{-4} sum_x (I - P'_x)` and cubes not meeting gamma have `P'_x f_gamma = f_gamma`, `E'_{n'}(f_gamma) = <f_gamma, T f_gamma> <= n'^{-4} (r n'^4) 48 n'^4 (1-m) = 48 r n'^4 (1-m) <= 96 r n'^4 e^{-2 beta_2}`.
5. **Consequences.** Fixed torus, `beta_2 -> infinity`: `lambda_min(D_block) <= E'_{n'} -> 0`, `alpha_D -> infinity`. Along a legal dyadic tower with fixed aspect `r`, choosing `beta_{2,j} = (1/2) log(96 r n_j'^4 / epsilon_j)` with `epsilon_j -> 0` (e.g. `epsilon_j = 2^{-j}`) gives `lambda_min(D_block,j) <= epsilon_j -> 0`. The hidden Z2 layer is invisible to the SU(2) coarse algebra and to `C*`, so `W`, `kappa`, and `c_*` are unchanged while `alpha_D = infinity`.

### 2.2 Checked values

`checks.py` section A verifies by brute-force anchor enumeration that the cube-hit count is `M n'^3 = r n'^4` for `(n',M) = (2,4),(2,6),(4,8)`; verifies the exact prefactor `4 * 24 / 2 = 48`; checks `1 - tanh beta <= 2 e^{-2 beta}` and the exact bound at `n' = 4, r = 4, beta = 8, 10` (upper bounds `0.011063` and `2.026e-4`, both matching the seed table); and reproduces the tower schedule `beta = 6.0945, 7.8274, 9.5602, 11.2931` at `n' = 4, 8, 16, 32` with `epsilon = 2^{-j}` for `j = 1,2,3,4` (equivalently `1/2,1/4,1/8,1/16`). **Label: SURVIVES** (typo fixed below).

### 2.3 Scope and text corrections

- The model is a product `SU(2) x Z2` gauge-Gibbs measure with a block map that forgets the Z2 layer. It proves that locality, finite range, positivity, gauge invariance, reflection positivity, and a Wilson-form weight on a factorized group do not imply uniform fibre margin. It is **not** actual 4D SU(2) Wilson.
- Text erratum: the tower sentence `n'_j = n_j` should be `n'_j = 2 n_j` (so that `n' = 2n` remains the fine cube side and `r = L_0/n_0` stays constant). The numeric beta schedule and bound are unaffected.
- The index convention in the schedule should be stated explicitly because the text uses `epsilon_j = 2^{-j}` while the numeric table is often indexed from `j = 0`; the constant obtained differs by `(1/2) log 2` if the index is shifted. The checked numbers above are unambiguous: `n' = 4,8,16,32` with `epsilon = 1/2,1/4,1/8,1/16`.

---

## 3. Dense reflection-positive common-mode Gaussian and all-to-all constant sector

### 3.1 Dense common-mode model

For `N` blocks with fine covariance `G = I_{2N} + N^{-1} J_{2N}`, coarse span `{c_y}`, `V` blocks per cube, and `M` balanced cubes, the constant coarse mode `g_c = sum_y c_y` has
`R_coh(g_c) = 3 M (N - V)/(3 N - V) = 3 M O/(2 N + O)`, with `O = N - V`.

Checked exact values:
- `(N,V,M) = (4,1,4)`: `36/11`.
- `(16,1,16)`: `720/47 = 15.319148...`.
- `(1296,16,1296)`: `155520/121`; `R_coh/n'^3 = 2430/121 > 1` at `n' = 4`.
- At fixed aspect `L = n' = 2n`, `N = L^4`, `V = n^4 = N/16`, `M = L^4 = N`: `R_coh/n'^4 = 45/47` exactly, so `R_coh/n'^3 = (45/47) n' -> infinity`.

**Scope.** The covariance has all-to-all `1/N` correlations; it is nonlocal and not a Wilson Gibbs measure. It refutes proofs that try to obtain the `O(n'^3)` coherence from incidence counting + reflection positivity + bounded covariance alone, and shows that common-mode elimination or a summable seam Gram is load-bearing. It is not a counterexample to actual 4D SU(2) Wilson.

### 3.2 Reflection-positive all-to-all Gaussian constant sector

With cube fraction `rho = (n/L)^4`, the constant-sector exact formulas are
`gamma = rho^2/(3 - 2 rho)`, `A = (rho + gamma)/2`, `C^2 = (rho - gamma)^2/12`, `D = (5 rho + gamma)/6`, `kappa = C^2/(A D)`.
At `rho = 1/16`: `D = 77/1472`, `alpha_D = 1472/77`, `kappa = 675/3619`.
As `rho -> 0`: `D(rho) -> 0`, `alpha_D -> infinity`, and `kappa -> 1/5`.
This refutes a uniform-in-aspect reflection-positivity-only lower bound for `lambda_min(D_block)`; it does not refute a fixed-aspect tower bound, and it is nonlocal and not Wilson.

### 3.3 Seam constants and ordering audit

`checks.py` section E verifies:
- `W_actual = 64 n'^3 - 216 n'^2 + 248 n' - 97` gives `47, 1535, 7439, 20831` at `n' = 2,4,6,8`.
- Per-offset `R_w = 4 n'^3 - 18 n'^2 + 28 n' - 15 = (n'-1)^4 - (n'-2)^4` gives `1, 65, 369, 1105`; `16 R_w <= W_actual` for `n' = 2..39`; raw union `(2n'-1)^4 - (2n'-4)^4 = 2145` at `n'=4` is not the fixed-cube row sum `1535`.
- S3 exact trials: the repaired conjugation `U_e = g_x U^0_e g_y^{-1}` is gauge-covariant in all 200 deterministic trials; the literal right-multiplication `U^0_e g_x g_y^{-1}` fails gauge covariance in 100/200 trials (nonabelian `S_3`). This confirms the ordering repair used by the layered separator.

---

## 4. Layered pure-link separator audit

For the deterministic common-mode layered `G`-pure-link measure (any compact `G` with a nontrivial character) on the legal geometry `(n_0,L_0,b)`, `checks.py` verifies:
- The geometric inequalities `n'^2 < |S| = (b^2 - 1) L_0^2`, `n' + 1 < M`, and `epsilon := (n'/M)^4 = (n_0/L_0)^4` for all listed legal rows.
- Lemma A (seam cancellation) has a consistent integer potential on every tested proper-arc box for `M = 8, b = 2, s = 2,3,4`; a full-`x_1` torus `M = 4, b = 2` fails the potential test as expected, showing the proper-arc hypothesis is necessary.
- The hidden holonomy mode `f_4` is exterior-visible for every legal cube (`n'^2 < |S|`), has `E'_{n'}(f_4) = 0`, `Var(f_4) = v > 0`, and `E[f_4 | c_b] = 0`; the split inequality then gives `v/C_A + 0 <= 0`, impossible for every finite `C_A > 0`, hence `C_A = +infinity`.

**Scope.** This is a constrained pure-link/layered construction with singular spatial law and no finite-beta isotropic 4D plaquette curvature. It refutes the hypothesis combination `E + FVC + (H1) + RP/rank-one transfer + BP_loc(n',1) => (H2)_diag` in its class. It is not actual 4D SU(2) Wilson.

---

## 5. Errata register and corrected statements

### E1. Literal `(W) <=> M2` "iff" (block-class erratum)

The predecessor corollary states: for any class of block operators, uniform `(W) => M2` holds with finite constants iff `sup alpha_D < infinity`. This is false for restricted classes. Two exact rational counterexamples verified in `checks.py` section B:
- `A = 1`, `C = 0`, `D = 1/n'^2`: `W = 0`, `kappa = 0` (M2 holds trivially for every `K_1 >= 0`), `alpha_D = n'^2 -> infinity`.
- `A = 1`, `C = 1/n'`, `D = diag(1, epsilon)` on two channels: `W = 1`, `kappa = 1/n'^2` independent of `epsilon`, while `alpha_D = 1/epsilon -> infinity`.

The correct statement: `M2 => W` always; `(W)` plus uniform `alpha_D <= a_0` gives `kappa <= a_0 K_W/n'^2`; the exact per-block constant is `c_* = kappa n'^2/W = ||D^{-1/2} C^* A^{-1/2}||^2 / ||C^* A^{-1/2}||^2` with `kappa = c_* W/n'^2` and `1/lambda_max(D) <= c_* <= alpha_D`. A hidden channel in `ker C^*` changes `alpha_D` but not `W`, `kappa`, or `c_*`. Cross-reference: companion coupled-channel correction theorem, which owns this correction; my section B independently confirms it.

### E2. Product-Haar `beta_W = 0` gauge-invariant unit-plaquette count

A unit plaquette has four positive-direction links:
`U_{x,0}`, `U_{x+e_0,1}`, `U_{x+e_1,0}^{-1}`, `U_{x,1}^{-1}`.
Their base sites are `x` (two links: directions 0 and 1), `x+e_0`, and `x+e_1`: three distinct sites, an L-shape, not the four vertices `x, x+e_0, x+e_1, x+e_0+e_1` of the square. In the base-in-cube convention, a planar cube interval `[a,a+n'-1]` hits the projected set `{0,1}` in `n' + n' - (n'-1) = n'+1` anchors, but the anchor where the interval contains `1` and not `0` in **both** plane directions hits only the missing fourth corner `(1,1)`, which is not a link base. Hence the planar count is `(n'+1)^2 - 1 = n'^2 + 2n'`, not `(n'+1)^2`. Including `n'^2` transverse anchors:
`N_hit = n'^2 ((n'+1)^2 - 1) = n'^3(n' + 2)`, and `T`-eigenvalue `N_hit/n'^4 = 1 + 2/n'`.
At `n' = 2,4,8`: `2, 3/2, 5/4` versus the old `9/4, 25/16, 81/64`; the old value overcounts by `1/n'^2`.

The full-space single-link value remains `1` (`n'^4` cube anchors contain a fixed link base, divided by `n'^4`). The gauge-invariant `beta_W = 0` minimum is `1 + 2/n'` (unit-plaquette character, attained on an all-fibre plaquette; every other nonconstant gauge-invariant loop has support union at least as large). Cross-reference: companion product-Haar count erratum, independently confirmed. **Additional finding:** the companion ordered-phase report still prints the old count `(n'+1)^2 n'^2` in its spectrum section and its checks; its flat-limit theorem is independent of this baseline and survives, but the old baseline should be corrected before integration.

### E3. S1 `c_0 = 1` inadmissibility and legal-torus scope

For `S1 = [[1,1/n'],[1/n',1/n'^2]]`, `det = 0`, `trace = 1 + 1/n'^2`, `W = 1`, `kappa = 1`, `alpha_D = n'^2`; its eigenvalues are `0` and `1 + 1/n'^2 > 1`, so the normalization `c_0 = 1` violates `T <= c_0 I`. However, every legal cube-Dirichlet torus (`n' = 2n < M = 2L`, so `L > n`) has
`c_0 = (L/n)^4 >= (1 + 1/n)^4 > 1 + 1/(2n)^2 = 1 + 1/n'^2`,
so S1 is admissible in the legal class with `c_0 = (L/n)^4`. The seed checks should state `c_0` from the torus rather than setting `c_0 = 1`. Cross-reference: companion exact certificate; our section B confirms the same for `n = 1..40` at minimal `L = n+1`.

### E4. Text and symbol corrections

- `n'_j = n_j` -> `n'_j = 2 n_j` in the hidden-layer tower text; numeric schedule unchanged (section 2.3).
- In the coherence/fibre audit, the identity `R_w = n'^6 W` is a typo; with `W = ||sum_x w_x||^2/(n'^6 A)` and `R_coh L = ||sum_x w_x||^2/(n'^4 A)`, the correct identity is `R_w = W = R_coh L/n'^2`. The four-star final bound `(n'^6 + 15/256)/(n'^6 + 2n'^5 - n'^2/16) -> 1` is unchanged, and it supports `K_W >= 1`.
- The inherited 2D Z2 `4x2` spectrum table should remain marked `UNCERTIFIED` pending a clean-room rerun; companion scout/rerun work flags a rectangular index and base-site mask mismatch. `checks.py` here does not use that table.

---

## 6. Actual-Wilson uniform fibre-margin boundary

### 6.1 Quantifier audit

The actual-Wilson target asks for one constant `lambda_0 > 0` such that `lambda_min(D_block) >= lambda_0` for every rung of the actual 4D SU(2) Wilson dyadic tower (and, for the consumer chain, for every intermediate non-Wilson tower law). It is distinct from:
- finite-torus positivity at each fixed `(M,n',beta_W)` (true from full support but not uniform);
- gauge-invariant-sector bounds;
- model-class counterexamples with a spectator Z2 layer, an ordered Ising hidden spin, a nonlocal dense Gaussian, or a singular layered pure-link law;
- the product-Gaussian and product-Haar testbeds.

No audited source supplies an actual-Wilson proof or counterexample. In particular:
- The hidden-layer `SU(2) x Z2` theorem requires a second Z2 gauge factor and an ordered hidden layer; removing the spectator factor removes the mechanism.
- The dense reflection-positive Gaussian and the all-to-all constant-sector Gaussian are nonlocal.
- The layered pure-link separator has no finite-beta isotropic plaquette curvature and is singular.
- The ordered-phase flat-limit mode is present in 4D Z2/SU(2) gauge theory itself but is non-gauge-invariant and has `(1 - 1/n')^3 >= 1/8`, tending to `1` along a tower; it does not force `lambda_min -> 0`.

### 6.2 Ordered-phase flat-limit claim audit

The companion ordered-phase report claims `lambda_min(D_block^flat) = (1 - 1/n')^3` on every legal torus in the flat/ordered limit for full-space `L^2`, attained by single-link characters, with infimum `1/8` and limit `1`. Independent audit:
- For a flat connection represented by vertex fields, a cube `V_x` has `(n'-1)^4` interior vertices `I_x = x + {1,...,n'-1}^4`; a basis mode with vertex support `S` has `T`-eigenvalue `|union_{v in S} A(v)|/n'^4`, where `A(v)` is a box of side `n'-1`.
- Adjacent vertex pair `S = {v, v+e_mu}` gives overlap `(n'-2)(n'-1)^3`, union `2(n'-1)^4 - (n'-2)(n'-1)^3 = n'(n'-1)^3`, eigenvalue `(n'-1)^3/n'^3 = (1 - 1/n')^3`.
- Any two distinct vertices have overlap at most `(n'-2)(n'-1)^3`; any support with at least two vertices has union at least the adjacent-pair union; singleton support is inadmissible (for Z2 odd under the global flip; for SU(2) not invariant under diagonal redundancy). `checks.py` section F confirms the adjacent union, direct box sizes for `n' = 2,3,4,5`, the values `1/8, 8/27, 27/64, 343/512`, and strict monotonicity.
- The full-space value is `< 1` for every finite `n'`, `>= 1/8`, and `-> 1`. Along a dyadic tower with `n' = 2n >= 4`, the flat-limit value is at least `27/64 > 0`; hence it is **not** a counterexample to uniform positivity. The heuristic `D_block >= 1` at all `beta_W > 0` in full space is false.
- The finite-coupling upgrade (for every fixed legal torus there is finite `beta_*` with `lambda_min(D_block^{beta_W}) < 1` for `beta_W >= beta_*`) is supported by continuity of the finite Rayleigh quotient after projecting the single-link mode to `H_v(beta_W)`; the projection is well-defined and continuous on the finite-dimensional link space, and the limit at `beta_W = infinity` is `(1 - 1/n')^3 < 1`. This argument is sound on inspection for both Z2 and SU(2); it does not produce an actual-Wilson uniform bound.
- **Scope caveat to integrate:** the companion ordered-phase report repeats the old product-Haar `beta_W = 0` gauge-invariant count `(n'+1)^2 n'^2` (and `(1+1/n')^2`) in its §4.2 and checks §B; that baseline should be corrected to `n'^3(n'+2)` and `1 + 2/n'` (E2). Its flat-limit theorem is unaffected.

### 6.3 Actual-Wilson status and missing estimate

**Actual 4D SU(2) Wilson uniform `lambda_min(D_block) >= lambda_0 > 0` along the dyadic tower: `OPEN`.** No actual-Wilson proof and no actual-Wilson counterexample are present. The missing input is an SU(2)-specific, curvature-coupled, common-mode-aware lower bound on the cube exterior conditional variance on `H_v` that rules out both forgotten spectator sectors (hidden-layer mechanism) and exterior-visible hidden holonomy (layered mechanism), together with control of the full-space/gauge-invariant sector choice and the exact rung-dependent constants. The ordered-phase companion shows that a full-space proof cannot use `lambda_0 >= 1` for every finite `n'`; it must allow the flat-limit value `(1 - 1/n')^3`, which remains strictly positive and tends to `1`.

---

## 7. Companion-claim audit summary

The audited companion claims are all model-class or finite-dimensional algebra; none closes actual Wilson:
- **Coupled-channel `c_*` correction:** independently confirmed on `C = 0` and hidden-channel blocks; valid correction to the literal `(W) <=> M2` "iff".
- **Product-Haar count erratum:** independently confirmed via three-base-site L-shape enumeration; `lambda_min^{gi}(beta_W = 0) = 1 + 2/n'`, full-space `1`.
- **Schur bracket `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`:** scalar equality family `T_c = [[1,c],[c,1]]` checked (`alpha_D = 1`, `alpha_SDPI = 1/(1-c^2)`, `kappa = c^2`); bracket and fibre-only blow-up confirmed on scalar blocks; general proof credited to companion certificate.
- **S1 admissibility:** `c_0 = 1` inadmissible; legal torus `c_0 = (L/n)^4 > 1 + 1/n'^2` admissible.
- **Ordered-phase flat-limit theorem:** exact anchor-box union audit passes; scope is full-space, non-gauge-invariant, model-class flat/finite-coupling; not a uniform-positivity refutation; old product-Haar baseline in that report needs correction.
- **Small-torus 4D Z2 Ising ordered-phase hidden magnetization:** reported in companion computation; non-gauge scalar spin model, not Wilson; not independently re-enumerated here.
- **2D Z2 `4x2` inherited table:** uncertified pending clean-room rerun; not used in this audit.

---

## 8. Files, reproducibility, and credits

- `checks.py` -> `checks.log`: `181 PASS / 0 FAIL`, exit 0, pure Python 3 standard library, deterministic, exact `Fraction`/integer arithmetic plus fixed-seed `random` S3 trials. Sections A-G cover hidden-layer counts/constants/schedule, `(W) <=> M2` counterexamples and admissibility, product-Haar L-shape count erratum, dense/common-mode and constant-sector exact values, seam constants/ordering/Lemma A potential, flat-limit anchor-box unions, and Schur-bracket scalar equality family.
- Credit and read-only inputs: the 4D hidden-layer product-Wilson seed report, the coherence/fibre audit seed report, the layered common-mode separator seed report, and the companion reports on the coupled-channel correction, product-Haar count erratum, Schur-bracket exact certificate, ordered-phase flat-limit spectrum, and scout/rerun errata map. Standard external inequality used only as a comparison lemma: GKS/Griffiths for ferromagnetic Z2 lattice gauge (Ginibre-Grossmann-Ruelle 1971; Griffiths 1967). No external material was copied, no unlicensed repository content was used, and no actual-Wilson continuum or mass-gap claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
