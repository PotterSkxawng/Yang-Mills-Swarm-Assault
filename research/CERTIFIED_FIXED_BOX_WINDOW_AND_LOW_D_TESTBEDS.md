# earlier report - Certified C01-L3 window audit, exact finite-group/low-D tuned-box testbeds, and toy-to-Wilson scope audit

## Integrator card

- **Ledger item(s) moved:** C01-L3 (primary): fixed/sub-principal box obstruction `16 T^4 eps <= 3/32`, sharp baseline threshold `V_T`, asymptotic-freedom window, and the verdict on actual Wilson tuning. C01-L7 (secondary): exact finite-group/low-D tuned-box testbed separators.
- **Role / lane:** Computation/Certification 3 (E3), Campaign C01. Workdir `the working archive report/` only.
- **Opening / seed exploited -> result:** earlier report (69 PASS sharp threshold `V_T=(3/16)d_T/(d_T+6/T^2)`, exact AF window `(c_1/128)^{1/4}`, principal vacuity) plus the unfinished earlier report E3 testbed engine (CLAIM + partial `code/checks.py`, no report/tables/log) and the earlier report §2/§3, `research/2D_ANALOG.md`, earlier report §5 seeds. Result: an independent pure-stdlib certification script (`checks.py`, **137 PASS / 0 FAIL**, ~5 s) that (i) recertifies every C01-L3 constant/table/domain-vacuity statement and gives exact rational witnesses, (ii) runs three exact testbeds tied to L3 - 2D SU(2) Wilson tower (continuum certified + finite-`N` Bessel intervals), 2D `Z_2` finite-group exact Wilson transfer, and a 2+1D `Z_2` finite torus `2x1` exact rational transfer matrix - and (iii) emits a toy-to-Wilson overclaim matrix. Sibling earlier report (landed) further sharpens the analytic threshold to `V_T^(3)>V_T`; our E3 tables recertify the earlier report baseline and its AF leading window, which earlier report leaves unchanged.
- **Claims / labels:**
  1. Recertification of earlier report C01-L3 baseline: constants `c, delta, a_*, c_1`; exact rational witnesses (`T=3, eps=1/810 -> Delta=16/21`, `(1-Delta)^3=125/9261>delta`, `q_T=3 ln(21/5)<a_*`; `v=1/9 -> Delta=32/33`, `(1-Delta)^3=1/35937<delta`); `V_T` table and monotonicity; `E`-failure ceiling `V_3^(E)`; certified `beta_crit(T)` (sharp and old) brackets; exact `T_max^sharp(beta)` and `T_max^old(beta)` integers; exact AF tuning inverse and domain vacuity; principal-box separation - **PROVED (certified computation; obstruction statements conditional only on quoted v4 Theorem 10, same quoted input as earlier report/earlier report)**.
  2. Decision on actual Wilson tuning: principal tuned box `T_N=floor(Ns)` violates the fixed/sub-principal window hypothesis by a divergent factor `16 T_N^4 eps(beta_N/2) ~ 16 N^4 s^4 * 24 log log N/(c_1 log N) -> infinity`; the rigorous window is empty for `beta <= beta_crit(3)=306225.0925...` and begins along AF tuning only at `log10 N > 3.579735e5` (old `3/32` window only at `log10 N > 7.934292e6`); it never reaches the principal box - **PROVED non-implication / scope-bounded**. Actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, `(P)`, Smith `E`, mass gap remain **OPEN**; residual region `T_max^sharp(N) << T_N << N` (e.g. polynomial sub-principal boxes, which are outside the quoted v4 theorem) remains **OPEN** rigorously.
  3. Testbed A (2D SU(2) Wilson transfer tower, principal-like scaling `beta_N=4N^2/g^2`, `x=3g^2s^2/4`): certified continuum `x_B in [9.0108526119211074, 9.0108526119211076]`, `x_B-a_* in [3.0e-7, 3.01e-7]`; principal `s=7/2` passes at finite `N=4,8,16` (`X_N in [9.5194224e-5, ...]`, `[1.00484037e-4, ...]`, `[1.01847101e-4, ...]`), `s=13/4` fails (`N=4,8,16`); sub-principal `T=sqrt(N)` and fixed lattice `T=3` fail in continuum and finite-`N` exact Bessel sums - **PROVED certified interval / TOY testbed** (never 4D).
  4. Testbed B (2D `Z_2` finite-group exact Wilson transfer): exact spectrum `X_T=ln(1+tanh(beta)^{LT})`, exact area threshold `LT >= a_*/ln2` with `a_*/ln2 in [12.999911943987, 12.999911943987]` (`t=1/2`: `LT=12` fails, `LT=13` passes; `x_B(Z_2)=a_*/2=4.505426155751...`). **Erratum to earlier report:** its `X(x)=ln(1+e^{-2x})` holds only with `x=(LT/2)ln coth(beta)=(LT/2)ln(1/t)`; the earlier report parameterization `x=LT*beta` would give the wrong threshold area `8.202...` instead of exact `13` at `t=1/2` (its code comment also mislabels the `m=1` vs `m=2` lower-bound term `e^{-8x/3}`). **PROVED exact algebra / TOY finite-group**.
  5. Testbed C (2+1D `Z_2` finite torus, spatial `2x1`): exact 8x8 gauge-orbit transfer matrix `A(t)=V K` rational in `t=tanh(beta)`, Collatz-certified `lambda_max`; `T_cert(t=1/4)=8`, `T_cert(t=1/2)=17`, `T_cert(t=3/4)>30` (certified `X_T` brackets; `t=1/2` `X_16=2.0877585e-4>c`, `X_17=1.1747681e-4<c`); exact `1x1` closed form gives `T_cert(t=1/2)=14` - **PROVED certified interval finite matrix / TOY finite-group**.
  6. Toy-to-Wilson overclaim audit (`tables/scope_matrix.csv`): explicit flags separating actual 4D SU(2) Wilson (only via quoted v4 Theorem 10) from 2D SU(2), 2D/2+1D/4D `Z_2`, and abstract positive-transfer testbeds; no toy-to-Wilson upgrade.
- **Scope / constants:** `c=1/8192`; `delta=e^c-1=1.220777633837710765...e-4`; `a_*=ln(1/delta)=9.010852311502157306090797...`; `c_1=11/(3 pi^2)=0.37151100668857182863...`; `V_3=0.110199189672...`, `V_T/(3/512)` rises from `18.80732837` at `T=3` to `32`; fourth-root box gain `2.08248450` to `32^{1/4}=2.37841423`; `V_3^(E) in [0.09957503, 0.09958121]`; `beta_crit^sharp(3) in (306225.0925438, 306225.0925444)` (old `(6787278.812984, 6787278.812998)`); `beta=264` corresponds to `log10 N in (307,308)` (`307.844993`); sharp `T>=3` window starts at `log10 N=357973.52`, old at `7934291.87`; `T_max^sharp(beta)=4,124,11137,759341796013980761886214` at `beta=10^6,10^12,10^20,10^100` (`T_max^old= <3,52,4682,319263897110236884664603`); `k=10^6` AF sample `beta_N=855437.6277`, `T_max^sharp=4` vs asymptotic scale `4.3664`. Testbed constants as above.
- **Files (workdir `the working archive report/`):** `CLAIM.md`, `REPORT.md`, `checks.py`, `logs/checks.log` (137 PASS / 0 FAIL), `logs/run_stdout.txt`, `tables/{af_window,tmax_table,tuning_inverse,testbed_2d_su2,testbed_2d_z2,testbed_2p1d_z2,scope_matrix}.csv`.
- **One-line public summary:** Independent certified audit of the fixed/sub-principal box window and AF domain vacuity (principal tuned box survives; actual tuned-box target open) plus exact 2D SU(2), 2D Z_2 and 2+1D Z_2 transfer testbeds with an explicit toy-to-Wilson overclaim audit.
- **Submission:** `python3 the release process/submit_public.py --wave report --slot earlier report --title "Certified fixed-box window audit and exact low-dimensional tuned-box testbeds" --summary "..." --theme principal --src the working archive report/REPORT.md --dest research/CERTIFIED_FIXED_BOX_WINDOW_AND_LOW_D_TESTBEDS.md`.

---

## 1. C01-L3 certified audit (`checks.py` §1-§4)

All enclosures use pure stdlib: exact `Fraction` for rational identities/witnesses and directed-rounding `Decimal` intervals (precision 42, guard precision 62) for `exp/ln/pi/sqrt`; no third-party packages, no network, deterministic.

### 1.1 Constants and sharp threshold

Certified: `delta in [0.000122077763383771076504, 0.000122077763383771076504]` (width `<1e-36`), `a_*` starts `9.010852311502157306090797`, `pi` starts `3.14159265358979323846`, `c_1` starts `0.3715110066885718286`. Inherited arithmetic recertified exactly: at `v=3/512` (`16T^4eps=3/32`), `Delta_T=2/93`, `T Delta_T=2/31`, `q_T<=186/2821=6/91`, `ln(1+(91/93)^3)>ln(60/31)>c`, `a_*-186/2821>8.94`.

Exact rational witnesses to non-sharpness of `3/32`:
- `T=3`, `eps=1/810`, `v=T^4eps=1/10`, `16T^4eps=8/5>3/32`: `Delta_T=16/21` exactly, `(1-Delta_T)^3=125/9261>delta`, `q_T=3ln(21/5) in [4.3052535758, 4.3052535759]<a_*`. Thus the inherited sufficient condition fails but the conclusion `X_T>c`, `q_T<a_*` still holds (since `v<V_3`).
- `T=3`, `v=1/9>V_3`: `Delta_T=32/33`, `(1-Delta_T)^3=1/35937<delta`, so the quoted bound falls below `c`.

Sharp threshold `V_T=(3/16)d_T/(d_T+6/T^2)`, `d_T=1-e^{-a_*/T}`, table (certified brackets): `V_3=0.110199189672`, `V_4=0.132130871635`, `V_5=0.145641851594`, `V_6=0.154394072481`, `V_10=0.170294779945`, `V_30=0.182802807058`, `V_100=0.186203438936`, `V_1000=0.187374671029`, `V_10000=0.187487510261`; `V_T/(3/512)` strictly increasing, `18.80732837` at `T=3` to `<32`, limit `32` (algebra `32 d_T/(d_T+6/T^2)`). `E`-failure ceiling: `delta_E=e^{2/137}-1` lies between `0.2449^3` and `0.2450^3`; `V_3^(E) in [0.09957503,0.09958121]>3/512`.

### 1.2 Certified critical couplings and `T_max`

`tables/af_window.csv` gives certified brackets for the sharp root of `T^4 eps(beta/2)=V_T` and the old root `T^4 eps=3/512`:

| `T` | sharp `beta_crit` | old `beta_crit` | sharp `log10 N` | old `log10 N` |
|---:|---:|---:|---:|---:|
| 3 | `306225.092544` | `6787278.812985..812998` | `357973.52` | `7934291.87` |
| 4 | `854919.198839` | `22717942.6367` | `999393.96` | `26557156.83` |
| 5 | `1980079.941151` | `57856858.5779` | `2314701.00` | `67634371.11` |
| 10 | `30970384.1035` | `1044208766.730` | `36204218.98` | `1220674746.81` |
| 100 | `405428337536.4` | `14344706002881` | `473943669575` | `16768888537373` |
| 1000 | `5.241551139851e15` | `1.821510261612e17` | `6127346688706322` | `212933625412482330` |

`T_max^sharp(beta)` / `T_max^old(beta)` exact integers (`tables/tmax_table.csv`): `beta=264,10^4`: `<3 / <3`; `10^6`: `4 / <3`; `10^12`: `124 / 52` (ratio `2.3846`); `10^20`: `11137 / 4682` (`2.3787`); `10^100`: `759341796013980761886214 / 319263897110236884664603` (`2.3784`). At `beta=10^6`, `T=4` is sharp-obstructed and `T=5` is not.

### 1.3 AF tuning inverse, domain vacuity, principal separation

`ell(beta)=beta/c1-(51/121)ln(1+beta/4)`. Certified: `beta=264` (`c_p=132`, minimal v4 domain) maps to `ell(264)=708.83929106`, `log10 N=307.844993` (`10^307<N<10^308`). Along AF tuning `ell(beta_N)=ln N` (solved in certified brackets in `tables/tuning_inverse.csv`): `beta_N=2.645805` at `N=10^3`, `5.264125` at `10^6`, `10.466528` at `10^12`, `43.158119` at `10^50`, `86.031162` at `10^100`, `257.28514` at `10^300`, `263.27674` at `10^307`, `264.132676` at `10^308` (first `>264`). Thus the v4 domain is empty for all `N<=10^307`; the sharp `T>=3` obstruction begins at `log10 N>357973.52` (old at `7934291.87`), and at `N=10^{10^6}` (`beta_N=855437.6277`) `T_max^sharp=4` while the asymptotic T scale is `4.3664` and the principal `T_N=N s` is astronomically larger.

For every `N=10^k` (`k=3,6,12,50,100,300,307,308`) we certify `T_max^old(N)<3` (far below `N s` for `s=1,1/100`) and `16 T_N^4 eps(beta_N/2)>3/32` for both `s=1` and `s=1/100`. Combined with the algebraic divergence `16 T_N^4 eps ~ 16 N^4 s^4*24 log log N/(c_1 log N)` (earlier report §5), **the principal tuned box survives the fixed/sub-principal obstruction**; the obstruction is a non-implication only. Squares `T_max^sharp << T_N << N` remain outside the quoted v4 theorem and **OPEN**.

**Sibling cross-check:** earlier report (landed) proves a stricter three-function threshold `V_T^(3)>V_T` for all `T>=3` (e.g. `V_3^(3)=0.139095795691`, `beta_crit(3)=239152.927834`) with the same leading AF window constant `(c_1/128)^{1/4}` and same `T_max` integers at `10^6,10^12,10^20,10^100`. Our E3 baseline audit independently recertifies the earlier report one-function chain and these unchanged AF/domain facts; it does not duplicate earlier report's three-function proof.

## 2. Testbed A - exact 2D SU(2) Wilson transfer tower (`checks.py` §5)

2D SU(2) lattice gauge on a spatial circle of `L_x=2Ns` links and time `L_t=NT`: gauge-reduced transfer eigenvalues `e_m(beta)^{Lx}`, `e_m=2I_{m+1}(beta)/beta`, so `Z_N=sum_m (e_m/e_0)^{2N^2s^2}`, `X_N=ln Z_N`; continuum `Z(x)=sum_{m>=0}exp(-x m(m+2)/3)`, `x=3g^2s^2/4`, `beta_N=4N^2/g^2`, `g^2=1` (quoted `2D_ANALOG`). Certified intervals:
- Continuum `x_B in [9.0108526119211074, 9.0108526119211076]` (`Z(x_B)=e^c`), `x_B-a_* in [3.0e-7,3.01e-7]` (`3.00419e-7`); `X(3.67)>c`, `X(9)>c`, `X(9.19)<c`, `X(10)<c`.
- Finite `N=4,8,16`: `s=7/2` (`x=9.1875>x_B`) passes with `X_N in [0.0000951942,0.0000951942]`, `[0.0001004840,...]`, `[0.0001018471,...]`; `s=13/4` (`x=7.921875<x_B`) fails with `[0.0003408176,...]`, `[0.0003570841,...]`, `[0.0003612563,...]`. These match the quoted double-precision convergence table to printed digits.
- Sub-principal `T=sqrt(N)` (`x=3/(4N)`): continuum `X>c` at `N=4,16` and exact finite-`N` (`N=4,T=2,M=8`: `X_N=1.1721493`; `N=16,T=4,M=32`: `[1.9008963,1.9008994]`) fail; fixed lattice `T=3` (`x=27/(4N^2)`): continuum `X>c` at `N=4,16`, finite `N=4` `X_N=0.7591926`, `N=16` `[2.2000796,2.2005903]` fail.

**Scope:** 2D testbed only. 2D has quadratic `beta_N=4N^2/g^2` (no AF running), explicit spectrum, no free-gluon/toron obstruction; its principal success does **not** prove 4D `(B_tun)`, and its sub-principal failure is only a heuristic comparator for the 4D toron sketch (`PROOF SKETCH WITH GAPS`), not a theorem.

## 3. Testbed B - exact 2D `Z_2` Wilson transfer and earlier report erratum (`checks.py` §6)

For 2D `Z_2` lattice gauge with Wilson weight `e^{beta sigma_p}`, character expansion `e^{beta sigma}=cosh beta(1+t sigma)`, `t=tanh beta`, has `a_0=cosh beta`, `a_1=sinh beta`, and on the spatial ring the gauge-reduced eigenvalues are `a_j^L` (`j=0,1`), hence `Z=cosh^{LT} beta + sinh^{LT} beta` and `X_T=ln(1+tanh(beta)^{LT})=ln(1+e^{-2x})` with `x=(LT/2)ln coth beta`. Condition `X_T<=c` is `tanh(beta)^{LT}<=delta`, i.e. `LT >= a_*/ln(1/t)`; `a_*/ln(2) in [12.999911943987, 12.999911943987]`, so at `t=1/2` the exact threshold is `LT=13`: `LT=12` has `X=ln(1+1/4096)=2.4411083e-4>c`; `LT=13` has `X=ln(1+1/8192)=1.2206286e-4<c`; `x_B(Z_2)=a_*/2=4.505426155751...`.

**Erratum / clarification (earlier report):** the exact form `X(x)=ln(1+e^{-2x})` uses `x=(LT/2)ln coth(beta)`, not `x=LT beta`. At `t=1/2` (`beta=atanh(1/2)=0.549306...`), `x=LT beta` would predict threshold area `a_*/(2 beta)=8.202031...`, contradicting the exact `13`. The unfinished earlier report `code/checks.py` comment also calls `exp(-8x/3)=exp(-2/N)` the `m=1` term; in `Z(x)=sum_m exp(-xm(m+2)/3)`, `m=1` gives `exp(-x)` and `m=2` gives `exp(-8x/3)`. Our finite-`N` sums are exact and do not use that mislabeled bound.

## 4. Testbed C - exact 2+1D `Z_2` finite torus transfer matrix (`checks.py` §7)

Spatial torus `2x1`: 4 spatial links `l0,l1` (x) and `y0,y1` (self-loop y). Gauge group `Z_2^2` leaves `y0,y1` invariant and flips `l0,l1` together, so gauge orbits are indexed by `(s=l0+l1,y0,y1)` (8 states, each orbit size 2). Both spatial plaquettes equal `P=s+y0+y1`; temporal-gauge kernel factorizes over links. With `t=tanh beta` and `cosh` powers dropped, the gauge-projected transfer operator is the 8x8 rational matrix `A=V K`, `V(U)=(1+t sigma_P)^2`, `K(U,U')=prod_l(1+t sigma_l sigma_l')`, `A[a,b]=(1/2)sum_{u in Oa,v in Ob}V(u)K(u,v)`. Its eigenvalues are proportional to the normalized transfer eigenvalues; `X_T=ln(Tr A^T/lambda_max^T)`. Largest eigenvalue is bounded by exact rational Collatz-Wielandt vectors (`lb<=lambda_max<=ub`) and `Tr A^T` is computed exactly in `Fraction`; `X_T` is enclosed in `[ln(TrA^T/ub^T), ln(TrA^T/lb^T)]`.

Certified `T_cert` (first `T` with `X_T<c`): `t=1/4`: `T_cert=8` (`X_7=1.34276823e-4>c`, `X_8=3.4020510e-5<c`); `t=1/2`: `T_cert=17` (`X_16=2.0877585e-4>c`, `X_17=1.1747681e-4<c`); `t=3/4`: no pass by `T=30` (`X_30=0.0600067>c`). Closed-form spatial `1x1` (`X_T=2ln(1+t^T)`): at `t=1/2`, `X_13=2.441257e-4>c` and `X_14=1.220666e-4<c`, so `T_cert=14`. The weak-coupling `t->1` limit has torus topological-sector degeneracy (`A(1)` has four equal nonzero eigenvalues, normalized trace `4`, `X->ln4`), a finite-group/lower-dimensional artifact; this is **TOY** and not a 4D SU(2) ceiling or tuning verdict.

## 5. Toy-to-Wilson overclaim audit

`tables/scope_matrix.csv` tabulates result, label, 4D scope, and overclaim flag for every testbed plus the quoted 4D `Z_2 2^3` and abstract equal-gap witnesses. Explicit flags:
- **FLAG:** 2D SU(2) principal survival does not imply 4D `(B_tun)`; 2D sub-principal failure is a comparator only, not a 4D theorem.
- **FLAG:** 2D/2+1D `Z_2` finite-group transfer data are TOY; no 4D SU(2) transfer, weak-coupling, or continuum conclusion may be drawn.
- **FLAG:** the `16T^4eps<=3/32` (or sharpened `V_T`/`V_T^(3)`) obstruction is a non-implication for the principal box; it does **not** refute principal tuning, nor verdict the residual region `T_max<<T_N<<N`, which remains OPEN.
- **OK inside scope:** the only actual 4D SU(2) Wilson input is the quoted v4 Theorem 10 transfer lower bound; `(B_tun)`, `(B°)`, `(P)`, `E`, mass gap remain OPEN.

## 6. Reproduction and credits

`cd the working archive report && python3 checks.py` (pure Python 3 stdlib, deterministic, ~5 s) writes `logs/checks.log` (**137 PASS / 0 FAIL**) and the seven CSV tables; no external code copied, no network. Seeds/credits: earlier report §2/§3, earlier report REPORT/checks (sharp `V_T`, AF window, constants; independently recoded here), earlier report CLAIM/partial code (unfinished E3 start; parameterization and `m`-index errata corrected), `research/2D_ANALOG.md` (2D SU(2) tower), earlier report §5 (finite-group fixed-box context), earlier report REPORT (sibling three-function threshold, cited read-only). Scope rule honoured: no toy/finite-group/low-D result is promoted to an actual 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
