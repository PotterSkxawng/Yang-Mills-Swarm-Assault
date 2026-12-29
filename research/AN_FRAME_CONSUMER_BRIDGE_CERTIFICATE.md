# Consumer Bridge Certificate for the Frame-List Annular Input

## Summary

An exact, machine-checked consumer certificate resolves where the frame-list annular condition (`AN_FRAME`) sits in the Yang-Mills proof graph. It feeds only the frame covariance / full-field Wightman reconstruction chain
`AN_FRAME → E1_FRAME → WIGHTMAN_ALL → EXIST_AXIOMATIC_SU2 → CLAY_SU2`, and with the all-group lift `CLAY_ALL_G`. It is not an input to Smith's scalar gap hypothesis `E`, the numerical mass-gap predicate, `(H2)`/`H1`, or the `BP_loc` route. The certificate independently re-encodes three consumer presentations, enumerates exact minimal missing-input bundles and cut sets, certifies the relevant rational and outward-interval constants, and runs ten corruption controls. All actual 4D SU(2) Wilson inputs remain open; no model or finite-dimensional statement is promoted to a Wilson theorem.

## 1. Exact consumer graph results

- In the statement-locked graph, `AN_FRAME` has exactly the descendants `{E1_FRAME, WIGHTMAN_ALL, EXIST_AXIOMATIC_SU2, CLAY_SU2, CLAY_ALL_G}`. Removing it kills `E1_FRAME`, `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2` and `CLAY_SU2`; restoring it closes all four.
- There is no path from `AN_FRAME` to `E_HYP`, `E_WILSON`, `GAP_H`, `SPECTRAL_GAP`, `MASS_GAP_QFTCONTENT`, `GAP_TARGET`, `GAP_H2`, `BRIDGE_H2`, the Wall-II menu nodes, `E1_SCALAR`, `WIGHTMAN_SCALAR` or `OS_BASE`; none of the `E`/`H1`/`H2`/`BP_loc` leaves reaches `AN_FRAME`, and `AN_FRAME` alone derives no downstream target.
- Exact minimal bundles/cuts: statement-locked existence bundle 11 leaves / 11 cuts; coarse (`E_HYP`) bundle 8 / 8; coarse (`E_WILSON`) bundle 8 / 8; adding `ALL_G_LIFT` gives 12 / 12 or 9 / 9. `GAP_TARGET` has 7 minimal bundles and 30 minimal cuts when `H1` is open, and 18 cuts when `H1` is supplied/quoted. `GAP_H2` has the unique 4-leaf bundle `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}`; `BRIDGE_H2` adds `{FB, RB}` for 11 leaves; the `BP_loc` route is the independent 3-leaf bundle `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}` and does not derive `H2_DIAG`.
- The shortest OS-plus-mass-gap chain has 6 open leaves (`B5_READING, B6_READING, SMITH_4_5, SMITH_5_11, R47, E_HYP/E_SEED`) and contains no `AN_FRAME`; the shortest full-field Wightman chain has 11 leaves, adding `I2`, `SD_FRAME`, `WARD_FRAME`, `AN_FRAME` and `SHARP_TIME`. `AN_FRAME` enters the Clay bundle only through existence/Wightman reconstruction, never through the gap predicate or Wall-II routes.

## 2. Exact constants and thresholds

- Smith Wall-I: `C* = 1708/25`, `D* = 2/137`, `q = C* D* = 3416/3425 < 1`, `1 − q = 9/3425`, `3/274 + 1/274 = 2/137`, and the certified bracket `0.002631195 < log(3425/3416) < 0.002631196`.
- Dyadic coverage: `δ_10^max = 25/1708 · (3416/3425)^1024 ≈ 9.8926626×10^-4 > 1/8192`, repaired at `δ_11^max ≈ 6.6861214×10^-5 < 1/8192`; sharpened rational envelope `C_new = 426149/6250 < C*`, `q_new = 426149/428125`, `1 − q_new = 1976/428125 > 23/5000`; rational cubic certificate `Φ_*(13/5000) ≈ 0.014300116441 < 2/137` and `512/35072 = 2/137`.
- Wall-II: `ϖ = min(1/2, 1/C_A)/Γ ≤ 1/2` (equality iff `C_A ≤ 2` and `Γ = 1`), ceilings `m* ≤ 8/(625 e² ℓ)` (≈ 0.001732292/ℓ) and `m*^imp ≤ 1/(32 e² ℓ)` (≈ 0.004229228/ℓ), exact ratio `m*^imp/m* = 625/256`, `(625/256)(16/625) = 1/16`, and matched-length dominance over the Smith gap constant. The independent `M0` contract gives `Δ = log(63/32) ∈ (0.677398, 0.677399)` and `1/4097 < 2/137`.
- At `β = 1`, exact Bessel enclosures give `S1 = 4.423925318`, `A1 = 2.121344671×10^-1 > δ = e^{1/8192} − 1`, while `S2 = 1.558870650`, `A2 = 1.713115041×10^-5 < 0.141 δ`, and `S3 = 1.126231900`, `A3 = 6.526223088×10^-9 < 6×10^-5 δ`; thus class-only tuned-box bounds at `T ≥ 2` are insufficient and a genuine Wilson-specific estimate is required.
- Annulus: every cell `k ∈ (1/2)Z^4` in `R−1 ≤ |k| ≤ 2R+1` satisfies `|2k| ≤ 4R+2`, giving at most `(8R+5)^4 ≤ 4096(R+1)^4` cells with explicit `c_0 = 4096`. For `E(R) = C R^{-p}`, `p = 4` leaves `R^4 E = C > 0` (fails the annular condition and `c_0(1+R)^4 E(R−1) ≥ c_0 C > 0`), while `p > 4` gives `R^4 E → 0` and `c_0(1+R)^4 E(R−1) ≤ c_0 (81/16) C / R → 0`; the threshold `R^{-4}` is sharp.

## 3. Missing hypotheses (all open on actual Wilson)

- `AN_FRAME` chain: the four Balaban/Smith reading leaves and `R47`; `E_HYP` (or `E_WILSON`; shortest sufficient seed `E_SEED`); `I2` (or the four-root refinement); `SD_FRAME` (two-frame Schwinger-Dyson on frame lists); `WARD_FRAME` (Ward identity with local contact on one-frame-plus-scalar lists); `AN_FRAME` (annular decay on frame lists); `SHARP_TIME` (sharp-time fields and spatial coincidences); `ALL_G_LIFT` for the all-group Clay statement. The printed Balaban package is imported input and UV feasibility is constructible, not open analytic leaves.
- Two sufficient analytic reductions remain open: a spectral gap on reconstruction from words with at most one frame insertion under `(SD)` implies the frame-list annular condition; and a uniform-in-cutoff annular limit along a sequence upgrades finite-volume control to the continuum limit.
- Smith `E` / mass gap: `E_HYP`/`E_WILSON`/`E_SEED` and the existence/Wightman package. `AN_FRAME` is not required and does not imply them; `E` supplies the scalar-sector gap only and does not by itself give the frame-list annular condition.
- Wall-II: `H1` (quoted only inside its stated domain), `H2_DIAG`, `DEF44_DIAG`, `REG_Z_AC`, plus `FB`, `RB` for the bridge; `BP_LOC_WILSON_TUNING`, `DEF44_LIMIT`, `REG_AC` on the independent local route; `DEF44_LIMIT` and the diagonal-limit/regularity inputs on the remaining menu bundles.

## 4. Verification and scope

The certificate is a pure-Python standard-library script using exact `Fraction` arithmetic and outward interval enclosures, with 68 checks passing and 0 failing. Ten corruption controls verify sensitivity: injected `E_HYP ← AN_FRAME` edge, removed `AN_FRAME` premise, perturbed Smith constant giving `q > 1`, inverted dyadic comparison, truncated Bessel series failing the `A2` certificate, critical-exponent mutation `p = 4`, exact-vs-decimal rational test, injected graph cycle, mutated source label, and reversed rule-order determinism. The combined bridge card records every bundle, cut, non-edge, missing hypothesis, constant enclosure and source hash.

Scope: finite AND-OR consumer-graph algebra, exact rational/outward-interval constants and source-locked definitions only. Actual 4D SU(2) Wilson `AN_FRAME`, Smith `E`, `H1`, `(H2)`, `BP_loc`, existence, mass gap and Clay remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
