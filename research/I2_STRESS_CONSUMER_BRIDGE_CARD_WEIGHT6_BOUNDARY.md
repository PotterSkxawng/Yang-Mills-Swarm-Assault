# The I2 Stress-Tensor Leaf in the SU(2) Wilson Consumer Proof Graph: Exact Weight-6 Channel, Corrected Boundary, and Missing Hypotheses

**Scope.** Four-dimensional SU(2) Wilson lattice gauge theory in the continuum/RG setting. This note is a consumer bridge card for the increment-birth/Ward input `(I2)` (the "I2 stress-tensor leaf"). It recomputes the exact weight-6 first-order channel multiplicity from the defining `B4` representations, states the corrected channel boundary, and maps `(I2)` to the Smith E seed, the pure spectral-gap predicate, the QFT-content mass gap, `(H2)`/`(H1)`/`BP_loc`, the UV-OS constructive layer, and the shortest `CLAY_SU2` chain with exact constants and every missing hypothesis named (including where Smith's `thm:main-gap(a),(b)` and the rest of `(d)` do depend on `(I2)`). It proves or refutes no actual-Wilson estimate: all actual 4D SU(2) Wilson targets remain **open**.

## 1. The frozen input

Let `G=SU(2)` in the fundamental representation, `L>=2` fixed, `h>=h_F` fixed, `a=L^{-N}`, `s_j=aL^j`, `0<=j<N`. Let `F_pi` be a frame-list probe with profile `chi`, and `D_j=I_j(V_j)-(T_j I_j)(V_{j+1})` the increment of the Ward high-chain source.

**Input `(I2) = (IB)`** (Smith, Proposition 8.35, `sec07.tex:2098-2109`). Assume `(SD)`, `(LF)`, `h>=h_F`. There exist a fixed `eta in (0,1)` and, for every probe `pi`, a finite constant `C_{pi,eta}` such that for every `chi` and every `0<=j<N`,

    |Cov_{mu_a}(F_pi, D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_inf .

**Uniformity.** `C_{pi,eta}` may depend on fixed `G, rho, L, h`, on the probe `pi`, on `eta`, and on the fixed dictionary; it is uniform only in `j`, `N` and lattice volume, with `L` a fixed structural parameter (Smith `sec07.tex:35-37`).

**Equivalent residual-OPE form `(ROPE)`** (Remark 8.36, `sec07.tex:2430-2469`). After exact identification and subtraction of the dimension-`<=5` channels, a bound

    |connected pairing of a^4 sum_x chi(ax) a^{-7} R_nu(x) with probe| <= C_pi a^{-sigma} (1+log(1/a))^Q ,  sigma < 2

implies `(IB)`. Smith explicitly notes this is not proved (`sec07.tex:2466`: "This is not proved here"): the dictionary of the OPE theorem is not closed under `R_nu` and that theorem itself takes input `(I1)`. The minimal missing analytic lemma is therefore **`ROPE-SUB`**: residual `R_nu`-frame OPE with uniform remainder, exact coincident subtraction of all dimension-`<=5` channels, and post-subtraction bound with `sigma<2`. An accepted sufficient cut set is `{I1_EXT, OPE_EXT, SUB, FLOOR}`.

## 2. Exact weight-6 first-order channel (independent `B4` character computation)

Let `B4` be the 384 signed permutation matrices on `R^4`. The actual weight-6 gauge-invariant covariant-letter dictionary is the `B4`-module

    V6 = Lambda^3(L2)  (+)  (L2 (x) J4)  (+)  Sym^2(DF),
    L2 = Lambda^2 R^4 (dim 6),  DF = (R^4 (x) L2) / Lambda^3 R^4 (dim 20),
    J4 = S_(3,1) R^4 = (Sym^2 R^4 (x) L2) / (differentiated Bianchi)  (dim 45).

With `S_m = Sym^m R^4 (x) R^4 (x) V4` and `V4 = Sym^2(L2)` (dim 21), exact character inner products over all 384 signed permutation matrices give:

| Quantity | Exact value |
|---|---|
| `dim V6 = chi(e)` | `20 + 270 + 210 = 500` |
| `chi_V6` histogram | `{500:2, 20:42, 12:32, 8:24, 2:64, 0:208, -20:12}`; `chi(-I)=500` |
| **`Hom_{B4}(S_1, V6)`** (first-order `m=1, w=6, d_C=6`) | **`889 = 36 + 473 + 380 > 0`** |
| `Hom_{B4}(S_m, V6)`, `m=0..8` | `(0, 889, 0, 4413, 0, 12326, 0, 26374, 0)` |
| Ambient `V6big = Lambda^3 L2 (+) (L2 (x) Sym^2 R^4 (x) L2) (+) DF (x) DF` (dim 780) | `(0, 1373, 0, 6841, 0, 19142, 0, 40998, 0)` - ambient only |
| Bosonic `V6bos = Lambda^3 L2 (+) (L2 (x) Sym^2 R^4 (x) L2) (+) Sym^2 DF` (dim 590) | `(0, 1048, 0, 5202, 0, 14534, 0, 31102, 0)` - bosonic only |
| Kernel arithmetic | `1373 - 889 = 484 = 159 + 325 = (1048-889) + (1373-1048)`; module kernel `780 - 500 = 280 = 6*15 + 190` |
| Order-zero selection | `Hom_{B4}(R^4 (x) V4, V6) = 0`; `Hom_{B4}(R^4 (x) V4, V5) = 53` |
| Other exact values | `Hom(S_1,V5)=0`, `Hom(S_1,V4)=40`, `Hom(S_1,L2)=11`, `Hom(S_1,1)=3`, `Hom(1,V6)=6` |
| Inherited refinements (not recomputed here) | `SO(4)` multiplicity `234`, `O(4)` multiplicity `120` (`120 <= 234 <= 889`); classical Yang-Mills EOM quotient dimension `426`, first-order multiplicity `755` |

**First-order stress-channel decision.** The representation-theoretic first-order `d_C=6` channel space is `889`-dimensional and does **not** vanish; `B4`, parity, central inversion and the weight-6 letter identities cannot remove it. The actual-Wilson dynamical coefficient is an element of this `889`-dimensional Hom space; whether it vanishes or is exactly subtracted is a dynamical question and remains **open**. Removing `d_C=6` alone from the power counting is power-neutral (see Section 3).

## 3. Exact channel theorem and corrected boundary

For a channel of Taylor order `m`, residual weighted order `w`, dictionary dimension `d`, weight-floor exponent `kappa>=0` and damping `theta>=0`, let

    Raw_m(w,d;kappa,theta) = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa} (1+log(1/s_j))^P .

With `p = m+d-w-kappa`, the exact finite sum is `S_p = (1-a^p)/(L^p-1)` for `p != 0` and `S_0 = N`, giving the sharp power exponent

    sigma_m(w,d;kappa,theta) = max(7 - w - theta, 7 - m - d + kappa - theta),

with a critical logarithm iff `m+d = w+kappa`. The per-step `(IB_eta)` ratio is bounded iff

    kappa + eta <= m + d - 5 + theta   (positive eta exists iff kappa < m + d - 5 + theta).

The parity-truncated Ward source retains `m=0,1,2` with `(m,w) = (0,7), (1,6), (2,7)` and `d = m+1 mod 2`. After exact subtraction of the low channels `{0,4,5}` (connected variant `{4,5}`, low-space dimension `142` / `141`):

    sigma_fixed(kappa,theta) = max(1,kappa) - theta ;
    at theta=0:  sigma_fixed(kappa) = max(1,kappa),  exact tolerance kappa < 2,
                 eta_max = min(1, 2 - max(1,kappa)).

Thus `kappa<1` is only a sufficient subrange; the exact full-source threshold is `kappa<2`.

- **Stale `m=0` formula refuted exactly.** At `m=1, w=6, d=6, kappa=3/2, theta=0, L=16`:
  `R_1 = 64^N (64/3)(1-4^{-N})`; `a^{3/2} R_1 = (64/3)(1-4^{-N}) -> 64/3` (true `sigma = 3/2 < 2`), while the dropped-order `m=0` formula predicts `sigma = 5/2` and `a^{5/2} R_1 = (64/3)(1-4^{-N}) 16^{-N} -> 0`.
- **Power-neutrality of `d_C=6` removal.** Retaining `{m=1, d>=8}` and `{m=0, d=7}` keeps `sigma_worst(kappa) = max(1,kappa)` for all `kappa>=0`; removing only `d_C=6` changes nothing.
- **Whole first order `m=1` removal.** Raw `sigma` drops to `kappa-theta` (`kappa` at `theta=0`) but the threshold stays `kappa<2` and `eta_max` is unchanged, because the `T = m+d-5 = 2` tolerance-level channels are `(m=1,w=6,d=6)` and `(m=0,w=7,d=7)`. The next level `T=4` contains `(0,7,9)`, `(1,6,8)`, `(2,7,7)`.
- **Raising the ceiling to `kappa<4`** requires removing both `T=2` channels: `{0,4,5,6,7}` yields `sigma_worst(kappa) = max(1, kappa-2)`.
- **Adaptive staircase.** Removing all allowed `d<=M` (`M>=5`) has `q_min(M) = min_{retained}(m+d-5) = M-4` (`M` even) or `M-3` (`M` odd), `sigma_M(kappa) = max(1, kappa-q_min(M)+2)`, ceiling `kappa < q_min(M)`.
- **Exact raw `d_C=6` factor.** `Raw_1(6,6;0) = Raw_0(7,6;0) = a^{-1} L(1-a)/(L-1) <= 2 a^{-1}`; multiplied by `beta_N a^2` it is `beta_N a L(1-a)/(L-1) = O(beta_N a)` (`sigma=1`, log-free).

All exact sums above were checked in exact rational arithmetic on a 3,240-case grid including the `kappa=3/2` witness, the subtraction minimality enumeration, and the staircase for `M=5..15`.

## 4. Consumer bridge table

Every target below is an actual-Wilson target and remains **open** unless its row says otherwise.

| Consumer target | Role of the `(I2)` increment-birth input | Base frontier | Missing hypotheses (actual-Wilson unless stated) | Status / scope |
|---|---|---|---|---|
| **Smith E / seed E+** | **none** | `{E_WILSON}`; tuned-box `{P_BOX, M2_TRAJ}`; FVC `{FVC_WILSON}`; IT `{IT_T, G_ZERO_FLUX, FG_FLUX}` | one-sided `E+`: exists `l0, K>=1` with `D_N(h;l0)<=2/137` for all `N>=K`; two-sided `E+-` is strictly stronger (`E+` does not imply `E+-`); tuned-box route also needs `(B_tun)`, exact side/trajectory match, `MAC(2)`, `v4 Thm 13(a)`, `(P)_s` and Smith inputs; FVC/IT routes need their leaves | open target; the E-route statement is conditional on open leaves; finite constants are exact |
| **Ward identity / stress tensor `F3`** (`STRESS_WARD`, `F3`) | **required** (single cut) | `{BAL, R47, I2}`; refined `{BAL, R47, I1_EXT, OPE_EXT, SUB, FLOOR}` | `BAL`, `R47`, `(I2)` direct or the four-root refinement; failing lemma `ROPE-SUB`; scalar-sector probes only; no frame-list Ward; contact/dilation improvement excluded | the graph edge `F3 <- I2` is proved; the consumer F3 statement is conditional on `BAL, R47` and the `(I2)` increment-birth input; actual-Wilson statement open |
| **Scalar E1 / scalar Wightman / QFT-content mass gap** | **required** (+E) | `{BAL, R47, E, I2}`; refined `{BAL, R47, E, I1_EXT, OPE_EXT, SUB, FLOOR}` | `E` (Hypothesis 10.16 / `E_WILSON` / `E+`), `BAL`, `R47`, `(I2)` or refinement; scalar sector `D0`, noncoincident tests only; the printed Theorem 11.5 statement omits `(I2)` but its proof uses `F3`/E1 (statement-fidelity erratum) | conditional on open leaves; actual-Wilson statement open |
| **Frame E1 / all-field Wightman / existence / `CLAY_SU2` / `CLAY_ALL_G`** | **required** | `B_ex = {BALABAN_B1_B3, R47, (I2) increment-birth input, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (8 leaves); `E1_FRAME` frontier `{BAL, R47, E, I2, SD_FRAME, WARD_FRAME, AN_FRAME}`; `WIGHTMAN_ALL` adds `SHARP_TIME` | all eight `B_ex` leaves (all open); `+ALL_G_LIFT` for all compact simple groups; frame and sharp-time inputs are not implied by scalar E1; `(I2)` is a single-node cut for the stress/Ward, scalar E1, frame E1, all-field Wightman, existence and Clay targets. **Convention note:** `B_ex` is the bundle for the prior corrected existence-graph `EXIST_AXIOMATIC_SU2` target (existence + Wightman-reconstruction convention), not the hypothesis frontier of Smith's `Theorem 1.1` (`thm:main`) Existence taken alone | graph edges proved; consumer statements conditional on open leaves; actual-Wilson statement open |
| **Pure spectral-gap predicate** (`GAP_H`, `SPECTRAL_GAP`, `E4_COORD`, `FVC_DYADIC`, `GAP_VIA_*`) | **none** (pure spectral-gap predicate only; see Smith `thm:main-gap` qualification below) | `{BAL, R47, E}`; tuning `{P_BOX, M2_TRAJ}`; FVC `{FVC_WILSON}`; IT `{IT_T, G_ZERO_FLUX, FG_FLUX}` | `E`/Wall-I-II gap leaves, `BAL`, `R47`; continuum conclusion adds existence half, dyadic side conditions `l_N=2^{j_N}l0`, `N2^{-j_N}->0`, and O(4)/Wightman inputs | conditional on open leaves; actual-Wilson statement open |
| **Wall-II / `(H2)` / `(H1)` / `BP_loc`** | **none** | `DIAG_BP={H1, H2_DIAG}`; `WALL2_GAP={H1, H2_DIAG, DEF44, Z_AC}` | `H1` (actual-Wilson open), `H2_DIAG`, `DEF44`, `Z_AC`; exact missing input H2-11: volume-uniform finite-`beta` plane-(1,4) curvature coupling / uniform dyadic-tower `(H2)_diag` with the four-block Schur system `L_KK - C_A^{-1}I >= 0`, `C_B^{-1}T_c|_W <= L_WW - L_WK (L_KK-C_A^{-1}I)^{-1} L_KW`; two-block compression is refuted and `E => (H2)_diag` is not available | conditional / restricted / model-class; actual-Wilson statement open; no edge from `(I2)` to `(H2)` |
| **UV-OS constructive layer** (`T48_14`, `B4plus`, `T48_5`, `TRAJ`, `CS`, `LF`, `OS_BASE`, `STEP_BOUND`, `OPE_WORD`) | **none** | `OS_BASE={BAL, R47}`; `OPE_WORD={BAL, R47, I1}`; `TRAJ/CS/LF={BAL, R47}`; `STEP_BOUND` adds `STEP_INV` | `BAL`, `R47`; `UV_STEP_INVARIANCE` for step bounds; `UV_FEAS` treated constructible (accepted), not open; `(I2)` enters only downstream via `(FT)`/Ward, never in the UV-OS base | conditional on `BAL`/`R47`/`UV_FEAS`; actual-Wilson statement open |

**Smith `thm:main-gap` qualification.** The no-edge statement for `(I2)` concerns the **pure spectral-gap predicate/node** (`GAP_H`, `SPECTRAL_GAP`, `GAP_TARGET`) only. Smith's source clause map (`sec01.tex:241-291`, lines 253-255, 267-268, 280-282) reads: "(I2) enters thm:main(d) only through (FT); main-gap(c) and the coordinate-direction part of (d) use hyp:terminal only, while main-gap(a),(b) and the rest of (d) use (SD),(LF),(FT),(CAL) and hence (I2)." Thus `thm:main-gap(a),(b)` and the rest of `(d)` **do** depend on `(I2)` via `(FT),(CAL)`; `thm:main-gap(c)` (spectral gap), coordinate-direction `(d)`, translates at rate `m/2`, and `(e)` use Hypothesis `hyp:terminal`/`thm:rate` alone; `(I2)` enters `thm:main(d)` only.

**Certified non-ancestries.** The `(I2)` increment-birth input is not an ancestor of Smith E/`E+`, the pure spectral-gap predicate (`GAP_H`, `SPECTRAL_GAP`, `GAP_TARGET`), `H2/H1/BP_loc`, `E4_COORD`, `OPE_WORD`, `OS_BASE`, `TRAJ`, `CS`, `LF`, or `STEP_BOUND`; `E` is not an ancestor of `OS_BASE/TRAJ/OPE_WORD/STRESS_WARD`; `I1` is never an ancestor of Ward/F3/E1/Wightman/QFT-content/gap. Smith's own dependency note (`sec01.tex:241-291`) confirms `(I2)` is used only through `(FT)` and enters Theorem 1.1(d) only; `main-gap(c)` uses Hypothesis `hyp:terminal` only, while `main-gap(a),(b)` use `(SD),(LF),(FT),(CAL)` and hence depend on `(I2)`.

## 5. Exact consumer constants

- **Channel / weight-6:** `sigma_m=max(7-w-theta, 7-m-d+kappa-theta)`; `sigma_fixed(kappa,theta)=max(1,kappa)-theta`; at `theta=0`: `sigma_fixed=max(1,kappa)`, threshold `kappa<2`, `eta_max=min(1,2-max(1,kappa))`; `dim V6=500`; `Hom_{B4}(S1,V6)=889=36+473+380`; `SO(4)=234`, `O(4)=120`; ambient `1373`, bosonic `1048`; `{0,4,5}` minimal, `{4,5}` connected, dimensions `142/141`; `q_min(M)=M-4` even / `M-3` odd; `C_6(F_0)=6`, `A_4=3`.
- **Smith E / gap:** `2/137`; `C_*=1708/25`; `q=3416/3425`; `1-q=9/3425`; `1/C_* - 2/137 = 9/233996`; `delta_1=6832/469225 < 2/137`; `26311/10^7 < log(3425/3416) < 26312/10^7`; `93/20000 = 0.00465 > 29/6250 > 23/5000 > log(3425/3416)`; `C_opt in (681822091741/10^10, 681822091742/10^10)`; `q_opt in (995360717870137/10^15, 995360717870138/10^15)`; `465007/10^8 < -log q_opt < 465008/10^8`; under `E+`, `gap >= l0^{-1} log(1/q_opt) > 93/(20000 l0)`.
- **Tuned-box:** `c=1/8192`; `Phi_*(c)=2.7942523523224949e-5` (more than `522.4x` below `2/137`); `L=(1/2)log(63/32) in (0.3386994,0.3386995)`, cited `0.338699411795903`; `g(20)=0.252686009318 < g(64)=0.311823395446 < g(128)=0.325261403622`; `C_* 1870/4096 = 31.191015625`; `s_opt in (14658165750861829/10^18, 14658165750861830/10^18)`; `s_{93/20000} in [14598541131/10^12, 3649635283/250000000000]` (slack `> 9/10^10` over `2/137`); `s_{1/100} < 2/137 < s_{23/5000} < s_{93/20000} < s_opt`.
- **Wall-II:** `varpi=min(1/2,1/C_A)/Gamma`; `m_*=16 varpi/(625 e^2 ell)`; `m_*^imp=varpi/(16 e^2 ell)` iff `n_k->infinity`; ratio `m_*^imp/m_* = 625/256 = 2.44140625`; `q_n=(2+1/n)^4 in (16,625/16]`, `q_2=625/16`, `q_1=81`; `93/(20000 ell) > 1/(32 e^2 ell) >= m_*^imp > m_*` (using `e^2>7`).
- **`H2`/`BP_loc`:** zero-coupling margin `1+2/n`; anchor identity `n^3(n+2)+n^2=(n+1)^2n^2`; `C_A'=(n'+1)/(n'+2)`, `C_B'=3/2`, `3/(16n')`; `(n'/(n'-1))^3 = 8, 27/8, 64/27`; `63/64`, `15/16`; withdrawn `127/128` and `511/512` (differences `7/128`, `31/512`); separators `c_b=(1-b^{-2})^2/4`: `9/64 < 225/1024 < 3969/16384 < 1/4`, ceilings `9/16, 225/256, 3969/4096`; four-block decomposition `A'^perp = W (+) K_g`, `K_g` floor `C_A >= 1/lambda_min(L_KK)`.
- **Frame/contact:** `dim Hom_{B4}(Lambda^2, End(V19)) = 10 = 3+5+1+1`, actual branches `N in {0,W}`, codimension `7/3`.

## 6. Cuts and bundles

**61-node consumer graph.** The integrated graph has 26 roots and 35 derived nodes, is acyclic in base and refined presentations, and has exactly **11 `(I2)`-dependent targets**: `STRESS_WARD`, `F3`, `EUCL_SCALAR`, `E1_SCALAR`, `RECON`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`, `JOINT_SPEC`, `MASS_GAP_QFTCONTENT`, `E1_FRAME`, `WIGHTMAN_ALL`. The refinement `I2 <- CHANNEL_IB <- {I1_EXT, OPE_EXT, SUB, FLOOR}` replaces `(I2)` on all 11 (each frontier gains exactly `+3` open leaves) and leaves the other 24 nodes unchanged; `(I2)` is a single-node cut for all 11.

**Prime proof bundles (one choice per alternative):** `F3` 2 (`{I2_DIRECT}`, `{I1_EXT,OPE_EXT,SUB,FLOOR}`); `CLUSTER` 2 (`{E_HYP}`, `{E_SEED}`); `SCALAR_E1`/`SCALAR_RECON` 4, minimum size 2; `FRAME_E1` 4, minimum size 5; `FRAME_E1_ALL` 4, minimum size 6. **Blocking (hitting) cuts:** `F3` 4 of size 2 (`{I2_DIRECT,x}`, `x` a refinement root); `FRAME_E1` 8 minimal cuts of minimum size 1 (`{SD2}`, `{WFRAME}`, `{ANFRAME}`, `{E_HYP,E_SEED}`, and four `{I2_DIRECT,x}`). Consumer cards must state which convention is meant.

**Repaired existence/Clay graph.** `B_ex` (8 leaves) is the unique minimal bundle for `EXIST_AXIOMATIC_SU2` and `CLAY_SU2` with 8 singleton cuts, and every leaf is load-bearing; `CLAY_ALL_G = B_ex union {ALL_G_LIFT}` has size 9 and 9 cuts (BAL printed-accepted convention: 7/8). **Convention note:** `B_ex`/`EXIST_AXIOMATIC_SU2` is the prior corrected existence-graph bundle convention for existence + Wightman reconstruction (after the conditional reconstruction `WIGHTMAN_ALL -> E1_FRAME -> E1_SCALAR -> OS_BASE` with `E_WILSON`, the frames and `SHARP_TIME`), not the hypothesis frontier of Smith's `Theorem 1.1` (`thm:main`) Existence taken alone; `thm:main` lists only Balaban, the paper's proofs, `(I1)` for OPE `(c)` and `(I2)` for stress `(d)`. `GAP_TARGET` retains 7 minimal bundles G1-G7 (sizes `1,2,3,3,3,4,5`) and 18 minimal cuts, all 18 cuts containing `E_WILSON` (exactly 1 of the 7 bundles, `{E_WILSON}`, contains it; the 6 Wall-II/H2 alternative bundles do not); the `(I2)` increment-birth input appears in no `GAP_TARGET` bundle. The earlier 8-leaf existence bundle has intersection `{BALABAN_B1_B3, (I2) increment-birth input}` with `B_ex`, symmetric difference 12, Jaccard `1/7`, and is insufficient (it omits `R47`, `E_WILSON`, and the four frame/sharp-time inputs).

## 7. Errata, kill-test adjudication and open status

1. **Boundary erratum.** Earlier lines quoting `sigma=1, kappa<1` as the exact boundary (and a `d_C=6`-vanishing kill test) are superseded. The full-source fixed-`{0,4,5}` results are `sigma_fixed(kappa)=max(1,kappa)` at `theta=0`, exact threshold `kappa<2`, `eta_max=min(1,2-max(1,kappa))`, and `d_C=6` removal is power-neutral. `kappa<1` remains only a sufficient subrange.
2. **Kill-test adjudication.** The frozen kill predicate has two branches. The branch "exact weight-6 computation with vanishing first-order `d_C=6` coefficient" cannot fire: the exact multiplicity is `889>0` in the actual `500`-dimensional dictionary and removing `d_C=6` alone is power-neutral. The only live branch is a proof of the actual-Wilson Ward/increment-birth identity, which remains open with exact minimal missing lemma `ROPE-SUB`. No closure or refutation of actual-Wilson `(I2)` is claimed; `(I2)` stays **open** and no actual-Wilson row is promoted.
3. **Source-fidelity flags.** A formal companion development labels the increment-birth/transport proposition and the Ward theorem as bridge steps (with Ward-data hypotheses); the printed weight-6 counting display at `sec07.tex:2455-2456` double-counts an `O(beta_N)` contribution. Neither closes nor refutes actual-Wilson `(I2)`; they are consumer caveats only.
4. **Inherited scope notes.** `(H2)` uses the four-block Schur criterion only (two-block compression is refuted); the Smith E seed is one-sided `E+` (`E+-` is stronger); `C_*=1708/25` is valid but suboptimal, so `93/(20000 l0)` is quoted as the sharpest accepted gap bound; `H1` remains actual-Wilson open; Wall-II route constants are quoted with their route scopes.
5. **Scope clarifications.** All no-edge-to-gap statements concern the pure spectral-gap predicate (`GAP_H`, `SPECTRAL_GAP`, `GAP_TARGET`) only; per Smith's clause map, `(I2)` enters `thm:main(d)` only through `(FT)`, `main-gap(c)` and the coordinate-direction part of `(d)` use `hyp:terminal` only, while `main-gap(a),(b)` and the rest of `(d)` use `(SD),(LF),(FT),(CAL)` and hence `(I2)`. The consumer F3 statement is conditional on `BAL`, `R47` and the `(I2)` increment-birth input (only the graph edge `F3 <- I2` and finite channel algebra are proved unconditionally). `B_ex`/`EXIST_AXIOMATIC_SU2` is the prior corrected existence-graph bundle convention (existence + Wightman reconstruction), not Smith `thm:main` Existence alone.

**Bottom line.** The `(I2)` increment-birth input is load-bearing for Ward/F3, scalar and frame E1, Wightman reconstruction, the prior corrected existence-graph bundle (`B_ex`/`EXIST_AXIOMATIC_SU2`, not Smith `thm:main` Existence alone) and `CLAY_SU2` - conditionally on the other open leaves - and is provably not an ancestor of the Smith E seed, the pure spectral-gap predicate (`GAP_H`, `SPECTRAL_GAP`, `GAP_TARGET`), `(H2)`/`(H1)`/`BP_loc`, or the UV-OS base. Smith `thm:main-gap(a),(b)` and the rest of `(d)` do depend on `(I2)` via `(FT),(CAL)`, while `thm:main-gap(c)`, coordinate-direction `(d)`, translates at rate `m/2`, and `(e)` do not, and `(I2)` enters `thm:main(d)` only. The actual 4D SU(2) Wilson leaf remains **open** with exact minimal missing lemma `ROPE-SUB`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
