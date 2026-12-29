# Certification-to-Consumer Bridge: Overlay of Certified Cores on the Wall-I, Wall-II, and Constructive-Existence Consumer DAG

**Label:** `PROVED` (finite algebra, certified computation, exact rational replay, static audit, and graph certificate); `COUNTEREXAMPLE`/`ERRATUM` for stale claims listed below. **All actual 4D SU(2) Wilson existence, mass-gap, Wall-I, Wall-II, and Clay statements remain `OPEN`.**

## Summary

A machine-readable certification overlay (`certification_overlay_w51.json`, schema `ym-certification-overlay-v1`) maps the accepted certification results - clean-room Lean kernel gates, the exact dyadic-rational interval engine and its 138-check audit, independent constant replay, Lean core/axiom CI, statement-fidelity audits, and bounded Lean-build-queue governance - onto the accepted consumer DAG v3. The DAG has 79 nodes, 16 AND-hyperedges, and 40 relations, is acyclic, and has nine `OPEN` goals (`WallI_E`, `WallI_Btun`, `WallI_Xcont_below_c`, `WallI_gap`, `WallII_H2diag`, `WallII_BPloc`, `WallII_gap`, `Existence_ContinuumYM`, `Clay`). The overlay has 15 certification nodes, 28 bridge rows, and 9 line-locked errata. An independent pure-stdlib checker verifies the structure, cut sets, exact constants, no-edge certificate, and errata, with all corruption controls rejected.

**No-edge certificate.** No certification node is a premise of any DAG hyperedge, no bridge relation is a derivation relation, and no certification result discharges any open leaf. C23 certification supplies certified finite constants, finite rational/algebraic Lean cores, model-class and finite-order constraints, statement audits, and tooling governance; it never supplies an actual 4D SU(2) Wilson dynamical input. Every minimal open cut set therefore survives unchanged.

## Exact replay

All 32 exact brackets of the dyadic interval engine (`S = 2^360`) contain the quoted decimals within one last-quoted-digit tolerance; `c_* = 3π²/11 = 2.691710291206188714` is independently bracketed from the certified `π` interval; `delta > 1/8192` follows from the bracket. Exact rational identities verified:

- Sharp `/4` Gram threshold `K1* = n0(1−a)²/[4(1+a)] = 1/2` at `(n0,a)=(2,0)`, versus the lossy `/16` value `1/8` (exact factor 4).
- Closed-link seam `T_full(n) = 64n³ − 216n² + 248n − 97`, values `(47, 1535, 7439, 20831, 44783)` at `n = 2,4,6,8,10`; `T_full − 16R_cut = 72n² − 200n + 143 = 72(n−25/18)² + 37/9 > 0`; raw union gives `81 ≠ 47` at `n=2`.
- `β¹⁶` split `−4103867/11415217766400 + 161/2717908992 = −3427667/11415217766400`; area-16 sum `15007/4096`; Borel cost≤16 cumulative `−8372560`; `(1/16)^4 = 1/65536 ≠ 1/16384`.
- `A20 = 65974697/5308416` and `−33016720 − 41943040·A20 = −44898160400/81`; `D_* = 2/137`; `c = 1/8192`; `C_*D_* = 3416/3425`.

Key certified constants: `delta = 1.22077763383771076503519670405316965187570e-4`; `a_* = 9.01085231150215730609079738967591757391476`; `M_inf = 2.441108251027834869e-4`; `r_min = 0.9997558742755549…`; `Phi_MAC(c) = 2.301490971685012296e-4` with root `x_crit = 9.544279026589619467e-4`; `Phi_*(c) = 2.794252352322494794e-5` with root `x_* = 0.002711571818314234894` (distinct functions, distinct roots); FVC thresholds `t_0..t_3 = 0.000913242517134, 0.001828157641943, 0.003663036489346, 0.007353207196357`; `eta_* = 4.867364226e-4`; `C_opt = 2054.50004055`; `varpi_max(1) = 0.075739334826928`, `varpi_max(1/2) = 0.183939720585721`.

## Bridge map and missing hypotheses

Each certification result maps only by non-derivation relation: constant certification, finite-core formalization, model-class constraint, finite-order constant, statement/scope audit, or stale-constant exposure.

- **Wall-I `E`:** requires `{WallI_Btun}` or `{OPEN_WallI_CTL_P, WallI_Xcont_below_c}` or portal `{OPEN_M1_uniform_KP}` (plus `M1prime_M0_to_DW` if starting from a fixed-β certificate), and actual-Wilson tuned coupling/crossover RG input. Certified constants are inputs/calibration only.
- **Wall-I `(B_tun)`:** requires the actual-Wilson tuned principal-box trace `X_N(s) ≤ 1/8192`, equivalently uniform-in-N neutral trace `z_N(s) ≤ A < δ` and spanning twist defect bounds `d_{k,N}(s)` at one fixed principal box along `β_N → ∞`. The finite-N multi-defect frontier, 64-vertex fractional Fano cover catalogue (`1` uniform `7/8`, `7` caps `1`, `28` line-plus-point `5/4`, `28` bases `3/2`, closed under all 168 `GL(3,2)` maps), and calibration constants `D_* = 2/137`, `eta_* = 4.867364226e-4`, `C_opt = 2054.50004055`, `x_* = 2.7115718183e-3` supply only the implication machinery.
- **Wall-II `(H2)_diag`:** requires package A `{OPEN_WallII_BL, OPEN_WallII_BPf}`, or package B `{OPEN_WallII_M1, OPEN_WallII_M2}`, or `OPEN_WallII_BorelRem` (cancellation of the full all-spin `t=2` branch, analytic continuation, uniform `(B4)`, with `A20` closed). `WallII_BPloc` additionally requires quoted `WallII_H1`; the gap additionally requires `OPEN_WallII_Def44`
- **Constructive existence and Clay:** require `{OPEN_Existence_Balaban, OPEN_Existence_O4c, OPEN_Existence_L10, OPEN_Existence_I1I2}`, plus `OPEN_Existence_Wightman` and a gap route for Clay.
- **Finite cores mapped:** the sharp `/4` Gram threshold, seam polynomials, series/Borel finite-order arithmetic, product-Gaussian pair-certificate coherence (model-class only), and the all-`K` dyadic Gram tower formalize finite algebra only; actual-Wilson coherence, uniform SDPI constants, and full Borel cancellation remain open.

## Errata and counterexamples exposed

1. **Stale A20 wording in the consumer DAG.** Node `OPEN_WallII_BorelRem` still says "area-20 A20 open", contradicting `C09_borel_ledger` (label `A20 closed`, `A20 = 65974697/5308416`). Correction: remove the stale clause; remaining Borel remainder is full `t=2` cancellation, continuation, and uniform `(B4)`.
2. **Stale prior-campaign status.** The report C23 ledger/dossier call the report C23 ledger a launch placeholder, while the live prior ledger is Chief-repaired with a full verdict card. Correction: cite the repaired prior ledger; keep only the missing report C23 seed erratum.
3. **Interval-engine soundness counterexample.** The seed engine's unconditional `theta3_iv`/`theta_free_iv` enclosure is false for small `x`: at `x = 1/10000`, `hi/S = 177.24538509029275…` lies below an independent exact lower bound `177.24538509051926…` by `2.265076e-10`; at `x = 1e-7`, `theta3_iv ≈ 992.704` while true `theta3 ≥ 1801`. The tower-series helper `F2` also used `e1·q/(1−q)` instead of `e1/(1−q)` and dropped its tail at `nmax = 450`. Repair: domain guard `x.lo ≥ 1/999` (or fail-closed raise) and corrected `F2`; all 138 audit calls use `x ≥ 1/40` and the 138 PASSes / 32 brackets survive unchanged.
4. **Display over-precision erratum.** The 34-decimal print of `x_B` (`…3369`) lies below the certified bracket lower endpoint; quote at most 30 decimals (`9.010852611921107451523348491186`) or the bracket endpoints. Correct 34-digit rounding starts `…3370`.
5. **Declaration-count off-by-one.** The clean-room gate summary reports 1,695 audited declarations with 1,232 theorems and 464 definitions (`1,232 + 464 = 1,696`); the axiom split `1,508 + 184 + 3 = 1,695` is consistent. Report 1,695 total and classify the extra declaration.
6. **Gate soundness and snapshot drift.** The unmodified clean-room gate passes a 5-line file exporting `False` via a character-literal lexer desync; 2/40 manifest hashes are stale. Certify only with the hardened gate (39 clean cores plus the repaired pair; the known `native_decide` core remains a fail) and timestamped hashes. One core listed as a kernel failure at 20:42:39Z compiled with exit 0 at 20:55:50Z.
7. **Nonstationary public Lean counts.** Snapshots record 101 → 122 → 128 → 134 → 133 `.lean` files (the last = 132 under the library in 50 directories plus 1 root file). Documentation counts and module maps lag; the root file with three `native_decide` proofs remains outside the library.
8. **Draft Clay-scope statement false as written.** The public draft challenge admits time reversal `diag(-1,1,1,1)` as a unitary Poincaré symmetry (forcing spectrum `{0}` and failing the mass-gap predicate) and declares a reflection map ℂ-linear while imposing conjugate-linearity. Repair before citing as a Clay target; Clay remains open.
9. **Legacy bounded-queue counterexamples.** The legacy three-slot queue admits a heavy slot together with both light slots, releases a lock on wrapper `SIGTERM` while the child lives, and does not block heavy admission for unqueued Lean work; one light-slot booking timed out at 121.309 s. A repaired queue enforces a global cap of two jobs, heavy-plus-at-most-one-light, child-inherited locks, and an unqueued-work guard; host-wide overload prevention remains conditional on cooperative routing (a TOCTOU gap).

## Reproducibility

The build and verification scripts are pure Python 3 standard library, deterministic, and read-only outside their own work directory. The verifier emits a PASS/FAIL log and machine-readable summary; all four corruption controls (tampered bracket, tampered A20 formula, tampered cut set, toy-to-Wilson flag) are rejected. Every certification node and bridge row carries explicit missing hypotheses; all nine consumer goals remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
