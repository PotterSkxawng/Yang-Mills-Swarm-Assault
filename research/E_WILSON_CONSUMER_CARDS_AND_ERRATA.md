# Scope-Enforced Consumer Cards and Errata for the Wilson Finite-Box Defect Seed `E^+`

**Role:** consumer-facing theorem-card and errata sheet for the actual 4D SU(2) Wilson atom `E_WILSON`.
**Status:** the atom is **OPEN**. Nothing in this note proves or refutes it, and no Clay target is proved or refuted.

## 1. What the target is

Fix `G=SU(2)` in the fundamental representation, an odd block factor `L>=13`, `h>=h_F>=h_1`, the odd cube side `M_B`, lattice spacing `a_N=L^{-N}` and the exact-shooting coupling `beta_N(h)`. For an admissible side `S in 2 M_B N`, let `Z_N(S)` be the periodic four-dimensional SU(2) Wilson partition function with no sources, and set

`D_N(h;S) := 16 log Z_N(S) - log Z_N(2S)`.

The shortest-chain Wilson leaf is Smith's one-sided defect seed

`E^+ : exists admissible ell_0, exists K >= 1, for all N >= K: D_N(h;ell_0) <= 2/137.`

Quantifiers are `exists ell_0 exists K forall N>=K` (not a subsequence, no absolute value). The constants `ell_0`, `K` and the rate `m_{ell_0}` may depend on fixed data but not on `N` or on a moving box `ell_N`. There is no uniformity in `G`, `h`, or over dictionaries. On reflection-positive Wilson theory, purity gives `D_N = -sum_i w_i log P_i >= 0` with `w=(8,4,2,1)`, so the natural variable `q := C_* sup_{N>=K} D_N` is nonnegative.

## 2. Distinct objects that consumers must not conflate

- `E^{±}` (`|D_N(h;ell_0)|<=2/137` eventually) is strictly stronger than `E^+`. In the abstract positive-partition class, `log Z_r(S) == -1/15` gives `D_r == -1`, satisfying `E^+` with `K=1` while failing `E^{±}`, `0<q`, and nonnegativity; this witness is not reflection-positive Wilson.
- `D_inf(h;ell_0) < 2/137` implies `E^+`; `E^+` implies `D_inf <= 2/137`. At the boundary `D_inf = 2/137` both outcomes occur in the abstract class, so the strict inequality is sufficient but not equivalent.
- The tuned-box trace criterion `X_T <= 1/8192`, `(FL_princ)`, `(B_tun)` and `(B_*(x))` are separate analytic notions. The bridge `X_{(2S)^3}(S) <= 1/35072 => D(2S) <= 512 X <= 2/137` is one-way only. The equivalence `(B_*(x)) <=> E^+` holds only on the quoted window `0 < x <= x_*` and remains conditional. Fixed-slice ceilings `X_T > c` do not refute `E^+`.
- `(H2)_diag`, `H1`, `BP_loc` are a distinct Wall-II branch. No accepted edge connects them to `E^+` in either direction.

## 3. Consumer theorem cards

### Card A - exact target lock (`OPEN`)
`E_WILSON = E^+`; fixed data and quantifier order as in Section 1; `0 < q < 1` is required for the logarithmic gap formula (on actual Wilson `D_N>=0`; `q=0` is the degenerate rank-one case, not a gap failure). Missing hypothesis: `E^+` itself.

### Card B - object separation (`PROVED` definitions and abstract witnesses)
The implications and witnesses of Section 2 are exact. The non-implication `E^+` does not imply `E^{±}` and the boundary behavior of `D_inf` are demonstrated by explicit abstract families.

### Card C - tuned-box class-extremum kill test (`PROVED`, class-only method obstruction)
For a positive diagonal link-representation operator `D` with eigenvalues `d_0>=d_1>=...>0`, `m=e^{-beta P}`, `M=e^{beta P}`, and any positive gauge-invariant operator `K` with `mI <= K <= MI`, put `T_D=D^{1/2} K D^{1/2}` and `X_T = log(Tr T_D^T / lambda_max(T_D)^T)`. Then

`min_K X_T = log(1 + e^{-2 beta P T} sum_{i>=1} (d_i/d_0)^T)`,

attained by `K_* = mI + (M-m) P_0`. At `beta=1` on the one-site torus, `delta = e^c - 1` with `c=1/8192`:

- `T=2`: exact gauge-invariant class exponent `0.0100609331 delta`; tight product upper bound `0.0203985015 delta`; full-space upper bound `0.0467963399 delta`; all are below `delta`, so the class infimum is below `c`. Older `0.14033 delta` numbers used an overcounted single-link multiplicity and are superseded.
- `T=3`: the class infimum is again below `c` (all corrected upper bounds are below `delta`; the superseded full-space upper bound is `5.34594e-5 delta`).
- `T=1`: exact gauge-invariant ratio `29.997 delta`, with low-sector lower ratio `23.066682 delta > 1`, so the class infimum is above `c`.
- The admissible class element `K=mI` gives `X_T(K=mI) = log(Tr D^T/d_0^T) >= log(1+Q_T)`, where `Q_T = 3 r_1^T + 6 r_1^{2T} + 5 r_1^{3T}` and `r_1 = I_2(1)/I_1(1)`. Since `Q_2 = 0.1940101...` and `Q_3 = 0.0427379951...` exceed `delta`, any class-wide claim `X_T <= c` is false: the class straddles `c`.

Scope qualification. The class-only lower-bound route to `X_T>c` is dead at `beta=1`, `L=1`, `T=2,3`; for `T>=3` with `L=1` and all `beta>0`; for `L>=2`, `T>=3` and all `beta>0`; hence on the moving principal box once `T_N>=3`. It is **not** dead at every `T>=2` box: class-only lower bounds do prove `X_2>c` on the fixed one-site box `T=2` for `beta in [1/30, 12/25]`. Killing a class-only route is a method kill only; actual-Wilson `X_T` on the moving principal box and `E^+` remain `OPEN`.

### Card D - conditional mass-gap floor from `E^+` (`PROVED-CONDITIONAL`)
Assume `E^+` at admissible `ell_0, K`; `0<q<1`; the existence half and OS-base hypotheses; and dyadic sides `ell_N=2^{j_N} ell_0` with `j_N>=1` and `N 2^{-j_N}->0`. Full-field conclusions add the stress and frame/sharp-time leaves; all-group conclusions add `ALL_G_LIFT`. Then:

- Printed constant `C_* = 1708/25`: `q <= 3416/3425 < 1`, `1-q >= 9/3425`, and `m_{ell_0} >= ell_0^{-1} log(3425/3416)` with `log(3425/3416) in (0.002631195, 0.002631196)`.
- Rounded-majorant optimum `C_opt_rat in (68.1822091741, 68.1822091742)`: conditional floor `m_{ell_0} > 93/(20000 ell_0) = 0.00465/ell_0`.
- Exact-envelope optimum `C_exp in (68.0041, 68.00419)`: `q_exp = (2/137) C_exp < 1` and conditional floor `m_{ell_0} > 363/(50000 ell_0) = 0.00726/ell_0`, a factor `242/155` above the `93/20000` floor.
- Fallback `C_new = 426149/6250`: conditional floor `m_{ell_0} > 23/(5000 ell_0)`.

All floors are conditional on `E^+` and the existence half. None is an unconditional mass gap.

### Card E - tuned-box arithmetic bridges (`PROVED` arithmetic and one-way bridges)
`Phi_*(c) = 2.79425235e-5 < 2/137`; `512/35072 = 2/137`; `1/35072 < 1/8192`; `x_* in (0.00271157, 0.00271158)`; `sigma_W1 = e^{x_*}-1 = 2.715251454291e-3`; at `x0=13/5000`, `Phi_*(x0)` is bounded above by `4510755686051960411795948830/315434892055266535668205698961 < 2/137` (an upper bound, not an equality); the dyadic thresholds satisfy `9.8926626483e-4 > 1/8192 > 6.6861213784e-5`, giving the `j=11` dyadic repair for printed `C_*`. Moving-principal-box `X_T>c` remains `OPEN`.

### Card F - distinct H2/H1/BP_loc branch (`PROVED-CONDITIONAL`, no `E^+` edge)
`GAP_H2 = {H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` (four open leaves; three only on a quoted range), `GAP_TARGET` has 30 minimal cuts with `H1` open, `BRIDGE_H2` has 11 open leaves. Constants: `varpi = min(1/2, 1/C_A)/Gamma <= 1/2`; `m_*^imp = varpi/(16 e^2 ell) <= 1/(32 e^2 ell)` with `1/(32e^2) in (0.0042292, 0.0042293)`; `m_* = 16 varpi/(625 e^2 ell) <= 8/(625 e^2 ell)` with `8/(625e^2) in (0.0017322, 0.0017323)`; `m_*^imp/m_* = 625/256 = 2.44140625`; `(625/256)(16/625)=1/16`. Model-class separators only: `45 log 2 > 2/137`, `15 log 2`, and inert multiplicity `15*(128/137)-14 = 2/137` with `exp(128/137) in (5/2,3)`. No accepted edge connects this branch to `E^+`.

### Card G - shortest-chain bookkeeping (`PROVED` finite-graph logic)
The canonical 41-node consumer graph has 29 open leaves, 16 rules and 43 edges and is acyclic; frontier bundle/cut counts are: `OS_BASE [5]/5`, `E_PLUS [1,1,1,1,3,5]/15`, `GAP_SEED [6,6,6,6,8,10]/20`, `GAP_H2 [4]/4`, `BRIDGE_H2 [11]/11`, `WIGHTMAN_SCALAR [7,7,7,7,7,9,11]/21`, `WIGHTMAN_ALL [11,11,11,11,11,13,15]/25`. In the coarser repaired graph, the unique minimal Clay bundle is the eight-leaf set `{BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` with eight singleton cuts (seven if the printed Balaban package is accepted), plus `ALL_G_LIFT` for all groups. `E_WILSON` is never a rule head, so no derivation of `E_WILSON` from gap, H2 or existence nodes is circular. The exact Wightman/existence frontier node is the terminal-clustering leaf `E_HYP`; `E_WILSON` is a strictly stronger sufficient seed one-way. The 29 canonical open leaves comprise five OS-base leaves (`B5_READING`, `B6_READING`, `SMITH_4.5`, `SMITH_5-11`, `R47`), `E_SEED`, `E_HYP`, `I2`, the four H2/H1 leaves, `FB`, `RB`, the four frame/sharp-time leaves, `CB0`, `CB1`, `UPT`, the polymer triple `CF_SN`, `REF_KP`, `L7_TAIL_TRUNC`, and the O4 quintuple `O4a`, `O4bplus`, `O4c`, `UNIF_C2`, `V4_P`; all remain `OPEN` (`R47` is a proof sketch with gaps).

### Card H - actual-Wilson fixed-slice ceilings are not `E^+` (`PROVED`, fixed slice only)
On the fixed one-site torus `(1,1,1)`, actual untruncated 4D SU(2) Wilson theory satisfies `X(1) > 0.699862173 = 5733.2709 c` at `beta=1, T=1`; `X_1 > c` for all `beta in [1/5000, 8/5]`; `X_2 > c` for all `beta in [1/30, 12/25]`; and at `beta=1`, `X_T > c` for `T=3,4,5,6,7` with certified lower bounds `522.9223c`, `149.8583c`, `42.2499c`, `11.8555c`, `3.3222c` from a Wilson-specific four-state parity-sector compression (`alpha = 1.758811885305...`, `lambda_max <= 6.279606331929...`). At `T=8` the same bound is `0.9306c < c`; the actual `X_8` is OPEN. In contrast, the class-only two-sided-range bound is below `c` for `T>=3`, e.g. at `beta=1, T=3` it is at most `3.00100504198e-8 < c/1000`, while the actual Wilson `X_3` is at least `0.063833288691`. All of these are fixed, non-principal, finite boxes; none is the moving principal box, the exact-shooting sequence, `(B_tun)`, `(B_*(x))` or `E^+`, and none proves or refutes `E^+`.

## 4. Errata summary

1. Superseded class-extremum numbers (`0.14033 delta`, `5.346e-5 delta`) replaced by the canonical `T=2` values `0.0100609331 delta` exact gauge, `0.0203985015 delta` tight product upper bound, `0.0467963399 delta` full-space upper bound; the infimum-below-`c` conclusion survives.
2. "Class-only `X_T>c` dead at any `T>=2`" must be read window-specifically: class lower bounds do prove `X_2>c` on `T=2, beta in [1/30, 12/25]`; the route is dead at `T>=3` (one-site, all `beta`), at `L>=2, T>=3` (all `beta`), and on the moving principal box.
3. The `K=mI` branch is confirmed: `X_T(K=mI) >= log(1+Q_T) > c` at `T=2,3`, with no `e^{-6T}` prefactor (that prefactor belongs to the class infimum at `K_*`); `K=mI` is a scalar class element, not the Wilson multiplication.
4. `93/(20000 ell_0)` is the rounded-majorant floor; the exact-envelope floor is `363/(50000 ell_0)`, and printed/fallback constants give `log(3425/3416)/ell_0` and `23/(5000 ell_0)` respectively. Label each.
5. Use distinct names: `s_seed=2/137`, `x_*`, `sigma_W1=2.715251454291e-3`, `s_opt_exp=0.014692268124327772`; never a bare `s_*`.
6. A route kill or errata/card finding never counts as an atom kill or closure; fixed-slice ceilings satisfy at most a success clause for a finite box at `T>=2`, not the moving principal box, and never promote the atom.
7. Fixed-slice `T=3..7` results are fixed `(1,1,1)`, `beta=1` only; `X_8` and `T>=8` remain OPEN.
8. The frozen target line omits the admissibility `ell_0 in 2 M_B N` and the gap formula's hypotheses; the source-faithful statement includes them, and the gap floor is conditional on `E^+` plus the existence half and `0<q<1`.
9. The `K=mI` class element proves `X_T(K=mI)>c` at `T=2,3` (and `T<=7`) at `beta=1,L=1`, but falls below `c` at `T=8`; it is not a `T`-uniform counterexample to class-wide `X_T<=c`. The single-link convention is `omega(g)=sum (n+1)c_n chi_{n/2}(g)` with block dimension `(n+1)^2`; older mixed displays overcount.

## 5. Bottom line

The one-sided Wilson defect seed `E^+` remains **OPEN**; no proof and no actual-Wilson counterexample is accepted. The tuned-box class-only route is obstructed on the windows stated above, the class straddles `c`, actual-Wilson fixed-slice ceilings exist for `T=1..7` on a fixed non-principal box but say nothing about the moving principal box or `E^+`, and all 29 canonical open leaves, existence, UV-OS, Wightman reconstruction, uniqueness, the continuum mass gap, `(H2)_diag`, `BP_loc`, and the Clay problem remain OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
