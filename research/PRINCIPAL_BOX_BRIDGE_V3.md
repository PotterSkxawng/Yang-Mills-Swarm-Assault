# Principal-box consumer bridge v3: parameter-aligned DAG, fibre-regularity threshold, single-small-time ray frontier, and machine-edge errata

## Integrator card

- **Campaign / role:** Principal-box limit campaign - Bridge/Consumer 1 (B1).
- **Exact claims and labels:**
  - **Parameter-typed consumer bridge DAG v3** (102 nodes, 42 AND-hyperedges; witness-sensitive nodes indexed by one shared witness box `x`; acyclicity, no back-edge, consumer-route separation, exact inclusion-minimal frontiers, complete accepted-result coverage): `PROVED` finite graph/parameter algebra.
  - **Machine-edge errata E-B1-1..E-B1-6** (unguarded Schatten exponent, unindexed witness boxes, orphaned repaired ray action input, isolated propagation and block-spin nodes, ambiguous coarse-operator kernel node, ray-to-full Smith identification): `PROVED` formalization defects, with exact counterexamples for the two semantic gaps (abstract positive coarse-operator/trace families, not actual 4D Wilson): `COUNTEREXAMPLE` abstract class + `ERRATUM`.
  - **Fibre-kernel regularity threshold corollary (Theorem B1-REG):** on a floor-compatible ray with `T_0=N_0 s in N`, a uniform `C^m` bound on the fibre/OS kernel on the `D_fib`-dimensional boundary fibre space with `m > D_fib/(sN_0)=72 L^3 T_0^2` (fine-boundary placement) or `m > 72 r T_0^2` (memory-`r` placement) yields the guarded Schatten feed and, with `(F0)^fib` and `X_inf(s)<c`, the ray single-box margin: `PROVED` conditional corollary with exact constant.
  - **Single-small-time tightness refinement (Theorem B1-SMALL):** the repaired `(ALIM-mod-C)` ray route needs uniform tightness only at one `a in (0,s)` (not all `t>0`) for the single-box feed at `s`: `PROVED-CONDITIONAL`, sharpening the accepted all-time ray theorem for the consumer use.
  - **Exact constant re-audit** (`c`, `delta`, `a_*`, `2/137`, `C_*`, `Phi_*`, `Phi_MAC`, rates, pinning margins, 2D threshold brackets, finite-abelian memory ceilings): `PROVED` exact `Fraction`/`Decimal` enclosures.
- **Scope:** all new statements are exact finite graph/parameter algebra, exact rational/Decimal arithmetic, abstract positive-operator counterexamples, or conditional consumer bridges. **Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, canonical `H^(s)` gap, `(H2)`, the mass gap and Clay remain `OPEN`.** No 2D, finite-group, abstract-spectrum or conditional result is presented as an actual-Wilson proof.
- **Authoritative constants (independently recomputed):** `c=1/8192=2^{-13}=1.220703125e-4`; `delta=e^c-1=1.220777633837710765e-4`; `a_*=log(1/delta)=9.010852311502157306`; `log(3/delta)=10.109464600170267`; `2/137=0.0145985401459854`; `C_*=1708/25=68.32`; `C_*(2/137)=3416/3425`; `log(3425/3416)=0.00263119578786518`; `Phi_*(c)=2.7942523523224948e-5`; `R(c)=6.261158339362721`; `p_8=(32/63)^8/64=6.923017938763898e-5` with `R(p_8)=7.396678162178028`; `p_15=(32/63)^{15/2}/64=9.713835453504166e-5` with `R(p_15)=6.718645832520724`; `x_*=0.002711571818314235`; `Phi_MAC(c)=2.301490971685012e-4`; `x_crit=9.544279026589619e-4`; `s*_Z2=2.122598915422101`; `s*_SU2=2.122598950805487`; `s*_U1=3.1151243140623345`; `X_cont(1, SU(2))=0.1312113559673722`; `X_cont(1, U(1))=0.5724683839469007`; regularity threshold `72 L^3 T_0^2` (samples 576, 2304, 5184 for `L=2,T_0=1,2,3`; memory-`r` `72 r T_0^2`); fibre memory ceilings 4D Z2 `131072` vs `8`, ratio `16384`, `r>=6`; 2+1D Z2 `32` vs `4`, `r>=3`.
- **Files:** `REPORT.md` (this note); `checks.py` -> `checks.log` (**70 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, reads no files); `bridge_dag_v3.json` (102 nodes, 42 hyperedges, frontiers, coverage map, constants, v2 defect list); `missing_hypotheses_v3.json` (every open actual-Wilson leaf and named quoted/restriction leaf); `bridge_constants_v3.json` (certified constants and regularity samples).
- **One-line public summary:** A parameter-aligned v3 consumer bridge from principal-box limits to the mass-gap route, with exact constants, every missing hypothesis named, a sharp fibre-kernel regularity threshold, a single-small-time ray frontier, and exact counterexamples fixing two machine-graph defects.
- **Opening exploited:** the accepted final-state claims and errata of the preceding principal-box wave (unbounded-time propagation, shortest `(CTL)` chain, fibre/OS blocked operator, repaired `(ALIM-mod-C)` ray route, regularity-Schatten hierarchy, floor arithmetic, margin-rate bridge), plus the preceding machine-readable bridge DAG v2 and consumer contract v2.
- **Ledger item moved:** the principal-box consumer-bridge ledger item is upgraded from a 71-node untyped DAG v2 (with an unguarded Schatten edge, unindexed witness boxes, an orphaned ALIM input and an unnamed ray-to-full hypothesis) to an audited, parameter-aligned 102-node DAG v3 with exact minimal frontiers, two new quantitative bridge corollaries (regularity threshold `72 L^3 T_0^2`, single-small-time tightness) and two exact counterexamples; no actual-Wilson input is closed.

---

## 0. Verdict at a glance

1. **The consumer bridge is repaired, not just restated (`PROVED` graph/parameter algebra).** DAG v3 has 102 nodes and 42 hyperedges, is acyclic, preserves every consumer separation and exact minimal frontier, and connects all accepted preceding-wave results. All 70 checks pass. Parameter-aligned edges consume one shared witness box `x`; existential closure edges forget `x` only at explicit global nodes. This removes the unindexed-witness ambiguity of DAG v2.
2. **Two v2 machine edges are unsound as encoded; exact witnesses are supplied.**
   - *Unguarded Schatten edge:* v2 listed `SCH_p` as "exists `p>0`" and derived ray `(B_tun)`; the single-box feed at the witness box `s` requires `0<p<sN_0` and the fibre/OS operator. Counterexample (abstract positive coarse-operator family, `s=N_0=1`): limit eigenvalues `r_{inf,j}=10^{-5}2^{-j}` plus `K` extra eigenvalues `1/K` give Hilbert-Schmidt difference squared `1/K -> 0`, uniform Schatten-2 norm (so `p=2` works unguarded), and `X_inf(1)=log(1+2*10^{-5})<c`, yet `X_{N_K}(1)>=log 2>c` at the witness box. Guarded DAG v3 restores the feed.
   - *Unaligned witness edge:* v2 derived the gap floor from `(CTL)_s` and `(B_tun)` without enforcing the same `s`. One excited level `E_{N,1}=1+1/N -> 1` has `(CTL)` at every box, `(B_tun)` at `s=15` (`e^{-15}<delta`), but at `s=1` the limit trace is `log(1+e^{-1})=0.313>c` and the gap floor `E>=a_*/1=9.01` fails. DAG v3 indexes witness nodes by `@x` and structurally requires the same witness in the gap-floor edge.
3. **Repaired ray action input is no longer orphaned (`PROVED-CONDITIONAL`).** `(ALIM-mod-C)` appeared as an isolated open leaf in v2 with no edge. DAG v3 connects it by the accepted repaired partition/fibre-level theorem: `(ALIM-mod-C)` gives integer-time blocked trace convergence; adding uniform tightness at one `a in (0,s)` gives trace convergence at the witness box `s` by Muntz-Laplace (Theorem B1-SMALL); with `X_inf(s)<c` this feeds the ray margin. Only all-`t` `(U)_ray` feeds the all-time ray `CTL`/`RG-LIM` node.
4. **New exact regularity threshold (Theorem B1-REG, `PROVED` conditional).** On the fine boundary fibre space of the block-`L` coarse torus at spacing `1/N_0`, `D_fib=9(2L T_0)^3=72 L^3 T_0^3` real dimensions (`T_0=N_0 s in N`, SU(2) link dimension 3, `3(2LT_0)^3` spatial links). The regularity-Schatten theorem gives a uniform Schatten-`p` bound for `p>D_fib/m`; choosing `p<sN_0` requires `m>D_fib/(sN_0)=72 L^3 T_0^2`. For memory-`r` coarse-slice boundary space `D_r=72 r T_0^3`, giving `m>72 r T_0^2`. The threshold is finite at each fixed box but grows as `L^3 T_0^2`, so no single finite derivative order is uniform over all torus sizes; this is consistent with (and does not contradict) the accepted finite-order barrier families.
5. **Exact minimal frontiers (all antichains, machine-checked).** They are listed in section 3. The three full-sequence routes to `(B_tun)` remain `{limsup<c}`, `{U_(0,1), I, X_cont<c}`, `{U_all, unbounded-time convergence, X_cont<c}`. The six routes to Smith `E` combine those with pinning/Smith-Wilson, or use one of three ray routes (ALIM, guarded Schatten, fibre regularity) plus the named ray-to-full identification and the floor-compatibility restriction. The block-averaging route frontier is the disjoint `{H1 Cor.166, (H2)_diag, Def.-44 limit, regularity}`; no principal-box node feeds it and no block-averaging/existence node feeds back into any principal-box leaf.
6. **Every missing hypothesis is named and classified.** Sixteen witness-typed open leaves, one global all-box leaf, nine named quoted/restriction leaves, and independent block-averaging/existence roots are catalogued in `missing_hypotheses_v3.json` and section 4. Actual 4D SU(2) Wilson targets remain `OPEN`.

---

## 1. Setting and inherited exact dictionary

Fix `s>0`, lattice spacing `a_N=1/N`, `T_N=floor(N s)`, `s_N=T_N/N -> s`, spatial lattice torus side `2T_N`, and principal-tuned coupling `beta_N`. Let `R_{N,s}=T_{N,s}/||T_{N,s}||` be the normalized positive trace-class Wilson transfer operator on gauge-invariant spatial wavefunctions with centre decomposition `e in Z_2^3`, excited levels `E_{e,j}^{(N,s)}=-N log r_{e,j}^{(N,s)}`, and ordered indices `j>=j_e` (`j_0=1` neutral, `j_e=0` for `e!=0`). Define
`L_{e,N}^{(s)}(t)=sum_{j>=j_e} e^{-tE_{e,j}^{(N,s)}}`, `theta_N(s)=sum_e L_{e,N}^{(s)}(s_N)`, `X_N(s)=log(1+theta_N(s))`.
These are exact finite-`N` identities (`PROVED`). The threshold is `c=1/8192=2^{-13}`, `delta=e^c-1`, and `X_N(s)<=c iff theta_N(s)<=delta`. Targets:
- `(CTL)_s`: every sector trace converges for every `t>0`; `(P)_s`: ordered finite spectral convergence / no escape; `(FV-LIM)`: `(CTL)_s` plus infinite atoms at the cubic box; `(RG-LIM)`: fixed-coarse exact coarse actions along rays `N_K=L^K N_0` (`L>=2`, `N_0 s in N`); `(B_tun)`: `exists s>0,N_0 all N>=N_0: X_N(s)<=c`; Smith `E`: `exists ell_0,K all N>=K: D_N(h;ell_0)<=2/137`.

Inherited accepted results used as black boxes (each labelled by its own source and not reproved as Wilson analysis here):
- finite dictionary and Laplace reconstruction; single-time trichotomy; gap floor `E_(k)>=log(k/delta)/s`; margin-rate inversion `R(x)=log(1/(C_* Phi_*(x)))` and inverse `x_m`; sensitivity `R(x)-R(c)>=1857(c^2-x^2)/(ell_0 Phi_*(c))`; strict-margin gap floor `E_(k)>=log(k/(e^x-1))/s`.
- unbounded-time propagation: `(U)_a` plus convergence on any unbounded `S subset (a,infty)` gives convergence on `(a,infty)`; shortest chain `(CTL)_{s,e} <=> (I)_{s,e} AND (U)_{s,e,(0,1)}`.
- fibre/OS blocked operator `T^fibre_{A,L}=T_A(L Lambda_s)^L` on the fine boundary space; naive coarse spatial-link operator refuted in `d>=2`; Schatten identity `||R^fib_{K,e}||_p^p=delta_{e,0}+L_{e,N_K}(s)(p/N_0)` and `(SCH_p)^fib <=> (U)_ray`.
- repaired `(ALIM-mod-C)` partition/fibre ray theorem: integer-time blocked traces converge; plus `(U)_ray` gives all-`t` ray `(CTL)_s` with real-analytic limit.
- regularity-Schatten hierarchy: uniform `C^m` kernel bounds on a compact `D`-manifold imply uniform Schatten-`p` bounds for `p>D/m`; uniform `C^infty` gives all `p>0`; fixed-tube analyticity implies `C^infty`; finite-order 2D gauge-action barriers have exact threshold `t_U=1/(m+1)`.
- floor arithmetic: `T_{LN}=L T_N iff {Ns}<1/L`; all-`K` exact ray iff `N_0 s in N`; fixed-`L` eventual exactness iff reduced denominator of `{N_0 s}` is `L`-smooth; cumulative defect `D_K=floor(L^K{N_0 s})`.

---

## 2. DAG v3 and audit of the v2 machine edges

The machine graph is generated and checked in `checks.py` sections B-C. Node kinds: closed `PROVED` results, witness-typed open leaves (`@x`), witness-typed derived nodes (`@x`), global open/named roots, and global derived consumers. Edge modes: `x` (all witness-sensitive premises share the same witness variable `x`; global closed lemmas allowed), `exists` (exactly one witness-typed derived premise closes to a global node), and global (all premises global).

### 2.1 Six v2 machine-edge defects and their v3 repairs

| ID | v2 machine defect | v3 repair | Evidence |
|---|---|---|---|
| E-B1-1 | `SCH_p` encoded only "exists `p>0`"; edge to ray `(B_tun)` omitted `p<sN_0` and fibre/OS placement (the v2 prose mentioned the guard only parenthetically). | Split `SCH_p_GUARD` (guarded `0<p<sN_0` fibre Schatten bound), `F0_FIB` (fibre kernel/HS convergence), `REG_Cm_FIB`; guarded edge E07x/E08x/E09x; fibre-operator node `FIBRE_OP`. | checks B1-B4; DAG check C17 |
| E-B1-2 | Edges combining `CTL_s`, `BTUN`, `GAP_FLOOR` had no witness index; unaligned reading is unsound. | Witness-sensitive nodes carry `@x`; aligned edges E01x, E04x, E11x, E12x, E13x, E14x, E15x, E16x require one shared `x`; only explicit `exists` edges EG1-EG7 forget `x`. | checks B5-B6, C1, C2 |
| E-B1-3 | `ALIM_MOD_C` was an isolated open leaf in v2 with no incident edge; the accepted repaired ray theorem was absent. | E06x connects `{ALIM_MOD_C, U_RAY_LT_S, FLOOR_N0s} -> RAY_TRACE_AT@x`; E15x connects the all-time route to `RAY_CTL_ALLT@x`; C13 checks non-orphan status. | checks C13, E2 |
| E-B1-4 | `CTL_s`, `P_s`, `FV_LIM_s`, `RG_LIM_s` were root/isolated leaves despite accepted propagation and block-spin theorems. | `CTL_s@x` derived by E01x (shortest chain) and E02x (unbounded-time); `FV_LIM_AT@x` from `CTL_s@x+P_s@x`; `RG_LIM_RAY_AT@x` from ray `CTL`; `P_s` appears in the `FV_LIM` frontier. | checks C9, C14 |
| E-B1-5 | `KERNEL_HS` described coarse "kernel/action convergence giving Hilbert-Schmidt convergence" after the coarse spatial-link operator was refuted in `d>=2`. | Replaced by `F0_FIB` on the fibre/OS operator; `FIBRE_OP` and `NEW_FIBRE_REF` record the exact obstruction (`131072>8`; recurrence order `11>4`) and `RG_LIM_RAY` uses the fibre reformulation. | checks A12, C6, C7, C8 |
| E-B1-6 | `BTUN_RAY + MAC_PINNING + SMITH_WILSON_MATCH -> SMITH_E` did not name the ray-to-full-sequence identification. | Split full vs ray Smith `E` edges EG8 and EG9; `RAY_FULL_ID` (Smith exact-shooting geometric sequence with fixed odd `L>=13`, or cross-ray uniformity) is required only on ray-specific routes and appears in their frontiers. | checks C15, C16 |

### 2.2 Unguarded-Schatten single-box counterexample (details)

On a coarse torus at spacing `N_0=1` with witness box `s=1` (`T_0=N_0 s=1 in N`, floor-compatible for any `L>=2`), take the normalized positive fibre operators `R_K = 1 \oplus diag(excited)` with excited eigenvalues:
- limit spectrum `r_{inf,j}=eps 2^{-j}` (`j=0,1,...`), `eps=10^{-5}`; sum `L_inf(1)=2 eps=2*10^{-5}`; `X_inf(1)=log(1+2*10^{-5})<c`.
- `K` extra positive eigenvalues equal to `1/K`.

Then:
- Hilbert-Schmidt distance squared is `sum_{extra} (1/K)^2 = 1/K -> 0`; `KERNEL_HS/F0_FIB` holds.
- Uniform Schatten-2 norm satisfies `sum r_{K,j}^2 <= 4 eps^2/3 + 1/K <= C`, so unguarded `SCH_p` holds at `p=2>sN_0=1`.
- At the witness box, `theta_K(1)=2 eps + K(1/K)>=1`, so `X_{N_K}(1)=log(1+theta_K(1))>=log 2>c` for every `K`; the single-box conclusion `X_inf(1)<c => X_{N_K}(1)<c` fails.

This refutes the unguarded **single-box feed at the stated witness box** (the consumer use for Smith `E`/gap floor at that box); it is not claimed as an actual 4D Wilson counterexample, and as a purely existential statement "exists some scale s with ray margin" it is not a refutation because a larger box `t>p/N_0` would still converge. The guarded edge is the exact statement.

### 2.3 Unaligned-witness counterexample (details)

Take one excited level per `N`: `E_{N,1}=1+1/N -> 1` (finite multiplicity, vacuum `1`). Then `(CTL)_s` holds at every box `s>0`; at `s=15`, `theta_inf(15)=e^{-15}=3.06*10^{-7}<delta`, so `(B_tun)` holds at `s=15`; at `s=1`, `theta_inf(1)=e^{-1}`, `X_cont(1)=log(1+e^{-1})=0.31326>c`, and the gap-floor inequality at `s=1`, `E_(1)>=log(1/delta)/1=9.01085`, fails since `E_(1)=1`. Thus the unindexed v2 combination `(CTL)_s + (B_tun) -> gap floor` is unsound; DAG v3 enforces a single witness box in E11x.

---

## 3. v3 derived edges and exact minimal frontiers

### 3.1 Witness-typed schema (`@x`) and derived edges

Derived edges: E01x `{U_0_1, INT_CONV} -> CTL_s`; E02x `{U_TIGHT_ALL, CONV_UNBOUNDED} -> CTL_s`; E03x `{LIMSUP_LT_C} -> BTUN_AT`; E04x `{CTL_s, XCONT_LT_C} -> BTUN_AT`; E05x `{BTUN_AT} -> BTUN_RAY_AT`; E06x `{ALIM_MOD_C, U_RAY_LT_S, FLOOR_N0s} -> RAY_TRACE_AT`; E07x `{F0_FIB, SCH_p_FEED, FLOOR_N0s} -> RAY_TRACE_AT`; E08x `{SCH_p_GUARD} -> SCH_p_FEED`; E09x `{REG_Cm_FIB} -> SCH_p_FEED`; E10x `{RAY_TRACE_AT, XINF_RAY_LT_C} -> BTUN_RAY_AT`; E11x `{CTL_s, BTUN_AT} -> GAP_FLOOR_AT`; E12x `{CTL_s, XCONT_LT_C} -> STRICT_MARGIN_RATE_AT`; E13x `{CTL_s, XCONT_LT_C} -> GAP_FLOOR_STRICT_AT`; E14x `{CTL_s, P_s} -> FV_LIM_AT`; E15x `{ALIM_MOD_C, U_RAY_ALLT, FLOOR_N0s} -> RAY_CTL_ALLT`; E16x `{F0_FIB, U_RAY_ALLT, F4_INJ, FLOOR_N0s} -> RAY_CTL_ALLT`; E17x `{RAY_CTL_ALLT} -> RG_LIM_RAY_AT`.

Global closed-to-consumer edges: EG1-EG7 close each witness derived node existentially to `BTUN`, `BTUN_RAY`, `GAP_FLOOR`, `STRICT_MARGIN_RATE`, `GAP_FLOOR_STRICT`, `FV_LIM`, `RG_LIM_RAY`; EG8 `{BTUN, MAC_PINNING, SMITH_WILSON_MATCH} -> SMITH_E`; EG9 `{BTUN_RAY, MAC_PINNING, SMITH_WILSON_MATCH, RAY_FULL_ID} -> SMITH_E`; EG10-EG25 are the unchanged consumer/existence edges (Smith `E` -> `E4_coord` -> mass-gap route gap, block-averaging route gap, OPE/FT/Ward, OS Hilbert, E1 scalar, scalar Wightman, Clay gap, `X_cont(s)<=c` closure, sensitivity bound).

### 3.2 Exact minimal frontiers (inclusion-minimal antichains)

- **`(B_tun)` full sequence (3 routes):** `{LIMSUP_LT_C}`; `{U_0_1, INT_CONV, XCONT_LT_C}`; `{U_TIGHT_ALL, CONV_UNBOUNDED, XCONT_LT_C}`.
- **`(B_tun)` ray-restricted (6 routes):** the three above, plus `{ALIM_MOD_C, U_RAY_LT_S, FLOOR_N0s, XINF_RAY_LT_C}`; `{F0_FIB, SCH_p_GUARD, FLOOR_N0s, XINF_RAY_LT_C}`; `{F0_FIB, REG_Cm_FIB, FLOOR_N0s, XINF_RAY_LT_C}`.
- **Smith `E` (6 routes):** each of the three full routes union `{MAC_PINNING, SMITH_WILSON_MATCH}`; each of the three ray routes union `{MAC_PINNING, SMITH_WILSON_MATCH, RAY_FULL_ID}`.
- **Mass-gap route gap (6 routes):** each Smith `E` route union `{SMITH_DECAY, SMITH_EXIST_HALF}`.
- **Scalar Wightman (6 routes):** each Smith `E` route union `{I2, BALABAN_B1B3, BETA_B_REMARK47, READINGS_56}`.
- **Block-averaging route gap (1 route):** `{H1_COR166, H2_DIAG, DEF44_LIMIT, REGULARITY}`.
- **Clay gap (7 routes):** each mass-gap-route frontier union `{BALABAN_B1B3, BETA_B_REMARK47, READINGS_56}`, plus the block-averaging route `{H1_COR166, H2_DIAG, DEF44_LIMIT, REGULARITY, BALABAN_B1B3, BETA_B_REMARK47, READINGS_56}`.
- **Gap floor (4 routes):** `{U_0_1, INT_CONV, LIMSUP_LT_C}`; `{U_TIGHT_ALL, CONV_UNBOUNDED, LIMSUP_LT_C}`; `{U_0_1, INT_CONV, XCONT_LT_C}`; `{U_TIGHT_ALL, CONV_UNBOUNDED, XCONT_LT_C}`.
- **Strict-margin rate and strict-margin gap floor (2 routes each):** `{U_0_1, INT_CONV, XCONT_LT_C}`; `{U_TIGHT_ALL, CONV_UNBOUNDED, XCONT_LT_C}`.
- **`(FV-LIM)` (2 routes):** `{U_0_1, INT_CONV, P_s}`; `{U_TIGHT_ALL, CONV_UNBOUNDED, P_s}`.
- **Ray `RG-LIM` (2 routes):** `{ALIM_MOD_C, U_RAY_ALLT, FLOOR_N0s}`; `{F0_FIB, U_RAY_ALLT, F4_INJ, FLOOR_N0s}`.
- **`exists s X_cont(s)<=c` under all-`s` `(CTL)` (3 routes):** `{CTL_ALL_S, LIMSUP_LT_C}`; `{CTL_ALL_S, U_0_1, INT_CONV, XCONT_LT_C}`; `{CTL_ALL_S, U_TIGHT_ALL, CONV_UNBOUNDED, XCONT_LT_C}`.
- **Sensitivity bound:** empty frontier (closed analysis).

Graph checks: 102 nodes, 42 hyperedges, acyclic; every derived node has an incoming edge; no path from any consumer/existence/derived node back into any open principal-box leaf; no principal-box/bridge node reaches the block-averaging route, `(I1)`, `(I2)`, `O4c`/`SI+`/`L10`/continuum/OS; the block-averaging route does not reach Smith `E`/`(B_tun)`/`(CTL)`; O4c does not reach them; `CTL_s@x` alone reaches none of the forbidden leaves; all frontiers are antichains; accepted-result coverage map covers all ten accepted preceding-wave claims plus seed claims.

### 3.3 Theorem B1-REG - fibre-kernel regularity threshold (`PROVED` conditional)

**Statement.** Fix a floor-compatible ray `N_K=L^K N_0`, `T_0=N_0 s in N`, block `L>=2`, and let `R^fib_{K,e}` be the blocked fibre/OS sector operators on the fine boundary space `X^fib` associated with `T_A(L Lambda_s)`. Assume uniform `C^m` bounds on the shifted fibre kernels on `X^fib x X^fib` with `X^fib=SU(2)^{3(2LT_0)^3}`, so `D_fib=3*3(2LT_0)^3=72 L^3 T_0^3`, and assume `(F0)^fib` (fibre kernel/HS convergence). If
`m > D_fib/(s N_0) = 72 L^3 T_0^2`, then there is `p` with `D_fib/m < p < s N_0`; the regularity-Schatten theorem gives a uniform `S_p` bound, i.e. the guarded `SCH_p_GUARD`. Combined with `X_inf(s)<c` this yields ray `(B_tun)` at box `s`. For a memory-`r` boundary space of `r` consecutive coarse spatial slices, `D_r=72 r T_0^3` and the threshold is `m>72 r T_0^2`.

**Proof.** `#links(X^fib)=3(2LT_0)^3`; each SU(2) link is 3-dimensional. The accepted regularity theorem gives `||T_K||_{S_p}^p <= C(D_fib,m,p,X^fib)||K_K||_{C^m}^p` for every `p>D_fib/m`. The interval `(D_fib/m, sN_0)` is nonempty exactly when `D_fib/m < sN_0`, i.e. `m > D_fib/(sN_0)=72L^3T_0^2`. Pick such a `p`; then `||R^fib_{K,e}||_{S_p}^p=delta_{e,0}+L_{e,N_K}^{(s)}(p/N_0)` is uniformly bounded, and the Schatten-tail lemma with `(F0)^fib` gives sector trace convergence at `t=s` because `s>p/N_0`. With `X_inf(s)<c`, `X_{N_K}(s)->X_inf(s)<c`, so ray `(B_tun)` holds. The threshold is finite per fixed box; it grows as `L^3T_0^2`, so all-orders `C^infty` (or fixed-tube analyticity) is needed for uniformity over all boxes. The 2D finite-order barrier families (`t_U=1/(m+1)`) show no fixed finite derivative order gives all-`p` bounds uniformly as `p->0`; they do not contradict the sufficient per-box threshold. ∎

Numerical checks: `D_fib(2,1)=576`, threshold `576` (`m=577` succeeds with sample `p=1153/1154`; `m=576` fails strictness); `D_fib(2,2)=4608`, threshold `2304`; `D_fib(2,3)=10368`, threshold `5184`; `D_fib(3,1)=1944`; memory-`r` congruence at `r=L^3` checked. All exact integer/Fraction checks pass.

### 3.4 Theorem B1-SMALL - single-small-time tightness (`PROVED-CONDITIONAL`)

**Statement.** On a floor-compatible ray with `(ALIM-mod-C)` on the exact coarse actions, fix a target box `s>0`. If `(U)_ray` holds at **one** time `a in (0,s)` (i.e. `sup_K L_{e,N_K}^{(t)}(a)<infty` for every sector `e`), then `L_{e,N_K}^{(t)}(s)->L_{e,infty}(s)` for every sector; with `X_inf(s)<c` this yields ray `(B_tun)` at box `s`. All-`t` `(U)_ray` is needed only for all-`t` ray `(CTL)`/`RG-LIM`.

**Proof.** Accepted Lemma 4.2 of the repaired ray theorem shows `(ALIM-mod-C)` gives convergence of `L_{e,N_K}(M)` for every positive integer `M` (all sectors, twisted). Fix `a in (0,s)`. The Muntz-Laplace theorem (accepted real-variable propagation) states: if `sup_K L_K(a)<infty` and `L_K(k)` converges for every integer `k>a`, then `L_K(t)` converges for every `t>a`. All positive integers converge (Lemma 4.2), and `a<s`, so convergence holds at `t=s`. (In the all-`t` proof of the accepted theorem, `(U)_ray` for all `t>0` gives `sup_K L_K(t_0)<infty` for every `t_0`; for the single target `s`, `t_0=a` suffices.) The limit is finite and the trace margin follows from `X_inf(s)<c`. ∎

This sharpens the frontier leaf from all-`t` `(U)_ray` to `U_RAY_LT_S` for the single-box and Smith/gap consumers, while `U_RAY_ALLT` remains the honest leaf for full ray `(CTL)` and `RG-LIM` (`E15x/E16x`). It also explains why both ray routes have the same shape: guarded Schatten supplies uniform tightness at `a=p/N_0<s` plus HS convergence; ALIM supplies integer-time convergence plus tightness at any `a<s`.

---

## 4. Every missing hypothesis named

**Witness-typed open leaves (actual 4D SU(2) Wilson, at witness box `x`):**
- `U_0_1`: uniform exponential tightness `(U)` on `(0,1)` for all sectors.
- `INT_CONV`: integer-time trace convergence `(I)` for all sectors.
- `U_TIGHT_ALL`: uniform tightness for all `t>0`.
- `CONV_UNBOUNDED`: convergence on some unbounded set of times `S subset (0,infty)`.
- `LIMSUP_LT_C`: `limsup_N X_N(s)<c` (convergence-free finite-`N` margin).
- `XCONT_LT_C`: `X_cont(s)<c` under `(CTL)_s`.
- `P_s`: ordered finite spectral convergence / no escape.
- `U_RAY_LT_S`: ray tightness at one `a in (0,s)`; weaker than all-`t` `(U)_ray`.
- `ALIM_MOD_C`: `(ALIM-mod-C)` on the fixed coarse torus along the ray (uniform range, twisted sectors).
- `F0_FIB`: fibre/OS kernel convergence `(F0)^fib` (implies fibre HS convergence).
- `SCH_p_GUARD`: exists `p` with `0<p<sN_0` and uniform fibre Schatten-`p` bound.
- `REG_Cm_FIB`: uniform `C^m` fibre-kernel bound with `m>72L^3T_0^2` (or memory-`r` `m>72rT_0^2`).
- `XINF_RAY_LT_C`: fibre/coarse limit total trace `X_inf(s)<c` on the ray.
- `F4_INJ`: injectivity / infinitely many positive limit eigenvalues of the limiting fibre operator (for `(P)`).
- `FLOOR_N0s`: floor compatibility `N_0 s in N` (exact all-`K` blocking; generic `s` floor correction is a separate open input).
- `U_RAY_ALLT`: ray uniform tightness for every `t>0` (needed for all-`t` ray `(CTL)`/`RG-LIM`).

**Global actual-Wilson leaf:** `CTL_ALL_S` (`(CTL)_s` for every `s>0`).

**Named quoted/restriction leaves (not proved here):** `MAC_PINNING` (universal MAC(2)/pinning inputs and exact margins `p_8`, `p_15`), `SMITH_WILSON_MATCH` (Smith-Wilson exact identity/admissibility of `ell_0`), `RAY_FULL_ID` (Smith exact-shooting geometric sequence with fixed odd `L>=13`, or cross-ray uniformity), `SMITH_DECAY` (Smith Lemma 10.75, Prop 10.76, Thm 10.18), `SMITH_EXIST_HALF` (Smith existence/nontriviality package), `H1_COR166` (quoted Cor. 166 coarse diagonal block), `BALABAN_B1B3` (printed structural inputs), `BETA_B_REMARK47` (`0<beta_B<=1/7` and Remark 4.7 reading), `READINGS_56` (marked-source readings).

**Independent block-averaging and existence roots (not derived from and not feeding the principal-box bridge):** `H2_DIAG`, `BP_LOC`, `DEF44_LIMIT`, `REGULARITY`; alternative roots `XAVG_BL`, `SDPI_M1M2`; existence/UV/OPE roots `I1`, `I2`, `O4C_L10`, `SI_PLUS`, `L10_LITERAL`.

No conservation is claimed for any leaf: each frontier set is an exact inclusion-minimal conjunction of leaves, with all named restrictions explicit.

---

## 5. Exact checks (`checks.py` -> `checks.log`, 70 PASS / 0 FAIL)

`python3 checks.py` is deterministic pure Python 3 stdlib, reads no files, and writes `checks.log`, `bridge_dag_v3.json`, `missing_hypotheses_v3.json` and `bridge_constants_v3.json`. Sections:
- **A (12 checks):** exact rational/Decimal constants: `c`, `delta`, `a_*`, `log(3/delta)`, `log2>c`, `C_*`, `3416/3425`, threshold rate, `Phi_*(c)`, `R(c)`, `p_8`, `p_15`, rates, root `x_*` and residual, `Phi_MAC(c)`, `x_crit`, `1-e^{-2c}<1/4096`, `log2/c>5678`, 2D `X_cont(1)`/thresholds for SU(2), Z2, U(1), sensitivity algebra, finite-abelian ceilings.
- **B (6 checks):** unguarded-Schatten witness inequalities and the unaligned-witness arithmetic.
- **C (37 checks):** parameter binding, acyclicity/counts, derived-node completeness, open-leaf sets, no-back-edge, block-averaging/existence separation, exact frontier equality for 14 targets, frontier antichains, orphan/connection checks, floor/ray-identification placement, accepted-result coverage map.
- **D (5 checks):** regularity dimension/threshold formula, samples, strict interval, memory-`r` congruence, growth and barrier ordering.
- **E (4 checks):** Schatten guard equivalence, E06x single-small-time premise, ray-route placement of `FLOOR_N0s`/`XINF_RAY_LT_C`, unchanged rate constants.
- **F (1 check):** deterministic artifact writing.

All checks verify exact algebra, certified Decimal brackets, finite graph/parameter properties and abstract-order witnesses; none proves an actual-Wilson analytic estimate.

---

## 6. Scope, labels, credits, reproducibility

- **`PROVED`:** exact constants and brackets; graph acyclicity, parameter binding, consumer separation and minimal-frontier computation; regularity threshold algebra (as a conditional corollary); bounded witness arithmetic; no-back-edge theorems.
- **`PROVED-CONDITIONAL`:** all conditional consumer edges (E01x-E17x, EG1-EG25) with named open leaves; Theorem B1-REG; Theorem B1-SMALL; gap floor, margin rate, Smith `E`, gap, Wightman and Clay steps.
- **`COUNTEREXAMPLE` (abstract or finite-group only):** unguarded-Schatten single-box family (abstract positive coarse-operator family); unaligned-witness family (abstract positive trace family); inherited equality, finite-sampling, all-ray, and 2D finite-order barriers.
- **`OPEN`:** actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, canonical `H^(s)` gap, `(H2)_diag`, `BP_loc`, `SDPI`, mass gap and Clay; explicit missing inputs are the frontier leaves of section 4.
- **Internal lineage (credited by topic):** finite-`N` dictionary and Laplace reconstruction; single-time trichotomy and equality-boundary counterexample; unbounded-time propagation and shortest-chain equivalence; explicit gap floor, margin-rate inversion, certified sensitivity and rate constants; all-`L` straight-path block-spin equivariance; floor arithmetic and cumulative defect; fibre/OS blocked-operator theorem and finite-abelian memory ceilings; coarse spatial-link operator refutation; repaired partition/fibre ray theorem; regularity-Schatten hierarchy and finite-order barriers; consumer contract and previous bridge DAG; 2D U(1)/SU(2)/finite-group benchmarks. No external code or unlicensed material was copied or used as a proof input. No breakthrough or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
