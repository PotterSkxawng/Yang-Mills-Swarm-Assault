# C11 Consumer Bridge: principal-box trace wall, diagonal split wall, and constructive-existence interface

## Integrator card

- **Exact claims / labels.**
  1. **Typed interface dependency graph (`PROVED` graph audit).** A 51-node, 50-edge typed DAG maps the accepted C11 seed outputs to three consumer domains: the principal-box trace wall (`E`, FVC, `(B*)`, `(B_tun)`), the diagonal split wall (`(H1)`, `(H2)_diag`, `BP_loc`, SDPI `M1/M2`, `(BL)`, `(BP_f)`, `SPF`, continuum gap), and the constructive-existence graph (`UV-OS`, `(CF)_SN`, `(CB0)/(CB1)`, `(I1)/(I2)`, transient centering, mass-gap seed, Clay). Every cross-domain edge carries an explicit missing hypothesis; no C11 node reaches any diagonal-split-wall node or the blocked existence roots.
  2. **Principal-box import theorem (`PROVED-CONDITIONAL`).** The C11 conditional chain (bundles `O4 + TAIL(A-cap or A-W) + MATCH`, `(SI+)` or `(SI+_as)`, `B_eff <= B_L` or `B_eff = B_L`, `M=20` row-sum transfer) supplies the exact two-loop tuning inequality `e_N <= c_G gamma_2 log N + O_h(1)`. Adding the independent pinned one-box transfer input `(P)` or `(M3)` yields pinned `(B^0)`, hence Smith `E`, with the certified bound `D_N <= Phi(1/8192) = 2.3014909717e-4 < 2/137` (also `<= 310547/33032192 = 0.009401343998 < 2/137`). Every path from C11 to `E` crosses the independent one-box input.
  3. **Sharp no-edge obstruction (`PROVED` in the explicit PSTS x scalar-recursion model class; `COUNTEREXAMPLE` to the inference that C11 scalar outputs imply `E`).** The family `Z^(N)(n) = 1 + exp(-alpha_N |n| / M_N^4)`, `M_N = L^N`, `alpha_N = 1/log(N+2)` has `X^(N)_{(2T0)^3}(T0) = log(1 + exp(-8 alpha_N t1^4)) -> log 2 = 0.693147... > 1/8192` for every fixed `t1 > 0`. Thus pinned `(B^0)`, `(B_tun)`, `(B*)`, and `E` fail while exact two-loop tuning, `B_eff = B_L`, zero residual, `sum c_j = infinity` contraction (`c_j = 1`), and capacity contraction can all hold in the accompanying scalar recursion. This is an abstract model-class separator, not a 4D Wilson counterexample.
  4. **No-edge audit to the diagonal split wall and existence (`PROVED` within the typed DAG plus quoted class separators).** No C11 output reaches `(H1)`, `(H2)_diag`, `BP_loc`, SDPI `M1/M2`, `(BL)`, `(BP_f)`, `SPF`, the continuum gap, `UV-OS`, `(CF)_SN`, `(CB0)/(CB1)`, `(I1)/(I2)`, transients, the mass-gap seed, or Clay. The missing Wilson inputs are named on each edge: `SC-W`, `FT-W`, `SPF-1/2/3`, `M1/M2`, `(BL)+(BP_f)`, `(P)/(M3)`, `(SI+)`, `(I1)`, `(I2)`, and the UV/constructive locks. The only C11-to-existence edge lands on the scalar `L10/CFN` normal-form consumer and is conditional on `(SI+)` and the `L10` lock.
  5. **Certified interface constants and errata adjudication (`NUMERICAL` with exact rational-interval/decimal certification).** All constants below are recomputed by the pure-stdlib checker (48 PASS, 0 FAIL). The torus-split rate discrepancy between the seeds is handled conservatively: this report adopts `kappa_V = min(kappa_0/2, delta_0/16)` and does not propagate `min(kappa_0/2, 3 delta_0/16)` pending independent certification. The `(B*)` root `x_*` and the transfer-envelope root `x_c` are distinct and are certified separately.
- **Scope.** Accepted C11 inputs are the seed C16 results (`O4c/LOC2`, 23-pairing/Wick bounds, `p0=24`, complex-`B` OCR reading, C16-CCT, `B_eff` residual, `M=20` transfer, CE-1/CE-2, monotone forcing frontier, scheme covariance, single-plaquette model). Actual 4D SU(2) Wilson `(O4c)` unconditional, `B_eff <= B_L`, `B_eff = B_L`, `E`, `(H2)_diag`, mass gap, and Clay remain `OPEN`. No actual-Wilson closure is claimed.
- **Constants.** `c_G = 11/(3 pi^2) = 0.371511006688571...`; `c_* = 17/(3 pi^4) = 0.058173899443211...`; `gamma_2 = c_*/c_G^2 = 51/121`; `A_L(13) = 0.952906917895741...`; `B_L(13) = 0.149213105997897...`; `B_L/A_L = 17/(11 pi^2) = 0.156587283810886...`; `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.22077763383771e-4`; `log(1/delta) = 9.010852311502`; `log(7/delta) = 10.9567624606`; `x_* = 0.002711571818314235`; `s_* = e^{x_*} - 1 = 0.002715251454291249`; `x_c = 9.54427902658962e-4`; `Phi(1/8192) = 2.30149097168501e-4`; `R_B = 14.3254759085`; `R_Phi = 8.2536764785`; `R_512 = 18.6190913457`; `T1(M=20,L=13) = 10^16.12375`; `T5(M=20) = 10^39.20735`; 23 Wick pairings (`1+3+1+3+15`), 463 ordered monomials (`4+27+9+48+375`), row-sum channel coefficient `15`.
- **Files.** `REPORT.md`, `bridge_checks.py`, `checks_output.txt` (48 PASS, 0 FAIL), `interface_dag.csv` (51 nodes, 50 edges).
- **One-line public summary.** A typed interface graph, exact constant propagation, and a sharp PSTS separation show exactly how the C11 renormalization outputs reach the principal-box trace wall and why they cannot reach the diagonal split wall or existence roots without named independent inputs.
- **Opening exploited.** Seeded C16 dossier and reports (O4c/LOC2 chain; 23-pairing/Wick localization; `M=20` transfer; C16-CCT and exact residual split; CE-1/CE-2 infinite-dimensional obstruction; monotone forcing frontier), together with the wall-equivalence and trajectory-pinning notes (`research/WALLS_EQ.md`, `research/WALLS_EQUIVALENCE.md`, `research/WALLS_BRIDGE_ATTACK.md`, `research/TRAJECTORY_PINNING.md`, `research/PINNING_ATTACK.md`, `research/DEADLINE_DOSSIER.md`).
- **Ledger item moved.** C11-L8 (bridge to C10/C12/C13/C14/E), with typed interface coverage of C11-L1..L7: adds the certified principal-box import theorem, the sharp C11-to-`E` no-edge PSTS obstruction, and the acyclic cross-domain interface DAG. Actual-Wilson C11-L1..L7 stay at their seeded labels (`PROVED-CONDITIONAL` on named readings or `OPEN`).

## 1. Accepted input ledger and consumer typing

The bridge consumes only the seeded accepted results; no same-wave sibling result is assumed accepted. The exact seed labels are preserved:

| Seed output | Label | Exact content used on edges |
|---|---|---|
| `C11_READINGS` | `OPEN`/missing print lock | `(W),(H),(A),(TL),(B5')` and printed `B1-B5/B3(b)` packaging; page-image lock absent |
| `C11_COMPLEX_B` | `PROVED-CONDITIONAL` on RG2 OCR; strict print-only `OPEN` at `(A1-C)` | RG2 Lemmas 1-2 holomorphy on domain (1.34); `BP_RG2_COMPLEX_B.md` absent, factor 2 absorbable into `a'` |
| `C11_WICK23` | `PROVED` algebra/combinatorics | 23 pairings `1+3+1+3+15`, 463 monomials `4+27+9+48+375`, 271 weighted, 6 legs, `p0=24`; `|z_2| <= 15 A_0^5 d_G N_b`, `|F_2| <= 30 A_0^5 d_G N_b`; `C_5^(2) <= (4A_0^2+9A_0^3)S^2 + (27A_0^3+48A_0^4)S^4 + 375A_0^5 S^6`, `S = S_4(delta_0/2)` |
| `C11_LOC2_O4C` | `PROVED-CONDITIONAL` | `(LOC2*) => (O4c)` with `delta_1^(2) = delta_0/2`; conservative `kappa_V = min(kappa_0/2, delta_0/16)`; row-sum split `delta < 1/4`, `c < 1/3`, `F != empty`, radius `D_{r0/4}` |
| `C11_C2LOC_LIP` | `PROVED-CONDITIONAL` | `c_2^loc(V) = c_2^0 + L(V) + Q(V,V)`, `|c_2^loc(V)-c_2^loc(V')| <= C_L ||V-V'||` |
| `C11_ATT` | `PROVED-CONDITIONAL` on Bundle `O4 + TAIL + MATCH` | `V_inf = (I-M_0)^(-1) R_G` under capacity contraction `||M_0^a|| <= rho < 1` or weighted decay; `c_2^inf = c_2^loc(V_inf)`, history-independent `B_eff = c_2^inf` |
| `C11_RESID` | `PROVED` algebra | `B_eff - B_L = (c_2^0 - B_L) + L(V_inf) + Q(V_inf,V_inf)`; equality iff independent `(R1)` and `(R3)` |
| `C11_M20` | `PROVED-CONDITIONAL` on row-sum `(LOC2*)` and `(SI+)` | `M = 4a+8 = 20`; `|r_k| <= C_r u_k^-2 (1+log u_k)^20`; `T1(M=20,L=13) = 10^16.12375`, `T5(M=20) = 10^39.20735` |
| `C11_T1/T2/T3` | `PROVED-CONDITIONAL` (`T3` requires transient centering) | `B_eff <,=,> B_L` gives forward containment, two-sided window, exit; `e_N - c_G gamma_2 log N = ((B_eff-B_L)/A_L) log N + O_h(1)` |
| `C11_TOTALCONTR` | `PROVED` | sharp criterion `sum c_j = infinity` for history-independent log slope; `q=1` critical `1/gamma`; finite-dimensional neutral classification |
| `C11_CE` | `PROVED` abstract `l2` obstruction | CE-1 source-driven `delta_j = Theta((log j)^(-alpha))`; CE-2 initial-history `delta_j = Theta(1/log log j)`; capacity contraction or weighted Dini needed |
| `C11_MONO` | `PROVED` | monotone forcing frontier for weighted log-Cesaro cascade; sparse-spike counterexample without monotonicity |
| `C11_SCHEME` | `PROVED` | `A'=A`, `B'=B`, `C'=C+B c0 - A c1`; `B_eff-B_L` invariant |
| `C11_PLAQ` | `PROVED` finite local model | `c_2^pure = 1507/6144`; `L(S_W) = -167/384`, `Q(S_W)=1/8`, `L(S_W^2)=5/8`, `Q(S_W^2)=0`; not 4D Balaban covariance |

## 2. Typed interface DAG

`interface_dag.csv` contains every node and edge with `source_layer`, `target_layer`, `missing_hypotheses`, and `relation`. Layer sizes are 18 C11 nodes, 9 principal-box trace-wall nodes, 13 diagonal-split-wall nodes, and 11 constructive-existence nodes. The checker verifies acyclicity by Kahn topological sort, absence of C11 paths to diagonal-split-wall nodes, absence of C11 paths to the existence roots `UV-OS`, `UV transfer`, `(CF)_SN`, `(CB0)`, `(CB1)`, `(I1)`, `(I2)`, transients, mass-gap seed, and Clay, and verifies that every cross-layer edge carries a nonempty missing hypothesis.

Key cross-domain edges (all are conditional on the named missing input):

| Source | Target | Exact constant / relation | Missing hypothesis |
|---|---|---|---|
| `W1_FVC` | `W1_E` | dyadic FVC equivalence | none (`PROVED`/quoted) |
| `W1_BSTAR` | `W1_E` | `theta_N^cub(s) <= e^{x_*}-1`, `x_*=0.002711571818...` | none (`PROVED`/quoted) |
| `W1_BTUN` | `W1_E` | `X_N(s) <= 1/8192` on a fixed box | none (`PROVED-CONDITIONAL` quoted) |
| `W1_ONBOX_P` | `W1_PINNED_B0` | pinned `(B^0)` at `T0 = l0 L^N/2` | `ONBOX_P_ALONG_TUNING` (v4 Thm 13(a), enlarged fixed box) |
| `W1_PINNED_B0` | `W1_E` | `D <= Phi(1/8192)=2.30149097e-4 < 2/137` | `RAW_WILSON_TRANSFER_POSITIVITY` |
| `C11_T1` | `W1_TUNE_H1` | `e_N - c_G gamma_2 log N <= O_h(1)` for `B_eff <= B_L` | `EXACT_SHOOTING_AND_B_EFF_LE_BL` |
| `C11_T2` | `W1_TUNE_H1` | same bound for `B_eff = B_L` | `EXACT_SHOOTING_AND_B_EFF_EQ_BL` |
| `W1_TUNE_H1` | `W1_PINNED_B0` | `ell0 >= 32 c_+(C,D)`, `u0=32/63` | `ONE_BOX_P_OR_M3` |
| `C11_M20` | `EX_L10_CFN` | CFN remainder exponent `20` | `SI_PLUS_AND_L10_LOCK` |
| `W2_FTW` | `W1_E` | finite-box thermal/multiplicity transfer | `FT_W_PROOF` |
| `W2_SCW` | `W2_H2DIAG` | single-slice spatial-fibre + Schur control | `SC_W_PROOF` |
| `W2_SPF` | `W2_H2DIAG` | local cube-resampling across intermediate laws | `SPF_PROOF` |
| `W2_GAP` | `EX_CLAY` | continuum gap input | `CONSTRUCTIVE_CONTINUUM_EXISTENCE` |

The only simple paths from `C11_T1` or `C11_T2` to `W1_E` are:
`C11_T1/T2 -> W1_TUNE_H1 -> W1_PINNED_B0 -> W1_E`, and both cross the edge `W1_TUNE_H1 -> W1_PINNED_B0` whose missing hypothesis is `ONE_BOX_P_OR_M3`. This is the structural content of the import theorem below.

## 3. Principal-box import theorem (C11 to trace wall)

**Theorem B1-1 (`PROVED-CONDITIONAL`).** Fix odd `L >= 13`, `G=SU(2)` fundamental, `h >= h_1`, and assume:

1. **C11 bundle `O4 + TAIL(A-cap or A-W) + MATCH`** with `(SI+)` or `(SI+_as)`, row-sum `(LOC2*)` readings `(W),(H),(A),(TL),(B5')`, and the `M=20` transfer remainder `|r_k| <= C_r u_k^-2 (1+log u_k)^20`, so the normal-form recursion holds with fixed point `R_*^G`, constant `B_eff = c_2^loc(R_*^G)`, and `e_N = u_0 - h - A_L N`.
2. **Coefficient sign:** either `B_eff <= B_L` (case `T1`), or `B_eff = B_L` (case `T2`). Here `A_L = c_G log L`, `B_L = c_* log L`, and `c_G gamma_2 = B_L/A_L = 17/(11 pi^2)`.
3. **Independent one-box transfer input:** either `(M3)` (pinned `(B^0)` at `T0(N) = l0 L^N/2` for raw Wilson at action coupling `beta_N(h)/4` for all `N >= K`), or v4 `(P)` at a rung box `T'(U_N)` together with `l0 >= 32 c_+(C,D)` and exact trajectory identification `beta_v4 = beta_N(h)/4` at inverse spacing `L^N`.

Then Smith `E` holds with the enlarged fixed `l0` and some `K`:
- case `T1` gives `e_N - c_G gamma_2 log N = -((B_L - B_eff)/A_L) log N + O_h(1) <= O_h(1)`, and case `T2` gives `e_N - c_G gamma_2 log N = O_h(1)`; in both cases the two-loop tuning inequality `ell(U_N) <= N log L + C` holds, equivalently `e_N <= c_G gamma_2 log N + O(1)` (exact Lemma 2.1 equivalence);
- by the pinned-box theorem, `(P)` plus `T0(N) >= 16 T'(U_N)` gives `X_{(2T0)^3}(T0) < (32/63)^8/64 < 1/8192` (exact integer check `32^15 * 128^2 < 63^15`; integer threshold `R_B = 14.3254759085`, `r=15` sufficient, `r=14` fails; direct `Phi` threshold `R_Phi = 8.2536764785`, `r=8` fails with `Phi=1.7400e-2`, `r=9` passes; crude bound `R_512 = 18.6190913457`);
- by Proposition 1.3 (exact on-box identity `D_N(h;l0) = D_W(beta_N(h)/4;2T0)` with the `D^2=4` action/standard coupling convention), pinned `(B^0)` gives `D_N(h;l0) <= Phi(1/8192) = 2.30149097168501e-4 < 2/137`; also `<= 310547/33032192 = 0.009401343998 < 2/137`. Hence `E` holds.

Conversely, neither `T1`/`T2` nor exact two-loop tuning supplies `(P)/(M3)`; Theorem B1-2 proves this in an explicit model class. The exact missing input on the only C11-to-`E` path is therefore `ONE_BOX_P_OR_M3` (pinned one-box raw-Wilson transfer spectrum), not `B_eff` identification and not the C11 scalar chain.

**Corollary B1-1 (exact principal-box threshold dictionary used on edges).** Certified by the checker: `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.22077763383771e-4`; `log(1/delta) = 9.010852311502` (necessary gap bound `s E_1 >= 9.010852311502`); `log(7/delta) = 10.9567624606` (flux-bottom mean); `(B*)` root `x_* = 0.002711571818314235` of `2 sum_{i=0}^3 2^(3-i) log(1 + (e^(3^i x) - 1)^2) = 2/137`, `s_* = e^(x_*)-1 = 0.002715251454291249`; transfer envelope `Phi(x) = 2 sum_{i=0}^3 2^(3-i) log(1 + (e^(2^(3+i) x) - 1)^2)` has root `x_c = 9.54427902658962e-4` for `Phi(x_c)=2/137` and `Phi(1/8192)=2.30149097168501e-4`. The two maps and roots are distinct (`x_*/x_c = 2.841044`).

## 4. Sharp C11-to-`E` no-edge obstruction (PSTS x scalar model)

**Theorem B1-2 (`PROVED` model-class separation; `COUNTEREXAMPLE` to the inference that C11 outputs alone imply `E`).** Consider the following abstract consumer class:

- **Scalar exact-shooting sector.** Let `u_{j+1} = u_j - A_L - B_L/u_j` with `c_2(j) = B_L`, zero remainder, initial history at the fixed point, and contraction sequence `c_j = 1` (`sum c_j = infinity`). Then `B_eff = B_L`, `B_eff - B_L = 0`, the residual split has `(c_2^0-B_L)=0`, `L(V_inf)=Q(V_inf,V_inf)=0`, history is independent under the sharp total-contraction criterion, capacity contraction holds (`||M_0^a||=0` in the zero-tail sector), `(SI+)` is imposed on the scalar normal form, and exact two-loop tuning holds with `e_N = c_G gamma_2 log N + O_h(1)`.
- **Transfer sector.** Independently assign the neutral reflection-positive PSTS on `Z^4`:
  `Z^(N)(n) = 1 + exp(-alpha_N |n| / M_N^4)`, `|n| = n_1 n_2 n_3 n_4`, `M_N = L^N`, `alpha_N = 1/log(N+2)`.
  Its transfer operator on a spatial torus is diagonal with eigenvalues `1` and `exp(-alpha_N V(s)/M_N^4)`. For the pinned datum box `s=(2T0)^3`, `T0 = t1 M_N` with any fixed `t1 = l0/2 > 0`,
  `X^(N)_{(2T0)^3}(T0) = log(1 + exp(-8 alpha_N t1^4)) -> log 2 = 0.693147...` as `N -> infinity`, because `alpha_N -> 0`.

Since `log 2 = 0.693147... > 1/8192 = 1.2207e-4`, pinned `(B^0)` fails at every fixed box `t1`; by the `(B_tun)` equivalence `X_N(s) <= 1/8192` fails for every fixed `s`, and hence `(B_tun)`, `(B*)`, and `E` fail (the single-cubic threshold `x_*` gives `e^(x_*)-1 = 0.002715...`, also far below `log 2`; the single-cubic bound is not satisfied by this transfer spectrum either). A numeric sample at `t1=1, N=10^12` gives `X = 0.55882438 > 1/8192`.

Thus no argument using only the C11 scalar/recursion outputs (`B_eff`, residual split, `(SI+)`, capacity contraction, total contraction, `M=20` normal form, exact two-loop tuning) can derive the principal-box trace wall `E`: the fine Wilson transfer spectrum must be controlled independently by `(P)/(M3)`. The construction is an abstract PSTS x scalar model; it does not refute any actual 4D SU(2) Wilson implication and makes no claim about the true Wilson transfer spectrum. It reproduces and types the trajectory-pinning separation (`research/PINNING_ATTACK.md` section 5.1) for the C11 consumer graph.

## 5. No-edge audit to the diagonal split wall

**Theorem B1-3 (DAG audit, `PROVED` within the typed graph).** No directed path exists from any C11 node to any diagonal-split-wall node (`(H1)`, `(H2)_diag`, `BP(n,varpi)`, `BP_loc`, `M1`, `M2`, `(BL)`, `(BP_f)`, `SPF`, `Def.-44 limit`, continuum gap, or Clay). The graph has 13 wall-II nodes; reachability from all 18 C11 nodes intersects this set in the empty set. Every proposed actual-Wilson bridge would have to add at least one named missing lemma:

| Potential consumer edge | Missing Wilson input named on the edge | Structural obstruction to a shortcut |
|---|---|---|
| C11 `O4c`/`LOC2*` -> `(H2)_diag` | `SC_W_PROOF` (`SC-W`: single-slice spatial-fibre conditional variance and Schur bounds at every scale/intermediate law) | `E+FVC+(H1)+RP/rank-one transfer` does not imply `(H2)_diag` in the constrained pure-link Z2 class (S1, `D=0`, `H1` product Haar, composite `C_A >= 9 L/(16 n0) -> infinity`) |
| C11 `O4c`/`LOC2*` -> `BP_loc` | `SPF_PROOF` (`SPF-1/2/3`: local cube-resampling over intermediate non-Wilson laws) | `E+FVC+RP/rank-one transfer` does not imply `BP_loc` in the layered compact U(1) Villain class (S2; local plane-wave ratio `< varpi`) |
| `W2_H2DIAG` -> `W1_E`/`E` | `FT_W_PROOF` (`FT-W`: finite-box thermal/multiplicity and unique-vacuum control) | `(H2)+BP_loc` does not imply `E` in the flat Z2 Haar-refinement class: `D = 45 log 2 = 31.1916... > 2/137`, `(C_A,C_B,Gamma)=(1,1,1)`, `BP_loc(n_k,1)`, `BP`, `(H1)` fail |
| `W2_M1` -> `W2_H2DIAG` | `M1_PROOF_AND_M2_SUMMABLE` (fixed-window `M1` only proved near `beta=0`, leading order `beta^2` coefficient `c_2^tile(n) = (n+1)/(32 n^2(n+2))`) | no codimension-2 patch factorization proved at weak coupling |
| `W2_BL` -> `W2_H2DIAG` | `BPF_AT_CUBE_SCALE`; `(BP_f)` is proved only for `|beta_W| < 64/357 = 0.17927` | product-Gaussian and RP obstructions to universal `(BL)` |
| `W2_H1` -> `W2_BP` | `H2DIAG`; Cor. 166 supplies coarse `(H1)` `BP(n0,1/2)` only in the restricted window, not the Smith trajectory uniformly | full-range `(H2)_diag` fails conditionally on `(GC*)` on the UV wing; the IR wing is open |

The accepted C11 chain ends at a scalar exact-shooting / coefficient-attractor statement for the principal-box trace wall; it supplies no cube-resampling, spatial-fibre, or intermediate-law estimate. This is consistent with the seed no-edge audit and sharpens it by locating the missing hypotheses on typed edges. The two separators are quoted from `research/WALLS_EQ.md` (constrained pure-link classes, not finite-beta 4D SU(2) Wilson counterexamples); they show that no structural/gauge-positivity shortcut can replace `SC-W`, `SPF`, and `FT-W`.

## 6. No-edge audit to constructive existence, C10, C12, C13, C14

- **C11 -> positive existence chain:** no path to `UV-OS transfer`, `UV transfer`, C10 `(CF)_SN`, `(CB0)`, `(CB1)`, C14 `(I1)`, C14 `(I2)`, C12 transients, or the independent mass-gap seed. The only C11-to-existence edge is `C11_M20 -> EX_L10_CFN` with missing hypothesis `SI_PLUS_AND_L10_LOCK`: the scalar CFN normal-form consumer, not a constructive RG map, UV measure, or mass-gap theorem.
- **C10 constructive RG:** `(CF)_SN`, spin-network positivity, `A_K`, terminal landing `(CB0)/(CB1)` remain independent roots; C11 provides no spin-network sign or norm input. Conversely C10's constructive chain does not supply the C11 scalar `B_eff` value.
- **C12 literal L10/transients:** C11 supplies the conditional `M=20` CFN normal form and `T1/T2/T3` typing, but literal `(E1)` still requires the transient-centering edge `EX_TRANSIENTS -> EX_L10_CFN` (`TRANSIENT_CENTERING_T`: `c_2(R_*^G - L^k R_*^G) = B_L` for all `k`). C11's CE-1/CE-2 obstruction adds the infinite-dimensional requirement: capacity contraction or weighted Dini, not spectral exclusion of eigenvalue `1` alone.
- **C13 UV/OS:** `UV transfer` and `UV-OS` remain separate roots. The exact C11 `O4c` constant package does not discharge the line-level print readings `(W),(H),(A),(TL),(B5')` or the constructive continuum measure. The `complex-B` holomorphy edge stays at RG2 OCR reading; strict print-only `(A1-C)` is `OPEN`.
- **C14 OPE/Ward/reconstruction:** `(I1)` bad-field conditional-sup and `(I2)` residual exponent `gamma>1` have no C11 inputs; C11 rank-4/5 Wick combinatorics does not supply the weighted density floor or exact subtraction.
- **Mass gap / Clay:** `W2_GAP -> EX_CLAY` requires `CONSTRUCTIVE_CONTINUUM_EXISTENCE`; no C11 node reaches `W2_GAP` or `EX_CLAY`.

## 7. Constant certification and reproducibility

`python3 bridge_checks.py` produces `checks_output.txt` with **SUMMARY PASS=48 FAIL=0 TOTAL=48** and writes `interface_dag.csv`. Pure Python 3 stdlib (`decimal`, `fractions`, `csv`, `collections`), deterministic, no network or external files. Sections verified:

1. **Constants and thresholds (exact rational/decimal):** Machin pi; `gamma_2=51/121`; `B_L/A_L=17/(11 pi^2)`; `A_L(13)`, `B_L(13)` brackets; `149/1000 < B_L(13) < 3/20`; `c=1/8192`; `delta=e^c-1`; `log(1/delta)=9.010852311502`; `log(7/delta)=10.9567624606`; `x_*`, `s_*`, `x_c`, `Phi(1/8192)`, `310547/33032192`; threshold ratios `R_B`, `R_Phi`, `R_512`; exact integer inequalities for `r=14,15`; direct `Phi` thresholds at `r=8,9`.
2. **`M=20` vs `M=32` transfer thresholds:** `T1(M=20,L=13) = 16.12375` in log10 `u`, `T1(M=20,L=3) = 16.37267`, `T5(M=20) = 39.20735`; `T1(M=32,L=13)=29.79345`, `T5(M=32)=70.89559`; strict decrease verified.
3. **Wick/interface arithmetic:** 23 pairings `1+3+1+3+15`, 463 monomials `4+27+9+48+375`, row-sum channel coefficient sum `15`, and `min(kappa_0/2, delta_0/16) <= min(kappa_0/2, 3 delta_0/16)`.
4. **PSTS separation:** `log 2 > 1/8192`; numeric PSTS sample `X(t1=1,N=10^12)=0.55882438 > 1/8192`; `c_G gamma_2 = B_L/A_L`; scalar-recursion compatibility check.
5. **Graph audit:** acyclic (51/51 nodes, 50 edges); no C11-to-wall-II path; no C11-to-blocked-existence path; every `C11_T1/T2 -> W1_E` simple path crosses `ONE_BOX_P_OR_M3`; every cross-layer edge has a nonempty missing hypothesis; node counts 18/9/13/11.

## 8. Errata and adjudications from the interface audit

1. **Torus-split rate discrepancy (open until independent certification).** The seed reports state `kappa_V^(2) = min(kappa_0/2, delta_0/16)` and `min(kappa_0/2, 3 delta_0/16)` in different places. Both are algebraically valid upper bounds only if the sharper leg-count proof is supplied; the interface adopts the conservative `min(kappa_0/2, delta_0/16)` on every edge and does not propagate `3 delta_0/16`. This changes no qualitative consumer conclusion and no exact constant in this report.
2. **Two distinct roots `x_*` and `x_c`.** The single-cubic `(B*)` equation uses `e^(3^i x)` with root `x_* = 0.002711571818314235`; the transfer envelope `Phi` uses `e^(2^(3+i) x)` with root `x_c = 9.54427902658962e-4` and `Phi(1/8192) = 2.30149097168501e-4`. The checker certifies both separately; they must not be conflated on consumer edges.
3. **Pinned-box enlargement is load-bearing.** Same-`t0` pinning from the moving-box along-tuning datum is not implied: the zero-one law gives only `u^(1/2)/64 = 0.01114 > 1/8192`. The interface uses an enlarged fixed `l0` (`R_B=14.3254759085`; `r=15` sufficient) or the direct `(M3)` pinning input; this is a constant change in `l0`, not a logical gap.
4. **`B_eff` alone is scheme-dependent; `B_eff - B_L` is invariant.** Under Laurent changes `A'=A`, `B'=B`, `C'=C+B c0 - A c1`; under log shifts both `B_eff` and `B_L` shift by `s A_L`. The consumer must pin `u = 1/g^2 = 4x` before quoting `B_eff` alone.
5. **Labels not promoted.** `B_eff = B_L`, `B_eff <= B_L`, actual-Wilson `(SI+)`, actual `(P)/(M3)`, `(O4c)` unconditional, FVC/E/FVC, `(H2)_diag`, and mass gap remain `OPEN`. No theorem here closes them; the import theorem is conditional on the named independent one-box input, and Theorem B1-2 shows that input cannot be removed from the C11 consumer route.

## 9. Exact verdict labels

- Typed interface DAG, reachability/no-edge audit, constant evaluation, and `M=20` threshold comparisons: `PROVED` graph/arithmetic, with decimal-certified threshold brackets (labelled `NUMERICAL` where roots are decimal-certified only).
- Theorem B1-1 principal-box import: `PROVED-CONDITIONAL` on the named C11 bundle, `(SI+)`, `B_eff` sign/equality, and the independent one-box input `(P)/(M3)`; the implication `(P)/(M3) -> E` and the exact constants are quoted/proved in the cited notes.
- Theorem B1-2 PSTS x scalar separation: `PROVED` in the explicit abstract model class and `COUNTEREXAMPLE` there; not a 4D Wilson counterexample.
- Theorem B1-3 no-edge audit: `PROVED` within the typed graph; class separators quoted; actual-Wilson bridges remain `OPEN`.
- Actual 4D SU(2) Wilson `(O4c)`, complex-`B` print-only lock, `c_2^inf = B_L`, history independence, `B_eff = B_L` or `<= B_L`, `(SI+)`, `(P)/(M3)`, `(H2)_diag`, `BP_loc`, mass gap, existence, and Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
