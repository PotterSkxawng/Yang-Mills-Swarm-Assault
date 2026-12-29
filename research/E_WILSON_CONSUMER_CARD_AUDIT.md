# E_WILSON consumer-card red-team audit: one-sided defect seed, domain and scope corrections, shortest-chain bundles

## Summary

- **Exact E target.** In the shortest proof chain, the `E_WILSON` leaf is the one-sided fixed-box defect seed
  `E^+`: there exist an admissible side `ℓ0` and `K ≥ 1` such that
  `D_N(h;ℓ0) = 16 log Z_N(h;ℓ0) − log Z_N(h;2ℓ0) ≤ 2/137` for every `N ≥ K`.
  The coupling `h` and group/block data are fixed; `ℓ0,K` may depend on that fixed data but not on the cutoff
  `N` or the refining box side `ℓ_N`; no uniformity in `h` or over dictionaries is claimed. The absolute-value
  variant `E^{±}` (`|D_N| ≤ 2/137`) is strictly stronger: the positive canonical family
  `log Z_r(S) ≡ −1/15` has `D_r ≡ −1`, satisfies `E^+` with `K=1` at every side, and fails `E^{±}`.
- **Scope corrections to consumer cards.**
  1. `E_WILSON` is a partition-function defect bound, not the tuned-box transfer-trace criterion `X_T ≤ 1/8192`.
     The identity `512/35072 = 2/137` gives only a one-way sufficient bridge
     `X_{(2S)^3}(S) ≤ 1/35072 ⇒ D(2S) ≤ 2/137`.
  2. The mass-gap formula `q := C_* sup_{N≥K} D_N(h;ℓ0)`, `m := ℓ0^{-1} log(1/q)` requires `0 < q < 1`.
     The literal abstract one-sided hypothesis allows `D_N ≤ 0` (witness `log Z ≡ −1/15` gives
     `q = −1708/25 < 0`; flat `log Z ≡ 0` gives `q = 0`). For actual Wilson, reflection positivity and purity
     give `D_N ≥ 0`; `q = 0` is the rank-one degenerate case.
  3. `D_∞(h;ℓ0) < 2/137` is sufficient for `E^+`, not necessary: `E^+` gives only `D_∞ ≤ 2/137`.
     The explicit sequence `D_N = 2/137 − 1/(1000(N+1))` satisfies `E^+` and has `D_∞ = 2/137`.
- **Shortest-chain consumer graph.** Reconstructing the repaired graph independently:
  the unique minimal bundle for `CLAY_SU2` has 8 leaves
  `{BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`,
  is deletion-minimal, and contains `E_WILSON`. `E_WILSON` alone derives the Wall-I gap target only; it does
  not derive `(H2)_diag`, `H1`, `BP_loc`, or existence, and it is never a rule head (no circular derivation).
  Wall-II gap bundles have an `E_WILSON`-free route; the H2/BP leaves are separate open inputs.
- **Constants checked exactly (rational arithmetic).**
  `C_* = 1708/25`, `s_* = 2/137`, `q = C_* s_* = 3416/3425`, `1−q = 9/3425`,
  `0.002631195 < log(3425/3416) < 0.002631196` (exact rational atanh enclosure),
  `c = 1/8192`, `δ = e^c − 1 ∈ (1.22077e-4, 1.22078e-4) > c`,
  `δ_10^max > 1/8192 > δ_11^max`, `512·(1/35072)=2/137`,
  `625/256 = 2.44140625`, `(16/625)(625/256)=1/16`, `(625/256)(8/625)=1/32`,
  `ϖ = min(1/2,1/C_A)/Γ ≤ 1/2` with equality iff `C_A ≤ 2` and `Γ = 1`.

## Status

All exact arithmetic, source-anchor, graph/bundle, and corruption-control checks pass (96/96). Actual 4D SU(2)
Wilson `E_WILSON = E^+`, `E_HYP`, `(H2)_diag`, `H1`, `BP_loc`, existence, mass gap and Clay remain **open**;
no model, finite, strong-coupling or abstract-class result is presented as an actual-Wilson proof.

## Addendum: round-2 cross-card audit

A line-by-line audit of the landed consumer-card products and sibling finite/rational claims confirms D4/D6
compliance (one-sided `E^+`; `E^+`/`E^{±}` split with actual-Wilson `D_N >= 0`; `0<q<1` domain and `q=0`
rank-one endpoint; strict `D_inf<2/137 ⇒ E^+` only; `E_WILSON` separate from tuned-box `X_T`; exact-envelope
vs printed constants labelled) and finds three non-load-bearing wording/scope corrections plus one precision note:

1. At `T=2`, the canonical gauge-invariant class exponent is `0.0100609 delta` (exact second-moment sum); the
   value `~0.0204 delta` quoted in two consumer cards is the tight product upper bound (`0.0203985 delta`),
   with full-space upper bound `0.0467963 delta`; the old `(2n+1)^2` overcount `0.14033 delta` is superseded.
   All bounds are `<delta`, so the `T >= 2` class no-go survives.
2. The coarse parameter-feasibility recipe requires both `D' gamma^2 <= 15/49` and `2E gamma^2 <= 15/64`
   (exact witness `A=1,E=9,D'=39/2,gamma^2=10/637` passes the first equality and fails the second:
   `180/637 > 15/64`); a consumer card stating only the first bound is incomplete.
3. The 8-leaf existence bundle is the coarse convention of the repaired graph; the leaf-explicit frontier uses
   `E_HYP` with an 11-leaf bundle (11 cuts; 12 with the all-groups lift). The numerical frontiers agree.
4. The rational bound `Psi(13/5000) = 4510755.../3154348... < 2/137` (`0.014300116...`) is a strict upper
   bound on `Phi_*(13/5000) = 0.0133898425...`, not an equality value; a kernel-checked rational development
   confirms `Phi_*(x0) <= Psi(x0) < 2/137`, `40` theorems with no `sorry` or custom axioms and `58/58`
   verifier checks, while leaving actual-Wilson `E^+` open.

All extended checks pass (`96/96`, `0` failures). No actual-Wilson status changes.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
