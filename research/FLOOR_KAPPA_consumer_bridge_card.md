# Consumer Bridge Card for the Corrected OPE Density-Floor Threshold

**Theme:** principal · Exact kinematic channel algebra · Consumer/bridge card

## 1. Result summary

The order-aware channel algebra of the OPE → stress/Ward → scalar Wightman reconstruction branch has the exact worst remaining exponent

```
sigma_fixed(kappa) = max(1, kappa),      sigma_fixed(kappa) < 2  <=>  kappa < 2
```

under fixed `{0,4,5}` subtraction and full Taylor source `m=0,1,2`. The previously quoted `kappa<1` boundary (and `sigma=1+kappa`) comes from dropping the Taylor order `m` from the raw summand; it is correct only as the `m=0` specialization and is stale as the exact threshold. `kappa<1` remains sufficient, never exact. Removing the first-order `d_C=6` channel alone is power-neutral: the ceiling stays `kappa<2` without any extra `d_C=6` vanishing theorem, while the actual `d_C=6` multiplicity is `889 != 0` (bosonic `1048` and ambient `1373` are different objects). All results are exact finite/kinematic algebra and exact rational arithmetic; no actual 4D SU(2) Wilson OPE, density floor, subtraction, reconstruction or mass-gap theorem is claimed or refuted, and every actual-Wilson leaf remains open.

## 2. Exact theorem and witnesses

With `a=L^{-N}`, `s_j=aL^j=L^{j-N}`, residual order `w`, Taylor order `m`, channel dimension `d`, floor exponent `kappa` (`w_min(s) >= c s^kappa (log 1/s)^K`) and damping `theta`, the order-aware raw sum is

```
R_m(w,d;kappa,theta) = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa},
```

with exact closed forms (`p=m+d-w-kappa`): `p>0: a^{w-7+theta}L^m(1-L^{-Np})/(L^p-1)`; `p=0: a^{w-7+theta}L^m N` (critical log); `p<0: a^{m+d-7-kappa+theta}L^m(1-L^{Np})/(1-L^p)`. Hence

```
sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta).
```

B4 order-zero selection gives `Hom_{B4}(R4 x V4, V_d) = (0,0,53,0)` at `d=0,4,5,6`; first-order channels exist at `d=0,4` and every even `d>=6` (`3,40,889,...`); second-order channels at odd `d>=5`. After exact subtraction `{0,4,5}`, the retained channels are: `m=0,w=7` odd `d>=7` (`max(0,kappa)`); `m=1,w=6` even `d>=6` (`max(1,kappa)`); `m=2,w=7` odd `d>=7` (`<=max(0,kappa-2)`). Therefore `sigma_fixed(kappa)=max(1,kappa)` and `sigma_fixed(kappa)<2` iff `kappa<2`. The `(IB_eta)` per-step condition is `kappa+eta <= m+d-5+theta` (at `m=1,d=6`: `kappa+eta<=2`); the window is `eta in (0,1]` for `0<=kappa<=1` and `eta in (0,2-kappa]` (open iff net log power `Q>0`) for `1<kappa<2`, i.e. `eta_max = min(1, 2-max(1,kappa))`. With damping `theta>0`, `sigma_fixed(kappa,theta)=max(1,kappa)-theta` and the threshold is `kappa<2+theta`.

Exact rational witnesses (all recomputed in exact `Fraction` arithmetic):
- `kappa=3/2`, `m=1,w=6,d=6`, `L=16`: `R_1 = 64^N (64/3)(1-4^{-N}) ~ a^{-3/2}`, `sigma_1 = 3/2 < 2` (stale m-dropped value `5/2 >= 2`). With `eta=1/4`, `Q_j = 16 s_j^{1/4}` has `max_j Q_j = 8` for every `N`; `kappa+eta = 7/4 <= 2`, whereas the stale criterion `<=1` rejects.
- `kappa=1`, `m=1,w=6,d=6`: critical log `R_1 = a^{-1} L N` (`= 16^N*16*N`), `a^2 R_1 = a L N = 16^{1-N} N -> 0`, `sigma = 1 < 2` (not 2); `eta in (0,1]` is admissible.
- `kappa=2` boundary: `R_1 = a^{-2}(256/15)(1-16^{-N})`, `sigma = 2` exactly (strict `kappa<2`).

Minimal subtraction and staircase: removing all allowed `d<=M` (`M>=5`) gives `q_min(M)=M-4` (`M` even) / `M-3` (`M` odd), `sigma_M(kappa)=max(1, kappa-q_min(M)+2)`, ceiling `kappa<q_min(M)`. For `kappa in [2j,2j+2)` (integer `j>=0`) the unique inclusion-minimal downward-closed subtraction is `{0,4,5,...,5+2j}` (connected variant `{4,...,5+2j}` only if `d_C=0` is also killed by connectedness), worst retained channels `m=0,d=7+2j` and `m=1,d=6+2j`, `sigma_worst=max(1,kappa-2j) in [1,2)`, ceiling `kappa<2j+2`. Windows have width 2, not 1. Exhaustive `2^9`-subset enumeration over `{0,4,5,6,7,8,9,10,11}` on the quarter grid `0<=kappa<=4.5` confirms unique minimal `{0,4,5}` for `kappa<2`, `{0,4,5,6,7}` for `2<=kappa<4`, `{0,4,5,6,7,8,9}` for `4<=kappa<=4.5`. At the boundary `kappa=2` the prefix `{0,4,5}` gives `sigma=2` and `{0,4,5,6,7}` gives `1`.

Role of `d_C=6`: removing `d_C=6` alone leaves `m=0,d=7` (`max(0,kappa)`) and `m=1,d=8` (`max(1,kappa-2)`), whose maximum is still `max(1,kappa)`: power-neutral. Removing all of `m=1` (after `{0,4,5}`) gives `sigma=kappa` from `m=0,d=7` but the ceiling stays `kappa<2`. Raising the ceiling to `kappa<4` requires removing both `d=6` and `d=7` (`M=7`).

Exact weight-6 multiplicity: actual `V6 = Lambda^3(L2) + L2(x)J4 + Sym^2(DF20)`, dim `500=20+270+210`; actual `Hom_{B4}(Sym^1 R4 x R4 x V4, V6) = 889 = 36+473+380` (nonzero); bosonic `V6bos` dim `590`, multiplicity `1048`; ambient `V6big` dim `780`, multiplicity `1373`; kernel `1373-889=484=159+325`; `m=3:4413`, `m=5:12326`; order-zero `Hom(R4 x V4,V6)=0`, `Hom(R4 x V4,V5)=53`; `C6(F0)=6`.

## 3. Consumer map and missing hypotheses

The C14 refinement replaces the stress input `I2` by the four named open roots `{I1_EXT, OPE_EXT, SUB, FLOOR}` on a sufficient route to `I2`. The floor threshold above binds only the `FLOOR` leaf inside that refinement.

| Consumer | Frontier | Relation to the corrected floor threshold | Missing actual-Wilson hypotheses |
|---|---|---|---|
| Smith E / Wall-I gap route: `E`, `GAP_H`, `SPECTRAL_GAP`, `E4_COORD`, `FVC_DYADIC` | `{BAL, R47, E}` | No edge from `FLOOR`. Constants unchanged: `C*=1708/25`, `s*=2/137`, `q=3416/3425`, `1-q=9/3425`, `0.002631195<log(3425/3416)<0.002631196`, `C_new=426149/6250`, `q_new=426149/428125`, `1-q_new=1976/428125>23/5000`, gap rate `>= l0^{-1} log(3425/3416) > 23/(5000 l0)`, tuned-box floor `93/(20000 l0)`, ceilings `m_*<=8/(625e^2 l)`, `m_*^{imp}<=1/(32e^2 l)`, ratio `625/256`. | `BAL`, `R47`, `E` (terminal-clustering seed `D_N(h;l0)<=2/137` for all `N>=K` on an admissible side) |
| Numerical mass gap | Wall-I `{BAL,R47,E}`; Wall-II `{H1,H2_DIAG,DEF44,Z_AC}` | No edge from `FLOOR` on either wall. Wall-II constants: `varpi=min(1/2,1/C_A)/Gamma<=1/2` iff `C_A<=2, Gamma=1`, `q_n=(2+1/n)^4`, `q_2=625/16`. | `E` or `{H1,H2_DIAG,DEF44,Z_AC}`, plus `BAL,R47` |
| Mass-gap QFT content and scalar Wightman: `EUCL_SCALAR`, `E1_SCALAR`, `RECON`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR`, `JOINT_SPEC`, `MASS_GAP_QFTCONTENT`; with frames `E1_FRAME`, `WIGHTMAN_ALL` | base `{BAL,R47,E,I2}`; refined `{BAL,R47,E,I1_EXT,OPE_EXT,SUB,FLOOR}`; frame additions `SD_FRAME, WARD_FRAME, AN_FRAME`; `WIGHTMAN_ALL` adds `SHARP_TIME` | Binds the `FLOOR` leaf: `w_min(s)>=c s^k` with `k<2` under `{0,4,5}` (or a stronger prefix); use `sigma_fixed=max(1,k)` and `eta_max=min(1,2-max(1,k))`; `H_VANISH_D6` is not load-bearing. | `E`; `I1_EXT`; `OPE_EXT`; `SUB`; `FLOOR` (actual-Wilson pointwise floor at `k<2`); `BAL,R47`; for frame/all-field `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME` |
| UV-OS: `OS_BASE`, `SCALAR_SD`, `OPE_WORD`; constructive route | `OS_BASE={BAL,R47}`; `OPE_WORD={BAL,R47,I1}` | No edge from `FLOOR`. Positivity alone gives only `kappa=infinity`: `N_P(n)=6n^2(n+1)^2<=24n^4`, `rho_B>=exp(-2 beta N_P)>=exp(-48 beta n^4)`, `k_eff>=12 beta n^3->infinity`. | `BAL`, `R47`; constructive route adds `UV_STEP_INVARIANCE`; OPE word base uses `I1` |
| `(H2)/(H1)/BP_loc` / Wall-II: `DIAG_BP`, `WALL2_GAP` | `{H1,H2_DIAG}` -> `DIAG_BP`; `{H1,H2_DIAG,DEF44,Z_AC}` -> `WALL2_GAP` | No edge from `FLOOR`; any card citing `kappa<1` or `kappa<2` as an H2/BP_loc premise is a scope leak. Four-block Schur criterion: `L_KK-C_A^{-1}I>=0`, `C_B^{-1}T_c|_W<=L_WW-L_WK(L_KK-C_A^{-1}I)^{-1}L_KW`; zero-coupling margin `1+2/n`; layered sign-character class at `lambda=15/16`; `q_2=625/16`, `625/256`. | `H1`, `H2_DIAG`, `BP_SIGN_CHAR_LAYERED`, `DEF44`, `REG_Z_AC`, uniform `lambda_min(L_KK)` and `C_A,C_B,Gamma` floors |
| Shortest Clay chain: coarse bundle `{BALABAN_B1_B3,R47,I2_STRESS,E_WILSON,AN_FRAME,SD_FRAME,WARD_FRAME,SHARP_TIME}`; leaf-explicit 11 adds `{B5_READING,B6_READING,SMITH_4.5,SMITH_5-11}`; C14-refined 14 replaces `I2_STRESS` by `{I1_EXT,OPE_EXT,SUB,FLOOR}` | 8 coarse leaves / 8 cuts; 11 leaf-explicit; 14 C14 leaves / 14 cuts (10 singleton common + 4 pairs); all-group adds `ALL_G_LIFT` (not needed for SU(2)) | Leaf content changes only: the refined `FLOOR` leaf reads `k<2` exactly; `k<1` sufficient only; `H_VANISH_D6` neutral; no leaf removed and no actual-Wilson row promoted. | all leaves of the chosen bundle (`BALABAN_B1_B3`, `R47`, `I2_STRESS` or its four roots, `E_WILSON`, `AN_FRAME`, `SD_FRAME`, `WARD_FRAME`, `SHARP_TIME`, plus the four reading leaves for the leaf-explicit bundle) |

Non-reachabilities: `I1` is not an ancestor of `STRESS_WARD`, `WIGHTMAN_SCALAR`, `MASS_GAP_QFTCONTENT` or `GAP_H`; `E` is not an ancestor of `OS_BASE`, `OPE_WORD` or `STRESS_WARD`; `I2` is not an ancestor of `GAP_H`, `SPECTRAL_GAP`, `E4_COORD` or `FVC_DYADIC`; the four C14 roots are never ancestors of `SPECTRAL_GAP`, `GAP_H`, `FVC_DYADIC`, `DIAG_BP` or `WALL2_GAP`.

## 4. Stale consumer text to replace

Any consumer line, ledger or card that quotes `sigma=1, kappa<1`, `sigma=1+kappa`, `eta in (0,1-kappa)`, `eta=(1-kappa)/2`, the unit-step staircase `{0,4,...,5+n}`, or treats `H_VANISH_D6` as the source of a `kappa<2` ceiling must be replaced by: `sigma_fixed(kappa)=max(1,kappa)`; exact threshold `kappa<2`; `kappa<1` sufficient only; `eta_max=min(1,2-max(1,kappa))`; `H_VANISH_D6` power-neutral; actual `d_C=6` multiplicity `889 != 0`; `kappa<4` requires `{0,4,5,6,7}`. The `m`-dropped staircase remains valid only as the `m=0` specialization and must be labelled as such when cited. The positivity obstruction `kappa=infinity`, the averaged-`L^q` counterexample (`C_q=w/p^{1/q}=1` vs pointwise constant `w/p=k^{q-1}->infinity`), the scalar-versus-full spectral tower, and the Wall-II arithmetic are independent of this correction and remain valid.

## 5. Scope and reproducibility

All results are exact finite/kinematic channel algebra, exact rational identities, exhaustive finite enumeration, and exact constants. Every actual 4D SU(2) Wilson leaf - existence/UV-OS, OPE/source extensions, coincident subtraction, density floor, stress/Ward input, reconstruction, frames, sharp-time fields, `(H2)_diag`, `(H1)`, `BP_loc`, continuum mass gap and the Clay problem - remains open. The deterministic pure-standard-library checker reproduces all listed witnesses, the 512-subset enumeration, the staircase and damping shift, and the literal 384-element signed-permutation character averages (actual `889`, bosonic `1048`, ambient `1373`, kernel `484=159+325`) with 62 checks and 0 failures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
