# Exact Weight-6 Stress Channel, Channel Boundary, and Consumer Bridge for the (I2) Increment-Birth Input

**Scope.** Four-dimensional SU(2) Wilson lattice gauge theory in the continuum/RG setting. This note supplies (i) an exact finite-representation recomputation of the weight-6 gauge-invariant local-polynomial dictionary and its first-order `m=1, w=6, d_C=6` channel, (ii) the exact rational boundary of the parity-truncated channel/subtraction algebra, and (iii) a typed consumer bridge from the (I2) increment-birth input to the Smith `E` seed, the mass gap, `(H2)`/`(H1)`/`BP_loc`, UV-OS, and the shortest `CLAY_SU2` chain. It proves no actual-Wilson estimate and refutes no actual-Wilson target; all actual 4D SU(2) Wilson targets remain open.

## 1. Weight-6 dictionary and first-order channel (exact finite theorem)

Let `B4` be the 384-element hyperoctahedral signed-permutation group. From literal 4x4 matrix-power traces and exact integer characters:

- `V_6 = Lambda^3(L^2) (+) (L^2 (x) J_4) (+) Sym^2(DF)` with `L^2 = Lambda^2 R^4`, `DF = (R^4 (x) L^2)/Lambda^3 R^4` (dim 20), `J_4 = S_(3,1) R^4` (dim 45), giving `dim V_6 = 20 + 270 + 210 = 500`.
- The 16 differentiated-Bianchi vectors in `Sym^2 R^4 (x) L^2` (dim 60) have exact rational rank **15**; the relation subspace is `B4`-invariant and the quotient trace equals the Schur character `h_3 h_1 - h_4` at all 384 group elements.
- Actual channel table for `S_m = Sym^m R^4 (x) R^4 (x) V_4`:
  `Hom_{B4}(S_m, V_6) = (0, 889, 0, 4413, 0, 12326, 0, 26374, 0)` for `m=0..8`.
  At `m=1`: `889 = 36 + 473 + 380` across the three sectors.
- The 780-dimensional ambient over-space gives `1373` at `m=1`; the 590-dimensional bosonic-only space gives `1048`; neither is the actual dictionary multiplicity (`1373 - 889 = 484`, kernel dim `280 = 90 + 190`).
- Controls: order-zero `Hom(R^4 (x) V_4, V_6) = 0`; `Hom(R^4 (x) V_4, V_5) = 53`; `Hom(S_1,V_5)=0`, `Hom(S_1,1)=3`, `mult_1(V_6)=6`.

**Explicit nonzero rational witnesses.** Averaging a basis tensor over `B4` produces exact `B4`-invariant tensors in `S_1 (x) V_6` (uncertainty-free arithmetic, quotient reductions verified against the exact relation submodules):

| Sector | Invariant projection witness | Value `<w,x> = ||w||^2` | Quotient check |
|---|---|---:|---|
| cubic `Lambda^3(L^2)` (36) | 24-term orbit sum | `1/24` | identity |
| `L^2 (x) J_4` (473) | 12-term orbit sum | `1/12` | nonzero in 45-dim complement of rank-15 relation space |
| `Sym^2(DF)` (380) | 12-term orbit sum | `1/12` | kernel rank 90 in 300-dim `Sym^2(report)`; nonzero in 210-dim complement |

Because the orthogonal projection is self-adjoint and idempotent, `<w,x>=<w,w>=||w||^2`, so all three exact fractions are positive. The first-order `d_C=6` stress channel therefore exists and cannot be removed by `B4` symmetry or letter identities alone.

## 2. Exact channel boundary and subtraction enumeration (exact finite theorem; stale-boundary correction)

With `a=L^{-N}`, `s_j=a L^j`, `p=m+d-w-kappa`, the raw Taylor-order-`m` factor is

    R_m = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa},
    sum = N (p=0),   (1-a^p)/(L^p-1) (p != 0),
    sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta).

The closed form was verified in exact rational arithmetic on 2,730 cases. After exact `{0,4,5}` subtraction of the full parity-truncated Ward source (`m=0,w=7`: odd `d>=7`; `m=1,w=6`: even `d>=6`; `m=2,w=7`: odd `d>=7`):

- `sigma_fixed(kappa,theta) = max(1,kappa) - theta`;
- at `theta=0`, exact threshold `kappa < 2`; `eta_max = min(1, 2 - max(1,kappa))`; robust choice `eta = (2-max(1,kappa))/2 in (0,1/2]` for every `0 <= kappa < 2`;
- `kappa < 1` is only a sufficient subrange.

**Stale boundary refuted.** The `m=0`/order-dropped formula `sigma = max(7-w, 7-d+kappa)` gives `sigma = 1+kappa` and `kappa<1`. At `(m=1,w=6,d=6,kappa=3/2)` the exact exponent is `3/2`, not `5/2`; the exact raw factor is `R_1 = 64^N (64/3)(1-4^{-N})`, so `a^2 R = (64/3)(4^{-N}-16^{-N}) -> 0`. With `eta=1/4`, `kappa+eta=7/4 <= 2` passes the true tolerance and `Q_j = 16 s_j^{1/4}`, `max_j Q_j = 8`, independent of `N`.

**Role of `d_C=6` and order removal.**

| Removed channels | `max sigma` | Threshold (`theta=0`) | Verdict |
|---|---|---|---|
| `{0,4,5}` only | `max(1,kappa)` | `kappa < 2` | baseline |
| `{0,4,5}` + `d_C=6` | `max(1,kappa)` | `kappa < 2` | power-neutral |
| `{0,4,5}` + all of order `m=1` | `kappa` | `kappa < 2` | raw exponent lower, threshold unchanged via `(m=0,w=7,d=7)` |
| `{0,4,5}` + `{6,7}` | `max(1,kappa-2)` | `kappa < 4` | next window costs both dimensions |

**Exhaustive subset enumeration.** Over all `2^9` removal subsets of `{0,4,5,6,7,8,9,10,11}` at 19 grid points `kappa = 0, 1/4, ..., 9/2`, the unique inclusion-minimal removal sets are:

| `kappa` window | Minimal removal set | Worst retained channels | `sigma_worst` | Ceiling |
|---|---|---|---|---|
| `[0,2)` | `{0,4,5}` | `(m=1,d=6)`, `(m=0,d=7)` | `max(1,kappa)` | `kappa < 2` |
| `[2,4)` | `{0,4,5,6,7}` | `(m=1,d=8)`, `(m=0,d=9)` | `max(1,kappa-2)` | `kappa < 4` |
| `[4,6)` | `{0,4,5,6,7,8,9}` | `(m=1,d=10)`, `(m=0,d=11)` | `max(1,kappa-4)` | `kappa < 6` |

Adaptive prefix staircase: `q_min(M) = M-4` (`M` even), `M-3` (`M` odd); for `kappa in [2j, 2j+2)` the unique minimal prefix `{0,4,5,...,5+2j}` gives `sigma_worst = max(1,kappa-2j) in [1,2)` with ceiling `kappa < 2j+2` (window width 2, not unit steps).

## 3. Consumer bridge from the (I2) increment-birth input (conditional on open inputs; every actual-Wilson target open)

**Frozen input.** Smith `s07:prop:FT` (`sec07.tex:2098`): there are fixed `eta in (0,1)` and probe-dependent constants `C_{pi,eta}` (uniform only in `j,N,volume`, with `G,rho,L,h,pi,eta,dictionary` fixed) such that `|Cov_{mu_a}(F_pi, D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_inf`, `0<=j<N`. Its residual `R_nu`-frame OPE form after exact dimension-`<=5` subtraction with `sigma<2` is explicitly not proved in the source; the exact failing lemma is **`ROPE-SUB`**.

**Certified consumer table** (base 52-node presentation; 17 target frontiers exact; bundles/cuts verified sufficient, deletion-minimal, blocking, restoration-minimal; DP equals brute force over `2^12` subsets; non-`I2` and non-`E` ancestor checks exact):

| Consumer | Role of `(I2)` | Shortest frontier / bundle | Missing hypotheses |
|---|---|---|---|
| Smith `E` seed / `E_WILSON` Wall-I gap (`GAP_TARGET`) | **none** - no edge only to the pure spectral-gap predicate (`SPECTRAL_GAP/GAP_H/GAP_TARGET`); Smith `main-gap(a),(b)` and the rest of `(d)` depend on `(I2)` via `(FT),(CAL)`, while `main-gap(c)` and coordinate `(d),(e)` do not | `{E_WILSON}`; 6 alternate bundles (five Wall-II routes and `{H2_DIAG_IR,FT_W}`); 7 bundles / 18 minimal cuts, every cut containing `E_WILSON` | `E_WILSON`: `exists l0,K>=1, D_N(h;l0)<=2/137` for all `N>=K`; or an alternate bundle |
| Ward/stress tensor (`STRESS_WARD`, `F3`) | **required** | `{BAL, R47, I2}` | `BAL`, `R47`, (I2) increment-birth input |
| Scalar E1 / scalar Wightman / QFT-content mass gap | **required** (with `E`) | `{BAL, R47, E, I2}` | `BAL`, `R47`, `E`, (I2) increment-birth input |
| Pure spectral-gap predicate (`GAP_H`, `SPECTRAL_GAP`, `GAP_TARGET`) | **none** - no edge to this predicate only; Smith `main-gap(a),(b)` and the rest of `(d)` require `(I2)` via `(FT),(CAL)`; `main-gap(c)` and coordinate `(d),(e)` do not | `{BAL, R47, E}` | `BAL`, `R47`, `E` or Wall-I/Wall-II gap bundle |
| Frame E1 / all-field Wightman / existence | **required** | `{BAL,R47,E,I2,SD_FRAME,WARD_FRAME,AN_FRAME,SHARP_TIME}` | all 8 leaves |
| Shortest `CLAY_SU2` chain | **required** | `B_ex = {BALABAN_B1_B3, R47, (I2) increment-birth input, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (unique size 8, 8 singleton cuts) | all 8 leaves |
| `CLAY_ALL_G` | **required** | `B_ex + {ALL_G_LIFT}` (unique size 9, 9 cuts) | `B_ex` plus `ALL_G_LIFT` |
| UV-OS base `OS_BASE` | **none** | `{BAL, R47}` + constructible `UV_FEAS` | `BALABAN_B1_B3`, `R47` (`UV_FEAS` constructible at `beta_B=1/7`, `0<gamma^2<=15/(49D')`) |
| `(H2)` diagonal / `(H1)` base (`DIAG_BP`) | **none** | `{H2_DIAG}` (H1 base is quoted/printed) | `H2_DIAG`; H1 actual-Wilson status open |
| Wall-II gap (`WALL2_GAP`) | **none** | `{H2_DIAG, DEF44, Z_AC}` | `H2_DIAG`, `DEF44_LIMIT`, `REG_AC` |
| `BP_loc` alternate Wall-II bundle (`WALL_II_GAP`) | **none** | `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}` | those three, or another of the 6 bundles (sizes 2,3,3,3,4,5) |
| Four-root sufficient refinement of `(I2)` | sufficient replacement | `{BAL, R47, I1_EXT, OPE_EXT, SUB, FLOOR}` | `BAL (Balaban printed package)`, `R47 (Remark 4.7 proof sketch gaps)`, `I1_EXT`, `OPE_EXT`, `SUB ({0,4,5})`, `FLOOR` (`kappa<2+theta`; at `theta=0`, `kappa<2`) |
| Actual-Wilson `(I2)` | **open lemma** | `ROPE-SUB` | residual `R_nu`-frame OPE, exact `{0,4,5}` subtraction, post-subtraction `sigma<2` |

Shortest repaired open-leaf chains `(STRESS, E1_SCALAR, E1_FRAME, WIGHTMAN_ALL, EXIST_AXIOMATIC_SU2, CLAY_SU2, CLAY_ALL_G, GAP_TARGET)` are exactly `(3,4,7,8,8,8,9,1)`. With `BALABAN_B1_B3` treated as printed-accepted, `CLAY_SU2` has bundle size 7 / 7 cuts and `CLAY_ALL_G` size 8 / 8. The older 8-leaf existence bundle omitting `R47` is insufficient (`OS_BASE` and existence underivable; intersection with `B_ex` size 2, symmetric difference 12, Jaccard `1/7`). Each refinement root is a single-node cut of the refined `I2` branch and `SPECTRAL_GAP` survives every root deletion. `I1_OPE` feeds only `OPE_WORD`; `E_WILSON` is not an ancestor of the Ward/stress or Wall-II leaf sets; `(H2)`, `DEF44`, `Z_AC`, `BP_loc` are not ancestors of any `I2`-dependent target.

**Qualified no-edge statement.** A flat "no edge to mass gap" claim is not made. The certified non-edge is to the **pure spectral-gap predicate** (`GAP_H`, `SPECTRAL_GAP`, `GAP_TARGET`) only. Explicit source clause map (Smith `sec01.tex:241-291`): "(I2) enters thm:main(d) only through (FT); main-gap(c) and the coordinate-direction part of (d) use hyp:terminal only, while main-gap(a),(b) and the rest of (d) use (SD),(LF),(FT),(CAL) and hence (I2)." `B_ex` is the bundle for the existence-plus-Wightman-reconstruction convention target `EXIST_AXIOMATIC_SU2`, not the hypothesis frontier of Smith `Theorem 1.1` (`thm:main`) Existence taken alone.

**Precision note.** For `GAP_TARGET`, all 18 minimal cuts contain `E_WILSON`, and exactly one of the seven minimal bundles is `{E_WILSON}`; the six alternate bundles (five Wall-II routes and `{H2_DIAG_IR, FT_W}`) do not contain `E_WILSON`. No bundle or cut contains the (I2) increment-birth input.

## 4. Exact constants

| Quantity | Certified value / enclosure |
|---|---|
| Wall-I (`E_WILSON`) | `D* = 2/137`, `C* = 1708/25`, `q = C* D* = 3416/3425`, `1-q = 9/3425`; `3/274 + 1/274 = 2/137`; `512/D* = 35072` |
| `log(3425/3416)` | exact rational enclosure in `(26311/10^7, 26312/10^7)` (`0.002631195787865...`), `< 23/5000` |
| sharpened gap | `q_opt in (995360717870137/10^15, 995360717870138/10^15)`; `-log q_opt in (465007/10^8, 465008/10^8) > 93/20000` |
| dyadic bounds | `1/8192 < delta_10 = 25/1708 (3416/3425)^1024 < 13/5000`; `delta_11 = 25/1708 (3416/3425)^2048 < 1/8192` |
| tuned-box ceiling | `L = (1/2) log(63/32) = atanh(31/95) in (0.338699411795903, 0.338699411796)`; rational `Phi` certificate `4510755686051960411795948830 * 137 < 2 * 315434892055266535668205698961` |
| Wall-II | `1/16 / (16/625) = 625/256`; `q_2 = 625/16`; `q_n = (2+1/n)^4 <= 625/16` (`n>=2`) |
| `(H1)`/`(H2)`/`BP_loc` anchors | `log 2 in (0.693146,0.693148)`, Cor.166 legality at `k=12,16,20`; `(n'/(n'-1))^3 = 8, 27/8, 64/27`; `63/64`; separator constants `9/64, 225/1024, 3969/16384` |

## 5. Verification

Pure standard-library exact integer/rational arithmetic, deterministic; the full certificate contains 90 checks: 15 source anchors, 10 weight-6/witness checks, 13 channel-boundary/enumeration checks, 10 constant checks, 21 consumer-graph/card checks (including regression checks for the qualified no-edge wording and source clause map, the `STRESS_WARD_REFINED` missing hypotheses `BAL`/`R47`, and the `B_ex` convention note), 20 corruption controls (all mutations rejected), and 1 deterministic-digest check. Summary: 90 passed, 0 failed. The JSON certificate serialization digest is stable across independent runs.

**Limits.** The representation, channel, and graph statements are finite/rational/logical certificates at their stated scopes; no actual-Wilson theorem or counterexample is claimed, and every actual 4D SU(2) Wilson input (including the (I2) increment-birth input itself, `ROPE-SUB`, `E_WILSON`, the frames, Wall-II leaves, mass gap, and Clay) remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
