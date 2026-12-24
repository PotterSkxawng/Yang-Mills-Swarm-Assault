# Certified rational-interval replication engine and mass-gap route / mass-gap routeI consumer certificates

**Purpose:** Independent certified-computation audit and consumer-chain bridge for the report campaign. Pure Python 3 standard library; no third-party dependencies; deterministic. Every actual 4D SU(2) Wilson target remains `OPEN`.

**Labels:** `PROVED` = exact rational algebra or outward-rounded interval certificate with reproducible code; `PROVED-CONDITIONAL` = transfer from named open Wilson inputs; `COUNTEREXAMPLE` = exact finite/model-class refutation; `NUMERICAL` = finite-precision evidence only.

---

## 0. Verdict

1. **Certified engine (`PROVED`, pure stdlib).** Exact `Fraction` interval arithmetic with outward-rounded endpoints; directed high-precision Decimal `exp/ln/sqrt` enclosures padded by `10^-100` relative (about 25 more guard digits than documented 130-digit correct rounding); 120-digit rational `pi` enclosure; exact big-integer power comparisons; exact `Q(sqrt(2))` arithmetic.
2. **Independent replication (`PROVED`, 80 assertions, 0 failures).** The suite independently reproduces and interval-certifies constants `c,delta,a_*`, the exact minimal dyadic step `j=11` for Smith `E -> (B°)`, 2D SU(2) tuned-box values `x_B,x_0,M_eff` and the positive bare-criterion margin, seam row sums and Krawtchouk spectrum, R9 Gram-closure constants, exact coherence tables refuting `C=2` and `10/9`, and the 4D massive free-gluon threshold with its `M=13.9` counterexample.
3. **New certified tower constants (`PROVED` interval + exact product).** For `n0=2, a=0, K0=0, K1=1` (`m*=phi`), the sharp dyadic closure product has `Gamma in [6.089204, 6.089206]`, improving the inherited analytic bound `Gamma <= 14.82`, and gives `varpi_tower in [0.0627283809, 0.0627283930]` versus the earlier certified `0.025754` (leading exponent `0.0757393348`).
4. **mass-gap route certificate (`PROVED` exact rational).** Under `D_0<=2/137` and Smith's dyadic recurrence `delta_{j+1}<=C_* delta_j^2`, the exact bound `C_*^{-1}(3416/3425)^{2^j}` first drops below `1/8192` at `j=11`; `j=10` fails at the worst-case premise, and `j=10` suffices only if `D_0<d0crit=0.0144490376197893...<2/137`.
5. **mass-gap routeI certificate (`PROVED-CONDITIONAL` on named Wilson inputs).** Exact transfer chain: coherence `R_coh<=C n'^3` + fibre margin -> `kappa` -> SDPI Gram closure -> dyadic tower product `Gamma` -> `BP(n_k,varpi)` -> continuum gap `16 varpi/(625 e^2 ell)` (improved constant `varpi/(16 e^2 ell)`), all constants certified; actual Wilson inputs remain `OPEN`.

---

## 1. Certified enclosures and exact values

| Item | Certified value / identity | Label |
|---|---|---|
| `c,delta,a_*` | `c=1/8192`; `delta=1.220777633837710765...e-4`; `a_*=9.010852311502157306090797...`; `delta exp(a_*)=1` | `PROVED` |
| `log(7/delta)`, `delta^(5/3)` | `10.956762460557470611...`; `3.004191454684141359...e-7` | `PROVED` |
| Dyadic `E -> B°` | `q_max=3416/3425`; exact `j=10: 9.892662648e-4 > 1/8192`; `j=11: 6.6861213783721e-5 < 1/8192`; minimal `j=11`; margin `1.825727` | `PROVED` exact big-int |
| `j=10` threshold | `d0crit=0.01444903761978930776... < 2/137=0.014598540...` | `PROVED` |
| Same-box mismatch | `(2/137)/(1/8192)=119.591241`; `(2/137)/(1/4097)=59.810219` | `PROVED` |
| 2D SU(2) tuned tower | `x_B in [9.0108526119211074515233483650, 9.0108526119211074515233485305]`; `x_0 in [0.4865695005863180511239, 0.4865695005863180511293]` | `PROVED` interval |
| 2D multiplicity | `x_B-a_* in [3.0041895014543255097e-7, 3.0041895014543255114e-7]`; `M_eff=delta exp(x_B) in [1.0000003004189952712098730967, 1.0000003004189952712098732622]`; `(M_eff-1)/exp(-5x_B/3) in [1.00000000073929597944, 1.00000000073929597999]` | `PROVED` |
| 2D bare boundary | `X(a_*)-c in [3.6670020788767534773187435e-11, 3.6670020788767534773187435e-11] > 0` | `PROVED` |
| Seam geometry | `W_actual(n)=64n^3-216n^2+248n-97`: `(47,1535,7439,20831)`; `R_w(4)=65`; `16R_w(4)=1040`; `W_dd(4,6)=(2145,10545)` | `PROVED` |
| Seam spectrum | true radial eigenvalues `(1535,-91,-25,5,-1)` with multiplicities `(1,4,6,4,1)`, trace `1040=16*65`; listed `(1535,-364,-150,20,-1)=C(4,r)lambda_r` | `PROVED` |
| R9 closure | `C_B^*(n)=(1+K0/n)(1+rK1/(n-K1))`; `n(C_B^*(n)-1)=K_inf+r(K0+K1)K1/(n-K1)`; `K1*=n0(1-a)^2/[4(1+a)]`; boundary `varpi=e^{-1}/2`; interior `K1=1`: `m*=phi`, `varpi=e^{-phi}/phi^2=0.075739334826928...` | `PROVED` |
| Two-alpha bridge | `(a,c,d)=(1/2,3/10,1)`: `kappa=9/50`, `alpha_D=1`, `alpha_SDPI=50/41`; `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)` | `PROVED` |
| Channel / subtraction | `sigma=max(7-w,7-d+kappa)` over 891 cases; minimal sets `{0,4,5}` (connected `{4,5}`); `V2` quotient `1/64` not `1/16` | `PROVED` |
| Threshold counterexamples | `K0=10,K1=1,n=4` gives `beta<=14/3>4`, equality at `n=12`; Schur displayed `K=21` fails at `n=40`; sharp `C_B^* <=` old Lean closure in 100 trials | `COUNTEREXAMPLE` exact |
| Coherence exact tables | `n'=4,6` longitudinal all `1`; transverse `He1He1=(1/11,4/21)`, `He2He2=(13/37,20/63)`, `He1He2=(1/5,16/63)`, `He3He3=(415/959,508/1533)`; formula `2(1-2/n')^2/(3+10/n')`, limit `2/3` | `PROVED` exact `Q(sqrt2)` |
| 4D free threshold | `M_* in [14.19973478310920356,14.19973478310920711]`; `q=sqrt(M_*^2+pi^2) in [14.54311081961939596,14.54311081961939943]`; `q-a_* in [5.53225850811723865,5.53225850811724212]`; `M_eff in [252.71402365293363,252.71402365293451]` | `PROVED` certified sum/tail |
| 4D free entropy split | `theta_1/delta in [0.9999388606308913,0.9999388606308925]`; `delta-theta_1 in [7.46375743534e-9,7.46375743548e-9]` | `PROVED` |
| 4D free counterexample | `M=13.9`: `X_T>=1.598101e-4 > c=1.220703e-4`, while `q-a_*>5.239748` | `PROVED` |
| Tower certificate | `Gamma in [6.089204,6.089206]`; `varpi_tower in [0.0627283809,0.0627283930]`; gap constants `mCor=1.312026154362e-4`, `mImp=3.203188853423e-4`; boundary sample `mCor=3.1863723755e-4`, `mImp=7.7792294325e-4` | `PROVED` interval + exact product |

---

## 2. Consumer chains

**mass-gap route (E -> B°).** Smith `E` with `C_*=1708/25` yields `delta_j=D_N(h;2^j l0) <= C_*^{-1} q_max^{2^j}`, `q_max=3416/3425`. Exact big-integer comparison proves `j=11` (`S=2048 l0`) is minimal for `delta_j<1/8192<1/4097`, and `d0crit<2/137` shows worst-case `j=10` cannot suffice. From `D<1/8192` one gets both `(M°)` (`b_3<=D<1/4097`) and `(B°)` (`X<=psi<=b_3`). Reverse arrows need `MAC`, `FB`, `RB`; the rank-two PSTS witness `y=8/25` satisfies `(B°),(M°)` while `D_iso(3)=4.442>2/137`. The 2D tuned tower and 4D free benchmark show the bare edge criterion `q>=a_*` is insufficient without the multiplicity entropy `q=a_*+log M_eff`.

**mass-gap routeI (coherence/fibre -> gap).** Exact identities:
- `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)`; sharp sandwich `W/tau<=kappa<=alpha_D W<=alpha_SDPI W`.
- `R_coh<=C n'^3` and `alpha_D<=alpha_0` give `kappa<=alpha_D C/(2 n_{j-1})`; with `alpha_D<=(1-delta)C_A^0`, `eta=kappa/(1-rho)<1` requires `n_{j-1}>(1-delta)C_A^0 C/(2delta)`.
- Under `alpha<=u-m`, `beta_0<=1+K0/n`, `kappa<=K1/n`, `n>K1`, `r=u/m`, the Gram closure holds at `C_B^*(n)=(1+K0/n)(1+rK1/(n-K1))`.
- Optimized leading margin: `K1*=n0(1-a)^2/[4(1+a)]`; boundary `m=1-a,u=2`; interior `m^2=c'(u0+m)`, `c'=2K1u0/n0`, `u0=1+a`; `varpi_max=1/u* exp(-2K0/n0-m*/u0)`.
- Dyadic product `Gamma<=6.089206` upgrades the certified `varpi_tower` to `>=0.06272838`; continuum gap constants are `16 varpi/(625 e^2 ell)` and `varpi/(16 e^2 ell)` (ratio `625/256`).

Open actual-Wilson inputs: `E`, `(B°)`/`(B_tun)`, principal-box limits, `(CF)_SN`, `(UCA*)`, `(O4c)`, `(SI+)`, L10 on mass-gap route; uniform `R_coh`, uniform fibre margin `alpha_D`, seam `(SO)/(CM)`, level-uniform Gram/cross-leakage, `(BL)/(X_avg)/(H2)/BP_loc` and tower uniformity on mass-gap routeI. Exact model-class counterexamples certify failure of bare criteria without those inputs.

---

## 3. Audit flags and errata confirmed

1. Product-Gaussian coherence convention is load-bearing: cubes where either path lies fully inside contribute zero; with that convention exact `Q(sqrt2)` enumeration matches `(1, 1/11, 4/21, 9/34, 13/37, ...)`. The claimed `C=2` and `10/9` constants are refuted exactly (pair limit `2/3`; `He2He2` `37/105 != 13/37`).
2. Seam spectrum: true eigenvalues `(1535,-91,-25,5,-1)`, trace `1040`; multiplicity-weighted sums `(1535,-364,-150,20,-1)` are not eigenvalues.
3. SDPI Gram closure needs `n>=max(4,K0+2K1)`; counterexample `K0=10,K1=1,n=4`. Schur capacity displayed `K=K1+K2/delta+1` fails at `(K1=0,K2=10,delta=1/2,n=40)`; `V2` weighted quotient is `1/64`.
4. The 4D free-threshold bisection reported previously (`M_*=14.19973478310920662979...`) is above the certified bracket by `~3e-21`, consistent with omitting the positive lattice tail; quoted prefixes through 14 decimals match, and `q=14.5431108196194` is correct rounding.
5. Interval engineering caution: all Decimal directed rounding/padding must remain inside the high-precision context; widening endpoints at default precision silently loses enclosure width. The final engine widens inside precision 130 and every check is outward.

---

## 4. Labels

- `PROVED`: rational-interval engine; exact/interval replication table; dyadic minimal `j=11` and `d0crit`; seam identities/spectrum; R9 closure/optimization; two-alpha separation; channel/subtraction identities; exact coherence tables and refutations; certified 2D/4D enclosures and counterexample signs; tower `Gamma`/`varpi` certificates.
- `PROVED-CONDITIONAL`: actual-Wilson transfers `E=>B°` and the mass-gap routeI coherence/fibre/Gram/tower/gap chain.
- `COUNTEREXAMPLE`: `C=2` and `10/9` coherence claims; earlier report eigenvalue display; SDPI/Schur threshold displays; bare edge criterion in 2D Wilson-tower and 4D-free models; two-alpha separation.
- `OPEN`: actual 4D SU(2) Wilson mass gap and all named mass-gap route / mass-gap routeI inputs above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
