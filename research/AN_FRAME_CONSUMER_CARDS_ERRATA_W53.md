# Frame-list annular condition: scope-enforced consumer cards, constants, and errata

## Status and scope fence

- **Object:** the annular condition `(AN)` on frame lists in the Euclidean reconstruction of the curvature frame, as used in Smith's Theorem `thm:euclidean(iii)` ("Yang-Mills mass gap", Zenodo 24094979, CC-BY-4.0; read-only source snapshot, `sec08.tex` SHA-256 `6d8db1e1…eb590e`).
- **Actual 4D SU(2) Wilson status:** **OPEN**. No actual-Wilson proof or counterexample of `(AN)` on frame lists is established here, and no Clay-level claim is made. Source lock, finite consumer-graph logic, and exact rational arithmetic are proved; all consumer implications are conditional on the named open leaves.
- **What it is not:** it is **not** a chiral or 't Hooft anomaly, an anomaly algebra, or a quantization condition (`anomal`, `chiral`, `ABJ` occur zero times in the source section containing the definition). It is also **not** a "two-frame annulus" condition: the annular correlation has one frame insertion plus scalar copies in the test list `f`, and the stress tensor in the extra slot `g`; two-frame Schwinger-Dyson is a separate hypothesis.

## 1. Exact analytic statement

Fix a finite field dictionary with stress tensor `T` and, for each `n`, an open set `D_n = E_n` or `E_n \ Δ_n`. For
`f ∈ C_c^∞(D_n; V^{⊗n} ⊗ C)` and a bounded set `B` of smooth `Sym²R⁴ ⊗ C`-valued functions supported in the closed unit ball, define

```
E_{f,B}(R) = sup_{|z| ≥ R} sup_{g ∈ B}
             | S_{1+n}(τ_z g ⊗ f) − S_1(τ_z g) S_n(f) |  ∈ [0, ∞],
```

where `τ_z g` is inserted in the slot of `T`; `E_{f,B}(R)` is nonincreasing in `R`. Condition **(AN)** holds on lists of length `n` iff

```
liminf_{R → ∞} R⁴ E_{f,B}(R) = 0    for all such f and B.
```

Equivalently, for each `(f, B)` there is a sequence `R_j → ∞` (depending on `(f, B)`) with `R_j⁴ E_{f,B}(R_j) → 0`. This is strictly weaker than a uniform `O(R^{−4−ε})` bound. Exact power test: for `E(R) = C R^{−p}`, the product `R⁴ E(R) = C R^{4−p}` diverges for `p < 4`, equals `C > 0` at the critical value `p = 4`, and tends to `0` for `p > 4`. A nonincreasing witness with `liminf R⁴E(R) = 0` and `limsup R⁴E(R) = ∞` exists.

**Use (Ward annulus).** Translation invariance + Ward identity `(W_{K,Q})` + `(AN)` on length-`n` lists imply

```
S_n((L_X − K^{(n)}(X)) f) = 0    for every X ∈ so(4).
```

The annular connected term is bounded by `c₀ (1+R)⁴ E_{f,B_X}(R−1)`; along `R_j = r_j + 1` this is `c₀ (r_j+2)⁴ E_{f,B_X}(r_j)`, with transfer factor `(r_j+2)⁴/r_j⁴ ≤ 81` for `r_j ≥ 1` (sharp at `r_j = 1`) and `≤ 16` for `r_j ≥ 2` (sharp at `r_j = 2`).

**Euclidean covariance assumption set.** `thm:euclidean(iii)` assumes, beyond the scalar terminal-clustering hypothesis entering through the scalar-sector gap `F4`:

1. `(SD)` on lists with two frame insertions and scalar spectators - separate leaf **`SD_FRAME`**;
2. the Ward identity `(W_{K,Q})` with `D_n = E_n \ Δ_n` and contact `K` of `F3` in the frame slot, on lists with one frame insertion and copies of `S` - separate leaf **`WARD_FRAME`**;
3. `(AN)` on those same lists - leaf **`AN_FRAME`**.

Under these, an invertible map `Ĝ` on `V₁₉` commuting with `D(B₄)` yields `O(4)` covariance for lists of one normalized frame insertion plus scalar fields; `Ĝ = 1` on the `N ∈ {0, W}` ambiguity space. The `N = 0` extension requires in addition that the Schwinger distributions of all lists of frame fields and copies of `S` be defined on `C_c^∞(E_n \ Δ_n)`, satisfy `F1-F2` there, and satisfy `(W_{K,Q})` and `(AN)` on all those lists (and derivatives).

**Logical boundary.** The scalar-sector gap `F4` yields `(AN)` only on scalar-sector lists (`E_{f,B}(R) ≤ C e^{−mR/2}` for large `R`). For the frame lists of `(iii)`, neither side of the correlation entering `(AN)` is a scalar-sector word, and the Ward identity is proved only for scalar-sector lists; this is why `WARD_FRAME` and `AN_FRAME` are separate assumptions. Under `(SD)`, a spectral gap `m_frame > 0` of the reconstruction from words with at most one frame insertion (`FRAME-GAP`) implies `(AN)` on those lists and is strictly stronger than `AN_FRAME`.

## 2. Constants and cell count

- **Exact cell bound:** `c₀ = 4096 = 8⁴` is the elementary constant for the displayed cube bound `(8R+5)⁴ < 4096 (1+R)⁴` (`R ≥ 1`). For the true shell count `N(R)`, ball-volume counting gives `N(R) ≤ (π²/2)(4R+3)⁴ ≤ 128π²(1+R)⁴ < 1264(1+R)⁴` (using `π < 355/113`; `128·(355/113)² = 16131200/12769 < 1264`), so `c₀ = 1264` (also `1300`, `2048`, `4096`) is a valid upper-bound constant for `N(R)`; the optimal asymptotic constant is `120π² ≈ 1184.35`, so `c₀ ≤ 120π²` is invalid.
- **Cell convention:** centers `k ∈ (1/2)ℤ⁴` in the closed shell `R−1 ≤ |k| ≤ 2R+1`; with `m = 2k ∈ ℤ⁴`, `4(R−1)² ≤ |m|² ≤ 4(2R+1)²`.
- **Exact shell counts:** `6577, 49624, 188864` at `R = 1, 2, 3` (verified two ways: brute-force integer enumeration and Jacobi's four-square formula `r₄(n) = 8 ∑_{d|n, 4∤d} d`).
- **Asymptotic cell count:** `120 π² R⁴` (density `16` centers per unit volume times shell volume `ω₄(2⁴−1)R⁴ = 15·(π²/2)R⁴`); the value `320 π R⁴` is refuted.
- **Cutoff transfer factors:** in the Smith bound `c₀(1+R)⁴E(R−1)`, set `r = R−1`; then `(r+2)⁴ ≤ 81 r⁴` for `r ≥ 1` (sharp at `r = 1`) and `(r+2)⁴ ≤ 16 r⁴` for `r ≥ 2` (sharp at `r = 2`). (The naive `((r+1)/r)⁴ ≤ 16` is off-by-one for the Smith shift and is corrected in erratum E-10.)
- **Exponential rate:** `R⁴ e^{−mR/2} ≤ 3840/(m⁵ R) → 0` using `e^x ≥ x⁵/5!` (`n = 5` is minimal; `n = 4` leaves only a constant `384`).
- **Finite frame arithmetic (quoted, non-load-bearing):** `|B₄| = 384`; frame dimension `21 = 1+1+3+2+6+6+2`; `dim V₁₉ = 19 = 9+10`; contact cohomology dimension `10 = 6+4 = 3+5+1+1`, canonical rank `3`, `H¹ = 7`.

## 3. Minimal tempered matrix-element scope

The condition is a statement about **smeared Schwinger correlators / tempered matrix elements** `S_n` on `C_c^∞(D_n; V^{⊗n} ⊗ C)` built from the finite dictionary, not about unbounded sharp-point or sharp-time operator fields.

**Not required:** individual sharp-time operator fields or restrictions across spatial coincidences (`D_n = E_n \ Δ_n` is allowed); arbitrary excited-state matrix elements (only vacuum Schwinger distributions and connected `S_{1+n}` enter); continuous `SO(4)` on the finite torus (there only discrete translations and `B₄` hold); a uniform `O(R^{−4−ε})` or exponential bound; any bound for `g` outside a bounded set of smooth compactly supported `Sym²R⁴ ⊗ C`-valued tests in the closed unit ball.

**Minimal scope:** `(AN)` is required only on `f`-lists consisting of one curvature-frame insertion plus copies of the scalar `S = O_s`, with `T` smeared by `τ_z g` in the extra slot and `D_n = E_n \ Δ_n`. For the `N = 0` all-field extension only, the Schwinger distributions must additionally be defined on `C_c^∞(E_n \ Δ_n)`, satisfy `F1-F2` there, and satisfy `(AN)` and `(W_{K,Q})` on all lists of frame fields and copies of `S` (and derivatives). Scalar lists need no separate assumption because `(AN)` there follows from the scalar sector.

## 4. Consumer chain and non-edges

Using statement-locked granularity (four Balaban reading leaves `B5`, `B6`, 4.5, 5.11, plus `R47`; constructible `UV_FEAS`), the unique minimal open bundles are:

| Consumer target | Unique minimal open bundle | Uses `AN_FRAME`? | Label |
|---|---|---|---|
| `OS_BASE` | 5 leaves: `B5`, `B6`, 4.5, 5.11, `R47` | no | `PROVED-CONDITIONAL`, leaves `OPEN` |
| `E1_SCALAR` / `WIGHTMAN_SCALAR` | + `E_HYP, I2` (7 leaves) | **no** | `PROVED-CONDITIONAL`; scalar `(AN)` comes from `F4` |
| `E1_FRAME` | + `SD_FRAME, WARD_FRAME, AN_FRAME` (10 leaves) | **yes** | `PROVED-CONDITIONAL` |
| `WIGHTMAN_ALL` / `EXIST_AXIOMATIC_SU2` | + `SHARP_TIME` (**11 leaves, 11 singleton cuts**) | **yes** | `PROVED-CONDITIONAL` |
| `CLAY_SU2` | same 11-leaf bundle (gap adds no leaf since `E_HYP` is present) | **yes** | `PROVED-CONDITIONAL` |
| `CLAY_ALL_G` | same + `ALL_G_LIFT` (12 leaves, 12 cuts) | **yes** | `PROVED-CONDITIONAL` |
| `GAP_TARGET` | 7 bundles, **30 minimal cuts** | **no** | finite graph `PROVED`; leaves `OPEN` |
| `GAP_H2` | 4 leaves: `H1, H2_DIAG, DEF44_DIAG, REG_Z_AC` | **no** | finite graph `PROVED`; leaves `OPEN` |
| Smith `E_HYP` / spectral gap / mass-gap predicate | `E_HYP` (or `E_WILSON` seed equivalent) | **no** | `OPEN` |
| `MASS_GAP_QFTCONTENT` | `OS_BASE + E_HYP + I2` | **no** | `PROVED-CONDITIONAL`; leaves `OPEN` |
| Scalar Wightman reconstruction `Thm 1.2(a),(b)` on `D₀` | `OS_BASE + E_HYP + I2` | **no** | `PROVED-CONDITIONAL`; leaves `OPEN` |

**Ablation and non-reachability.** Dropping `AN_FRAME` alone kills `E1_FRAME`, `WIGHTMAN_ALL`, `EXIST_AXIOMATIC_SU2`, `CLAY_SU2`, and `CLAY_ALL_G`, while preserving `OS_BASE`, `E1_SCALAR`, `WIGHTMAN_SCALAR`, `SPECTRAL_GAP`, `GAP_TARGET`, `MASS_GAP_QFTCONTENT`; with the independent Wall-II gap bundle supplied it also preserves `GAP_H2`, `WALL2_GAP`, `DIAG_BP`. `AN_FRAME` is **not** an ancestor of Smith `E`, the mass-gap predicate, `(H2)_diag`, `H1`, `BP_loc`, or scalar-sector Wightman reconstruction. Conversely, scalar gaps and Wall-II leaves do not supply `AN_FRAME`. `AN_FRAME` alone derives nothing downstream.

**Wall-I and Wall-II constants (carry-over, not `AN_FRAME` inputs).** Wall-I: `C* = 1708/25`, `s* = 2/137`, `q = 3416/3425`, `1−q = 9/3425`, gap `≥ ℓ₀⁻¹ log(3425/3416)` with `log(3425/3416) ∈ (0.002631195, 0.002631196)`; `x* = 2.711571818314235×10⁻³`, `s* = 2.715251454291×10⁻³`; `512/(2/137) = 35072`; dyadic constants satisfy `δ₁₀^max = 25/1708·(3416/3425)^1024 > 1/8192 > δ₁₁^max` (repair at `j = 11`). Wall-II: `ϖ = min(1/2, 1/C_A)/Γ ≤ 1/2`; `m* = 16ϖ/(625e²ℓ)`, `m*imp = ϖ/(16e²ℓ) ≤ 1/(32e²ℓ) ≈ 0.004229228/ℓ`; ratio `625/256`; `q_n = (2+1/n)⁴`, `q₂ = 625/16`. All actual-Wilson leaves on both walls remain `OPEN`.

## 5. Missing-hypothesis register

Every leaf on the shortest `CLAY_SU2` chain is named below; none is discharged for actual 4D SU(2) Wilson.

| Leaf | Exact missing statement | Label |
|---|---|---|
| `AN_FRAME` | `(AN)` on lists of one frame insertion + copies of scalar `S` (`D_n = E_n \ Δ_n`); `N = 0` extension additionally requires the distributions defined on `C_c^∞(E_n \ Δ_n)`, `F1-F2` there, and `(W_{K,Q})` + `(AN)` on all frame+scalar lists (and derivatives) | `OPEN` |
| `SD_FRAME` | `(SD)` on lists with two frame insertions and scalar spectators | `OPEN` |
| `WARD_FRAME` | `(W_{K,Q})` with `D_n = E_n \ Δ_n` and the `F3` contact `K` in the frame slot, on one-frame+scalar lists | `OPEN` |
| `E_HYP` / `E_WILSON` | `E_HYP` = terminal clustering with one rate `m > 0`, equivalent to `Δ_⊥ > 0`; `E_WILSON` = its Wall-I seed form `∃ℓ₀, K: D_N(h; ℓ₀) ≤ 2/137` for all `N ≥ K` (a sufficient seed route, not a literal synonym) | `OPEN` |
| `I2` | increment-birth bound `(IB)` needed for `F3`/stress tensor/scalar `E1`; corrected boundary `σ = max(1, κ)`, `κ < 2` (`σ = 1, κ < 1` sufficient) | `OPEN` |
| `R47` | Remark 4.7 reading of `(B4)` (comparisons, summation with `κ* ≥ 7`, upper half every step, lower half on windows `m ≥ n₀ = ⌈8E/A_L⌉`) | `OPEN` (`PROOF SKETCH WITH GAPS`) |
| `B5`, `B6`, 4.5, 5.11 | statement-locked Balaban reading leaves; coarse granularity collapses them to `BALABAN_B1_B3`; `UV_FEAS` constructible (`β_B = 1/7`, `0 < γ² ≤ 15/(49D')`, `D' = 3A_L/2 + 2E`) | `OPEN` (`UV_FEAS` constructible) |
| `SHARP_TIME` | individual sharp-time operator fields and restriction across spatial coincidences; the scalar-sector equal-time reconstruction proves neither a restriction across spatial coincidences nor individual sharp-time operator fields | `OPEN` |
| `ALL_G_LIFT` | extend SU(2) construction/gap to all compact simple groups (`CLAY_ALL_G` only) | `OPEN` |
| `FRAME_GAP` | spectral gap `m_frame > 0` of reconstruction from words with ≤1 frame insertion under `(SD)`; sufficient for `AN_FRAME` | `OPEN` |
| `U_AN` | uniform cutoff bound `∃R_j → ∞: lim_j limsup_N R_j⁴ E^{(N),T}_{f,B}(R_j) = 0` on the no-wrap chart `R_j ≤ ℓ_N/2 − 4`; sufficient continuum bridge | `OPEN` |
| Wall-II roots (gap side, independent) | `H1`, `H2_DIAG`, `DEF44_DIAG`/`DEF44_LIMIT`, `REG_Z_AC`/`REG_AC`, `BP_LOC_WILSON_TUNING`, `CUBE_D_ALPHA`, `N_U_RATIO_LOWER`, `GS2_W_POSTERIOR_MIXING`, `H2_W_SUMMABLE`, `LD_WILSON`, `SC_GIBBS_WILSON`, `BP_F_WILSON`, `FT_W`, `H2_DIAG_IR` | `OPEN` |

## 6. Finite/continuum compatibility and kill-test adjudication

- **Finite torus.** Actual Wilson measure on a finite periodic box has discrete translation invariance, exact `B₄` covariance, local Ward identity `(W_{K,Q})`, reflection positivity, and a fixed-box gap `m(L,a) > 0` not uniform in the box; it has **no** continuous `SO(4)` or global rotation field `Xy`. Literal periodic `(AN)` fails whenever the connected frame correlator is nonzero. On a chart, the twisted identity holds as an exact shell identity with defect `≤ c₀(1+R)⁴ E(R−1)`.
- **Continuum bridge (one-way).** Uniform cutoff condition `(U-AN)` (implied by uniform `E^{(N),T}_{f,B}(R) ≤ C_{f,B}(1+R)^{−4−ε}`, `ε > 0`) implies limit `(AN)`. Pointwise cutoff `(AN)` plus fixed-test convergence does not: `E_k(R) = R^{−4}` for `R ≤ k`, `R^{−5}` for `R > k` has each cutoff `liminf R⁴ E_k = 0` but limit `E_∞(R) = R^{−4}` with `liminf R⁴ E_∞ = 1`; `sup_k liminf = 0 < 1 = liminf sup_k`.
- **Reduction.** Under `(SD)`, translation invariance, `B₄` covariance and reflection positivity, `(FRAME-GAP)` implies `(AN)` on frame lists via clustering (`E(R) ≤ C e^{−m_frame R/2}`), hence `R⁴E(R) → 0`; with `(W_{K,Q})` the annulus theorem gives the twisted identity and frame covariance. No actual-Wilson derivation of `(FRAME-GAP)` or `(U-AN)` exists.
- **Kill-test and row-kind adjudication.** The falsifiable kill predicate for this leaf has two clauses. (A) "Reconstruction step to `WIGHTMAN_ALL` without `AN_FRAME`": no such step exists in the accepted consumer frontier; `AN_FRAME` is a singleton cut (`WIGHTMAN_ALL` is underivable when it is removed), so this clause is not exhibited. (B) "Model satisfying scalar E1 inputs but failing the annulus estimate": model-class witnesses exist (a 4D reflection-positive Gaussian generalized free field with gapped scalar sector and critical Källén-Lehmann density `ρ(s) = c·1_{(0,1]}(s)` has `lim R⁴E = c/π² > 0`; a finite-dimensional reflection-positive transfer countermodel keeps the scalar gap `ln 2` while a frame eigenvalue tends to `1`). These are **model-class obstructions only**; under the actual-Wilson row rule a model-class witness cannot promote or kill an actual-Wilson leaf. The leaf remains `OPEN`.

## 7. Errata register

| ID | Correction |
|---|---|
| E-01 | Kill-predicate model clause is model-class only; it cannot promote or kill an actual-Wilson leaf. The actual-Wilson leaf stays `OPEN`. |
| E-02 | `AN_FRAME` is the annular condition on one frame insertion + copies of `S` (plus `T` slot); it is not "two-frame annulus" and not an anomaly; two-frame `(SD)` is the separate leaf `SD_FRAME`. |
| E-03 | `(AN)` is a non-uniform `liminf`; it implies no uniform `O(R^{−4−ε})` bound and no operator-field bound. |
| E-04 | Scalar gap/`F4` gives `(AN)` only on scalar lists; `AN_FRAME` is not an ancestor of `E_HYP`, spectral gap, `GAP_TARGET`, `GAP_H2`, `H2_DIAG`, `H1`, or `BP_loc`. |
| E-05 | No literal finite-torus `(AN)`; finite torus has only local Ward and `B₄`, not global `SO(4)` or `Xy`; chart defect `≤ 4096(1+R)⁴E(R−1)`. |
| E-06 | Pointwise cutoff `(AN)` does not pass to the limit; need `(U-AN)` or `(FRAME-GAP)`; `N = 0` extension needs `(W_{K,Q})` and `(AN)` on all frame+scalar lists. |
| E-07 | `c₀ = 4096 = 8⁴`; shell counts `6577, 49624, 188864`; asymptotic `120π²R⁴` not `320πR⁴`; an early count `7502` at `R = 1` double-counted the zero slice and is retracted. |
| E-08 | Wall-I constants are `E_WILSON` carry-overs, not `AN_FRAME` inputs; `δ₁₀^max > 1/8192` repaired at level `j = 11`. |
| E-09 | Wall-II constants belong to the independent `GAP_H2`/`WALL2_GAP` branch, not `AN_FRAME`; all actual-Wilson leaves remain `OPEN`. |
| E-10 | Cutoff-transfer off-by-one corrected: Smith's `c₀(1+R)⁴E(R−1)` with `R = r+1` gives `(r+2)⁴/r⁴ ≤ 81` (`r ≥ 1`, sharp at `r = 1`) or `≤ 16` (`r ≥ 2`, sharp at `r = 2`), not `((r+1)/r)⁴ ≤ 16`. The `N = 0` extension statement also includes `F1-F2` on `C_c^∞(E_n \ Δ_n)`, domain, and `(W_{K,Q})`/`(AN)` on all frame+scalar lists. |
| E-11 | Notation collision clarified: `Φ_*(x_*) = 2/137` is sometimes written `s* = 2/137`, while the tuned-box threshold is `s_* = e^{x_*} − 1 = 2.715251454291×10⁻³` with `x_* = 2.711571818314235×10⁻³`. `E_HYP` (terminal clustering) and `E_WILSON` (Wall-I seed form) are related sufficient routes, not literal synonyms. |
| E-12 | `c₀` scope clarified: `4096 = 8⁴` is the elementary constant for `(8R+5)⁴ < 4096(1+R)⁴`; for the true shell count `N(R)`, `1264` (also `1300`, `2048`, `4096`) is valid by the ball-volume bound `128π²(1+R)⁴ < 1264(1+R)⁴`; `2048`/`2401` fail only the elementary cube expression; the optimal asymptotic constant is `120π² ≈ 1184.35`. |

## 8. Verification and limitations

A deterministic pure-stdlib Python certificate (script and log retained with the analysis) checks source anchors against the pinned Smith snapshot (`sec08.tex` SHA-256 `6d8db1e1…eb590e`; zero occurrences of anomaly/chiral/ABJ words), exact shell counts by two independent methods (brute-force integer enumeration and Jacobi four-square sums), exact rational constants (`δ₁₀^max > 1/8192 > δ₁₁^max`, `C*·s* = 3416/3425`, `512/(2/137) = 35072`, `625/256` ratio, `q₂ = 625/16`), exact finite consumer-graph bundles/cuts/ablation/non-reachability (11-leaf/11-cut statement-locked bundle, 8/8 coarse bundle, 7 bundles/30 cuts for `GAP_TARGET`, 4 leaves for `GAP_H2`), the row-kind scope rule table, nine corruption controls, and public-file hygiene. Result: **SUMMARY PASS=226 FAIL=0 TOTAL=226** (after inclusion of this public report and the corrected cutoff/N=0 checks).

**Limits.** The certificate proves source fidelity, finite hypergraph logic, exact rational arithmetic, and policy-rule consistency only. It proves no analytic estimate for the actual 4D SU(2) Wilson theory. Model-class counterexamples are recorded at model-class scope only. Actual-Wilson `AN_FRAME`, `SD_FRAME`, `WARD_FRAME`, `SHARP_TIME`, `E_HYP`/`E_WILSON`, `I2`, `R47`, Balaban reading leaves, Wall-II leaves, mass gap, existence, and the Clay problem remain **OPEN**.

*Credit:* Smith, "Yang-Mills mass gap" (Zenodo 24094979, CC-BY-4.0), read-only source snapshot; Balaban (B1)-(B6) printed package. No unlicensed material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
