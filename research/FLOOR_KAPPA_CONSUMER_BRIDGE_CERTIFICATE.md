# Exact OPE floor-staircase adjudication (`kappa < 2`), weight-6 channel multiplicity, and consumer bridge certificate

**Scope.** Exact finite and kinematic OPE channel algebra, exact rational identities, finite representation theory, and a finite dependency-graph/constant certificate. Nothing here is a four-dimensional SU(2) Wilson lattice gauge theory estimate. Every actual-Wilson input (density floor, OPE, coincident subtraction, stress/Ward input, Wall-I defect bound, frame inputs, Wightman reconstruction, spectral/mass gap, and the Clay problem) remains open; no actual-Wilson row is promoted.

## 1. Result

The Taylor-order-dropped channel exponent that produced a `kappa < 1` floor boundary is the `m = 0` specialization of the order-aware exponent. Restoring the Taylor order `m` gives the exact finite-kinematic channel theorem:

```
R_m(w,d;kappa) = a^{w-7} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa},   a=L^{-N}, s_j=a L^j,
sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta).
```

For `p = m+d-w-kappa`, exact closed forms hold in the three regimes `p > 0`, `p = 0` (critical logarithm), and `p < 0`; an exact rational certificate verifies `2340` cases at `L = 16, 81, 625`. After exact fixed `{0,4,5}` subtraction over the full Ward source (`m=0` odd `d >= 7`; `m=1` even `d >= 6`; `m=2` odd `d >= 7`), the worst remaining exponent is

```
sigma_fixed(kappa) = max(1, kappa),        sigma_fixed(kappa) < 2  <=>  kappa < 2.
```

Thus `kappa < 1` is **sufficient only**; the exact fixed-subtraction threshold is **`kappa < 2`**. The exact damping window is `eta_max = min(1, 2 - max(1,kappa))` (`(0,1)` for `0 <= kappa <= 1`, `(0, 2-kappa]` or open at the endpoint for `1 < kappa < 2`). Removing all allowed channels `d <= M` gives `q_min(M) = M-4` (`M` even) or `M-3` (`M` odd) and the width-2 staircase

```
kappa in [2j, 2j+2):  minimal removed prefix {0,4,5,...,5+2j} (connected {4,...,5+2j}),
                      sigma_worst = max(1, kappa-2j) < 2,   ceiling  kappa < 2j+2.
```

At `kappa = 2j+2` the previous prefix gives `sigma = 2` and the next prefix gives `1`. Exhaustive enumeration over all `2^9` subsets of `{0,4,5,6,7,8,9,10,11}` on the quarter grid `0 <= kappa <= 4.5` confirms a unique inclusion-minimal removal set at every grid point.

### Exact boundary witnesses (`m=1, w=6, d=6`, `L=16`)

| `kappa` | exact `R_1` | `sigma` | stale `m=0` formula |
|---:|---|---:|---:|
| `1` | `a^{-1} L N = 16^N*16*N` (critical log); `a^2 raw = a L N -> 0` | `1` | `2` |
| `3/2` | `64^N (64/3)(1-4^{-N}) ~ a^{-3/2}` | `3/2` | `5/2` |
| `2` | `(256/15) 256^N (1-16^{-N}) ~ a^{-2}` | `2` (boundary) | `3` |

At `kappa=3/2, eta=1/4`, `Q_j = 16 s_j^{1/4}` has `max_j Q_j = 8` for every `N`, with `kappa+eta = 7/4 <= 2` (the stale criterion `<=1` rejects it). Removing the first-order `d_C=6` channel alone is **power-neutral**: `sigma` stays `max(1,kappa)` and the ceiling stays `kappa<2`; removing all of `m=1` (in the `m<=2` source) gives `sigma=kappa` while `m=0,d=7` keeps the ceiling at `kappa<2`; reaching `kappa<4` requires removing both `d=6` and `d=7`.

## 2. Independent weight-6 B4 character certificate

From literal `384` signed-permutation matrices in `B4` and exact Frobenius averages, with `L2 = Lambda^2 R4`, `SF = (R4 x L2)/Lambda^3 R4`, `J4 = S_(3,1) R4`, `V4 = Sym^2(L2)`, `V6 = Lambda^3(L2) (+) (L2 x J4) (+) Sym^2(SF)`, `V6bos` (590), `V6big` (780), `S_m = Sym^m R4 x R4 x V4`:

```
dim V6 = 500 = 20 + 270 + 210,   dim J4 = 45,   dim SF = 20,   dim V4 = 21,   dim V5 = 120,
Hom_B4(S_m, V6)    = (0,  889, 0, 4413, 0, 12326, 0, 26374, 0)   for m = 0..8,
Hom_B4(S_m, V6bos) = (0, 1048, 0, 5202, 0, 14534, 0, 31102, 0),
Hom_B4(S_m, V6big) = (0, 1373, 0, 6841, 0, 19142, 0, 40998, 0).
```

The actual `m=1` first-order `d_C=6` multiplicity splits `889 = 36 (Lambda^3 L2) + 473 (L2 x J4) + 380 (Sym^2 SF)` (bosonic `1048 = 36+632+380`, ambient `1373 = 36+632+705`; kernel excess `484 = 159+325`). The order-zero channel vanishes: `Hom_B4(R4 x V4, V6) = Hom(..., V6big) = 0`, while `Hom_B4(R4 x V4, V5) = 53`. The `m=1` multiplicity `889` is nonzero, so the proposed kill route "certified vanishing of the first-order `d_C=6` multiplicity" does not occur. (`SO(4)` multiplicity `234` and `O(4)` multiplicity `120` are known from the companion weight-6 dictionary analysis and are also nonzero; `1373` ambient and `1048` bosonic are not substitutes for the actual `889`.)

## 3. Consumer bridge card

Certified in a 45-node OPE/reconstruction sub-DAG (27 base / 28 refined rules, acyclic; exact frontiers; exact minimal cuts `F3`=2, scalar=4 with min 2, frame=4 with min 5, frame+LIST_EXT=4 with min 6):

- **Refined `I2` route.** `I2` is replaced by `{I1_EXT, OPE_EXT, SUB, FLOOR}` in exactly 11 `I2`-dependent targets (+3 leaves each). `CHANNEL_IB` has exactly those four leaf inputs; `STRESS_WARD`/`F3` have cut alternatives `{I2_DIRECT}` or `{I1_EXT, OPE_EXT, SUB, FLOOR}`. The floor exponent inside `FLOOR` is corrected from the sufficient `kappa<1` to the exact `kappa<2` (quantile form `kappa_eff<2` exact for `sigma<2`; `kappa_eff<1` sufficient only). `FLOOR_KAPPA` does **not** prove `FLOOR`, `SUB`, `OPE_EXT`, or `I1_EXT`.
- **Smith E.** No edge: `E` has frontier `{BAL, R47, E}`, and the refinement roots are never ancestors of `GAP_H`, `SPECTRAL_GAP`, `E4_COORD`, `OS_BASE`, or `WALL2_GAP`. The companion consumer constants printed on the same cards (`D*=2/137`, `C*=1708/25`, `q=3416/3425`, `1-q=9/3425`, `0.002631195<log(3425/3416)<0.002631196`, `0.6773988<log(63/32)<0.6773989`, `15 log 2>2/137`, `delta_10^max > 1/8192 > delta_11^max`) are independently verified exact arithmetic but are not consequences of the floor threshold.
- **Mass gap.** `MASS_GAP_QFTCONTENT` has refined frontier `{BAL, R47, E, I1_EXT, OPE_EXT, SUB, FLOOR}`; `SPECTRAL_GAP` keeps `{BAL, R47, E}` unchanged. The floor threshold sharpens one kinematic constant only; no leaf is removed and no mass-gap statement is proved.
- **`(H2)` / `(H1)` / `BP_loc`.** No edge. `DIAG_BP {H1, H2_DIAG}` and `WALL2_GAP {H1, H2_DIAG, DEF44, Z_AC}` have no floor ancestor. Wall-II arithmetic (`625/256`, `16/625 * 625/256 = 1/16`, `varpi <= 1/2` iff `C_A <= 2, Gamma = 1`) belongs to a separate Wall-II consumer card, not to this theorem.
- **UV-OS / Wightman.** `OS_BASE {BAL, R47}`; `WIGHTMAN_ALL` frontier adds `E, I2`-route, `SD_FRAME, WARD_FRAME, AN_FRAME, SHARP_TIME`. No UV-OS, existence, or reconstruction step is supplied by the floor threshold.
- **Shortest Clay chain.** The bundle `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` has 8 actual-Wilson leaves; `CLAY_ALL_G` adds `ALL_G_LIFT` (9). The floor threshold is a kinematic refinement inside the four-root alternative to `I2_STRESS`, not a leaf of `B_ex`, and removes or substitutes no leaf.
- **Missing hypotheses (all open).** Actual-Wilson density/quantile floor `FLOOR` with finite `kappa_eff(eps)<2` (large-field lower bound and confinement/covering inputs); analytic residual-frame OPE `I1_EXT` and repaired `OPE_EXT`; exact coincident subtraction `SUB` through `d_C<=5` including the 36-dimensional `Q = V5/TDF` sector; actual dynamical Wilson OPE coefficients (the `889` count is kinematic); actual `I2_STRESS`; Wall-I `E_WILSON` and Balaban/R47 UV-OS inputs; frame-list `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`; scalar Wightman reconstruction; `H2_DIAG`, `H1`, `DEF44`, `Z_AC`, layered `BP_loc`, uniform principal-box trace; the mass gap and Clay targets.

## 4. Consumer errata (binding wording)

Stale consumer and ledger lines retaining `kappa<1` as the exact boundary, `sigma=1+kappa`, unit-step prefixes, or the `d_C=6` ceiling shift are superseded. Every consumer card should quote:

> `sigma_m(w,d;kappa,theta)=max(7-w-theta,7-m-d+kappa-theta)`; per-step tolerance `kappa+eta <= m+d-5+theta`; after exact `{0,4,5}` subtraction over the full Ward source, `sigma_fixed(kappa)=max(1,kappa)-theta`; at `theta=0`, `sigma_fixed<2` iff `kappa<2` (`kappa<1` sufficient only; quantile `kappa_eff<2` exact for `sigma<2`). `eta_max=min(1,2-max(1,kappa))`. Removing `d_C=6` alone is power-neutral; the actual `B4` first-order multiplicity is `889=36+473+380` (`V6=500`; bosonic `1048`, ambient `1373`). All actual-Wilson inputs remain open.

Line-locked stale wording was identified in the OPE/reconstruction campaign ledger and dossier (`FLOOR(kappa<1)`, unit-step staircase, `d_C=6` ceiling shift), in the boundary analysis report whose formula drops the Taylor order `m`, in weight-6 dictionary notes printing `kappa<1`, in a formal Lean core that correctly proves the `m=0` specialization (`fixed_m5_margin : sigma=1+kappa`, `fixed_m5_lt_two_iff : kappa<1`) and must be scoped to the order-zero residual rather than the full source, in two synthesis-ledger stress-input cards, in four later-wave consumer tables, and in historical results-index lines. One formal core and the results index are public read-only artifacts requiring integrator action; the scientific content of the weight-6 dictionary table (`500`, `889`) is unaffected by the scoped wording.

## 5. Reproduction

A deterministic pure-Python standard-library certificate (exact `Fraction` and integer arithmetic, no network, no third-party packages) runs the exact closed forms, boundary witnesses, exhaustive prefix enumeration, `H_VANISH_D6` neutrality, the independent 384-element `B4` character averages, the 45-node graph/cut checks, the exact consumer constants, the pinned-ledger scope check, and a 31-mutation corruption suite in which every mutation is rejected: `62 checks passed, 0 failed`. A second read-only scan of 30 consumer/ledger files reports 26 raw unannotated stale-line hits and 60 annotated stale mentions, consistent with the triage above.

**Credits.** The channel-exponent correction, width-2 staircase, and consumer DAG were developed in previous-wave exact-rational and representation-theory reports; the conflicting unit-step/stale boundary analysis, the global constant-registry flag, the weight-6 dictionary reports (`V6=500`, `889=36+473+380`, `SO(4)=234`, `O(4)=120`), and the consumer-bridge cards are credited as internal sources. No external code or unlicensed material is used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
