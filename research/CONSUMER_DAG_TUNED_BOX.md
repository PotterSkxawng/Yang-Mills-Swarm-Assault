# earlier report - Bridge/Consumer 1 (B1): Consumer DAG for tuned-box actual-Wilson transfer and trace (Campaign C01)

## Integrator card

- **Exact claims / labels:**
  - `PROVED-CONDITIONAL` (consumer map C01-L8): on any pinned box with `X_T <= c = 1/8192`, MAC(2) gives `D(2S) <= Phi(c) = 2.301490971685012...e-4 < 2/137` (margin 63.43x); the optimized map gives `Phi_*(c) = 2.794252352322...e-5` (margin 522.4x, root `x_crit* = 2.7115718183...e-3 = 22.2132 c`). Along tuning, `(B_tun)` at `t0` implies Smith `E` at fixed larger side `t1 = 20 t0`: for `T1 = floor(N t1)`, `T1/(2 T0) >= 19/2`, hence `D(2 T1) <= 512 X(T1) < 8 (32/63)^(19/2) < 2/137` (ratio 0.87896, exact integer certificate). These implications are conditional on the actual-Wilson tuned-box input `H-WBOX` and the tuning/admissibility match `H-TUNMATCH` (plus quoted universal PSTS/MAC(2) and v4 Thm 13(a) inputs); `(B_tun)`, `E`, and `FVC` remain `OPEN`.
  - `PROVED` (exact constants and DAG structure): `c = 1/8192`; `delta = e^c - 1`; `a_* = log(1/delta) = 9.010852311502157306...`; `a_* + log 3 = 10.109464600170266...`; `Phi(c)`, `Phi_*(c)`, `x_crit`, `x_crit*` rational certificates; `1 - Q <= 1 - e^{-2c} = 2.441108251027...e-4 < 1/4096` (and `> 1/4097`); twist bound `(1-delta)/(1+delta) = 0.999755874275...`; floor-safe consumer inequalities; fixed/slow-box constants `q_T <= 186/2821`, `X_T >= log(60/31) = 0.660357357737... > c`. The consumer DAG has 52 nodes, 42 implication edges and 18 named open hypotheses; it is acyclic, all `PROVED` nodes have zero open Wilson inputs, all `OPEN` nodes name their missing hypotheses, 8 ledger items are mapped, and 9 forbidden non-implication edges are verified absent.
  - `OPEN` (unchanged actual 4D SU(2) Wilson targets): pinned tuned box / `(B_tun)` / Smith `E` / `FVC` (mass-gap route); `(H2)_diag` / Def.-44 limit / continuum gap (mass-gap routeI); Balaban (B1)-(B3), OPE `(I1)`, stress `(I2)`, `(SP)`, literal L10, E1/E4/Wightman/stress, and the terminal continuum existence-plus-gap target. No Clay-level path is closed.
- **Scope:** DAG edges, identities, exact constants and consumer infrastructure are `PROVED` or `PROVED-CONDITIONAL` as labelled. 2D SU(2), 4D free massive bosons, free Maxwell, finite-rank/product models and the 0+1D rotor are `model/testbed` only. Actual 4D SU(2) Wilson `(B_tun)`/`E`/`(H2)_diag`/mass gap remain `OPEN`.
- **Files:** `the working archive report/consumer_dag.py` (pure Python 3 stdlib, deterministic), `consumer_dag.json` (machine-readable DAG), `checks.log` (complete run), `REPORT.md` (this report).
- **One-line public summary:** Acyclic consumer map from tuned-box transfer bounds to the mass-gap and constructive-existence chains, with exact verified constants and every missing Wilson hypothesis named.
- **Opening exploited:** earlier report (sharp compression ceiling and sector trace-tail `T_cert`), earlier report (sharp `(1,1,1)` tail), earlier report (tuned-box multiplicity identity, 2D calibration, fixed/slow-box obstruction, truncation budget), earlier report (multiplicity theorem, sector-resolved certificate, mass-gap route ascent constants), earlier report (single-plaquette `eta_N` and local substitution bound), earlier report (volume-uniform fixed-N failure, Hellinger sandwich); report C01/C02/C03/C05 dossiers; research wall/DAG notes (`MASTER_IMPLICATION_GRAPH.md`, `X_PINNED_BOX.md`, `DEADLINE_DOSSIER.md`, `CIRCULARITY_REDTEAM.md`).
- **Ledger item moved:** C01-L8 given a machine-checkable acyclic consumer DAG with exact constants and explicit missing-hypothesis sets; C01-L1..L7 mapped to DAG nodes and their exact blocking inputs; non-implication edges recorded.

---

## 1. Exact constant card (all checks in `consumer_dag.py` -> `checks.log`)

Exact rational-interval verification (pure `fractions` Taylor/atanh/alternating bounds; no floating assumptions):

| Constant | Certified value / bracket | Use in consumer DAG |
|---|---|---|
| `c` | `1/8192 = 1.220703125e-4` | Tuned-box trace threshold |
| `delta = e^c - 1` | `1.2207776338377107650351967...e-4` (bracket width < `1e-55`) | `theta_T <= delta` equivalent to `X_T <= c` |
| `a_* = log(1/delta)` | `[9.010852311502157306090797, 9.010852311502157306090835]`, certified by `exp(a_lo) < 1/delta_hi` and `exp(a_hi) > 1/delta_lo` | Tuned-box gap-multiplicity threshold |
| `a_* + log 3` | `10.109464600170266997...` (log 3 exact atanh bracket) | Cubic flux-gap threshold `log(3/delta)` |
| `Phi(c)` | `[2.3014909716850122960006e-4, 2.3014909716850122960007e-4]` | Universal MAC(2) transfer at `X <= c` |
| `2/137` | `0.014598540145985401...` | Smith `E` target |
| `Phi(c) < 2/137` | exact rational check; margin `> 63x` and `< 64x` (`63.43x`) | `D(2S) <= Phi(c) < 2/137` |
| `Phi_*(c)` | `2.7942523523224947945...e-5`, exact `< 2/137` with `> 500x` margin (`522.4x`) | Optimized universal transfer |
| `x_crit` | `Phi(954427/1e9) < 2/137 < Phi(954428/1e9)`, `7.818 c < x_crit < 7.819 c` | Root of `Phi(x) = 2/137` |
| `x_crit*` | `Phi_*(271157/1e8) < 2/137 < Phi_*(271158/1e8)`, `22.21 c < x_crit* < 22.22 c` | Root of `Phi_*(x) = 2/137` (same bracket as `x_*`) |
| `x_*`, `s_*` | `x_* = 2.711571818314235e-3` in the certified root bracket; `s_* = e^{x_*} - 1 = 2.7152514542912491509e-3` | Single cubic torus `(B_*)` interface |
| `1 - e^{-2c}` | `2.4411082510278348691e-4`; exact `< 1/4096`, `> 1/4097` | Purity envelope `1 - Q <= 1 - e^{-2c}` under `X <= c` |
| `(1-delta)/(1+delta)` | `0.99975587427555...` | Twist ratio lower bound under `theta <= delta` |
| floor-safe ascent | `64 * 32^19 * 137^2 = 47,585,068,231,367,275,273,383,244,923,404,288 < 61,592,868,562,942,839,161,331,379,008,262,908 = 4 * 63^19` | `8 (32/63)^(19/2) < 2/137` with `T1/(2 T0) >= 19/2` |
| floor-free ascent | `8 * 32^10 * 137 < 2 * 63^10` | `8 (32/63)^10 < 2/137` (ratio `0.62643`) |
| `R_min` | `2 log 548 / log(63/32) = 18.6190913457...` | Exact floor-free threshold on `t1/t0` |
| coarse linear MAC | `512 c = 1/16 > 2/137`; root `2/(137*512) = 2.85127737e-5` | Crude bound is not sharp at `c` |
| fixed/slow box | `16*(3/512) = 3/32`; `(2/31)/(1 - 2/93) = 186/2821 = 0.065934...`; `q_T <= 186/2821`; `X_T >= log(60/31) = 0.660357357737... > 1.9 c`; shortfall `a_* - q_T >= 8.944918...` | Kills fixed/sub-principal boxes only |
| adaptive truncation | `eps_max(M, Delta) = e^c (1 - e^{-Delta}) / M`: `Delta=1e-4` gives `1.000072e-7, 1.000072e-10, 1.000072e-13` at `M=1e3, 1e6, 1e9`; `Delta=1e-5` gives `1.000117e-8, 1.000117e-11, 1.000117e-14` | C06 volume-uniform transfer budget |
| 2D SU(2) Wilson | certified lower bracket `x_B >= 9.010852611920645 > a_*`; `x_B - a_* = 3.0041895e-7`; `X(a_*) - c = 3.667002e-11 > 0` | Exact solvable Wilson calibration only |

Key consequence verified exactly: a single pinned-box bound `X_T <= c` implies `theta_T <= delta <= e^{-a_*}`; equivalently `q_T - log M_eff >= a_*`. Margin form: `theta_T <= (1 - rho) delta` is equivalent to `q_T >= a_*^{(rho)} + log M_eff` with `a_*^{(rho)} = a_* - log(1 - rho)`. The consumer chain is uniform in the size of `rho > 0`; only finite-`N` continuum lifting needs a strict margin.

---

## 2. Consumer DAG (`consumer_dag.json`; nodes, edges, hypotheses)

Schema follows the proof-map proposal (node id, statement, label, scope, exact open-input set, dependencies, evidence). Machine checks: 52 nodes, 42 edges, 18 hypotheses, acyclic; all `PROVED` nodes have empty open sets; all `OPEN` nodes have nonempty open-input sets propagated from their parents; all 9 forbidden edges absent.

### 2.1 Named open hypotheses (18, all `OPEN`)

| Id | Exact missing statement | Wall / branch |
|---|---|---|
| `H-WBOX` | exists `s>0, rho>0, N0, M<inf`: for all `N>=N0`, `X_N(s) <= (1-rho)c` (equiv. `s E_1^{(N,s)} >= a_*^{(rho)} + log M` and `M_eff,N(s) <= M`) | mass-gap route shared target |
| `H-TUNMATCH` | Smith raw-Wilson sequence is a common tuning/admissible family matching v4 Thm 13(a) (M2 bookkeeping) | mass-gap route transfer |
| `H-MULT` | uniform effective-multiplicity bound `M_eff,N(s) <= M < inf` or explicit sector data `(m_e, Phi_e)` at one tuned box | mass-gap route (L2/L6) |
| `H-P` | `(P)_s`: ordered finite spectral convergence `E_j^{(N,s)} -> E_j(s) < inf` (continuum envelope only) | mass-gap route lifting |
| `H-WILSON-K` | Wilson-specific tail improvement beyond sharp norm-only `delta_N^sharp` using `K = omega([U,V]) omega([V,W]) omega([W,U])` structure | mass-gap route (L5) |
| `H-QUAD` | interval-certified quadrature or exact recoupling for truncated `(1,1,1)` transfer entries at `nmax>=4` | mass-gap route (L4) |
| `H-VOLTRUNC` | volume-uniform 4D transfer trace-norm/thermal-trace truncation bound `||R-B||_1 <= eps` meeting `eps_max(M,Delta)`; single-plaquette `eta_N` insufficient | mass-gap route (L4/C06) |
| `H-H2DIAG` | `(H2)_diag` split inequality for every dyadic level/intermediate non-Wilson law, uniform `C_A` and product `C_B <= Gamma` | mass-gap routeI |
| `H-DEF44` | Def.-44 diagonal limit with existence/nontriviality `H != C Omega` and uniform observable AC regularity | mass-gap routeI terminal |
| `H-BALABAN` | Balaban `(B1)-(B3)` external quoted inputs (print/independent verification) | existence |
| `H-I1` | `(I1)` joining-scale local-norm OPE | existence |
| `H-I2` | `(I2)` increment-birth / stress-Ward | existence |
| `H-SP` | `(SP)`/bridge, Balaban L9 / UV transfer | existence |
| `H-L10` | literal L10 two-loop flow with volume-uniform `O(u^{-2}(1+log u)^M)` remainder (or `(O4)+q>=1/cancel`); uniform `O(u^{-2})` false at `q=0` | existence |
| `H-CONT-E1E4` | E1 O(4) covariance, E4 clustering, Wightman fields, stress tensor, sharp-time fields (Hypothesis 10.16/(I1),(I2)) | existence completion |
| `H-ITQ` | quantitative IT-T at fixed `tau in (0,1)` plus zero-flux gap and flux gap/multiplicity (or two-sector `eta_T`) | alternate route |
| `H-FLOWLEAK` | `FLOW-LEAK`: `limsup B_n(t) <= 0` or complement gap `>= kappa` across the crossover block step | alternate route |
| `H-FLUX-SECTOR` | actual flux/twist sector data at one tuned box (sector maxima `m_e`, traces `Phi_e`, or FVC thermal/gap package) | mass-gap route (L6/C04) |

### 2.2 mass-gap route chain (mass-gap route: `(B_tun)` / `E`)

```
C01-ID -> report-BOX-BND [OPEN: H-WBOX] -> report-BTUN [OPEN: +H-TUNMATCH]
                                            |
C01-CONSTANTS -> report-DPHI [PROVED: Phi(c)<2/137] -> report-ASCENT [COND: t1=20t0] -> report-E [OPEN]
                                                                                    |---> report-FVC [OPEN, equiv up to dyadic]
                                                                                    |---> report-SMITH-GAP [COND: gap/thermal/clustering]
                                                                                    |---> report-BSTAR [COND: (B_*)]
report-BOX-BND + C01-SANDWICH -> report-CONSEQUENCES [COND: twist/flux/purity/boundary bounds]
```

- **Exact transfer (PROVED-CONDITIONAL):** `(B_tun)` at time scale `t0` gives `X(T0) <= c` for some `T0 <= N t0`; put `t1 = 20 t0`, `T1 = floor(N t1)`. Then `T1/(2 T0) >= 10 - 1/(2 N t0) >= 19/2` once `N t0 >= 1`, and v4 Thm 13(a) gives `X(T1) < (32/63)^(T1/(2 T0)) / 64`; MAC(2) gives `D(2 T1) <= 512 X(T1) < 8 (32/63)^(19/2) < 2/137`. Exact squared integer check passes with ratio `0.878962`. Without floors, `t1 = 20 t0` gives `D < 8 (32/63)^10 = 0.00914501 < 2/137` (ratio `0.626433`); exact asymptotic threshold `R_min = 18.6190913`.
- **Direct pinned-box form:** `X <= c` alone gives `D(2S) <= Phi(c) = 2.30149e-4 < 2/137` (margin `63.43x`). The optimized transfer of earlier report gives `Phi_*(c) = 2.79425e-5 < 2/137` (margin `522.4x`), with root `x_crit* = 2.7115718183e-3 = 22.2132 c`. The coarser linear bound `D(2S) <= 512 X` gives only `512 c = 1/16 > 2/137` and root `2.85128e-5`.
- **Weakest missing input:** `H-WBOX` (plus `H-TUNMATCH` for the v4 import). By the earlier report multiplicity theorem this is equivalent to `q_T - log M_eff >= a_*^{(rho)}` uniformly along tuning, not a weaker statement.
- **Consequences (conditional on `X <= c`):** `r_1^T <= theta_T <= delta`; twist ratio `r_k >= (1-delta)/(1+delta) = 0.999755874275...`; flux weight `q <= delta`; `z + phi <= delta`; `p_e <= delta/(1+delta)`; boundary influence `|<f, R^T g>| <= delta ||f||_2 ||g||_2`. Geometric flux gap for cubic SU(2) uses multiplicity `m_f = 3`: `Delta_flux >= log(3/q*)` is conditional-sufficient; `log(7/q*)` is NOT necessary (generic factor-7 is an erratum unless `m_f = 7`).
- **Purity envelope:** `X <= c` implies `1 - Q <= 1 - e^{-2c} = 2.44110825103e-4 < 1/4096` (sharp; `> 1/4097` marginally), but purity is not stronger than the trace criterion and rank-1 can exceed `1/4097`; the purity sandwich `1 <= sqrt(R_2) <= M_eff <= R_2 <= R` does not close `E`.

### 2.3 mass-gap routeI chain (block-averaging route: `(H2)_diag`)

```
report-H1 [QUOTE: Cor.166 coarse BP] + report-H2 [OPEN: H-H2DIAG] -> report-BP [COND: Cor.102]
  -> report-TA [COND: +H-DEF44] -> report-GAP [OPEN: m_*^imp = min(1/2,1/C_A)/(16 e^2 Gamma l)]
```

- **No cross-wall arrow:** `report-E -> report-H2` and `report-H2 -> report-E` are both forbidden and verified absent. `report-BOX-BND -> report-H2` is also absent: tuned-box trace data yield no bound on split constants. Separations: pure-link flat-refinement model with `X = 3 log 2` but `(H2)` holding, and i.i.d. time-slice massless scalar with `X = 0` but `BP_loc` failing; `BP_loc + gap + flux + RP` does not imply `E` in an extended label-multiplicity toy class.
- **Minimum missing inputs:** `H-H2DIAG` (all dyadic levels, including non-Wilson intermediate laws, uniform `C_A`, summable product `C_B <= Gamma`) plus `H-DEF44` (diagonal limit, existence/nontriviality `H != C Omega`, uniform observable AC regularity). Neither is supplied by any mass-gap route result.

### 2.4 Constructive-existence chain

```
EX-BALABAN [H-BALABAN] -> EX-SHOOT [COND] -+
EX-I1I2 [H-I1,H-I2,H-SP] -----------------+-> EX-OS [COND: +H-CONT-E1E4] -+
report-SMITH-GAP (needs report-E) or report-GAP (needs H-H2DIAG+H-DEF44) -------------+-> EX-CONT [OPEN]
EX-L10 [H-L10] is independent and supplies NO mass gap
```

- The Smith exact-shooting chain is conditional on quoted Balaban `(B1)-(B3)` and the audited one-loop containment; OPE `(I1)`, stress `(I2)`, `(SP)`/UV transfer and E1/E4/Wightman/stress completion are separate open inputs.
- Literal L10 (`H-L10`) is open; uniform `O(u^{-2})` block-map remainder is false at `q = 0` without cancellation or `q >= 1`; L10/RG supplies UV existence only and does not imply mass-gap route or mass-gap routeI.
- `EX-CONT` has 9 open inputs: `H-WBOX, H-TUNMATCH, H-BALABAN, H-I1, H-I2, H-SP, H-CONT-E1E4, H-H2DIAG, H-DEF44`.

### 2.5 Retired / counterexample routes (no outgoing path to `E`)

| Route | Label | Reason / exact witness |
|---|---|---|
| `S1_5` short-time bound `theta_i(l0/32) <= 0.787912` | `RETIRED` | Sufficient only, strictly stronger than `E`; at `T = 32/l0`, `V T^3 = 32^3`; free gas violates `theta <= 0.788` |
| Zero-free strip alone | `RETIRED` | 2D SU(2) Wilson has entire `Z`, zero-free for `Re x > 0.4865695`, simple lowest level, yet `X(a_*) - c = 3.667002e-11 > 0`; simple-spectrum strip family with arbitrary width `w > 0` fails for any `eps > 0` |
| Gap-only / uniform-`eps` edge criterion | `RETIRED` | Rank-`d` family `d > 1 + e^eps`: `q = a_* + eps` yet `X > c`; uniform-gap family `R = ceil(e^{m s})`: `q -> inf`, `d_B <= 0` |
| Bare area law / string tension standalone | `RETIRED` | Consequence only; `2D Z2/SU2`, product-neutral, `3D Z2` counterexamples; box-scale `VWB` bridge open |
| Same-box `C = 1` MAC | `COUNTEREXAMPLE` | `Z = 1 + e^{-|n|/54}`, `X = 6.144e-6`, `D(3) = 3.2226 > 2/137` |
| Massless free Maxwell / local RP alone | `COUNTEREXAMPLE` | `X >= 12[-log(1 - e^{-pi})] = 0.530105 > c` for every `T >= 3`; `C = 1` false, universal `C = 2` holds |
| Fixed-N volume-uniform additive truncation | `COUNTEREXAMPLE` | Product-plaquette Hellinger: `B_N < 1` for every finite `N` implies `TV(mu_N^{otimes P}, mu^{otimes P}) -> 1` as `P -> inf` |

---

## 3. Ledger-item mapping (C01-L1..L8)

| Item | Target / seed opening | DAG node(s) | Exact content / constants | Missing hypotheses | Status |
|---|---|---|---|---|---|
| C01-L1 | Actual pinned box `X_N(s) <= 1/8192`, or exact ceiling `> c` (earlier report/025 sharp compression; earlier report identity) | `L1-TARGET`, `report-BOX-BND`, `report-BTUN`, `report-E` | `delta = e^c - 1`; `q_T - log M_eff >= a_*`; sharp norm-only ceiling `delta_N^sharp = e^{3 beta} c_0^3 sqrt(r_N)/(2 - sqrt(r_N))`; `T_cert(1.5)=17`, `T_cert(2)=32` at `nmax=4` (NUMERICAL) | `H-WBOX`; `H-TUNMATCH` for transfer | `OPEN` (actual Wilson); sharp ceiling PROVED only in `0<=K<=MI` class |
| C01-L2 | `q_T - log M_eff >= a_*` along principal/post-AF sequence, or obstruction | `L2-TARGET`, `C01-ID`, `C01-MARGIN` | `X_T <= c <=> theta_T <= delta <=> q_T - log M_eff >= a_*`; margin `a_*^{(rho)} = a_* - log(1-rho)`; multiplicity shifts `a_* + log M` | `H-WBOX`, `H-MULT`, `H-P` (continuum lifting only) | `OPEN` |
| C01-L3 | Fixed/sub-principal box obstruction `16 T^4 eps <= 3/32` and AF window | `L3-TARGET`, `C01-FIXBOX` | `beta >= 264, T >= 3, 16T^4 eps <= 3/32 => q_T <= 186/2821 = 0.065934, X_T >= log(60/31) = 0.660357 > c`; `T_max(N) = Theta((log N/log log N)^{1/4}) = o(Ns)` | none for the obstruction theorem itself (quoted v4 Thm 10); does NOT reach principal box | `PROVED` obstruction / scope separator; `(B_tun)` unaffected and `OPEN` |
| C01-L4 | Exact symmetry-reduced transfer/character truncation at `beta ~ 1` with certified bounds | `L4-TARGET`, `C01-TRUNC`, `C01-SHARP` | `|theta(R;T) - theta(R_S;T)| <= T eps`; certify if `theta_S + T eps <= (1-rho)delta`; `eps_max(M,Delta) = e^c(1-e^{-Delta})/M`; sharp `delta_N^sharp` | `H-QUAD` (interval quadrature `nmax>=4`), `H-VOLTRUNC` (volume-uniform transfer truncation) | `OPEN` |
| C01-L5 | Sharp norm-only tails vs Wilson-specific improvement; decide `O(864)` norm-only ceiling | `L5-TARGET`, `C01-SHARP` | Sharp two-block theorem `sup_K ||T - PTP|| = M a^2 b/(2a-b)`; `delta_N^sharp = delta_N^{report}/(4-r_N)`; explicit rank-one extremizer; trace tail `M Tr(D_Q)` sharp | `H-WILSON-K` (use `K` structure to beat norm-only class) | `OPEN`; norm-only ceiling `PROVED`; no `O(864)` constant exists in seeds (erratum) |
| C01-L6 | Zero-free strip, Renyi/purity sandwiches, multiplicity/sector certificates; no uniform margin criterion | `L6-TARGET`, `C01-SANDWICH`, `C01-SECTOR`, `C01-NONMONO` | `1 <= sqrt(R_2) <= M_eff <= R_2 <= R`; `theta_N <= sum_e A*(Phi_e,u_e,k_e)`; `1-Q <= 2.44110825103e-4`; positivity non-monotone at `beta=2` (`q_2>0>q_3<q_4`) | `H-FLUX-SECTOR` (or `H-MULT`); zero-free/gap/purity-only routes retired | `OPEN`; certificates `PROVED` finite |
| C01-L7 | 2D SU(2), 3D, finite-group, free-rotor benchmarks; separators for abstract PF class | `L7-TARGET`, `C01-2D`, `C01-FREE`, `C01-ETA-2D` | 2D `x_B = 9.010852611921...`, `x_B - a_* = 3.0041895e-7`, `X(a_*) - c = 3.667002e-11 > 0`; free gas thresholds `12.23745, 13.46670, 14.19973`; rotor `M_eff = 3.00024414` | none; strictly `model/testbed`; forbidden edges to mass-gap route actual Wilson | `PROVED`/`NUMERICAL` model only; actual `OPEN` |
| C01-L8 | Consumer map `X <= c => D <= Phi(c) < 2/137 => E / (H2)` with every missing Wilson hypothesis explicit | `L8-TARGET`, `report-DPHI`, `report-ASCENT`, `report-TA`, `report-SEP` | `Phi(c) = 2.301490971685e-4 < 2/137`; floor-safe `8(32/63)^{19/2} < 2/137`; `Phi_*(c) = 2.794252352322e-5`; `x_crit* = 2.7115718183e-3`; DAG 52 nodes/42 edges/18 hypotheses | `H-WBOX, H-TUNMATCH, H-H2DIAG, H-DEF44` on the mapped paths; explicit no-arrows | `PROVED-CONDITIONAL` consumer map; actual targets `OPEN` |

### 3.1 Seed-report contribution matrix

| Seed report | What it feeds the DAG | What it does NOT establish |
|---|---|---|
| earlier report | Sharp two-block compression theorem, `delta_N^sharp`, trace-tail sharpness; sector `T_cert(1.5)=17`, `T_cert(2)=32` (`NUMERICAL` on stored entries); fixed-box no-go quote; consumer `D <= Phi(c) = 2.30149e-4 < 2/137`, `x_crit = 9.544279e-4` | Actual principal-box bound; exact quadrature entries at `nmax>=4`; improvement beyond sharp norm-only tail |
| earlier report | Independent proof/statement of sharp two-block theorem and sharp `(1,1,1)` tail; recertified conditional `(1,1,1)` brackets at `beta=0.05..0.5` | Actual 4D tuned-box `X <= c`; Wilson-specific tail improvement |
| earlier report | Exact tuned-box multiplicity identity `q_T - log M_eff >= a_*`; margin dictionary; 2D SU(2) certified `x_B`; fixed/slow-box obstruction `q_T <= 186/2821`, `X >= log(60/31)` and AF window; truncation budget `eps_max(M,Delta)`; free-gas thresholds; retired zero-free/gap-only routes | Actual 4D Wilson `(B_tun)`, `E`; volume-uniform 4D transfer norm |
| earlier report | Tuned-box multiplicity theorem; sector-resolved convex certificate; trace-norm error contract `|theta(R;T)-theta(R_S;T)| <= T eps`; mass-gap route ascent `t1=20t0`, `8(32/63)^{19/2} < 2/137`; boundary-influence corollary; rotor certified brackets | Actual tuned-box data `(m_e,Phi_e)`; mass-gap routeI implication (`(H2)` independent) |
| earlier report | Single-plaquette exact dual norm `eta_N = (sum_{n>N}(n+1)^2 r_n^2)^{1/2}`; local volume-uniform substitution bound `2|S| ||f||_inf eta_N`; polynomial exactness through `beta^N`; certified `N_pos` table and tail majorants; earlier report `eta_N` erratum | Global/volume-uniform 4D transfer truncation; actual `(H2)`/`E` |
| earlier report | Volume-uniform failure at fixed `N` in product class (`TV -> 1`); exact `L^2`/Hellinger schedules; counterexamples to polynomial-exactness engines; non-monotone positivity `beta=2` (`q_2>0>q_3<q_4`) | Volume-uniform bound for coupled 4D Wilson lattice; actual 4D transfer/coarse-law theorem |

---

## 4. Proofs / derivations of the new consumer-map steps

### 4.1 Pinned-box consumer transfer (`PROVED-CONDITIONAL` on `H-WBOX`)

Let `R` be the normalized positive self-adjoint transfer operator on the spatial torus `(2S)^3`, `X(S) = log Tr R^S`. Wilson measures are simple PSTS (`QUOTE` v4 Prop. 29), so universal `MAC(2)` applies:

`X_{(2S)^3}(S) <= x  =>  D(2S) <= Phi(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{2^{3+i} x} - 1)^2)`.

The rational-interval evaluation gives `Phi(c) = 2.301490971685012296...e-4 < 2/137 = 0.014598540145985...` with exact check `Phi(c) < 2/137`, ratio `(2/137)/Phi(c) = 63.4308`. For `(B_*)`-type use, `Phi_*(c) = 2.794252352322...e-5` (`522.4x` margin), with certified root bracket `Phi_*(271157/1e8) < 2/137 < Phi_*(271158/1e8)` (`x_crit* = 2.7115718183e-3 = 22.2132 c`). All inequalities are verified in exact rational arithmetic in `consumer_dag.py`.

### 4.2 Tuned-box to Smith `E` ascent (`PROVED-CONDITIONAL`)

Assume `(B_tun)` at parameter `t0 > 0`: for all large `N` there is an integer `T0 = T0(N) <= N t0` with `X(T0) <= c`. Set `t1 = 20 t0`, `T1 = floor(N t1)`. Since `T1 >= 20 N t0 - 1`, for `N t0 >= 1`:

`T1 / (2 T0) >= (20 N t0 - 1) / (2 N t0) = 10 - 1/(2 N t0) >= 19/2`.

By v4 Theorem 13(a) (`QUOTE`), `X(T1) < u0^{T1/(2T0)} / 64 <= u0^{19/2} / 64` with `u0 = 32/63`. Then MAC(2) gives `D(2 T1) <= 512 X(T1) < 8 u0^{19/2} < 2/137`, certified by the exact integer inequality `64 * 32^19 * 137^2 < 4 * 63^19` (ratio `0.878962`, leaving `12.1%` margin after floor loss). Without floors, `T1 = 20 T0` gives `D < 8 u0^10 = 0.009145012 < 2/137` (ratio `0.626433`; exact threshold `R_min = 18.6190913`). Under quoted Smith Lemma 10.75 / Prop. 10.76 / Thm 10.18 this yields the uniform gap and clustering consequences at fixed larger physical side `2 t1 = 40 t0`. The only additional bookkeeping is the tuning/admissibility match `H-TUNMATCH`; the safety margin `rho` is irrelevant to every downstream constant and only supplies strict inequality for finite-`N` lifting.

### 4.3 mass-gap routeI conditional chain and separation

`(H1)` (quoted Cor. 166) plus `(H2)_diag` (`H-H2DIAG`) gives diagonal `BP(n_k, varpi)` with `varpi = min(1/2, 1/C_A) / Gamma` via Cor. 102. Repaired Theorem A'/B2 adds Def.-44 diagonal limit/nontriviality `H != C Omega` and bounded `Z`/AC regularity (`H-DEF44`) to yield the continuum gap `m_*^imp = min(1/2, 1/C_A) / (16 e^2 Gamma l)` for canonical smeared/AC-regular observables. Both hypotheses are actual-Wilson open inputs and are not implied by, nor imply, mass-gap route `E`/`(B_tun)` (separations recorded as `report-SEP` and checked absent as forbidden edges).

### 4.4 Existence chain

`EX-BALABAN` -> `EX-SHOOT` (Smith exact-shooting Theorem 4.8(i)-(iv) and audited one-loop chain) plus `(I1)`, `(I2)`, `(SP)` yields the subsequential OS/Schwinger family, scalar short-distance law and nontriviality; E1/E4 covariance/clustering, Wightman fields and stress tensor stay conditional on Hypothesis 10.16/(I1),(I2). Literal L10 (`H-L10`) is independent, open, and supplies no mass gap. The terminal node `EX-CONT` requires one of the two mass-gap routes and all existence inputs; its 9 open inputs are listed above.

---

## 5. Red-team / scope / errata notes

- **No toy-to-Wilson overclaim:** every `model/testbed` node is separated by scope; forbidden edges `C01-2D -> report-BOX-BND`, `C01-FREE -> report-BOX-BND`, `C01-2D -> report-E`, `C01-ETA -> report-BOX-BND` are verified absent. 2D SU(2) Wilson and free-gas comparators validate identities and thresholds only.
- **No single-plaquette substitution:** `eta_N` and `eps_max` budget: single-plaquette `eta_N` at `N_pos` is sufficient only up to `M ~ 4e4` at `beta=10` (`2.35e-9` vs `eps_max(1e6,1e-4) = 1e-10`), and the fixed-`N` product-class theorem proves no volume-uniform additive bound without a coupled-volume theorem. Only `H-VOLTRUNC`/`H-WILSON-K` can feed L4.
- **Quantifier checks:** `(B_tun)` is existential in `t0`; fixed-`epsilon` criteria are uniformly false in rank; fixed/slow boxes are rigorously killed (`beta >= 264`, `T >= 3`, `16 T^4 eps <= 3/32`) and the AF window is `o(Ns)`, so this is not a verdict on principal tuning. `(P)` is a stronger seed than `(B_tun)`, not an independent wall.
- **Errata retained:** (i) `log(7/q*)` flux-gap threshold is not necessary for SU(2) cubic; use `m_f = 3` (`log(3/q*)` sufficient, generic factor-7 wrong unless `m_f = 7`); (ii) earlier report `eta_N` normalization (`(sum (n+1) r_n^2)^{1/2}`) is too small by `~sqrt(N+1)`; exact dual norm is `(sum (n+1)^2 r_n^2)^{1/2}`; (iii) earlier report §4.2 2D table with `c_m = 2m I_m/beta` retired; exact `c_k = 2 I_k/beta`, no crossing; (iv) no `O(864)` norm-only ceiling exists in the report seeds; the proved norm-only ceiling is `delta_N^sharp`; (v) C=1 MAC false; universal C=2 only.
- **Labels:** all DAG edges/invariants marked `PROVED`/`PROVED-CONDITIONAL` per line; actual Wilson roots `OPEN`; `RETIRED`/`COUNTEREXAMPLE` routes listed in section 2.5. No breakthrough claim is made; Clay problem remains `OPEN`.

---

## 6. Reproducibility

Run from `the working archive report/`:

```sh
python3 consumer_dag.py
```

Pure Python 3 standard library (`fractions`, `decimal`, `math`, `json`); deterministic; no network; no file reads. It writes `consumer_dag.json` and `checks.log` and exits 0 only if all checks pass. The run verifies every exact rational bracket/inequality in section 1, DAG acyclicity, unique ids, label-to-hypothesis consistency, open sets for all 12 key targets, 9 forbidden non-implication edges, and coverage of all 8 C01 ledger items. Final result: 76 PASS / 0 FAIL.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
