# Consumer theorem cards for E, mass gap, and H2 with actual-Wilson scope and overclaim corrections

## Summary

We package consumer-ready theorem statements and exact constants for the single-box trace criterion `E`, the conditional mass-gap rate schedule, and the block-averaging `H2` interface. The packet enforces actual 4D SU(2) Wilson scope: finite-N transfer identities are separated from abstract positive-transfer inequalities and from conditional Smith/OS implications, and every missing dynamical hypothesis is named. We independently re-certify all quoted constants by exact rational and fixed-point interval arithmetic (`99 PASS / 0 FAIL`) and correct seven inherited overclaims/errata, including a false strict upper bound, two colliding constants named `C_opt`, stale ascent/gap constants, a `Phi_MAC`/`Phi_*` and `x_crit`/`x_*` naming overclaim, and an incorrect naive H2 threshold.

**Scope labels.** `PROVED` = finite-N exact algebra, abstract positive-transfer inequalities from stated quoted ingredients, exact rational/interval arithmetic, or finite-dimensional model-class statements. `PROVED-CONDITIONAL` = implications on explicitly named open actual-Wilson inputs and quoted Smith/OS inputs. `OPEN` = actual 4D SU(2) Wilson quantities and the Clay mass gap. No toy, finite-slice, adjacent-dimension, or conditional result is promoted to an actual Wilson theorem.

## 1. Consumer theorem cards

### Card E-1 - Single-box twist-to-trace criterion (`PROVED`, finite-N exact algebra)

On a finite rectangular spatial 3-torus at finite `N`, `beta>0`, time `T`, let `R` be the normalized reflection-positive Wilson transfer operator, `C_k` (`k in Z_2^3\{0}`) the commuting centre twists, `Z_e=Tr(Pi_e R^T)`, `Z=sum_e Z_e`, `p_e=Z_e/Z`, `z=Z_0-1`, `p_flux=1-p_0`, `q=p_flux/(1-p_flux)=phi/(1+z)`, `r_k=Tr(C_k R^T)/Z`, `d_k=1-r_k`, `X=log Z`. The Walsh dictionary gives `p_e=(1/8)sum_k chi_e(k)r_k`, `p_flux=(1/8)sum_{k!=0}d_k`, and `X=log(1+z)+log(1+q)`.

Let `x>0`, `delta=e^x-1`, `0<=A<=delta`, `S subset Z_2^3\{0}` nonempty, and `w>=0` satisfy the dual-cover inequalities `2 sum_{k in S: k.e=1} w_k >= 1` for all `e!=0`. If `d_k<=eps_k` for `k in S`, `sum_k w_k eps_k <= (delta-A)/(1+delta)`, and `z<=A`, then `X<=x`. For uniform defects `eps_k=eps`, the sharp sufficient bound is `eps <= (delta-A)/(K_S(1+delta))` with `K_S=3/2` on the 28 spanning triples, `5/4` on the 28 line-containing 4-sets, `1` on the 7 caps + 21 five-sets + 7 six-sets, and `7/8` on the full seven-set; `K_S=infinity` iff `rank_{F_2} S<3` (35 blind subsets). Equivalently `r_k >= 1-(delta-A)/(K_S(1+delta))`.

At `x=c=1/8192`, `A=0`: `delta=e^c-1=1.220777633837710765e-4`; `K_S` thresholds are `r_1c=0.999918624758518`, `r_23=0.999902349710222`, `r_13=0.999877937137777`, `r_all=0.999860499586031`; `r_min=(1-delta)/(1+delta)=0.999755874275555`; `P=delta/(1+delta)=1.2206286222e-4`. `K_S` is sharp at `A=0` by pure-orbit kernels and at fixed `A` by the rescaled-vertex kernel tensored with a neutral block of trace `1+A` (plain tensoring at `X=c` with `z>0` gives `X=c+log(1+z)>c` and is not used). Actual Wilson values `z_N,r_{k,N}` on a spanning set (or cubic axial class) remain `OPEN`.

### Card E-2 - Single-box data to Smith E and the static map (`PROVED` finite-N/abstract algebra; `PROVED-CONDITIONAL` continuum)

**Static map (quoted convex elongation + positivity time-squaring).** For a positive symmetric torus transfer system (PSTS),
`D(2S) <= Phi_*(X) := 2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i X}-1)^2)`, where `X=log Tr R_{(2S)^3}^S` and `D(2S)=sum_i 2^{3-i}(2X_{s_i}(2S)-X_{s_i}(4S))`. `Phi_*` is strictly increasing with unique root `Phi_*(x_*)=2/137`, `x_*=2.7115718183142349e-3` (`271157/1e8 < x_* < 271158/1e8`). At `X=c`: `Phi_*(c)=2.7942523523224948e-5 < 2/137 = D_*`. `Phi_*` is distinct from the quadratic `Phi_MAC(X)=2 sum_{i=0}^3 2^{3-i} log(1+(e^{2^{3+i}X}-1)^2)`, with `Phi_MAC(c)=2.3014909716850123e-4` and root `x_crit=9.5442790266e-4`. Do not identify `x_*` with `x_crit` or call `x_*` a proved sharp implication threshold; `x_*` is the root of the sufficient `Phi_*` envelope. The linear `MAC(2)` bound `X<=1/35072 => D<=512X<=2/137` is a separate sufficient criterion.

**Same-scale ascent (`PROVED` abstract PSTS).** If `X(T_0)<=c`, `T_i=2^iT_0`, `x_{i+1}=log(1+(e^{27x_i}-1)^2)`, `G(x)=max_{1<=u<=3}[((3-u)/2)u^3x+((u-1)/2)log(1+(e^{u^3x}-1)^2)]`, then for every integer `T>=T_0`,
`X(T) <= G(c) <= H(c) := (2187/512)c+(e^{27c}-1)^2 = 5.323202511066e-4 <= 533e-6 < x_*`.
Thus if `(B_tun)` holds at parameter `t_0` with threshold `c` (for all large `N` exists integer `3<=T_0(N)<=N t_0` with `X(T_0)<=c`), then for any fixed admissible `t_1>=t_0` with exact side `T_1=N t_1`, all large `N` satisfy
`D(2T_1) <= Phi_*(533e-6) = 5.376902600583e-4 < 5.37691e-4 < 2/137`,
with margin `(2/137)/Phi_*(533e-6) > 27.1`. The required ascent ratio is `R=1` (no box enlargement); the prior `R_*=5.170790562716` and `u=32/63, 1/64` are fallback only. The improved universal envelope is `X(T) < (1/28) q^{T/(2T_0)}` with `q=28(e^{27c}-1)=0.09243740472035876`, `log(1/q)=2.381223569258` versus old `log(63/32)=0.677398823592` (factor `3.515`; certified `q^2<(32/63)^7`). A relaxed moving-box threshold `c_0=5.7e-4=4.66944c` satisfies `H(c_0)=2.675276288927e-3<x_*`.

**Four-torus FVC route.** Weights `w=(8,4,2,1)` on `T_0` cubic, `T_1,T_2` S2, `T_3` cubic. With neutral trace `z_i^*` and twist `q_i^*`, the sufficient condition is `sum_i w_i 2 log((1+z_i^*)(1+q_i^*)) <= 2/137`; `z_i^*` must not be dropped. Uniform `X_i<=c`: `30c=15/4096=0.003662109375<2/137`, ratio `30c/D_*=4110/16384=0.2508544922`. Uniform FVC-optimal `x_i=1/2055` gives `30/2055=2/137` exactly, `eta_*=e^{1/2055}-1=4.867364226148006e-4`, and `C_FVC=1/eta_*=2054.500040551500…` (not the dyadic constant). Per-torus necessary thresholds `t_i=f^{-1}(D_*/w_i)` with `f(t)=2log(1+t)-log(1+t^2)`: `t_i=(0.000913242517134,0.001828157641943,0.003663036489346,0.007353207196357)`; `r_i^{nec}=(1-t_i)/(1+t_i)=(0.9981751815,0.9963503568,0.9927006648,0.9854009356)`; `log(1/t_i)=(6.998509085989,6.304446572282,5.609462833634,4.912618707686)`. Smith `E` implies only the torus-0 necessary twist bound `r>=sqrt(2e^{-1/548}-1)=0.998175181468`, strictly weaker than the C04 sufficient threshold `r_all=0.999860499586`; do not cite `E=>TW` as supplying a C04 threshold. Per-torus defects `D_*/w_i` must not be inserted; allocate `x_i` or `log(1+q_i^*)`.

**Missing actual-Wilson inputs.** `(C04-Witness)`/`(B_tun)` for actual Wilson, exact-side trajectory match, continuum `(P_sec)/(CTL)_s`, `FVC_Wilson`; all `OPEN`.

### Card MG - Mass gap (`PROVED-CONDITIONAL` only)

**Input.** Existence/OS interface `(I)`/`OS_BASE` (nontrivial continuum limit with Def.-44/OS axioms; `OS_BASE=BAL_FULL union {R47,UV_FEAS}`, with open analytic cut-set `{R47}` plus reading residuals), plus one E route (actual `(B_tun)`/`E_SEED` with exact side, or the H2 block route).

**Conclusion 1 - from E_SEED / `(B_tun)`.** With the optimal dyadic constant `C_dyad=68.1822091741044…` (bracket `681822091741/10^10 < C_dyad < 681822091742/10^10`, exact rational with 1449/1447 digits; `C_dyad<C_prev=426149/6250<C_smith=1708/25`), `q_opt=2C_dyad/137=0.995360717870137…<1`, `delta_{j+1}<=C_dyad delta_j^2`, and `0<delta_j<=C_dyad^{-1}q_opt^{2^j}`, giving
`gap(H_{T^(j)}) >= ell_0^{-1} log(1/q_opt) = 0.004650076999105/ell_0 > 93/(20000 ell_0) > 29/(6250 ell_0) > log(3425/3416)/ell_0 = 0.002631195787865/ell_0`.
Valid fallbacks: `C_prev=426149/6250`, `q_prev=426149/428125`, gap `>23/(5000 ell_0)`; `C_smith=1708/25`, `q_smith=3416/3425`, `1-q_smith=9/3425`, gap `>log(3425/3416)/ell_0`. Excited trace `theta(2^{j-1}ell_0/a_N)<=2C_dyad^{-1}q_N^{2^{j-1}}`; scalar-envelope threshold `s_opt in (14658165750861829/1e18, 14658165750861830/1e18)` with `2/137 < 25/1708 < s_opt < 6250/426149`.

**Conclusion 2 - certified same-scale/envelope rate schedule.** Let `R=t_1/t_0>=1`, `ell_0=2t_1`, `T_1=Nt_1`, `X_bound(R)=min(533e-6, (1/28)q^{R/2})` (using the tighter bound); then `m_{ell_0}>=ell_0^{-1}log(1/(C_dyad Phi_*(X_bound(R))))`. Certified rates in units `ell_0^{-1}`:

| Route / `R` | `X(T_1)` upper bound | Rate |
|---|---:|---:|
| direct fixed-side `X<=c` | `c=1.220703125e-4` | `6.263177` |
| moving-box `R=1` | `533e-6` | `3.306044` |
| `R=2` | `533e-6` | `3.306044` |
| `R=4` | `3.0517e-4` | `4.426508` |
| `R=6` | `2.820e-5` | `9.195232` |
| `R=8` | `2.606e-6` | `13.958261` |
| `R=10` | `2.409e-7` | `18.720762` |
| `R=12` | `2.227e-8` | `23.483214` |
| `R=16` | `1.902e-10` | `33.008109` |
| `R=20` | `1.625e-12` | `42.533003` |

These are strict improvements over the prior schedule (`R=6: 0.578667`, `R=8: 1.955652`, `R=10: 3.321908`, `R=16: 7.396678`, `R=20: 10.107440`, direct-c `6.261158`), which remains valid as a fallback.

**Conclusion 3 - independent H2/block route.** `(H1)+(H2)_diag` gives `varpi=min(1/2,1/C_A)/Gamma` and `m_*^{imp}=varpi/(16e^2ell)=min(1/2,1/C_A)/(16e^2Gamma ell)` (factor `625/256` over the old `16varpi/(625e^2ell)`), conditional on `GAP_H2={H1,H2_diag,DEF44_DIAG,REG_Z_AC}` and diagonal Def.-44 existence/nontriviality/regularity.

**Missing inputs.** actual `(B_tun)`/`E_SEED`/`FVC_Wilson`, exact trajectory match, `(P_sec)`, `OS_BASE` (`R47` etc.), `I1/I2` for enriched Wightman fields, and `(H2)_diag,DEF44_DIAG,REG_Z_AC` for the block route; all `OPEN`.

### Card H2 - Block-averaging `(H2)_diag` (`OPEN`; `PROVED` non-arrow and exact finite-dimensional boundary)

**Exact target.** For all `k>=12`, `0<=beta_k<=k+2`, diagonal even `L_{0,k}` in the quoted Cor.-166 range, the straight-path dyadic tower (including intermediate non-Wilson laws) satisfies the split inequality `S(n_j,n_{j-1};C_{A,j},C_{B,j})` for `j=1..k` with `C_{A,j}<=C_A<infinity` and `prod_{i=j}^k C_{B,i}<=Gamma<infinity`.

**Exact Schur boundary (`PROVED` algebra).** On a fine/coarse torus pair with coarse space `H=Ran U`, `V=H^perp`, `P=diag(0,I_V)`, `T_c=U L_c U^*` supported on `H`, `L_VV>0`, `lambda_perp=lambda_min(L_VV)`, for `alpha=1/C_A in (0,lambda_perp)` set `S_H(alpha)=L_HH-L_HV(L_VV-alpha I)^{-1}L_VH`. H2 holds for some `C_B` iff `S_H(alpha)` is PSD (with the kernel condition `ker S_H(alpha) subset ker T_c` in the singular case); if `S_H(alpha)>0`, feasible `C_B` iff `C_B>=lambda_max(S_H(alpha)^{-1/2}T_cS_H(alpha)^{-1/2})`. The exact threshold is `C_A^*=1/alpha_*`, `alpha_*=sup{alpha in (0,lambda_perp):S_H(alpha)>0}`, not `1/lambda_perp` in general. On the feasible frontier `C_B^{min}(C_A)` is nonincreasing in `C_A`. Tower criterion: uniform `alpha_*(j)>=alpha_0>0` and `sum_j log^+ C_{B,j}^{min}<infinity`. Counterexamples: `L'=[[1,1],[1,1]]`, `T_c=diag(3,0)` has `lambda_perp=1` and `S_H(alpha)=-alpha/(1-alpha)<0`, infeasible for all finite `C_A,C_B`; `L'=[[2,1],[1,2]]`, `T_c=diag(3,0)` has `alpha_*=3/2`, `C_A^*=2/3>1/2`, and `C_B^{min}` at `C_A=3/4,1,2` equals `6,3,9/4`. Inherited `[[5,1],[1,2]]`, `T_c=3` gives `57/85,21/31,9/13,5/7` at `alpha=1/10,1/4,1/2,3/4`.

**Separations (`PROVED` in stated model classes).** A pure-link flat-refinement model satisfies `(H2)` with `C_A=C_B=Gamma=1` and `BP_loc(n_k,1)`, yet every compatible box has `X=3log2=2.0794415>c` and `D=45log2>30>2/137`; an i.i.d. time-slice massless scalar has `X_T=0` for every `T>=1` yet fails `BP_loc(n,varpi)` for every fixed `n>=2, varpi>0` on large `L`. No `E=>H2` or `H2=>E` implication is proved; the principal 2:1 torus and mass-gap routeI's isotropic torus have different geometry/operators. Missing: `H2_diag` for all intermediate laws, `DEF44_DIAG`, `REG_Z_AC`, `FB`, `RB`; actual Wilson `OPEN`.

## 2. Overclaim and errata register

| # | Finding | Corrected statement |
|---|---|---|
| 1 | Inherited single-box card writes `D <= Phi_*(c) = 2.7942523523e-5 < 2/137 < D_*`. | `D_* = 2/137`, so `2/137 < D_*` is false; use `D <= Phi_*(c) < 2/137 = D_*`. |
| 2 | Symbol `C_opt` is used for both the FVC constant `2054.50004055…` and the dyadic constant `68.1822091741…`. | Rename `C_FVC = 1/eta_* = 2054.500040551500…` and `C_dyad = 68.1822091741044…`; never export bare `C_opt`. |
| 3 | Old consumer rows export only `R_*=5.17079056`, `u=32/63`, prefactor `1/64`, `C_smith=1708/25`, gap `log(3425/3416)/ell_0=0.0026312/ell_0`. | Valid fallback but superseded: same-scale `R=1`, `H(c)=5.3232025e-4<=533e-6`, `q=0.09243740472035876`, prefactor `1/28`, `C_dyad`, gap `>93/(20000 ell_0)`. |
| 4 | Strict bound `Phi_*(533e-6) < 5.3769e-4` is false: certified interval gives `0.0005376902600583…`; printed `q=…3589` misrounds last digit. | Corrected: `Phi_*(533e-6) < 5.37691e-4 < 2/137` (margin `>27.1` survives); `q=0.09243740472035876`. |
| 5 | Headlines call `x_crit=2.711571818e-3` a "sharp threshold" citing the MAC referee, and one card calls `Phi_*` "Universal MAC(2)". | The MAC referee's `Phi` uses arguments `2^{3+i}` and root `x_crit=9.5442790266e-4`; `2.711571818e-3` is `x_*`, root of the distinct sufficient envelope `Phi_*` (arguments `3^i`). Label it accordingly; keep linear `MAC(2)` `1/35072` separate. |
| 6 | Naive H2 boundary `C_A^{min}=1/lambda_perp` is false; old H2 gap constant `16varpi/(625e^2ell)` superseded. | Exact `C_A^*=1/alpha_*`, kernel condition and frontier `C_B^{min}`; `m_*^{imp}=varpi/(16e^2ell)` (factor `625/256`). |
| 7 | Recent synthesis rows/chains reproduce only the old rate schedule and omit the same-scale and optimal-dyadic updates. | Append the updated Card E-2/MG constants and keep the old schedule as fallback only. |

## 3. Verification

The audit script is pure Python 3 standard library, deterministic, reads no files, and uses closed fixed-point integer intervals at scale `2^256` with outward rounding (Taylor `exp`, atanh-series `ln` with adaptive integer tail, exact rational `Fraction` greedy recursion for `C_dyad`). It performs **99 PASS / 0 FAIL**, covering `delta, L, r`-thresholds, `Phi_MAC/Phi_*` values and roots, `eta_*, C_FVC, t_i, r_i`, the `E=>TW` comparison, `C_dyad` exact rational bracket/digits and `s_opt`, all same-scale/envelope constants, the certified rate schedule, H2 Schur examples, separators, and the erratum arithmetic. The script is submitted as `research/checks/CONSUMER_CARDS_E_MG_H2_audit.py` with its log.

**Final labels.** `PROVED`: finite-N Walsh/dual-cover algebra, threshold table, static `Phi_*`/`Phi_MAC` arithmetic, same-scale/envelope inequalities, exact `C_dyad` recursion and gap bounds, H2 Schur algebra/examples, separators, and all arithmetic checks. `PROVED-CONDITIONAL`: Cards E-2 and MG on the named open actual-Wilson/Smith/OS inputs; H2 gap route on `GAP_H2`. `COUNTEREXAMPLE`: naive H2 threshold `C_A=1/lambda_perp`; S1/S2 separations; falsified strict bound `Phi_*(533e-6)<5.3769e-4`. `OPEN`: actual 4D SU(2) Wilson `z_N,r_{k,N},E_{e,0}`, `(B_tun)`, `(P_sec)`, `E`, `FVC_Wilson`, `(H2)_diag`, `DEF44_DIAG`, `REG_Z_AC`, `R47`, `I1`, `I2`, continuum existence, mass gap, and the Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
