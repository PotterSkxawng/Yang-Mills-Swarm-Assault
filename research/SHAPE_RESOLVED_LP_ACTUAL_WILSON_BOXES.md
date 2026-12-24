# Integrator card

- **Exact claims and labels:**
  - **Claim 1 (`PROVED`, exact finite-N algebra; exact rational certificates and repaired constants).** All 127 nonempty twist subsets of `F_2^3` are classified by exact primal/dual LP certificates: 35 blind (non-spanning, `K_S = infinity`), 28 with `K_S = 3/2`, 28 with `K_S = 5/4`, 35 with `K_S = 1`, and 1 with `K_S = 7/8`; the `S_3` cubic slice has 7 saturated orbit-unions and the `S_2` rectangular slice has 31 (20 bounded, 11 blind). The `S_2` inclusion-minimal bounded orbit-unions are four size-3 sets with `K = 3/2` and the size-4 cap `{1,2,5,6}` with `K = 1` (five sets total). The inherited unfinished-suite rational surrogate `D0 = 122077763383771/10^18` is strictly below the true `delta = e^(1/8192)-1` by `7.65035e-20`; using exact Taylor endpoints repairs the failed constant check.
  - **Claim 2 (`PROVED`, actual finite 4D SU(2) Wilson boxes; time depth 1, strong-coupling `beta -> 0`).** Let the spatial torus have rectangular lengths `L = (L_1,L_2,L_3)` in positive integers with `min_i L_i = 1`, let `s = #{i : L_i = 1}` be the number of shortest directions, and let `w_short(k) = sum_{i: L_i=1} k_i`. For the actual Wilson transfer operator `T = D^{1/2} K D^{1/2}` on this finite box at time depth 1, for every spanning twist set `S`,
    `p_flux / max_{k in S} d_k -> R_sc^shape(S) := s / (2 max_{k in S} w_short(k))` as `beta -> 0`.
    Exact consequences: (a) cubic `(1,1,1)` (`s=3`): `R_sc(S) = 3/(2 max_{k in S} wt(k))`, and equality with `K_S` occurs **only** for the axial basis `{1,2,4}` (`K = 3/2`); every other spanning set is strictly slack (`R_sc <= 3/4`). (b) `S_2` short-pair `(1,1,2)` (`s=2`): `R_sc(S) = 1 / max_{k in S}(k_1+k_2)`; equality with `K_S` occurs exactly on the 4-cap `{1,2,5,6}` and the 5-set `{1,2,4,5,6}`, both with `K = 1`; maximum ratio is 1, and `K = 3/2` is never attained. (c) `S_2` long-pair `(1,2,2)` (`s=1`) and generic `(1,2,3)` (`s=1`): `R_sc(S) = 1/2` for every spanning `S`, strictly below `K_S >= 7/8`. Thus the only actual-Wilson asymptotic LP attainments are cubic axial-basis `K = 3/2` and short-pair `S_2` cap/5-set `K = 1`; no other sharp package is attained.
  - **Claim 3 (`COUNTEREXAMPLE` in the actual finite-box Wilson strong-coupling limit; not a finite-`beta` point).** Transplanting the cubic single-axial threshold to anisotropic shapes is invalid. On `(1,1,2)` the long-axis twist `k = 4` is singleton-blind (`K = infinity`) and its actual Wilson defect satisfies `d_4 / p_flux -> 0` while `p_flux ~ 2x -> 0` (`x = c_1/c_0 ~ beta/4`). For a sequence `beta_n -> 0` with `p_flux` just above `delta/(1+delta)`, one has `X > c` while `d_4` is below the cubic axial threshold `(delta-A)/((3/2)(1+delta))` (indeed below any fixed fraction of `delta`), so the transplanted cubic implication fails on actual finite `(1,1,2)` Wilson boxes. On cubic `(1,1,1)` the corresponding facet is tight: `d_1/p_flux -> 2/3 = 1/K`, so no contradiction occurs there.
  - **Claim 4 (`CERTIFIED`, exact rational finite-`beta` bracket on the actual `(1,1,1)` Wilson slice).** At `beta = 1/5000`, rigorous outward rational bounds give `p_flux in [0.0001498125626, 0.0001501726528]`, which exceeds `delta/(1+delta) <= 0.0001220628623`; hence `X > c` is certified on the actual `(1,1,1)` slice. The same certified arithmetic gives `R_{1,2,4} in [1.49805, 1.50165]` and `R_{all7} in [0.49945, 0.50065]`, matching the strong-coupling limits `3/2` and `1/2` and the LP bounds `<= 3/2` and `<= 7/8`.
  - **Claim 5 (`TOY`, exact finite-group 2D Z2; no actual 4D Wilson reading).** In two spatial dimensions the exact LP table is: 3 single twists blind, 3 basis pairs `K = 1`, all-3 `K = 3/4`. The square `(1,1)` strong-coupling ratio attains `K = 1` on the axial pair `{1,2}` (`R = 1`), while the rectangle `(1,2)` gives `R = 1/2`; all-3 gives `R = 1/2 < 3/4` on both shapes. This is an exact toy separator for the shape-resolved LP table.
  - **Errata and overclaim register:** (E1) the inherited unfinished-suite `D0` surrogate is below `delta` and must be replaced by exact Taylor endpoints. (E2) The unreported strong-coupling script's `S_2` ratios `3/2, 3/4, 1/2, 1/2` are the isotropic `(1,1,1)` ray `3/(2 wt)` restricted to `S_2` orbit-unions, not an anisotropic `S_2` box; the actual `(1,1,2)` values are `1` for `{1,2,4}` and `{4,5,6}` and `1/2` for `{1,2,7}` and `{5,6,7}`, while `(1,2,2)` gives `1/2` for all spanning sets. (E3) Consequently the claim that on `S_2` only the axial basis is sharp at `K = 3/2` is false for anisotropic `S_2` boxes: `(1,1,2)` has sharp `K = 1` packages `{1,2,5,6}` and `{1,2,4,5,6}` and no `K = 3/2` attainment. (O1) Do not transplant the cubic single-axial package to non-cubic boxes. (O2) All strong-coupling ratios are fixed-time-depth-1, `beta -> 0`, finite spatial-box statements; they do not address `beta ~ 1`, the principal-box continuum, or the mass gap. (O3) 2D Z2 data are toy. (O4) Positive-centre-sector sharpness kernels are not actual Wilson transfer matrices.
- **Scope:** finite spatial 4D SU(2) lattice Wilson boxes at time depth 1 in the strong-coupling limit `beta -> 0`; exact finite-N Walsh/LP algebra; exact finite-group 2D Z2 toy tables. Actual principal-box/continuum 4D SU(2) Wilson inputs (`z_N`, `r_{k,N}`, sector gaps, `(P_sec)`, `(B^o)`, Smith `E`, mass gap) remain `OPEN`.
- **Constants:** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710765...e-4`; `L = log(1/delta) = 9.010852311502157...`; `K_S in {3/2,5/4,1,7/8}`; thresholds `r_1c = 0.999918624758518...`, `r_23 = 0.999902349710222...`, `r_13 = 0.999877937137777...`, `r_all = 0.999860499586031...`; shape ceilings `3/2` (cubic), `1` (S2 short-pair), `1/2` (S2 long-pair, generic).
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py` (`SUMMARY: PASS=51 FAIL=0`, `ALL CHECKS PASSED`, pure Python 3 stdlib, deterministic, no network), `checks.log`.
- **One-line public summary:** Exact finite-box strong-coupling classification of when sharp shape-resolved LP twist thresholds are attained by actual 4D SU(2) Wilson boxes (cubic axial basis `K=3/2`, short-pair rectangular cap/5-set `K=1`, otherwise strict slack), with a certified finite-`beta` bracket, an explicit cross-shape threshold obstruction, a 2D Z2 toy separator, and errata repairing overclaimed `S_2` ratios.
- **Opening exploited -> result -> ledger change:** inherited shape-resolved Walsh LP table, actual `(1,1,1)` transfer operator and the unreported strong-coupling script -> prove the multi-shape strong-coupling LP-ratio theorem for actual finite Wilson boxes, classify exact attainment/strict slack over all 127 subsets and four shape classes, certify a finite-`beta` bracket, and repair inherited constants/`S_2` claims -> C04-L3 moves from "shape-resolved LP thresholds proved but actual-box sharpness open" to "actual finite-box strong-coupling sharpness/slack classification solved: cubic axial basis and S2 short-pair cap/5-set sharp, all other packages strictly slack; cross-shape single-axial transplant refuted"; C04-L7 gains an exact 2D Z2 toy shape separator; actual principal-box/continuum dynamics stay `OPEN`.

---

## 1. Setting and exact finite-N LP table

For `K = F_2^3 = {0,...,7}` with dot product `e.k mod 2` and characters `chi_e(k) = (-1)^(e.k)`, the finite-N centre-graded dictionary on any rectangular spatial 3-torus gives `p_e = 8^{-1} sum_k chi_e(k) r_k`, `p_flux = (1/8) sum_{k != 0} d_k`, and `d_k = 2 sum_{e: k.e=1} p_e`, where `d_k = 1 - r_k`. For a nonempty twist subset `S` the sharp flux budget is the LP

`K_S = max { p_flux : p_e >= 0, d_k <= 1 for k in S } = min { sum_{k in S} w_k : w >= 0, sum_{k in S: e.k=1} w_k >= 1/2 for all e != 0 }`.

`checks.py` Section S1 enumerates all 127 nonempty subsets through the 9 `GL(3,2)` orbits (sizes `1,7,7,7,7,21,21,28,28`), verifies exact rational primal and dual certificates on a representative of each bounded orbit, and transports both certificates to every subset. The resulting distribution is: 35 blind (non-spanning, `K_S = infinity`), 28 with `K = 3/2` (bases), 28 with `K = 5/4` (4-sets containing a Fano line), 35 with `K = 1` (7 four-caps, 21 five-sets, 7 six-sets), and 1 with `K = 7/8` (all seven). `K_S` is finite exactly when `S` spans `F_2^3` (all 127 subsets checked).

Shape slices: for cubic `S_3` the 7 saturated orbit-unions have distribution `{3/2:1, 5/4:1, 1:2, 7/8:1, blind:2}`; for rectangular `S_2` (swap coordinates 1,2) the twist orbits are `{3},{4},{7},{1,2},{5,6}` and the 31 orbit-unions have `{3/2:4, 5/4:4, 1:11, 7/8:1, blind:11}`. The `S_2` inclusion-minimal bounded orbit-unions are the four size-3 sets `{1,2,4}`, `{1,2,7}`, `{4,5,6}`, `{5,6,7}` (all `K = 3/2`) and the size-4 cap `{1,2,5,6}` (`K = 1`); the 5-set `{1,2,4,5,6}` is bounded with `K = 1` but not minimal.

**Constant repair (E1).** Exact rational Taylor enclosure of `delta = exp(1/8192) - 1` with a geometric tail bound gives an interval of width `< 1e-100`. The inherited surrogate `D0 = 122077763383771/10^18` lies strictly below the lower endpoint by `7.65035e-20`, which is exactly why the inherited S0 enclosure check failed. All exact identities and aliases in `checks.py` are checked with the certified lower endpoint and in symbolic rational form; no assertion uses the invalid surrogate.

## 2. Actual finite Wilson boxes at strong coupling: shape-resolved LP ratio theorem

### 2.1 Operator and rigorous asymptotics

On a rectangular spatial torus with lengths `L = (L_1,L_2,L_3)`, the actual 4D SU(2) Wilson transfer operator at time depth 1 is `T = D^{1/2} K D^{1/2}`. In the electric spin-network basis, `D` is diagonal with link representation labels `n_l >= 0` and eigenvalues `prod_l c_{n_l}(beta)`, where `c_n(beta) = 2 I_{n+1}(beta)/beta`; `K` is multiplication by the product of spatial plaquette weights `omega(holonomy) = exp(beta cos theta)`. Both `D` and `K` commute with the centre-twist unitaries `C_k` and the sector projectors `Pi_e`.

Two exact bounds drive the limit:

1. `c_n(beta) = sum_{j>=0} beta^{n+2j} / (2^{n+2j} j! (n+1+j)!)` (all positive terms). Hence `c_0 = 1 + beta^2/8 + beta^4/192 + ...`, `c_1 = beta/4 + beta^3/48 + ...`, `c_2 = beta^2/24 + ...`, and generally `c_n(beta) = (beta/2)^n/(n+1)! (1 + O(beta^2))`. With `x = c_1/c_0 = beta/4 + O(beta^3)`, every link carrying one unit of electric flux costs `x` relative to `n = 0`.
2. `K` is a positive multiplication operator with `||K - I|| <= e^{3 V beta} - 1 = O(beta)` (`V = L_1 L_2 L_3` spatial vertices; three plaquette orientations per vertex). Since `D` commutes with `Pi_e`, `Tr(Pi_e T) = Tr(Pi_e D K) = Tr(Pi_e D) (1 + O(beta))` uniformly in the sector (trace-norm bound). Thus sector trace ratios are governed by `Tr(Pi_e D)`.

In a fixed sector `e`, `Tr(Pi_e D)` is the sum of `prod_l c_{n_l}` over gauge-invariant states with link representations `n_l == e_i (mod 2)` along the cycle directions. With `min_i L_i = 1`, the leading contribution in every nonzero sector is a single straight winding string in one shortest direction `i` (`L_i = 1`), carrying `n = 1` on that self-loop (`n = 0` elsewhere), with unique gauge-invariant state and weight `c_1 c_0^{N_links - 1} = x c_0^{N_links}`. Every other state in the same sector has total electric exponent at least 2 and is relatively `O(beta^2)` suppressed. The neutral sector is dominated by `n = 0` with weight `c_0^{N_links}`, so `Tr T = c_0^{N_links} (1 + O(beta^2))` and the normalized sector probabilities satisfy `p_{e_i} = x (1 + O(beta))` for each of the `s` shortest directions `i`, while every other nonzero sector has probability `O(x^2)`. Therefore

`p_flux = s x (1 + O(beta))`, `d_k = 2 sum_{e: k.e=1} p_e = 2 x w_short(k) (1 + O(beta)) + O(x^2)`,

and for every spanning `S` (so that `max_{k in S} w_short(k) >= 1`),

`R_sc(S) := p_flux / max_{k in S} d_k -> s / (2 max_{k in S} w_short(k))`.

All steps use only exact finite-dimensional positivity, the exact Bessel series, and the triangle/trace-norm inequalities above; no numerical quadrature enters the limit theorem. The finite-`beta` statement is restricted to time depth 1; the principal-box moving-coupling limit is untouched.

### 2.2 Shape classification (all 127 subsets per shape checked exactly in `checks.py` S2)

| shape class | `L` | `s` | shortest dirs | `R_sc(S)` | max over spanning `S` | equality with `K_S` |
|---|---:|---:|---|---|---:|---|
| cubic `S_3` | `(1,1,1)` | 3 | `1,2,3` | `3/(2 max wt(k))` | `3/2` | `{1,2,4}` only (`K = 3/2`) |
| `S_2` short-pair | `(1,1,2)` | 2 | `1,2` | `1 / max(k_1+k_2)` | `1` | `{1,2,5,6}` (cap, `K=1`) and `{1,2,4,5,6}` (5-set, `K=1`) |
| `S_2` long-pair | `(1,2,2)` | 1 | `1` | `1/2` | `1/2` | none |
| generic | `(1,2,3)` | 1 | `1` | `1/2` | `1/2` | none |

For the cubic box the leading exact polynomial check uses the sector minimal multiplicities `m_e = 1` (weight 0,1), `2` (weight 2), `5` (weight 3), giving `p_flux ~ 3x`, `d_k ~ 2 wt(k) x`, hence `R_sc(S) = 3/(2 max wt(k))`; the unique equality `R_sc = K_S` is the axial basis `{1,2,4}` (`K = 3/2`), and all other spanning sets have `R_sc <= 3/4` (strictly below every possible `K_S >= 7/8`). For `(1,1,2)` the exact equality scan over all 127 subsets finds precisely the two sets `{1,2,5,6}` and `{1,2,4,5,6}` with `K = 1` and ratio `1`; every other spanning set is strictly slack (`R_sc <= 1/2` except bases such as `{1,2,4}` with ratio `1 < K = 3/2`). For `(1,2,2)` and `(1,2,3)` all spanning sets have ratio `1/2 < 7/8 <= K_S`.

### 2.3 Cross-shape obstruction (Claim 3)

On `(1,1,2)`, the twist `k = 4` along the unique long direction has `w_short(4) = 0`: its leading defect is zero, and in fact `d_4 = O(x^2)` while `p_flux = 2x(1+O(beta))`, so `d_4 / p_flux -> 0`. The singleton `{4}` is LP-blind (`K = infinity`). For a sequence `beta_n -> 0` with `p_flux` just above `delta/(1+delta)` (equivalently `X > c` since `p_flux > (1 - e^{-c})`, because `X >= -log(1 - p_flux)` as `z = Z_0 - 1 >= 0`), `d_4` is far below `(delta-A)/((3/2)(1+delta))` (and below any fixed threshold fraction of `delta`). Hence the cubic single-axial implication `z <= A, d_k <= (delta-A)/((3/2)(1+delta)) => X <= c` is false when transplanted to the long-axis twist of the actual finite `(1,1,2)` Wilson box. This is an actual-Wilson asymptotic obstruction in the strong-coupling regime, not a finite-`beta` certified counterexample point and not a principal-box claim. On the cubic box the corresponding axial facet is asymptotically tight: `d_1/p_flux -> 2/3 = 1/K`, so the implication remains sharp there.

## 3. Certified finite-`beta` bracket on the actual `(1,1,1)` slice

`checks.py` S3 builds exact rational brackets for `c_n(beta)` at `beta = 1/5000` from the positive Bessel series with an explicit geometric tail majorant (`n_i <= 4`, tail over all `max n_i > 4` bounded using `d(n_1,n_2,n_3) <= (n_1+1)(n_2+1)(n_3+1)`; the certified tail is `<= 2.6e-22`). With `eta = e^{3 beta} - 1` bracketed by exact Taylor rationals and the sector trace bound `Tr(Pi_e T) in Tr(Pi_e D) [1 - eta, 1 + eta]`, exact rational interval arithmetic gives:

- `p_flux in [0.0001498125626, 0.0001501726528]`; the lower endpoint exceeds the upper bound `delta/(1+delta) <= 0.0001220628623`, so `X > c` is certified on the actual `(1,1,1)` Wilson slice at `beta = 1/5000`.
- `R_{1,2,4} in [1.49805, 1.50165]` and `R_{all7} in [0.49945, 0.50065]`; the certified lower endpoints obey the LP inequalities `<= 3/2` and `<= 7/8`, and the intervals contain the strong-coupling limits `3/2` and `1/2`.

The interval width is conservative (the `||K-I|| <= e^{3 beta}-1` bound is crude); no floating-point value enters any certified assertion.

## 4. Low-dimensional finite-group toy tables (C04-L7 supporting)

For two spatial dimensions (`K = F_2^2`, twists `{1,2,3}`) exact vertex enumeration gives the LP table: single twists `{1},{2},{3}` are blind (`K = infinity`, hidden orthogonal sector); the three basis pairs `{1,2}`, `{1,3}`, `{2,3}` have `K = 1`; all three twists have `K = 3/4`. The exact finite-group strong-coupling ratio for a square `(1,1)` spatial torus gives `R_{1,2} = 1 = K` (axial pair sharp), `R_{1,3} = R_{2,3} = 1/2`, and `R_{1,2,3} = 1/2 < 3/4`. For a rectangle `(1,2)`, every spanning set has `R = 1/2 < K` (in particular `R_{1,2} = 1/2 < 1`). This is an exact toy separator between square sharpness and rectangular strict slackness; it has no actual 4D Wilson reading.

## 5. Errata and toy-to-Wilson overclaim audit

- **E1 (constant repair):** inherited rational surrogate `D0` is below `delta`; repaired with exact Taylor endpoints.
- **E2 (shape-ray conflation):** the unreported strong-coupling script's `S_2` ratios are the isotropic `(1,1,1)` ray `3/(2 wt)` restricted to `S_2` orbit-unions, not actual anisotropic `S_2` box limits. Correct values: `(1,1,2)` gives `{1,2,4}: 1`, `{4,5,6}: 1`, `{1,2,7}: 1/2`, `{5,6,7}: 1/2`; `(1,2,2)` gives `1/2` for every spanning set.
- **E3 (false `S_2` sharpness claim):** "on `S_2` only the axial basis is sharp at `K = 3/2`" is false for anisotropic `S_2` boxes. On `(1,1,2)` no spanning set attains `K = 3/2`; the sharp packages are the cap `{1,2,5,6}` and 5-set `{1,2,4,5,6}` at `K = 1`. On `(1,2,2)` no spanning set attains any `K_S`.
- **O1:** cubic single-axial threshold applies only to the `S_3` axial orbit package `{1,2,4}`; never transplant it to a single long/unique axis of a non-cubic box (actual Wilson strong-coupling refutation above).
- **O2:** all strong-coupling ratios are fixed-time-depth-1, `beta -> 0`, finite spatial-box statements; they do not prove or refute `beta ~ 1` principal-box bounds, continuum `(P_sec)`, `(B^o)`, Smith `E`, or the mass gap.
- **O3:** 2D Z2 tables are toy finite-group results.
- **O4:** positive-centre-sector LP sharpness kernels are not actual Wilson transfer matrices; the only actual-Wilson asymptotically attained packages certified here are cubic `{1,2,4}` (`K = 3/2`) and short-pair `S_2` `{1,2,5,6}`, `{1,2,4,5,6}` (`K = 1`).

## 6. Reproduction, checks, credits

Run `python3 checks.py` in the work directory; it uses only the Python 3 standard library (`fractions`, `decimal`, `math`, `itertools`, `os`), is deterministic, reads no files, prints and writes `checks.log`, and ends with `SUMMARY: PASS=51 FAIL=0` and `ALL CHECKS PASSED`. Sections: S0 constants/delta/erratum/Bessel coefficients; S1 127-subset LP classification, certificate transport and shape tables; S2 actual finite-box strong-coupling LP-ratio limits and attainment/equality scan; S3 certified finite-`beta` rational bracket; S4 2D Z2 toy LP table and separator; S5 errata/overclaim register.

Credits: the Walsh centre-graded dictionary, uniform-defect 127-subset LP table, shape-symmetric `S_3`/`S_2` slices and sharp-kernel method are inherited from the preceding-wave flux/twist campaign; the `(1,1,1)` Wilson transfer operator and Bessel coefficient `c_n(beta)` are inherited from the small-torus spectral programme; the multi-shape strong-coupling limit theorem, full attainment/strict-slack classification, `S_2` cap sharpness, cross-shape obstruction, finite-`beta` bracket, 2D Z2 separator and all checks in `checks.py` are new here. No external unlicensed material is used.

**Labels.** `PROVED`: finite-N Walsh identity/LP classification and certificates; multi-shape actual finite Wilson strong-coupling LP-ratio limit theorem and attainment/slack classification; cross-shape obstruction existence statement in the strong-coupling regime. `CERTIFIED`: exact rational finite-`beta` bracket at `beta = 1/5000`. `TOY`: 2D Z2 finite-group LP table and separator. `OPEN`: actual 4D SU(2) Wilson principal-box/continuum `z_N`, `r_{k,N}`, sector gaps, `(P_sec)`, `(B^o)`, Smith `E`, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
