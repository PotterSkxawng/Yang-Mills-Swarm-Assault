# The I2 Stress-Tensor Leaf in the SU(2) Wilson Consumer Proof Graph: Exact Constants, Cuts, and Missing Hypotheses

**Scope.** Four-dimensional SU(2) Wilson lattice gauge theory in the continuum/RG setting. This note is a consumer bridge card: it maps the increment-birth/Ward input `(I2)` (the "I2 stress-tensor leaf") to the Smith E seed, the spectral and QFT-content mass gap, and the `(H2)`/`(H1)`/`BP_loc` targets, with exact constants, cut/bundle tables, and every missing hypothesis named. It proves or refutes no actual-Wilson estimate. All actual 4D SU(2) Wilson targets remain open.

## 1. The frozen input

Let `G=SU(2)` in the fundamental representation, `L>=2` fixed, `h>=h_F` fixed, `a=L^{-N}`, `s_j=aL^j`, `0<=j<N`. Let `F_pi` be a frame-list probe with profile `chi`, and let `D_j=I_j(V_j)-(T_j I_j)(V_{j+1})` be the increment of the Ward high-chain source (`I_j=I_j(V_j)`, conditional expectation `Q_j` from level `j` to `j+1`).

**Input `(I2) = (IB)`** (Smith, Proposition 8.35, `sec07.tex:2098-2109`). Assume `(SD)`, `(LF)`, `h>=h_F`. There exist a fixed `eta in (0,1)` and, for every probe `pi`, a finite constant `C_{pi,eta}` such that for every `chi` and every `0<=j<N`,

    |Cov_{mu_a}(F_pi, D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_inf .

**Uniformity.** `C_{pi,eta}` may depend on the fixed structural data `G, rho, L, h`, on the probe `pi`, on `eta`, and on the fixed dictionary (Smith `sec07.tex:35-37`; probe-indexed Schwartz seminorm `sec07.tex:1943,2011`). It is uniform **only in `j`, `N` (cutoff) and lattice volume**, with all of `G,rho,L,h,pi,eta,dictionary` fixed. `L` is a fixed structural parameter, not a uniformity variable. Earlier draft wording claiming uniformity in `L` is retracted.

**Equivalent residual-OPE form** (Remark 8.36, `sec07.tex:2430-2469`). After exact identification and subtraction of the dimension-`<=5` channels `K_j`, a bound

    |connected pairing of a^4 sum_x chi(ax) a^{-7} R_nu(x) with the probe| <= C_pi a^{-sigma} (1+log(1/a))^Q,

uniform in cutoff/volume/member and with `sigma<2` and finite `Q`, implies `(IB)`. The threshold is exact: `sigma<2` gives `gamma=1+eta>1`; `sigma=2` is critical. The `R_nu`-frame OPE dictionary is not proved in the source (the available dictionary is not closed under `R_nu`), so the exact failing lemma is **ROPE-SUB**: the residual `R_nu`-frame OPE with exact coincident subtraction through dimension `<=5` plus the weighted density floor.

## 2. Consumer bridge: required and forbidden edges

On the audited 61-node consumer graph (26 roots, 35 derived, acyclic), exactly **11** targets depend on `I2`:

| Target | Base frontier | C14-refined frontier | I2 role |
|---|---|---|---|
| Ward/stress tensor (`STRESS_WARD`, `F3`) | `{BAL, R47, I2}` | `{BAL, R47, I1_EXT, OPE_EXT, SUB, FLOOR}` | required (single-node cut) |
| Scalar covariance/E1/reconstruction (`EUCL_SCALAR`, `E1_SCALAR`, `RECON`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`, `JOINT_SPEC`, `MASS_GAP_QFTCONTENT`) | `{BAL, R47, E, I2}` | `{BAL, R47, E, I1_EXT, OPE_EXT, SUB, FLOOR}` | required together with E |
| Frame E1 (`E1_FRAME`) | `{BAL, R47, E, I2, SD_FRAME, WARD_FRAME, AN_FRAME}` | + four refinement roots replacing I2 | required with E and three frame inputs |
| All-field Wightman (`WIGHTMAN_ALL`) | above + `SHARP_TIME` | same replacement | required with E, frames, sharp-time |

The refinement substitutes the four-root sufficient route `{I1_EXT, OPE_EXT, SUB, FLOOR}` for `I2`, adding exactly three open leaves to each of the 11 frontiers; the other 24 nodes are unchanged. Supplying all roots except `I2` derives none of the 11 targets and derives every other target.

**Certified non-edges.** `I2` is **not** an ancestor of:

- the Smith E seed `E+`: frontier `{E_WILSON}`, with alternative routes `{P_BOX, M2_TRAJ}` (tuned-box), `{FVC_WILSON}`, `{IT_T, G_ZERO_FLUX, FG_FLUX}`;
- the pure spectral mass gap (`GAP_H`, `SPECTRAL_GAP`, `FVC_DYADIC`, `GAP_VIA_*`): frontier `{BAL, R47, E}`;
- `(H2)_diag`, `(H1)`, `BP_loc`, and the Wall-II gap: `DIAG_BP` frontier `{H1, H2_DIAG}`, `WALL2_GAP` frontier `{H1, H2_DIAG, DEF44, Z_AC}`;
- E4 coordinate clustering, the OPE word (`{BAL, R47, I1}`), or the OS base (`{BAL, R47}`).

The primary-source lock is the "what each statement rests on" remark (Smith `sec01.tex:241-291`): `(I2)` is used only through Condition `(FT)` and enters Theorem 1.1(d); the spectral-gap/coordinate-clustering part of Theorem 1.2(c) uses only the terminal hypothesis `E`; Theorem 1.2(a),(b) and the remaining parts use `hyp:terminal` together with `(SD),(LF),(FT),(CAL)`, hence `(I2)`. Also `I1` is never an ancestor of Ward/F3/E1/Wightman/QFT-content/gap, and `E` is not an ancestor of the OS base, trajectory, OPE word or Ward/stress tensor.

## 3. Cuts and bundles

- **Ward/F3/reconstruction hypergraph (minimal sufficient proof bundles, i.e. one choice per OR-alternative):** `F3` has 2 bundles (`{I2_DIRECT}` and `{I1_EXT,OPE_EXT,SUB,FLOOR}`); `CLUSTER` has 2 (`{E_HYP}`, `{E_SEED}`); `SCALAR_E1` and `SCALAR_RECON` have 4 (minimum size 2); `FRAME_E1` has 4 (minimum size 5: one E alternative × one I2 alternative × `{SD2, WFRAME, ANFRAME}`); `FRAME_E1_ALL` has 4 (minimum size 6, adding `LIST_EXT`). Every scalar/frame bundle contains an I2 alternative; the base OPE leaf `I1` appears in none.
- **Blocking (hitting) cuts** are a different convention: `F3` has 4 minimal blocking cuts of size 2 (`{I2_DIRECT, x}` with `x` a refinement root); `FRAME_E1` has 8 minimal blocking cuts, minimum size 1 (`{SD2}`, `{WFRAME}`, `{ANFRAME}`, `{E_HYP,E_SEED}`, and four `{I2_DIRECT, x}`).
- **Repaired existence/Clay graph:** `B_ex = {BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` (size 8) is the unique minimal bundle for both existence and Clay, with 8 singleton cuts; joining all-G adds `ALL_G_LIFT` (size 9, 9 cuts). Treating the Balaban package as printed-accepted removes `BALABAN_B1_B3` (size 7, 7 cuts; all-G size 8, 8 cuts). Because `E_WILSON` lies in `B_ex`, the pure gap conjunct adds no independent leaf once Wightman existence is required.
- **Pure-predicate gap target:** 7 minimal bundles `G1..G7` of sizes `1,2,3,3,3,4,5`: `{E_WILSON}`; `{H2_DIAG_IR, DEF44_LIMIT, REG_AC}`; `{BP_LOC_WILSON_TUNING, DEF44_LIMIT, REG_AC}`; `{CUBE_D_ALPHA, DEF44_LIMIT, N_U_RATIO_LOWER}`; `{GS2_W_POSTERIOR_MIXING, H2_W_SUMMABLE, DEF44_LIMIT, REG_AC}`; `{LD_WILSON, SC_GIBBS_WILSON, BP_F_WILSON, DEF44_LIMIT, REG_AC}`; `{H2_DIAG_IR, FT_W}`. There are 18 minimal cut sets, and every cut contains `E_WILSON`. `I2_STRESS` lies in no gap bundle.
- **Older existence bundle counterexample:** the previously proposed 8-leaf bundle `{BALABAN_B1_B3, I1_OPE, I2_STRESS, SP_BRIDGE, E1_O4_COV, E4_CLUSTERING, WIGHTMAN_FIELDS, STRESS_TENSOR}` meets `B_ex` only in `{BALABAN_B1_B3, I2_STRESS}` (size 2), with symmetric difference 12 and Jaccard `2/14=1/7`; it is insufficient because it omits `R47`, `E_WILSON`, and the frame/sharp-time leaves.

## 4. Exact constants

**Channel/weight-6 constants.** Actual weight-6 gauge-invariant dictionary: `dim V6 = 20+270+210 = 500`; exact first-order multiplicity `Hom_{B4}(S_1,V_6)=889` (`36+473+380`), `O(4)=120`, `SO(4)=234`. Ambient `1373` in dimension `780` and bosonic `1048` in dimension `590` are scope-tagged only and not actual. Kernel splits: `1373-889=484=159+325`, `1048-889=159`, `780-500=280=6*15+190`. Minimal subtraction is `{0,4,5}` (`{4,5}` connected); low subtraction space `142=1+21+120` (`141` connected). Order-zero `Hom_{B4}(R^4⊗V_4,V_6)=0`, `Hom(...,V_5)=53`; `Hom(S_1,1)=3`, `Hom(S_1,V_4)=40`, `Hom(S_1,V_5)=0`.

Exact per-channel exponent: `sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta)`, with a critical logarithm iff `m+d=w+kappa`. Per-step tolerance `kappa+eta <= m+d-5+theta`. After exact `{0,4,5}` subtraction, the full parity-truncated Ward source (`m=0,1,2`) has `sigma_fixed(kappa,theta)=max(1,kappa)-theta`; at `theta=0`, `sigma_fixed(kappa)=max(1,kappa)`, threshold `kappa<2`, and `eta_max=min(1,2-max(1,kappa))`, i.e. `eta in (0,1)` for `0<=kappa<=1` and `eta in (0,2-kappa]` (closed iff net log power `Q<=0`, else open) for `1<kappa<2`.

First-order channels exist at every even weight `d>=6` (explicit nonzero words `tr(A^k)`, `tr(BA^k)` with `A=B=-6` on the constant-curvature witness; `Hom_{B4}(S_1,V_d)>=3`). Therefore removing or subtracting the first-order `d_C=6` channel alone is power-neutral: `sigma_fixed=max(1,kappa)` remains unchanged because `m=1` even channels at `d>=8` supply the baseline `1` and `m=0,d=7` supplies `kappa`. Only cancelling the whole `m=1` Taylor order lowers the raw exponent to `kappa` (critical log only at `kappa=0`), and even then the tolerance and eta-window are unchanged (`m=0,w=7,d=7` has the same tolerance `T=m+d-5=2`; level `T=2` channels are `(m=1,d=6)` and `(m=0,d=7)`, and the next level is `T=4`). Subtraction through `d_C<=5` is load-bearing: unremoved `m=1,d=4` gives `2+kappa`, `m=1,d=0` gives `6+kappa`, `m=0,d=5` gives `2+kappa`.

Exact `d_C=6` count: `sum_{j=0}^{N-1} s_j^{-1} = a^{-1} L(1-a)/(L-1)`, so `beta_N a^2 sum_j s_j^{-1} = beta_N a L(1-a)/(L-1) <= 2 beta_N a` for `L>=2`; equivalently `raw(m=1,w=6,d=6,kappa=0)=raw(m=0,w=7,d=6,kappa=0)=a^{-1}L(1-a)/(L-1) <= 2a^{-1}`. This is `O(beta_N a)`, one power of `a` of margin over what `(FT1)` needs.

**Smith E / mass gap constants.** Source-faithful seed is one-sided `E+`: exists admissible `l0` and `K>=1` with `D_N(h;l0)<=2/137` for all `N>=K`. The two-sided condition `E+-: |D_N(l0)|<=2/137` is strictly stronger (`E+-=>E+`, but `E+` does not imply `E+-`; witness `G_r=-1/15`, `D_r=-1`). Constants: `2/137`; `C_*=1708/25`; `q=C_*·2/137=3416/3425`; `1-q=9/3425`; `1/C_*-2/137=9/233996`; `delta_1<=6832/469225<2/137`; `3/274+1/274=2/137`; `26311/10^7 < log(3425/3416) < 26312/10^7` (`log(3425/3416)=0.002631195787865...`). Sharpened optimal transfer: `C_opt in (681822091741/10^10, 681822091742/10^10)`, `q_opt=(2/137)C_opt in (995360717870137/10^15, 995360717870138/10^15)`, `465007/10^8 < -log q_opt < 465008/10^8`, hence under `E+`

    gap >= l0^{-1} log(1/q_opt) > 93/(20000 l0) = 0.00465/l0,

with `93/20000 > 29/6250 > 23/5000 > log(3425/3416)`. The inherited `C_*=1708/25` bound `>0.00263119578/l0` is valid but suboptimal. Inverse thresholds: `s_opt in (14658165750861829/10^18, 14658165750861830/10^18)`; `s_{93/20000} in [14598541131/10^12, 3649635283/250000000000]`, with slack `>9/10^10` above `2/137`; `s_{1/100}<2/137<s_{23/5000}<s_{93/20000}<s_opt`.

Tuned-box route: `c=1/8192`, `Phi_*(c)=2.7942523523224949e-5` (more than a factor 522.4 below `2/137`), `x_*=0.0027115718183`, `R_*=5.17079056`, `j=11`, `u=32/63`; conditional on the tuned-box hypothesis, exact side/trajectory matching, MAC(2), and the named Smith inputs. Absolute floor: `Delta >= L/t0`, `L=(1/2)log(63/32)=0.338699411795903`; finite-`R` floors `g(20)=0.252686009318 < g(64)=0.311823395446 < g(128)=0.325261403622`; `C_*·1870/4096=31.191015625`.

**Wall-II (`(H2)_diag`/`BP_loc`) constants.** `varpi=min(1/2,1/C_A)/Gamma`; baseline `m_* = 16 varpi/(625 e^2 ell)`; improved `m_*^{imp} = varpi/(16 e^2 ell)` only when `n_k -> infinity`, with ratio `m_*^{imp}/m_* = 625/256 = 2.44140625`; `q_n=(2+1/n)^4 in (16,625/16]`, `q_2=625/16`, `q_1=81`. Cross-route constant comparison at equal scale `ell0=ell`: `93/(20000 ell) > 1/(32 e^2 ell) >= m_*^{imp} > m_*` (using `e^2>7`); comparison of constants is not a logical implication. Restricted actual-Wilson H2/BP_loc cards: at zero coupling, sharp `lambda_*(n;0)=1+2/n` (`2,5/3,3/2,5/4,9/8` at `n=2,3,4,8,16`), attained by `Re Tr U_p`, with anchor count `n^3(n+2)`, four-corner count `(n+1)^2 n^2`, overcount `n^2`, and gap `1/n^2`; for every positive coupling `lambda_*(n;beta_W)<1+2/n`, so `BP_loc(n,1+2/n)` and `BP(n,1+2/n)` fail. Small-coupling restricted results: `C_A'=(n'+1)/(n'+2)<1`, `C_B'=3/2`, single-link `3/(16n')`. Full-space H2 uses the four-block decomposition `A'^{perp}=W (+) K_g`: coupled Schur criterion `L_KK-C_A^{-1}I>=0` and `C_B^{-1}T_c|_W <= L_WW-L_WK(L_KK-C_A^{-1}I)^{-1}L_KW`; exact necessary `K_g` floor `C_A>=1/lambda_min(L_KK)`, true threshold `1/lambda_min(S)` with `S=L_KK-B^T A_WW^{-1}B` and ordering `lambda_min^{perp}<=lambda_min(S)<=lambda_min(L_KK)` (reciprocals reversed); `1/lambda_min^{perp}` is an upper estimate, not a lower bound. Weak/small-coupling `K_g` floors `(n'/(n'-1))^3=8,27/8,64/27` and `1+3 beta_W^2/(8n')+O(beta_W^4)` carry a pending reconciliation notice. Model-class constants: `63/64` at `m=1/4`, `15/16` boundary; the larger `127/128` and `511/512` values are withdrawn (differences `7/128`, `31/512` from `15/16`); separators `c_b=(1-b^{-2})^2/4` give `9/64<225/1024<3969/16384<1/4`, ceilings `9/16,225/256,3969/4096`. Exact missing actual-Wilson H2 input: quantitative volume-uniform finite-beta isotropic plane-(1,4) plaquette curvature coupling on non-path columns carrying hidden winding modes, equivalently uniform dyadic-tower `(H2)_diag(C_A,Gamma)` including every intermediate non-Wilson law with the four-block Schur system uniform. Non-edges: there is no C14/I2 path to E/H2/mass gap; `E=>(H2)_diag`, `UPT=>H2`, `(R_p)=>(H2)_diag`, and `E=>mass gap via H2` are rejected; `(H2)_diag+BP_loc=/=>E` and `E+FVC+(H1)+RP+BP_loc(n',1)=/>(H2)_diag` in constrained pure-link classes.

**Frame/contact constants.** `dim Hom_{B4}(Lambda^2,End(V19))=10=3+5+1+1`; frame contact strata have dims `(3,6,7,10)` and codims `(7,4,3,0)`; actual stress/frame branches are `N=0` (codim 7) or `N=W` (codim 3).

## 5. Corrections propagated to consumer cards

1. **Weight-6/channel card.** Earlier statements that a nonzero first-order `d_C=6` channel forces `sigma=1, kappa<1`, and that its vanishing would remove that margin, are stale. The authoritative Taylor-order calculation gives `sigma_fixed(kappa,theta)=max(1,kappa)-theta`, threshold `kappa<2`, `eta_max=min(1,2-max(1,kappa))`; `d_C=6` removal alone is power-neutral; only whole `m=1` cancellation lowers the raw exponent to `kappa` (tolerance and eta-window remain `2` and `kappa<2`); subtraction through `d_C<=5` is load-bearing. The correct kill test is cancellation/subtraction of the entire first-order `m=1` order (all even `d>=6`), not `d_C=6` alone; a dimension count over `B4`/`O(4)` never proves the actual Wilson dynamical coefficient vanishes.
2. **Uniformity.** `C_{pi,eta}` depends on fixed `G,rho,L,h,pi,eta,dictionary`; uniform only in `j,N,volume`; no `L`-uniformity claim.
3. **H2.** The two-block compression identity is refuted; use the four-block `W (+) K_g` Schur criterion. Physically H2 lives on `A'`; full-space H2 needs the coupled `W`-block condition.
4. **E seed.** Use the source-faithful one-sided `E+`; do not call the two-sided `E+-` the Smith seed.
5. **Gap constant.** Quote `93/(20000 l0)` as the sharpest accepted conditional lower bound under `E+`; `C_*=1708/25` is valid but weaker.
6. **Bundle tables.** Use the repaired 8-leaf `B_ex` for QFT-content existence/Clay and the 7 pure-predicate bundles `G1..G7` for the gap predicate; do not use the older 8-leaf existence bundle as a QFT-content bundle table.
7. **Frame cuts.** Every `FRAME_E1` cut includes one I2 alternative (minimum cardinality 5); all-frame lists add `LIST_EXT` (minimum 6).
8. **Withdrawn upgrade.** The optional `sigma=0` upgrade via `d_C=6` vanishing (`H_VANISH_D6`/`CHANNEL_IB_SIGMA0`) is withdrawn; `m=0,w=7,d=7` keeps the tolerance at `2`.
9. **Scope notes.** For actual Wilson, `(H1)` on all tori is open; `FT` (the frame-transport condition derived from `(IB)`) is distinct from the Wall-II gap leaf `FT_W`; formal-companion/Lean caveats (extra `hid`/`hMzU` inputs, 19 Ward-data hypotheses, probe lists without derivative fields) and a printed weight-6 double-count sentence in the source are recorded as source-fidelity flags, not as closure or refutation of the actual-Wilson input.

## 6. Verification

The bridge card, cut/bundle tables, exact rational/logarithmic comparisons, source-line locks and corruption controls are certified by a deterministic pure-standard-library Python checker: 226 checks pass, 0 fail (including 8 corruption controls: stale-token injection, cycle insertion, open-premise `PROVED` inflation, wrong weight-6 multiplicity, `B_ex` missing I2, gap cut without `E_WILSON`, wrong gap constant, and `kappa<1` rejection). Logarithmic constants are enclosed by rigorous rational series bounds (`log(3425/3416)` in `(26311/10^7,26312/10^7)`, `-log q_opt` in `(465007/10^8,465008/10^10)` via consistent `C_opt`/`q_opt` brackets, `log(63/32)/2` in `(0.3386994,0.3386995)`). No actual-Wilson estimate is certified beyond the cited source structure and exact finite algebra.

**Source locators:** Smith manuscript (Zenodo 24094979, CC-BY-4.0), `sec01.tex:241-291`, `sec07.tex:35-37,1943,2011,2046-2073,2098-2109,2430-2469,2690-2737`. **Status:** all actual 4D SU(2) Wilson inputs and conclusions remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
