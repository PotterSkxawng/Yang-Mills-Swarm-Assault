# report - Exact sharp purity/trace inequalities and an exact 4D Z2 fixed-box crossover certificate

**Slot:** report (Reserve 4, fixed-box trace) · **Wave:** report · **Date:** 2026-12-23
**Scope:** exact finite-spectral algebra for the fixed-box trace / purity-bootstrap data, and an unconditional rational-interval certificate on the 4D Z2 `2x2x2` fixed-box testbed.
**Labels:** `PROVED` (exact algebra/rational certificates), `EXACT/CERTIFIED` (outward-rounded rational intervals), `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No statement below is an unconditional proof of the 4D SU(2) Wilson mass gap, of Smith's `E`, or of the principal-box bound `X_N(s)<=1/8192` for actual Wilson; those remain **OPEN**.

---

## 0. Summary

1. **Thermal-purity sharp gap theorem (`PROVED`).** In the positive transfer spectral class (simple Perron eigenvalue 1, excited weights `a_j=e^{-sE_j} in (0,1]`, `theta=sum a_j`, `Q=Z(2s)/Z(s)^2=(1+sum a_j^2)/(1+theta)^2`), for `0<eps<1/2`:
   ```
   1-Q <= eps  ==>  t:=max_j a_j <= t_eps := (1-eps-sqrt(1-2eps))/eps,
                    s E_1 >= G(eps) := log(1/t_eps).
   ```
   Sharp (attained by a strictly positive rank-one 2x2 kernel). For `eps=1/n` (`n>2`), `t_eps=n-1-sqrt(n(n-2))`, `G(eps)=log(n-1+sqrt(n(n-2)))`. At the externally quoted `1/450` threshold:
   ```
   t_{1/450} = (15-4 sqrt(14))^2 = 449 - 120 sqrt(14),
   G(1/450) = 2 log(15+4 sqrt(14)) = 6.800168828226679... .
   ```
   In the thermal-purity reading this is `9.81x` larger than the external comparator `log 2=0.693147...` (Grover arXiv:2611.07400 / an external public claim Haldane lineage); our theorem is for the thermal-purity observable, not a claim about any different external purity definition.

2. **Sharp finite-rank purity maxima under `X(s)<=c:=1/8192` (`PROVED`).** With `delta=e^c-1=1.2207776338377107...e-4`, excited rank `R`, and `theta=sum a_j`:
   ```
   X(s)=log(1+theta)<=c  ==>  1-Q(s) <= M_R(delta) := [2 delta + (1-1/R) delta^2]/(1+delta)^2  (R finite),
                               M_inf(delta) = 1 - e^{-2c} = 0.000244110825102783... .
   ```
   Exact and sharp for each finite `R` at the strictly positive stochastic kernel `T_R(delta/R)` (`R` degenerate excited modes); sharp as a supremum for `R=infty`:
   ```
   M_1=0.00024409592576044952, M_2=0.00024410337543161650,
   M_4=0.00024410710026719999, M_16=0.00024410989389388761,
   M_inf=0.00024411082510278348.
   ```
   Exact comparisons: `M_inf < 1/4096 = 2c` (strict), `M_inf > 1/4097`, and even `M_1 > 1/4097`; also `M_inf < 1/450` by a factor `9.10`. Thus `X<=1/8192` implies the `1/450` purity criterion with a 9.1x margin, whereas `1-Q<=1/4097` is strictly stronger than `X<=1/8192` and does not follow from it.

3. **Purity alone does not replace the trace bound (`COUNTEREXAMPLE` in the positive-kernel class).** The rank-one kernel at `1-Q=1/450` has `t=t_{1/450}=0.001113587...`, `sE_1=6.8001688...`, and permits `X=log(1+t)=0.00111302... ≈ 9.12 c > c`. Conversely the one-box trace bound gives `sE_1 >= L=log(1/delta)=9.010852311502...`, which dominates `G(1/450)=6.8001688...` and `G(1/69)=4.9126008156...`; exact certificates:
   ```
   G(1/4096)=9.01066916193867495771...,
   G(1/4097)=9.01091333237812749550...,
   L=9.01085231150215730609... .
   ```

4. **Exact 4D Z2 `2x2x2` fixed-box crossover bracket (`EXACT/CERTIFIED` finite 4D gauge testbed, not SU(2) Wilson).** On the spatial `2x2x2` torus (cycle-space dimension `2^17=131072`, homology-zero block dimension `16384`), for the exact transfer operator `T=C diag(kappa) C`, `C=prod_p(1+t S_p)`, `kappa(m)=tanh(beta)^{|m|}`, `t=tanh(beta/2)`, exact integer arithmetic + exact trace identity + exact Collatz-Wielandt certificates give:
   - at `t_- = 1594663/10^9`: `X(1) in [0.000122070295674, 0.000122070296453] < c=0.0001220703125`;
   - at `t_+ = 1594664/10^9 = 199333/125000000`: `X(1) in [0.000122070448058, 0.000122070448786] > c`.

   Hence there is a root `t_* in (t_-,t_+)` of `X(1;t)=c`, with certified beta interval
   ```
   beta_* = 2 atanh(t_*) in [0.003189328703436, 0.003189330703441],
   ```
   containing the numerical value `0.003189328909` of report. This proves existence of a crossing (endpoint sign change); uniqueness is numerical. The passing fixed box is far below the 4D Z2 crossover `beta_c=0.44068679...` (ratio `≈0.00724`), illustrating the finite-box obstruction.

5. **Actual 4D SU(2) Wilson principal-box trace remains `OPEN`.** The exact `(1,1,1)` SU(2) slice truncation-tail theorem (report) is rigorous, but its truncated matrix entries are floating quadrature outputs, so the combined 4D `(1,1,1)` intervals remain conditional on certifying those entries (an `OPEN` finite-computation gap). Even with certification, the `(1,1,1)` slice crossings sit near `beta≈1.216e-3`, far below the principal crossover, and fixed lattice boxes fail at weak coupling (`liminf_{beta->infty} X>=log2`, v4 Prop. 108/Thm 10). No new actual-Wilson trace/gap estimate is proved here.

---

## 1. Definitions and exact setting

At fixed cutoff/box let `R` be positive self-adjoint with simple Perron eigenvalue 1 and eigenvalues `1=r_0>=r_1>=...>=0`; set `a_j=r_j(s) in (0,1]`, `E_j=-(1/s) log r_j`, `R_ex=#{j:a_j>0}`, `theta=sum_{j>=1} a_j`, `X=log Tr R^s = log(1+theta)`, `Q=Tr R^{2s}/(Tr R^s)^2 = (1+sum a_j^2)/(1+theta)^2`, and `psi=-log Q=2X(s)-X(2s)>=0`. For `c=1/8192`, `X<=c <=> theta<=delta:=e^c-1`. All constants below were enclosed with exact rational arithmetic (`purity_exact.py`, logs in `research/report/purity_exact.log`).

## 2. Proofs of the sharp purity inequalities

**Lemma 2.1 (purity to gap).** Let `t=max_j a_j`, `theta=sum a_j`. Since `a_j<=t` and `0<a_j<=1`, `sum a_j^2 <= t theta` and `theta in [0,1]`. Therefore
```
1-Q = (2 theta + theta^2 - sum a_j^2)/(1+theta)^2 >= theta(2-t+theta)/(1+theta)^2 =: h(theta).
```
`h'(theta) = (2-t+t theta)/(1+theta)^3 > 0` (`t<=1, theta>=0`), so `h(theta)>=h(t)=2t/(1+t)^2`. The map `w -> 2w/(1+w)^2` is strictly increasing on `[0,1]`; hence `1-Q<=eps` implies `2t/(1+t)^2<=eps`, i.e. `t<=t_eps` (smaller root of `eps t^2-(2-2 eps)t+eps=0`), and `sE_1=-log t >= log(1/t_eps)`. Equality at rank one (`a_1=t_eps`, others 0), realized by the strictly positive kernel `T_1(t_eps)=((1-t_eps)/2) J_2 + t_eps I_2`. For `eps=1/n`, `(n-1)^2-n(n-2)=1` gives `t_eps=n-1-sqrt(n(n-2))`, `1/t_eps=n-1+sqrt(n(n-2))`. At `n=450`, `n(n-2)=201600=120^2*14`, so `1/t=449+120 sqrt(14)=(15+4 sqrt(14))^2`.

**Lemma 2.2 (trace to purity maxima).** Under `theta<=delta` and finite rank `R`, `sum a_j^2>=theta^2/R`, so
```
1-Q <= Phi_R(theta) := [2 theta+(1-1/R)theta^2]/(1+theta)^2.
```
`Phi_R'(theta)=2(1-theta/R)/(1+theta)^3 >=0` on `[0,1]`, hence `1-Q<=Phi_R(delta)=M_R(delta)`. For `R=infty`, `sum a_j^2>=0` gives `M_inf= [2delta+delta^2]/(1+delta)^2 = 1-(1+delta)^{-2} = 1-e^{-2c}`. Sharpness at finite `R` by `T_R(delta/R)`: entries `(1-rho)/(R+1) J_{R+1}+rho I_{R+1}` with `rho=delta/R`, strictly positive, eigenvalues `1` and `rho` of multiplicity `R`, so `theta=delta`, `X=c`, `sum a_j^2=delta^2/R`, and `1-Q=M_R(delta)`.

Exact comparisons (certified intervals): `M_inf<1/4096=2c` (also immediate from `e^{-2c}>1-2c`); `M_inf>1/4097` (since `log(1+1/4096)<1/4096=2c`); `M_1>1/4097` (certified gap `1.48e-8`); `M_inf<1/450` with ratio `1/450 / M_inf = 9.1039...`.

## 3. Exact 4D Z2 `2x2x2` certificate

The spatial `2x2x2` torus has `V=8` sites, `E=24` edges, cycle-space rank 17 (dimension `131072`), 24 plaquettes, and eight `Z2^3` homology sectors (homology-zero block dimension `16384`). In the cycle basis, `(C v)_x = sum_y D(x-y) v_y` with `D` the convolution kernel `prod_p(1+t S_p) delta_0`. At `t=p/q in Q`, define the integer-scaled operator
```
C_int = prod_{p=1}^{24} (q I + p S_p),   kappa_int(m) = (2pq)^{|m|} (p^2+q^2)^{24-|m|}   (|m|=popcount of cycle mask).
```
Then `T_int=C_int diag(kappa_int) C_int` satisfies the exact trace identity `Tr T_int = (sum_d D_d^2)(sum_m kappa_int(m)) =: N`, with `D=C_int delta_0`, and `M_int=diag(kappa_int) C_int^2` has the same spectrum as `T_int` (similar via `C_int`). Both `C_int` and `kappa_int` preserve homology sectors; restricting to the `h=0` block (dimension 16384) preserves the top eigenvalue (Perron vector is twist-invariant).

For a positive integer trial vector `v` (obtained from float power iteration, then rounded to positive integers with 40-bit relative mantissa; no float enters the certificate), exact Collatz-Wielandt gives
```
lambda_min := min_i (M_int v)_i/v_i <= lambda_max(T_int) <= lambda_max^up := max_i (M_int v)_i/v_i.
```
Hence `X(1)=log(N/lambda_max)` is enclosed between `log(N/lambda_max^up)` and `log(N/lambda_min)`; sign against `c=1/8192` is decided by exact rational comparison with rational enclosures of `e^c`. `beta=2 atanh(t)=log((q+p)/(q-p))` is enclosed with rational log series.

**Certificate table (`z2_cert.log`):**

| point `t` | `beta=2 atanh(t)` (display) | certified `X(1)` interval | sign vs `c` | `lambda` rel. width |
|---:|---:|---|---|---:|
| `1/10` | `0.200670695462` | `[0.624999144506, 0.625000608812]` (contains report `0.6249991446762324`) | `X>c` | `1.46e-6` (test, 4 iters) |
| `1594663/10^9` | `0.003189328703` | `[0.000122070295674, 0.000122070296453]` | `X<c` | `7.79e-13` |
| `1594664/10^9` | `0.003189330703` | `[0.000122070448058, 0.000122070448786]` | `X>c` | `7.28e-13` |

Certified root bracket by intermediate value theorem:
```
t_* in (1594663/10^9, 1594664/10^9),
beta_* in [0.003189328703436, 0.003189330703441].
```
The exact log-interval endpoints are printed in `z2_cert.log`; report's numerical `0.003189328909` lies inside. Existence of a root is proved; uniqueness is `NUMERICAL` (report monotone crossing data), not certified.

**Scope warning:** this is a finite 4D Z2 gauge matrix, not 4D SU(2) Wilson. It upgrades a finite-testbed crossing to exact interval form and confirms the fixed-box obstruction: passing box `beta~0.00319` vs 4D Z2 crossover `beta_c=0.44068679...` ratio `0.00724`.

## 4. 4D `1^3` SU(2) slice status

- Exact finite-rank SU(2) `(1,1,1)` slice data (`nmax=1..4`, dims 15, 99, 421, 1359) and the rigorous character-truncation tail theorem are in earlier working reports/report. The truncated matrix entries are floating product-quadrature values; hence the combined 4D `(1,1,1)` trace/gap intervals remain `PROVED-CONDITIONAL` on exact evaluation of those entries. Outward-rounded quadrature or exact character-recoupling certification at `N<=4` is an `OPEN` finite-computation gap (not closed here).
- The `(1,1,1)` slice crossings (`b_1=1/548`, `theta=q*`, `1-r_min`, `Delta_flux=log(3/q*)`) sit near `beta≈1.216e-3`; `X(1)` at `beta=0.05..0.5` is `0.04..0.65` (`300..5000x c=1/8192`). Fixed lattice boxes fail at weak coupling (`liminf X>=log2`, v4 Prop. 108/Thm 10, `PROVED`). Actual SU(2) principal crossover remains `OPEN`.

## 5. Reproducibility / files

Submitted with this report under `research/report/`:
- `purity_exact.py` - exact rational interval `exp/log/sqrt`, computes `delta`, `L`, `G(1/n)` for `n=450,69,4096,4097`, `M_R` maxima and comparisons; `purity_exact.log`.
- `z2_cert.py` - self-contained cycle-space builder for `2x2x2`, exact integer `C_int`, exact trace `N`, exact Collatz-Wielandt interval, rational `exp/log/atanh` enclosures; `z2_cert.log`.
Pure Python 3 stdlib, deterministic. No edits to `the public repository`; submission routed to the integrator inbox.

## 6. Credits / comparator notes

- External purity-bootstrap lineage (comparators only, not assumed): an external public claim, "The periodic spin-one Haldane gap" (Sept 24, 2026, `openai/math` family 268); T. Grover, arXiv:2611.07400 (Nov 5, 2026); rStation papers #2/#4/#10/#11 (<https://rstation.ai/problems/yang_mills/papers>, AI-generated, unrefereed, no explicit licence; cite URLs only); J. G. George, Zenodo 23227070 (CC-BY-4.0); da Silva Jr, Zenodo 25508176 (MIT); Rémondière, Zenodo 24287758 v1.3.2 (CC-BY-4.0); Maloney, Zenodo 24628312 (CC-BY-4.0); Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0). Survey provenance: report external report (2026-12-23). No external files were copied.
- Internal campaign inputs (read-only): report (truncation tail theorem, 2+1D Z2 certified intervals), report (exact 4D Z2 transfer construction/data and tables), earlier working reports/report (4D `1^3` SU(2) slice spectra), report (`TRACE_POSITIVITY`), report (`ONEBOX_TRACE_ATTACK`), report (`FIXEDBOX_ASYMPTOTICS`), report (`P_BOOTSTRAP`), earlier working reports (route map/referee).
- The 4D Z2 `z2_cert.py` uses the same cycle-basis/face construction as report `code/z2_4d.c` (internal campaign code; credited); no external unlicensed material used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
