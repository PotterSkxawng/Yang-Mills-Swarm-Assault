# Consumer-ready principal-box contract: E, mass-gap rate, H2 scope, and overclaim corrections

## Integrator card

- **Exact claims and labels:** 12 consumer cards B2-01..B2-12: finite-N dictionary (`PROVED`), Laplace reconstruction and canonical H^(s) (`PROVED-CONDITIONAL` on `(CTL)_s`), gap floor and zero-mode exclusion (`PROVED-CONDITIONAL`), strict-margin `(B_tun)` criterion without `(P)` (`PROVED-CONDITIONAL`), Smith E finite-N equivalence plus pinning and Phi_* dilation route (`PROVED-CONDITIONAL`), Phi_MAC coarse route (`PROVED`), continuum Smith criterion and dyadic mass-gap rate constants (`PROVED-CONDITIONAL` on four-shape `(FV-LIM)`), H2 separation (`PROVED` graph/interface audit), Theorem AP (`PROVED` analysis), ray/floor/all-L scope rules (`PROVED`), reduced-model benchmarks (`PROVED` reduced testbed only), open actual-Wilson frontier (`OPEN`). Overclaim register O1..O9 with one new abstract counterexample B2-CE1 (`COUNTEREXAMPLE`, abstract positive spectrum, not 4D Wilson).
- **Scope:** actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith E, canonical gap, and `(H2)` remain `OPEN`. Every conditional card names its exact open Wilson input; 2D/finite-group/abstract results are tagged as reduced testbeds and cannot be cited as 4D Wilson theorems or counterexamples.
- **Key constants:** `c=1/8192`, `delta=e^c-1=1.2207776338377108e-4`, `a_*=log(1/delta)=9.01085231150215726`, `log(3/delta)=10.109464600170`, `2/137=0.0145985401459854`, `C_*=1708/25`, `C_*D_*=3416/3425`, `log(3425/3416)=0.002631195788`, pinning margins `(32/63)^8/64=6.9230179e-5<c` and `(32/63)^(15/2)/64=9.7138354e-5<c`, `Phi_MAC(c)=2.301490971685e-4` with root `x_crit=9.5442790266e-4=7.81867c`, `Phi_*(c)=2.794252352322e-5` with root `x_*=2.711571818314e-3=22.213c`, `R_*=5.1707905627`, `log2>c` (ratio 5678.26).
- **Files:** `REPORT.md` (this report), `consumer_contract.json` (machine-checkable 12-card contract and O1..O9 register), `checks.py` (pure stdlib deterministic verifier), `checks.log` (**66 PASS / 0 FAIL**).
- **One-line public summary:** Consumer-ready theorem cards, certified constants, and overclaim corrections for the principal-box bridge to the trace criterion, Smith E, the mass-gap rate, and H2 scope, with all actual 4D SU(2) Wilson targets explicitly OPEN.
- **Opening exploited:** Seed consumer package (finite-N dictionary, Laplace reconstruction, strict-margin criterion, Theorem AP, consumer DAG), seed borderline equality counterexample, seed constant-fidelity audit (`Phi_MAC` versus `Phi_*`), seed finite-group exponent and q=2 tuning statements.
- **Ledger item moved:** C02-L8. Deliverable: a complete consumer contract with exact statements, constants, scope tags and open inputs; an independent certified constant table resolving the `x_crit` versus `x_*` collision; nine overclaim adjudications with corrected statements; and a new abstract counterexample showing `(P)_s` plus a continuum strict margin does not imply `(B_tun)`.

## 1. Consumer-ready theorem cards

Full machine-readable statements, hypotheses, constants and source anchors are in `consumer_contract.json`. Summary:

| Card | Statement (consumer-ready) | Label | Scope | Named open Wilson input |
|---|---|---|---|---|
| B2-01 | Finite-N dictionary: `H_{N,s}=-N log R_{N,s}`, `L_{e,N}^{(s)}(t)=sum_{j>=j_e} e^{-tE_{e,j}^{(N,s)}}`, `X_N(s)=log(1+theta_N(s_N))`, `theta_N=sum_e L_{e,N}^{(s)}(s_N)`, exact for every `N,beta_N`. | `PROVED` | finite-N identity | none |
| B2-02 | Under fixed-`s` `(CTL)_s`: unique purely atomic sector limits `nu_e`, ordered extended-real convergence `E_{e,j}^{(N,s)}->E_{e,j}^{(inf,s)}`, canonical diagonal `H^(s)`, `X_N(s)->X_cont(s)=log(1+theta_inf(s))`; `(CTL)_s AND (P)_s` iff every sector has infinitely many atoms iff cubic-box `(FV-LIM)`. Under both, compact resolvent and trace-class Gibbs semigroup. | `PROVED-CONDITIONAL` | conditional on `(CTL)_s`, plus `(P)_s` for compactness | actual-Wilson `(CTL)_s`, `(P)_s` |
| B2-03 | Finite-N floor: `theta_N(s)<=delta` implies `E_{e,0}^{(N,s)}>=log(1/delta)/s_N` and j-fold level `E_j>=log(j/delta)/s_N`. Limit: `E_{e,0}^{(inf,s)}>=log(1/delta)/s`. A surviving zero-energy excited atom (multiplicity `M_0`) forces `X_cont(s)>=log(1+M_0)>=log2>c`; j degenerate levels at `log(j/delta)/s` saturate `X_cont=c`. | `PROVED-CONDITIONAL` | conditional on `(CTL)_s` | actual-Wilson `(B_tun)` at some `s` |
| B2-04 | Fixed-`s` trace convergence (e.g. `(CTL)_s` at one box) plus `X_cont(s)<c` implies `(B_tun)` and Smith E, with no `(P)_s` and no all-`s` hypothesis. `X_cont(s)>c` eliminates that scale `s`; all-`s` `X_cont>c` gives global failure. Under all-`s` `(CTL)`: `(B_tun)` iff exists `s` with `X_cont(s)<c`; equality is undecided. | `PROVED-CONDITIONAL` | conditional on single-box trace convergence | actual-Wilson strict single-box margin `X_cont(s)<c` |
| B2-05 | Smith E equivalence `(B_tun)` iff Smith E at admissible `ell_0` (quoted pinning/MAC/Smith-Wilson inputs). Pinning: `X_N(16t_0)<=(32/63)^8/64<c` for large `N`; 15x margin `(32/63)^(15/2)/64<c`. `Phi_*` dilation route: `X(T_1)<x_*` with `Phi_*(x_*)=2/137` implies Smith E; threshold `R_*=5.1707905627`, integer ratio 6 suffices, 5 fails. | `PROVED-CONDITIONAL` | conditional on quoted consumer inputs and `(B_tun)` or strict margin | actual-Wilson `(B_tun)` |
| B2-06 | Distinct coarse route: `Phi_MAC(x)=2 sum_{i=0}^3 2^(3-i) log(1+(e^{2^(3+i)x}-1)^2)`; `Phi_MAC(c)=2.301490971685e-4<2/137` (margin 63.43x); unique root `x_crit=9.5442790266e-4=7.81867c`, so `Phi_MAC(x)<=2/137` for `x<=x_crit`. Must not be identified with `Phi_*`. | `PROVED` | proved arithmetic | actual-Wilson finite-N trace `X<=x` |
| B2-07 | Under four-shape `(FV-LIM)` at `ell_0` (equals `(CTL) AND (P)` sectorwise on each shape): `b_{i,N}=2log Z_{i,N}(ell_0)-log Z_{i,N}(2ell_0)>=0`, `D_N=sum_{i=0}^3 2^(3-i)b_{i,N}->D_inf`. `D_inf<2/137` gives Smith E at `ell_0` and every dyadic gap rate `m<(1/ell_0)log(1/(C_*D_inf))`, `C_*=1708/25`; `D_inf>2/137` gives failure of E; `D_inf=2/137` undecided (finite-N sign). At `D_inf=2/137`, `C_*D_inf=3416/3425` and the displayed threshold is `(1/ell_0)log(3425/3416)`. | `PROVED-CONDITIONAL` | conditional on four-shape `(FV-LIM)` and quoted E-to-gap inputs | actual-Wilson four-shape `(FV-LIM)`, E, gap |
| B2-08 | H2 and block-averaging separation: no path derives `(H2)_diag`, `BP_loc`, SDPI or `X_avg` from `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)` or Smith E; conversely none derives `(CTL)_s`, `(P)_s`, `(FV-LIM)` or `(RG-LIM)`. Shared object is only the exact straight-path block pushforward/centre decomposition. | `PROVED` | proved graph/interface separation | `(H2)_diag`, `BP_loc`, SDPI, `X_avg` all OPEN and independent |
| B2-09 | Theorem AP: finite-multiplicity nonnegative spectra with `(U)` (`sup_N L_N(t)<infinity` for every `t>0`) and convergence of `L_N(m s_0)` for all integers `m>=1` (or on any `Z` with `sum_{z in Z}1/z=infinity`) imply full `(CTL)`. Real-variable variant: `sup_N L_N(t_0)<infinity` plus integer times `k>t_0` implies convergence for all `t>t_0`; endpoint `t=t_0` sharp. Finite time sets never suffice without rank bound or a Blaschke-divergent set. | `PROVED` | proved analysis | actual-Wilson `(U)` and time convergence |
| B2-10 | Straight-path block maps for every integer `L>=2`: sectorwise nonzero spectra/traces exact; `(RG-LIM)` on `{L^K N_0}` equivalent to `(CTL)_s` restricted to that ray. Exact floor step `T_{LN}=L T_N` iff `{Ns/L}<1/L`; all-`K` exact blocking along `N_K=L^K N_0` iff `N_0 s` is an integer. Convergence on every geometric ray to a common limit plus `(U)` does not imply full `(CTL)` (prime-indicator obstruction). | `PROVED` | proved analysis and abstract counterexample | actual-Wilson full-sequence uniformity or floor correction |
| B2-11 | Reduced benchmarks only: 2D SU(2) `E_{1/2}=2 sigma s`, `E_j->(8 sigma s/3)j(j+1)`, `X_cont(1)=0.131211355967372`, `s_*=2.122598950805` at `sigma=1`; 2D U(1) `E_k=s gamma k^2`, `X_cont(s)=log theta_3(0,e^{-gamma s^2})`, `s_*=3.1151243141` at `gamma=1`; 2D `Z_q` limit has `(CTL)_s` with exactly `q-1` finite atoms and `(P)` failure. | `PROVED` | reduced testbed, not 4D Wilson | actual 4D Wilson `(CTL)_s`, `(P)`, `(FV-LIM)` |
| B2-12 | Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith E, canonical `H^(s)` gap, mass gap and `(H2)` are `OPEN`. Named missing inputs: M1 actual-Wilson `(U)` at all small `t` plus discrete-time convergence (or `(ALIM-mod-C)+(SCH_p)` on the fixed coarse torus); M2 actual-Wilson single-box strict margin `X_cont(s)<c` or uniform `X_N(s)<=c`; M3 actual-Wilson four-shape `(FV-LIM)` for `D_inf`; M4 independent `(H2)_diag`, `BP_loc`, SDPI inputs. | `OPEN` | open input | M1-M4 |

### Consumer-ready E and mass-gap statements in prose

1. **Trace criterion to Smith E (single box):** Assume trace convergence `X_N(s)->X_cont(s)` at one fixed `s>0` (for example `(CTL)_s`) and `X_cont(s)<c=1/8192`. Then `(B_tun)` holds and, via the quoted pinning/MAC/Smith-Wilson chain, Smith E holds at an admissible fixed side. No `(P)_s` and no all-`s` convergence are required. The strict inequality is essential; `X_cont(s)=c` is undecided.
2. **Four-shape continuum criterion and gap rate:** Assume `(FV-LIM)` at the four Smith shapes at `ell_0`, so `D_N->D_inf`. If `D_inf<2/137`, Smith E holds at `ell_0` for all large `N` and every dyadic gap rate `m<(1/ell_0)log(1/(C_*D_inf))` is available, `C_*=1708/25`. If `D_inf>2/137`, E fails; equality is undecided. The threshold value `D_inf=2/137` gives `C_*D_inf=3416/3425` and rate constant `log(3425/3416)=0.002631195788`, so the lower bound `m>=(1/ell_0)log(3425/3416)` is the displayed Smith threshold when E is available.
3. **H2:** No consumer-ready implication exists. `(H2)_diag`, `BP_loc`, SDPI and `X_avg` are independent `OPEN` block-averaging inputs; conversely they do not feed `(CTL)_s`, `(P)_s`, `(FV-LIM)` or `(RG-LIM)`. C02 contract statements must not be cited as H2 progress.

## 2. Certified constants table

All intervals below are certified by `checks.py` sections A, C, E (Decimal exp/ln/sqrt at 70 digits padded by 1e-55, and exact `Fraction`/integer comparisons). Values agree with the seed constant audits; `delta=e^c-1` is not `c` (`delta-c=7.4509e-9`).

| Constant | Certified value | Use |
|---|---|---|
| `c` | `1/8192=2^-13=1.220703125e-4` exact | trace threshold |
| `delta` | `1.220777633837710763e-4` (`delta>c`) | `theta_inf=z+phi` threshold |
| `a_*=log(1/delta)` | `9.01085231150215726` | gap-sufficient threshold `s E>=a_*` |
| `log(3/delta)` | `10.109464600170` | 3-fold level threshold |
| `13 log2 - a_*` | `6.1036e-5` | audit identity |
| `log2` | `0.693147180559945`, `log2/c=5678.26...>1` | zero-mode exclusion |
| `M_inf=1-e^{-2c}` | between `1/4097` and `1/4096` | purity bound |
| `2/137` | `0.0145985401459854` | Smith E threshold |
| `C_*` | `1708/25=68.32` | gap-rate constant |
| `C_*(2/137)` | `3416/3425` exact | threshold product |
| `log(3425/3416)` | `0.002631195788` | dyadic gap-rate threshold |
| `(32/63)^8/64` | `6.9230179e-5<c` | 16x pinning margin |
| `(32/63)^(15/2)/64` | `9.7138354e-5<c`; 14x `(32/63)^7/64>c` | 15x minimal-integer pinning margin |
| `Phi_MAC(c)` | `2.301490971685e-4<2/137`, margin `63.4308x` | coarse MAC(2) route |
| `x_crit` (root of `Phi_MAC(x)=2/137`) | `[0.000954427,0.000954428]`, `7.81867c` | `Phi_MAC(x)<=2/137` for `x<=x_crit` |
| `Phi_*(c)` | `2.794252352322e-5<2/137`, margin `522.5x` | Smith-Wilson dilation route |
| `x_*` (root of `Phi_*(x)=2/137`) | `[0.002711571818314,0.002711571818315]`, `22.213c` | dilation target |
| `R_*=2log(64x_*)/log(32/63)` | `5.1707905..5.1707907` (`5.1707905627`) | continuous dilation ratio |
| dilation integer ratios | `u^3/64=2.047615e-3<x_*<u^(5/2)/64=2.873053e-3`; `8u^10<2/137` | 6 passes, 5 fails, 20 coarse passes |
| 2D SU(2) `X_cont(1)` | `0.131211355967372` | reduced benchmark |
| 2D SU(2) `s_*` | root in `[2.12259895,2.12259896]` | reduced benchmark |
| 2D U(1) `s_*` | `3.1151243141` (`sqrt(log(2/delta))` agrees) | reduced benchmark |
| B2-CE1 `theta_inf(1)` | `4.540199e-5<delta`, `X_cont(1)=4.540096e-5<c` | new counterexample |

### Constant arbitration: two Phi functionals

The apparent conflict between `x_crit=9.544279e-4=7.82c` and `x_crit*=2.7115718e-3=22.213c` is a naming collision, not a numerical error. The two functionals are:

- `Phi_MAC(x)=2 sum_{i=0}^3 2^(3-i) log(1+(e^{2^(3+i)x}-1)^2)`: `Phi_MAC(c)=2.301490971685e-4`, unique root `x_crit=9.5442790266e-4=7.81867c`. This is the coarse MAC(2) route used in the previous-wave C02 dossier; `Phi_MAC(x)<=2/137` for `x<=x_crit`.
- `Phi_*(x)=2 sum_{i=0}^3 2^(3-i) log(1+(e^{3^i x}-1)^2)`: `Phi_*(c)=2.794252352322e-5`, unique root `x_*=2.711571818314e-3=22.213c`. This is the Smith-Wilson dilation route with `R_*=5.1707905627`.

Both are certified. Consumer text must name the functional; never identify `x_crit` with `x_*`.

### Pinning and dilation integers

The integers 15, 16, 5, 6 and 20 refer to distinct conditions and are mutually compatible: 15 is the minimal integer giving the pinned margin `(32/63)^(15/2)/64=9.7138354e-5<c` (14x gives `(32/63)^7/64>c`); 16 gives the cleaner even-exponent margin `(32/63)^8/64=6.9230179e-5<c`; for the `Phi_*` dilation route ratio 5 gives `u^(5/2)/64=2.873053e-3>x_*` and fails while ratio 6 gives `u^3/64=2.047615e-3<x_*` and passes; the continuous threshold is `R_*=5.1707905627`; ratio 20 gives the coarse bound `8u^10<2/137` (`0.009145`).

## 3. Overclaim and erratum register

The machine-readable register is in `consumer_contract.json` (`overclaim_register`, O1..O9). Corrections:

| ID | Source (seed text) | Defect | Corrected statement |
|---|---|---|---|
| O1 | Any reading `(B_tun)` iff exists `s` `X_cont(s)<=c` under all-`s` `(CTL)`; boundary discussion in the seed borderline counterexample and consumer package | Non-strict equality `X_cont=c` does not decide `(B_tun)` | Under all-`s` `(CTL)`: `(B_tun)` iff exists `s` `X_cont(s)<c`; `(B_tun)` implies exists `s` `X_cont(s)<=c`; at equality two abstract positive trace-class families have identical all-`t` limit traces at every box and opposite `(B_tun)` verdicts. Boundary family `X_N=c+-1/N` checked in checks section B. |
| O2 | Previous-wave consumer-ready item T2 stating `Under (P) at fixed s ... B_tun iff X_cont(s)<=c` and `(P) at s plus X_cont(s)<c implies B_tun` | `(P)_s` alone (ordered level convergence) does not give trace convergence `X_N(s)->X_cont(s)`; UV multiplicity pile-up can keep `X_N(s)` divergent | Replace `(P)_s` by single-box trace convergence `X_N(s)->X_cont(s)` (e.g. `(CTL)_s`). Counterexample B2-CE1 below has `(P)_s` for every `s>0` and `X_cont(s)<c` for every `s>=1`, yet `(B_tun)` fails. |
| O3 | Previous-wave C02 dossier section 5 line 117: `X<=c implies D<=Phi(c)<2/137; x_crit=...; (P) still required` | Ambiguous scope: `(P)` is not required for `(B_tun)` or Smith E at single-box strict margin; it is required only for `(FV-LIM)` (cubic/four-shape), compact resolvent and trace-class Gibbs | State both cards separately: B2-04 (`(B_tun)`/E need no `(P)_s`) and B2-02/B2-07 (`(P)_s` needed for `(FV-LIM)`, compactness, `D_inf`). |
| O4 | Previous-wave C02 dossier and constant ledger `x_crit=9.544279e-4=7.82c` versus previous-wave C03 B1 report `x_crit*=2.7115718e-3=22.213c` | Apparent 8.2x conflict is a naming collision between `Phi_MAC` and `Phi_*` | Name the functional; both values and roots are certified (table above). No numerical error in either source. |
| O5 | Previous-wave `Z_q` theorem proof exponent written `delta_q=min_{g>1}(a_g/a_1-1/2?)>0` | Draft placeholder `1/2?` leaves the exponent undefined | `delta_q=min_{2<=g<=q-2}(a_g/a_1-1)` with empty min set to 1 for `q=3`; `delta_q>=1` for every `q>=3` (minimum 1 at `q=3,4`; `q=5` value `1.618034`; increasing to 3), so the error is uniformly `O(N^-2)`, sharp at `q=3,4`. |
| O6 | Previous-wave `Z_q` remark calling `e^{-2beta_N}=sigma/N^2` equivalent to `tanh beta_N=e^{-sigma/N^2}` with limit `2 sigma s` | The two tunings are not numerically equivalent: limits are `4 sigma s` and `2 sigma s` | State the tuning explicitly: `e^{-2beta_N}=sigma/N^2` gives `E_1->4 sigma s`; `tanh beta_N=e^{-sigma/N^2}` gives `E_1->2 sigma s`; relation `e^{-2beta}=(1-tanh beta)/(1+tanh beta)`, so `z` is approximately `sigma/(2N^2)` in the second convention. Both exact algebraic limits certified in checks section D. |
| O7 | Any consumer text citing C02/C03 `(CTL)`, `(P)`, `(B_tun)` or E as H2 progress, or conversely | No implication exists either way; fixed-box trace convergence and growing-torus coherence are different quantifiers | Keep the block-averaging route separate (B2-08). `(H2)_diag`, `BP_loc`, SDPI, `X_avg` are independent `OPEN` inputs; shared block-pushforward geometry is not a logical bridge. |
| O8 | Any statement promoting 2D SU(2)/U(1)/`Z_q`, finite-group, or abstract positive-spectrum results to actual 4D SU(2) Wilson | Fatal scope erasure | Tag as reduced testbed or abstract counterexample. In particular the 2D `Z_q` `(CTL)`/`(P)` split, 2D SU(2) `X_cont(1)=0.131211...`, 2D U(1) theta threshold, and all abstract escape families are not 4D Wilson theorems or counterexamples. |
| O9 | Pinning/dilation integers quoted as 5, 6, 15, 16, 20 without their conditions | Apparent inconsistency between 15x minimal, 16x pinning and 5-fails/6-passes | They describe distinct conditions; full reconciliation in the table above. All exact rational or certified inequalities pass. |

### New counterexample B2-CE1: `(P)_s` plus continuum strict margin does not imply `(B_tun)`

**Claim (`COUNTEREXAMPLE`, abstract positive spectrum, not 4D Wilson).** For each `N>=1`, define an ordered finite-multiplicity nonnegative spectrum by `E_{N,j}=10j` for `1<=j<=N`; `E_{N,j}=10N` for `N<j<=N+M_N` with `M_N=2^(N^2)`; and `E_{N,j}=10j` for `j>N+M_N`. Then:

1. **Ordered limits converge for every fixed `j`:** for `N>=j`, `E_{N,j}=10j`, so `E_{N,j}->10j<infinity`; hence `(P)_s` holds for every `s>0` and `(CTL)`-style ordered convergence has no escaping level.
2. **Continuum trace is strictly below `c` for every `s>=1`:** `theta_inf(s)=sum_{j>=1}e^{-10sj}=1/(e^{10s}-1)`, maximized at `s=1` with `theta_inf(1)=4.540199e-5<delta=1.2207776e-4`, so `X_cont(s)=log(1+theta_inf(s))<=X_cont(1)=4.540096e-5<c=1.220703125e-4`.
3. **Every fixed scale `s>0` fails `(B_tun)`:** the pile-up levels contribute `M_N e^{-10sN}=2^(N^2)e^{-10sN}=exp(N^2 log2-10sN)`, whose logarithm `N^2 log2-10sN -> +infinity` for every fixed `s>0`; hence `X_N(s)>=log(1+M_N e^{-10sN})>c` for all large `N`. Therefore no `s` witnesses `(B_tun)`.

This corrects O2: the missing hypothesis is trace convergence `X_N(s)->X_cont(s)` (or boundedness of the finite-N trace), not `(P)_s`. All three steps are certified in `checks.py` section G (ordering design, `theta_inf(1)<delta`, `X_cont(1)<c`, and positive exponent `N^2 log2-10sN>0` at sample scales `s=1/2,1,2,5,10` with explicit `N`).

## 4. Actual-Wilson scope enforcement

- **What C02 consumer cards prove unconditionally or conditionally:** the finite-N dictionary (B2-01); the arithmetic bridges B2-06 and portions of B2-09/B2-10 that are pure analysis or exact block-spin geometry; the H2 interface separation B2-08. Everything that asserts a limit, a trace bound at a Wilson box, Smith E, or a gap carries its named actual-Wilson hypothesis and is `PROVED-CONDITIONAL`.
- **What remains OPEN at actual 4D SU(2) Wilson:** `(CTL)_s` (all `s,e,t`), `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith E, canonical `H^(s)` gap, mass gap, and `(H2)`. No card provides an actual-Wilson principal-tuned counterexample either.
- **Inline scope tags:** `finite-N-identity`, `conditional-on-open-wilson-input`, `proved-analysis`, `proved-arithmetic`, `proved-graph-separation`, `reduced-testbed-not-4d-wilson`, `counterexample-abstract-not-4d-wilson`, `open-input`. Public text must keep the reduced and abstract tags visible.

## 5. Checks, files, and reproducibility

- `python3 checks.py > checks.log` from this folder: **SUMMARY CHECKS=66 FAILS=0**, final line `ALL CHECKS PASSED (66)`.
- Sections: A constants (11 checks), B strict-margin boundary families (6), C `Phi_MAC` versus `Phi_*`, pinning and dilation (17), D `Z_q` exponent and q=2 tuning (5), E zero-mode floor and 2D benchmarks (5), F consumer contract schema and graph separation (13), G counterexample B2-CE1 (9).
- `consumer_contract.json` carries 12 cards and 9 overclaim entries; checks F1-F13 validate schema, allowed labels/scopes, unique IDs, absence of `(P)` from the `(B_tun)` card, and reachability separation between C02 nodes and `(H2)_diag` in an embedded projection of the seed consumer DAG.
- Files: `CLAIM.md`, `REPORT.md`, `consumer_contract.json`, `checks.py`, `checks.log`.

## 6. Credits and source anchors

Internal seed lineage used with credit: previous-wave C03 Chief report (all-ray prime obstruction, real-variable tightness propagation, exact 2D `Z_q` finite-atom theorem, 2D SU(2)/U(1) benchmarks, 4D `Z_2` finite-torus bound); previous-wave C03 P3 report (Schatten-tail lemma, tightness exponent, 2D U(1)/SU(2) UV-tail counterexamples, 2D U(1) theta benchmark); previous-wave C03 B1 report (consumer-chain theorem T5, borderline equality counterexample, all-`L` block-spin equivariance, counting criterion); previous-wave C03 B2 report (finite-N dictionary, Laplace reconstruction, bottom-gap/zero-mode lemma, Theorem AP, consumer DAG, constants); previous-wave C02 dossier for the `Phi_MAC`/`x_crit` constant statement; previous-wave constant-fidelity audit for the `Phi_MAC` versus `Phi_*` distinction; previous-wave consumer-ready item T2 for the O2 source text. External references remain cited only as inherited in those seeds; no new external material is used or copied.

## 7. Label ledger

| Claim | Label | Location |
|---|---|---|
| B2-01 finite-N dictionary | `PROVED` | section 1; contract B2-01 |
| B2-02, B2-03, B2-04, B2-05, B2-07 conditional consumer cards | `PROVED-CONDITIONAL` | section 1; contract B2-02..B2-07 |
| B2-06 `Phi_MAC` constants and root | `PROVED` | section 2; checks C1, C3, C5 |
| B2-08 H2/block-averaging separation | `PROVED` | section 1; checks F10-F13 |
| B2-09 Theorem AP and real-variable variant | `PROVED` | section 1; seed Theorem AP and propagation theorem |
| B2-10 all-`L` ray equivalence, floor criterion, prime obstruction | `PROVED` plus abstract counterexample | section 1; seed results |
| B2-11 reduced-model benchmarks | `PROVED`/`NUMERICAL` reduced testbed only | section 1; checks E2-E5 |
| O1-O9 overclaim corrections | adjudication with `PROVED`/`COUNTEREXAMPLE` evidence as tagged | section 3; contract register; checks |
| B2-CE1 `(P)_s` plus margin does not imply `(B_tun)` | `COUNTEREXAMPLE` (abstract positive spectrum, not 4D Wilson) | section 3; checks G1-G5 |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith E, mass gap, `(H2)` | `OPEN` | sections 1, 4; contract B2-12 |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
