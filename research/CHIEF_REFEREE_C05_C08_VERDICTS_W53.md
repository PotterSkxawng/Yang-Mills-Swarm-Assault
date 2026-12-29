# Chief referee verdicts: annular-frame, frame source, frame Ward, and sharp-time leaves

**Scope.** This report is an independent exact-arithmetic and replication audit of four parallel lattice-Yang-Mills campaigns that attack four leaves of the actual-Wilson reconstruction frontier: the annular-frame decay condition `AN_FRAME`; the frame-list source condition `SD_FRAME`; the frame-list Ward identity `WARD_FRAME`; and the sharp-time/spatial-coincidence leaf `SHARP_TIME`. All four leaves are actual-Wilson leaves and remain open. Finite-dimensional, model-class, conditional, and source-lock results are kept strictly separate from actual four-dimensional SU(2) Wilson statements; no continuum, mass-gap, or Clay claim is adjudicated closed.

## 1. Verdict at a glance

- **Independent exact certificate - 63 checks pass, 0 fail.** A pure-stdlib rational/integer suite re-derives the load-bearing constants, lattice shell counts, symmetry ranks, finite-model moments, and interval brackets of all four campaigns from their definitions and pinned sources.
- **Independent replication - 47 check suites rerun on current files, zero mathematical failures on final artifacts.** Every load-bearing pure-stdlib check suite reproduces its claimed pass count; a few scripts caught mid-edit in live lanes (mutable peer pins, incomplete certificates) were re-run after their owners fixed them and then passed; no mathematical assertion failed in a final file.
- **All four actual-Wilson leaves remain OPEN:** `AN_FRAME`, `SD_FRAME`, `WARD_FRAME`, `SHARP_TIME`. No toy, finite-model, model-class, conditional, source-lock, or consumer-graph result promotes any of them.
- **Ten line-locked errata/conflict entries** are recorded in Section 3, including a retracted Wick claim, a source-fidelity correction of the frame source condition, a consumer-scope correction for the frame Ward identity, scaling-degree conditions on sharp-time contact counts, interval and sign/factor fixes, and one open non-actual-Wilson conflict.

## 2. Verdict cards

### 2.1 Annular-frame leaf (`AN_FRAME`)

| Claim | Referee label | Evidence |
|---|---|---|
| Exact source-locked condition: `liminf R⁴ E(R) = 0` on one frame insertion plus scalar copies, connected correlator with test in the `T` slot; no uniformity in list, cutoff, volume, or coupling | `PROVED` (source-locked statement) | Pinned Smith sec08 definition 406-417 and theorem assumptions 998-1014; exact interval checks |
| Shell counts N(1)=6577, N(2)=49624, N(3)=188864; cover constant c0=4096=8⁴ for the printed `(8R+5)⁴` cube bound; `120π² ≈ 1184.352528`; cutoff factors 81 at r=1 and 16 at r≥2 | `PROVED` exact integer/interval arithmetic | Independent half-lattice enumeration and exact coefficient comparison |
| Tighter count: `N(R) ≤ 128π²(1+R)⁴ ≈ 1263.309(1+R)⁴ < 1264(1+R)⁴`; 2048 fits N(R) but fails the printed cube bound at R=2 (`21⁴=194481>165888`) | `PROVED` / `ERRATUM` scope correction | Referee c0-scope check |
| Seed/transfer constants `C*=1708/25`, `s*=2/137`, `q=3416/3425`, `1−q=9/3425`, `log(3425/3416)∈(0.002631195,0.002631196)` | `PROVED` exact rational | Referee exact log bracket |
| Signed-axis reduction and liminf-max noncommutation obstruction; conditional bypass from seed gap plus frame source plus frame dictionary | `PROVED` finite algebra / `PROVED-CONDITIONAL` | Campaign check suites (70/0, 86/0, 113/0) |
| Free-field quadratic stress tensor gives the annular decay at model class (`R⁻⁶` or exponential); generalized-free-field critical `R⁻⁴` model fails it | `PROVED` model class / `COUNTEREXAMPLE` model class only | Campaign model-class checks (98/0, 86/0) |
| Actual-Wilson annular-frame leaf | **OPEN** | Scope firewall |

### 2.2 Frame source leaf (`SD_FRAME`)

| Claim | Referee label | Evidence |
|---|---|---|
| Source-fidelity correction: `SD_FRAME` is Smith's **source condition `(SD)`** (uniform signed cumulant bounds, joint Schwartz bounds, convergence, translation and `B₄` covariance), not a Schwinger-Dyson or loop identity; restricted to two frame insertions plus scalar spectators | `PROVED` source lock; **`ERRATUM`** to ledger wording | Pinned Smith sec07 lines 213-232 and sec08 lines 998-1014 |
| The stress input is the increment-birth bound `(IB)` printed under "Assume (SD) and (LF)" before the bound, so any derivation of the frame source condition from it is circular; parameter feasibility supplies no moment content | `PROVED` source lock + circularity no-go + finite Horn closure | Pinned sec07 line 2099 and 2098-2109; 2048-subset closure test |
| Two declared three-atom dyadic finite families (variants with `Z=+s` and `Z=−s` on the negative atom): exact moments `E[XYZ]=2^N` or `E[XYZ²]=4^N`, `E[X²Z²]=4^N`, uniform scalar and one-frame bounds, positive Gram determinant in variant A and rank 2 in variant B | `PROVED` exact finite arithmetic; `COUNTEREXAMPLE` **finite/model-class only** | Referee checks at N=4,6,8; campaign checks 171/0, 78/0, 307/0 |
| Feasibility witness `45/686 ≤ 15/49` admissible; fails at `β=1/100` (`45/686 > 201/10000`) | `PROVED` exact rational | Referee check |
| Actual-Wilson frame source leaf | **OPEN** | Scope firewall |

### 2.3 Frame Ward leaf (`WARD_FRAME`)

| Claim | Referee label | Evidence |
|---|---|---|
| Exact identity `(W_{K,Q})` with contact `K` in the frame slot, assumed on one frame plus scalar copies together with the annular condition | `PROVED` source lock | Pinned Smith sec08 lines 379-404 and 998-1014 |
| Scalar-sector stress input (scope paragraph restricts frame probes to the scalar sector) supplies none of the frame Ward premises | `PROVED` source-locked no-derivation | Premise audit 59/0 and lattice Ward 38/0 |
| Consumer-scope correction: the printed main theorem does not use frame covariance or the frame Ward identity; it has zero forward edges to the base OS, stress, and gap targets and sits only on the `E1_FRAME`/`WIGHTMAN_ALL` reconstruction frontier | `PROVED` finite graph; **`ERRATUM`** to consumer scope | Independent consumer graph and source annotation |
| Seed/optimizer constants: `C*=1708/25`, `q=3416/3425`, `log` in `(26311/10⁷,26312/10⁷)`, refined `C_new=426149/6250`, `q_new=426149/428125`, `1−q_new=1976/428125 > 23/5000`, `δ10 > 1/8192 > δ11`, `1/8192 > 1/35072`, `δ9 > 13/5000 > δ10`; divergence algebra `(∇χ)^T = −X`, `T:X=0`; bump integral `65536/50625` | `PROVED` exact rational | Referee algebra and bracket checks |
| Finite-testbed, model-scope Gaussian countermodels, pure-Init Lean core (16 theorems, 10 zero-axiom + 6 standard-3, no sorry), clean-room replay 584/0 | `PROVED` finite/model scope | Campaign reports and logs |
| Open conflict: one model-frame certificate log reports a false stress-span flag against its report's 10/10 claim; needs owner rerun before acceptance | **UNRESOLVED (non-actual-Wilson)** | Conflict log |
| Actual-Wilson frame Ward leaf | **OPEN** | Scope firewall |

### 2.4 Sharp-time leaf (`SHARP_TIME`)

| Claim | Referee label | Evidence |
|---|---|---|
| Split `SHARP_TIME = SHARP_TIME_OP ∧ CONTACT_EXT`; the source explicitly does not prove restriction across spatial coincidences; the printed covariance hypothesis on the scalar sector is distinct from the all-list extension (`E1_DER ∧ E1_CONT`) | `PROVED` statement reconstruction | Pinned source disclaimer and theorem statement |
| Raw contact counts `56 = 1+3+6+10+15+21` (3D, order ≤5) and `70 = 1+4+10+20+35` (4D, order ≤4); parity-even 22/46; rotation-invariant nullities `22−19=3` and `46−43=3` | `PROVED` exact enumeration and rank; conditioned on transverse scaling degree σ=8 | Referee checks; exact modular rank of rotation generators |
| Equal-time kernel scaling degree 8 on R³: annular integral `4π(ε⁻⁵−1)/5`, value `124π/5 ≈ 77.911` at ε=1/2, and halving identity `I(ε/2)=32I(ε)+124π/5` | `PROVED` exact interval | Referee checks |
| Derivative-allocation ceiling exponent 32n; allocation counts `C(32n−1,n−1)=1,63,4465` (totals 32, 2016, 142880); `(2!)¹¹=2048`; ceiling is not a minimal gap | `PROVED` exact enumeration; **`ERRATUM`** scope of 32n | Referee check |
| Constants `c_G=11/(3π²)≈0.371511006688572`, `9/π⁴≈0.092393840292159`, Fourier constant `−π²/360≈−0.0274155`; order-≥6 contact restores positivity: `b=5⁵c_*⁶/6⁶+1∈(1,2)` with polynomial minimum exactly 1 | `PROVED` exact interval and distribution theory | Referee checks and campaign distribution proof |
| Kill-when adjudication: literal full-dictionary derivation from printed covariance hypotheses without the sharp-time leaf does not fire; scalar-sector derivation without it does; model-class separator only; corrected B4-invariant H4 Gaussian model replaces the withdrawn non-B4-covariant model | `PROVED` scope adjudication / `COUNTEREXAMPLE` model class only | Campaign audit and separator checks |
| Actual-Wilson sharp-time leaf | **OPEN** | Scope firewall |

## 3. Errata and corrections register

1. **Retracted Wick claim.** The claim that a normal-ordered stress-tensor correlator with `:φ^{2k}:` is nonzero for every k is false: normal ordering leaves `:φ^{2k−2}:` for k≥2 whose vacuum expectation vanishes; for k=1 the exact coefficient is `1/(4π⁴t⁶)`. The original selection-rule check stands; the nonzero formula is withdrawn for the claimed normal-ordered correlator.
2. **Cover-constant scope.** The printed cube bound `(8R+5)⁴ ≤ c0(1+R)⁴` needs `c0=4096`; 2048 fails at R=2 (`21⁴=194481>165888`). For the actual shell count, `N(R) ≤ 128π²(1+R)⁴ < 1264(1+R)⁴`, so 1264/1300/2048 bound N(R) but not the cube bound.
3. **Cutoff-transfer factor.** The correct identity is `(1+R_j)⁴ E(R_j−1) = (r_j+2)⁴ E(r_j)` with factor `(r_j+2)⁴/r_j⁴ ≤ 81` for `r_j≥1` (sharp at r=1) and `≤16` for `r_j≥2` (sharp at r=2); an earlier consumer card printed `(r_j+1)⁴/r_j⁴`.
4. **Consumer-card fixes.** The annular-frame consumer card had five defects fixed: one-way seed implication must not be stated as equivalence with the separate hypothesis; the open bundle list is uniform across the three graph variants; cutoff factors corrected; open-leaf count updated; scope tags retained.
5. **Frame-source source-fidelity erratum.** `SD_FRAME` is the source condition `(SD)`, not a Schwinger-Dyson identity; the ledger and any consumer text must carry this correction permanently.
6. **Finite-scope typing and vacuity.** A finite-dimensional counterexample satisfies only a declared increment-birth analogue, not the actual lattice-family input, so it is model-scope only. One finite-model certificate had one hard-coded vacuous check out of 78 (non-load-bearing); one Gram-matrix prose coefficient should read `p s²(1−p)` (numeric check already correct).
7. **Frame-Ward consumer scope and open conflict.** The printed main theorem does not use frame covariance or the frame Ward identity; consumer sheets must state it sits only on the reconstruction frontier. One model-frame certificate log reports a false stress-span flag against its report's 10/10 claim and requires owner rerun before acceptance.
8. **Sharp-time scaling-degree conditions.** The 32n exponent is a formal worst-case derivative-allocation ceiling, not a minimal norm divergence; raw contact counts 56/70 and symmetry-reduced 3/4/3/4 counts are conditioned on transverse scaling degree 8. A quartic determinant in one contact table should be 1, not 3; the rank-2 conclusion survives.
9. **Interval and sign/factor corrections.** A `9/π⁴` interval upper endpoint excluded the true value; a valid outward bracket is `(0.092393840292158, 0.092393840292160)`. A log-derivative sign/factor in one sharp-time report is `+2c_G/(c_G log(1/t)+h_0) > 0` (not negative). An earlier model with non-B4-covariant denominator was withdrawn; the corrected B4-invariant H4 Gaussian model is the accepted model-class separator.
10. **Replication snapshot caveat.** Referee reruns were taken while lanes were live: a few scripts failed transiently on mutable peer pins or mid-edit states and passed after their owners fixed them; no final mathematical assertion failed. A final-freeze rerun of all load-bearing suites is recommended before public export.

## 4. Scope firewall

All four leaves `AN_FRAME`, `SD_FRAME`, `WARD_FRAME`, `SHARP_TIME` are actual-Wilson leaves and remain **OPEN**. Finite-dimensional, model-class, conditional, source-lock, and consumer-graph results never promote an actual-Wilson leaf. No actual four-dimensional SU(2) Wilson theorem or counterexample, continuum limit, mass gap, or Clay claim is adjudicated closed in this report.

## 5. Files

- Independent exact checks: `PUBLIC_CHECKS.py` / `PUBLIC_CHECKS.log` (self-contained, pure stdlib, exact integer/rational arithmetic).
- Full referee report with line-locked errata and per-campaign verdict cards: internal audit report accompanying this public summary.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
