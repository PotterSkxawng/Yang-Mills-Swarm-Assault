# Anisotropic nonzero-mode holonomy potential: shape sign transitions, thin-torus landscape, and certified shape thresholds

## Integrator card

- **Exact claims / labels:** `PROVED` (reduced anisotropic one-loop model, exact rational certificates where indicated): (i) anisotropic harmonic-cusp lemma `U_T(d)=H(d)+o(|d|)`; (ii) anisotropic corner law `V_nz(c;a,t)=Omega_1l(a,t)-2*pi*t*sqrt(1+a2^-2+a3^-2)`; (iii) certified sign theorem for `L=(1,1,r),T=1/2`: `V_nz(c;1/3)>0`, `V_nz(c;1)<0`, `V_nz(c;8)>0` (exact rational lower/upper bounds), hence two shape thresholds with `r_- in (1/3,1)`, `r_+ in (1,8)`; (iv) global nonpositivity `V_nz<=0` is **not** shape-uniform: `COUNTEREXAMPLE` at `r=1/3`; (v) thin-torus off-plane asymptotics `U_T(0,0,d3;r) ~ G3(d3)/(pi^2 r^3)` with `G3(d3)=(2*pi^4/3)d3^2(1-d3)^2`, hence `V_nz(c;r)->+infty`; prolate `V_nz(c;r)=G*r-2*pi*t*sqrt(2)+O(1/r)->+infty`; (vi) equatorial `d3=0` thin limit `U_T(d1,d2,0;r)->W_2D(d1,d2)` exponentially, giving a negative valley at `d=(1/2,0,0)`; (vii) shape threshold `beta_c(shape)=beta_c(cube)/p`, `p=V/(8T^3)`, with inherited certified `beta_c(cube)<=883/10000`, so at `beta=1,T=1/2,L=(1,1,r)` failure is certified for every `r>=883/10000`; four FVC tori `p=1,2,4,8` all covered. `NUMERICAL`: root locations `r_- = 0.369471346426...`, `r_+ = 4.660697283092...`, free-rotor threshold `r_*(1)=0.343995490256...`, equatorial limit `W_2D(1/2,0)-pi = -1.554963683...`. `OPEN`: actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, twisted-sector thermodynamics, nonperturbative anisotropic `V_eff`, compact-quotient transfer.
- **Scope:** rectangular-torus continuum one-loop holonomy potential and the reduced constant-mode model/principal-box EFT; **no actual 4D SU(2) Wilson theorem is claimed**. The shape-uniform sign claim is refuted inside the anisotropic one-loop model only; the cube sign question remains as in the campaign ledger.
- **Constants:** `Omega_1l(cube)=2.066494150941557...`; `V_nz(c;cube)=-3.374903941761...`; certified rational `V_nz(c;1/3) >= +2.094153164`; `V_nz(c;1) <= -2.089329506`; `V_nz(c;8) >= +2.969986420`; `C_thin=Z_2(3/2)/(2*pi)=1.437745544888...`; Catalan `G=0.915965594177...`; `beta_c(cube)=883/10000=0.0883` (inherited exact rational certificate); `pi` exact rational bracket width `<5e-58`.
- **Files:** `checks.py` -> `checks.log` (pure Python 3 stdlib, deterministic, reads no files, **27 PASS / 0 FAIL**; exact rational sign certificates plus Ewald numerical tables). Auxiliary `explore_thresholds.py`, `explore_partial.py` are exploratory only.
- **One-line public summary:** The cube identity `V_nz=U_1l-2*pi|d|` is not shape-uniform: subtracting the forced anisotropic harmonic cusp makes the nonzero-mode potential change sign at two aspect-ratio thresholds and diverge in oscillation for thin and prolate tori.
- **Opening exploited:** earlier report Theorem 1.1 anisotropic one-loop extrema/asymptotics + earlier report exact shape reduction and cube `V_nz` definition + earlier report certified constant-mode threshold.
- **Ledger item moved:** C03-L6 from `OPEN` to `PROVED` anisotropic shape sign/landscape theorem with `COUNTEREXAMPLE` to shape-uniform `V_nz<=0`, certified rational sign brackets, and exact shape threshold; feeds C03-L2 (cube-specific scope), C03-L3 (shape-dependent oscillation of extensions), C03-L4/L8 (no uniform small-oscillation one-loop budget; actual Wilson remains `OPEN`).

---

## 1. Definitions and the harmonic cusp lemma (`PROVED`)

Let the spatial torus have rectangular sides `L=(L1,L2,L3)`, Euclidean time extent `T>0`, dimensionless shape `a2=L2/L1`, `a3=L3/L1`, `t=T/L1`, volume `V=L1L2L3`, and holonomy coordinate `d=alpha/pi in R^3/Z^3`, Weyl cell `C=[0,1/2]^3`. Define
`A=diag(1,a2^2,a3^2)` and the continuum one-loop charged-gluon holonomy potential
```
U_{a,t}(d) = (2 t a2 a3 / pi^2) * sum_{m in Z^3\{0}} (1 - cos(2*pi*m.d)) / (m1^2 + a2^2 m2^2 + a3^2 m3^2)^2 .
```
This is earlier report (1.7). Its heat-kernel form is
`U_{a,t}(d) = (2 t a2 a3/pi^2) int_0^inf s [K_s(0)-K_s(d)] ds`, `K_s(d)=sum_m exp(-s m^T A m) exp(2*pi*i m.d)`.

**Lemma 1 (forced harmonic cusp).** Define
```
H_{a,t}(d) := 4*pi*t * sqrt(d1^2 + d2^2/a2^2 + d3^2/a3^2) = 4*pi*t*|A^{-1/2}d|.
```
Then as `d->0` in any direction, `U_{a,t}(d) = H_{a,t}(d) + o(|d|)`. At the cube `(a2,a3,t)=(1,1,1/2)`, `H=2*pi|d|`; hence
```
V_nz(d;a,t) := U_{a,t}(d) - H_{a,t}(d)
```
reduces exactly to the cube definition `V_nz(d)=U_1l(d)-2*pi|d|` of earlier report/earlier report.

*Proof.* For `s->0` Poisson summation gives `K_s(d) = (pi/s)^{3/2} (det A)^{-1/2} exp(-pi^2 d^T A^{-1} d / s) + O(e^{-c/s})` uniformly for `d` in a small ball, while for `s>=1` one has `K_s(0)-K_s(d)=O(|d|^2)`. Inserting into the integral and substituting `u=pi^2 |A^{-1/2}d|^2/s` in the `s in (0,1]` part:
`int_0^inf s * pi^{3/2} s^{-3/2}(det A)^{-1/2}(1-e^{-pi^2 r^2/s}) ds = (pi^{3/2}/(a2a3)) * 2*pi^{3/2} r`,
where `r=|A^{-1/2}d|`. Multiplying by `2 t a2 a3/pi^2` gives `4*pi*t*r=H_{a,t}(d)`; the remaining short-time and `s>=1` pieces are `o(|d|)`. `QED`. Numerical ratios `U/H -> 1` at `d=eps*(0.6,0.5,0.62)` are recorded in `checks.log` §A for shapes `(1,1,1),(1,1,0.4),(1,1,2.5)`.

## 2. Anisotropic corner law and certified sign transitions (`PROVED`)

earlier report Theorem 1.1 (`PROVED` for every rectangular shape) gives
`0=U_{a,t}(0) <= U_{a,t}(d) <= U_{a,t}(c) = Omega_1l(a,t)` for all `d`, with `c=(1/2,1/2,1/2)` the unique maximizer modulo `Z^3`. Since `H_{a,t}(0)=0` and `H_{a,t}(c)=2*pi*t*sqrt(1+a2^{-2}+a3^{-2})`,

**Theorem 2.1 (corner law).** `V_nz(0)=0` and
```
V_nz(c;a,t) = Omega_1l(a,t) - 2*pi*t*sqrt(1 + a2^{-2} + a3^{-2}).
```
For the cube `a2=a3=1,t=1/2` this is `Omega_1l(cube)-pi*sqrt(3) = 2.066494150941557 - 5.441398092703 = -3.374903941761... = -Omega_nz`, recovering the cube value.

For the thin/prolate shape family `L=(1,1,r), T=1/2` (`a2=1,a3=r,t=1/2`),
```
V_nz(c;r) = Omega_1l(r) - pi*sqrt(2 + 1/r^2),   Omega_1l(r)=U_{1,1/2}(c).
```
earlier report exact asymptotics (`PROVED`) give
```
Omega_1l(r) = pi^2/(24 r^3) + C_thin + O(r^{-1} e^{-pi/r})   (r->0),
Omega_1l(r) = G*r + pi/(3r) + O(e^{-pi*r})                   (r->inf),
```
with `C_thin=Z_2(3/2)/(2*pi)=1.437745544888...` and Catalan `G=0.915965594177...`. Therefore
`V_nz(c;r) = pi^2/(24 r^3) - pi/r + C_thin + O(r) -> +infty` as `r->0`, and
`V_nz(c;r) = G*r - pi*sqrt(2) + O(1/r) -> +infty` as `r->inf`, while `V_nz(c;1)=-3.374903941761<0`. Since `Omega_1l(r)` is continuous in `r>0`, there are roots `0<r_-<1<r_+<inf` of `V_nz(c;r)=0`; numerically `r_-=0.369471346426...`, `r_+=4.660697283092...`.

**Theorem 2.2 (exact rational sign certificates).** Using the corner series
```
Omega_1l(r) = (2r/pi^2) * S(r),   S(r)= sum_{m in Z^3, m!=0, m1+m2+m3 odd} 1/(m1^2+m2^2+r^2 m3^2)^2,
```
every term is rational for rational `r`, and exact integer fixed-point enclosures of the partial sum over `Q<=2000` plus the proved tail bound `S_tail <= 290/(r sqrt(2000))` yield exact rational brackets for `V_nz(c;r)`. The certificates in `checks.log` §B are:
```
r=1/3:  V_nz(c;1/3) >= +2.094153164   (partial sum of 561774 terms; lower bound only)
r=1:    V_nz(c;1)   <= -2.089329506
r=8:    V_nz(c;8)   >= +2.969986420
```
with `pi` and square roots bracketed by exact rationals (`pi` bracket width `<5e-58`). Hence
`r_- in (1/3,1)` and `r_+ in (1,8)` are rigorous brackets, and:

**Corollary 2.3 (`COUNTEREXAMPLE` to shape-uniform `V_nz<=0`).** At `r=1/3, T=1/2` the anisotropic nonzero-mode potential satisfies `V_nz(c;1/3) >= +2.094153164 > 0`. Hence the cube inequality `V_nz<=0` (and the cube range `[-Omega_nz,0]`) is **not** valid for all toroidal shapes. In particular any consumer statement that treats `V_nz<=0` or `osc V_nz=Omega_nz=3.374904` as shape-independent is false in the anisotropic one-loop model.

**Corollary 2.4 (oscillation divergence of anisotropic extensions).** For any function `F` on the constant-mode chart restricting to `V_nz(d;a,t)` on `C`,
`osc(F) >= max_C V_nz - min_C V_nz >= V_nz(c;a,t) - V_nz(0)=V_nz(c;a,t)`.
For `L=(1,1,r),T=1/2` and `r<r_-` or `r>r_+`, `V_nz(c;r)>0`, so
`osc(F) >= V_nz(c;r) -> +infty` both as `r->0` (`~pi^2/(24r^3)`) and as `r->inf` (`~G*r`). Thus there is no shape-uniform bounded-oscillation version of the cube minimal-oscillation theorem (`Omega_nz=3.374904`); the added-potential budget of the cube principal-box EFT diverges as the torus degenerates.

Table (`NUMERICAL`, Ewald evaluator adapted from earlier report, `checks.log` §C):

| `r` | `Omega_1l(r)` | `H(c)=pi*sqrt(2+1/r^2)` | `V_nz(c;r)` |
|---:|---:|---:|---:|
| 0.10 | 412.671262 | 31.728531 | +380.942732 |
| 0.25 | 27.756751 | 13.328649 | +14.428102 |
| 1/3 | 12.542111 | 10.419484 | +2.122627 |
| 0.344 | 11.541260 | 10.155907 | +1.385354 |
| `r_-`=0.369471 | 9.593706 | 9.593706 | 0 |
| 0.5 | 4.744371 | 7.695299 | -2.950928 |
| 1 | 2.066494 | 5.441398 | -3.374904 |
| 2 | 2.356235 | 4.712389 | -2.356154 |
| 4 | 3.925662 | 4.511769 | -0.586107 |
| `r_+`=4.660697 | 4.493725 | 4.493725 | 0 |
| 8 | 7.458624 | 4.460204 | +2.998420 |
| 10 | 9.264376 | 4.453976 | +4.810399 |

## 3. Thin-torus landscape (`PROVED` asymptotics; `NUMERICAL` checks)

**Theorem 3.1 (thin off-equatorial peak).** Fix `L=(1,1,r), T=1/2`. For fixed `d3 in (0,1/2]`,
```
U_T(0,0,d3;r) = G3(d3)/(pi^2 r^3) + O(1/r),   G3(d3)=sum_{m3!=0}(1-cos(2*pi*m3*d3))/m3^4 = (2*pi^4/3) d3^2(1-d3)^2,
```
and therefore `V_nz(0,0,d3;r)= G3(d3)/(pi^2 r^3) - 2*pi*d3/r + O(1/r) -> +infty`. The `(m1,m2)=(0,0)` mode with `m3!=0` is the `1/r^3` term; the `(m1,m2)!=0` Poisson-resummed remainder is `O(1/r)`.

**Theorem 3.2 (equatorial valley).** For fixed `(d1,d2) in [0,1/2]^2` with `d3=0`,
```
U_T(d1,d2,0;r) = W_2D(d1,d2) + O(r^{-1} e^{-2*pi a/r})   (a = smallest nonzero transverse |(m1,m2)|? more precisely summable with leading e^{-2*pi/r}),
W_2D(d1,d2) := (1/(2*pi)) sum_{(m1,m2)!=0} (1-cos(2*pi*(m1 d1+m2 d2)))/(m1^2+m2^2)^{3/2},
```
and `V_nz(d1,d2,0;r) -> W_2D(d1,d2) - 2*pi*sqrt(d1^2+d2^2)`. The limit near the origin is `O(rho^2 log(1/rho))<0` (the linear `2*pi*rho` cusp cancels), and at `d=(1/2,0,0)` numerically `W_2D(1/2,0)=1.586628971...`, so `V_nz(1/2,0,0;r) -> -1.554963683... <0` (`checks.log` §D, `NUMERICAL`). Thus the thin torus has a genuine sign-changing landscape: off-plane `d3>0` positive `~1/r^3` peaks, equatorial `d3=0` negative valley, and `V_nz(0)=0`.

*Proof sketch of 3.2.* For `d3=0`, the sum over `m3` uses earlier report (2.3):
`sum_{m3} 1/(a^2+r^2 m3^2)^2 = (pi/(2a^3r)) coth(pi a/r) + (pi^2/(2a^2r^2)) csch^2(pi a/r)` with `a=sqrt(m1^2+m2^2)`. Multiplying by `r/pi^2` gives `W_2D` plus exponentially small terms (`coth-1=2/(e^{2*pi a/r}-1)` and `csch^2`), summable over `(m1,m2)` since `a>=1`. `QED`.

Numeric checks: at `r=0.05,0.02,0.01`, `d3=0.25`, `U(0,0,d3;r)` equals `G3/(pi^2 r^3)` within `0.08%, 0.005%, 0.001%` and `V_nz>0`; at `d=(1/2,0,0)`, `U_eq=1.586628971` and `V_eq=-1.554963683` are stable from `r=0.1` to `0.01` to printed digits (`checks.log` §D). At `r=0.1`: corner `V=+380.942732`, axis `V(0,0,1/2)=+381.255336`, equator `V(1/2,0,0)=-1.554964`.

## 4. Exact anisotropic shape threshold in the constant-mode model and flux/twist scope

earlier report §3.1 (`PROVED` unitary scaling) gives for every rectangular box with `p:=a1 a2 a3=V/(8T^3)` (`a_i=L_i/(2T)`):
```
H_cl(beta; L,T) = H_cl(beta*p; cube)   (unitary via v_i=a_i u_i),
```
with the Gaussian trial parameter scaling `a(beta)=beta^{2/3}a_0`. earlier report's certified exact rational K=210 certificate at `a_0=1` proves `B_lb/delta_ub = 1.002394 > 1` at `beta=883/10000`. Therefore:

**Theorem 4.1 (`PROVED`, reduced constant-mode local-chart model).** For every rectangular box `L,T` and every `beta>0` with `beta*p >= 883/10000`, the constant-mode model fails `(B°)`. Equivalently the certified shape threshold is
```
beta_c(shape) = (883/10000) / p = (883/10000) * 8T^3/V,   p=V/(8T^3).
```
At `T=1/2`, `p=V`, so for `L=(1,1,r)` the certified threshold is `r_c(beta=1)=883/10000=0.0883` (all `r>=0.0883` fail at `beta=1`). For the four FVC tori at `beta=1`, `(1,1,1),(2,1,1),(2,2,1),(2,2,2)` have `p=1,2,4,8`, with certified thresholds `0.0883, 0.04415, 0.022075, 0.0110375`, all covered with large margin. For `r<0.0883` at `beta=1` the inherited certificate is inconclusive; this is a proof boundary, not a claim that `(B°)` holds.

**Ordering and shape regime table (`NUMERICAL` root locations + exact rational sign brackets).** For `L=(1,1,r),T=1/2,beta=1`:
```
0.08830 = r_c(1)  <  r_*(1)=0.343995490...  <  r_-=0.369471346...  <  1  <  r_+=4.660697283...
```
- `r_*(1)` is the one-loop-vs-free-rotor threshold `Omega_1l(r)=Omega_crit^shape(1;(1,1,r),1/2)` (recomputed here; matches earlier report `0.3439955`; `Omega_crit^shape=11.541657249`); for `r<r_*` the one-loop oscillation min-max obstruction is inconclusive (earlier report §2.3), not a lift proof.
- `r_c(1)` is the certified constant-mode Ritz failure threshold; `r_c<r_*<r_-`.
- `r_-` is the nonzero-mode corner sign threshold; for `r in (r_*,r_-)` the one-loop bound is inconclusive while `V_nz(c;r)<0` still.
- All four FVC tori at `beta=1` satisfy `Omega_1l<Omega_crit^shape` (2.066<12.092, 2.356<12.445, 2.372<12.796, 1.033<13.146) and `beta*p>=1>=0.0883`, so both reduced-model screenings are passed/failed consistently on the FVC.

**Flux/twist-sector scope.**
- In the local chart, centre electric-flux/twist boundary data differ only by flat transition constants; the differential operator and potential are identical on contractible charts. Trial sections supported inside the injectivity ball have the same Rayleigh quotients in all eight flux sectors and all twists, so the shape threshold of Theorem 4.1 is **sectorwise** in the local-chart constant-mode model: no individual flux/twist sector escapes there at `beta*p>=883/10000`. The global compact-bundle cutoff at the boundary remains `PROOF SKETCH WITH GAPS` (inherited from earlier report/earlier report/earlier report).
- For the cubic free rotor at `beta=1`, the eight electric-flux sector thresholds are ordered `tau0=9.837231 < tau1=9.956821 < tau2=10.288959 < tau3=10.598504` (recomputed; earlier report Lemma 3.1). Anisotropic shapes change the free-rotor threshold through `tau_j=T L_j^2/(2*beta*V)` and the one-loop comparison `r_*(beta)` (e.g. `r_*(1)=0.343995490`, `r_*(0.1)=0.395502783`, `r_*(10)=0.311954905` in earlier report), but they do **not** produce a flux-sector resolution of the nonperturbative Wilson potential; that remains `OPEN`.
- Exact testbeds (2D `Z_2` twist-sector tables, constrained restricted-flat `1027/1028` transition, cube Ritz clusters) are exact only in their model classes; none is a theorem about actual 4D SU(2) Wilson twisted sectors. The present results are reduced one-loop/constant-mode theorems and do not change actual-Wilson `(B°)/(B_tun)/E`, flux-sector thermodynamics, or the mass gap (`OPEN`).

## 5. Opening exploited -> result -> ledger change

- **Opening exploited:** earlier report exact anisotropic one-loop extrema/asymptotics (Thm 1.1, (0.3)-(0.4), shape table) + earlier report cube `V_nz=U_1l-2*pi|d|` and exact shape reduction `H_cl(beta;L,T)=H_cl(beta p;cube)` + earlier report certified K=210 all-beta threshold `883/10000`.
- **Result:** anisotropic harmonic cusp `H=4*pi*t|A^{-1/2}d|` is forced; `V_nz=U_T-H` has exact corner law and two shape sign thresholds (`r_-`^~0.3695, `r_+`^~4.6607) with exact rational sign certificates at `1/3,1,8`; shape-uniform `V_nz<=0` is refuted at `r=1/3`; thin-torus landscape has positive `1/r^3` off-plane peak and negative equatorial valley; cube oscillation `3.3749` is not shape-uniform (`osc -> inf` as `r->0` or `r->inf`); certified shape threshold `beta_c(shape)=883/(10000 p)` with all four FVC tori covered and sectorwise local-chart flux/twist scope.
- **Ledger change:** C03-L6 `OPEN -> PROVED` (reduced anisotropic model) with `COUNTEREXAMPLE` to shape-uniform nonpositivity; C03-L2 receives exact shape-scope refutation (cube-only); C03-L3/L4 receive shape-dependent oscillation-divergence obstruction; actual-Wilson items remain `OPEN`. `checks.py` -> `checks.log`: 27 PASS / 0 FAIL.

## 6. Reproduction

```sh
cd the working archive report
python3 checks.py > checks.log    # pure Python 3 stdlib, deterministic, reads no files; 27 PASS / 0 FAIL
```
`checks.log` sections: A constants/cusp ratios; B exact rational sign certificates (fixed-point partial sums + ellipsoid tail bound); C thresholds `r_-,r_+`, `r_*`, FVC table; D thin off-plane/equatorial asymptotics; E flux-sector ordering and shape-threshold arithmetic.

**Credits/internal inputs:** earlier report (anisotropic one-loop formula, Theorem 1.1, asymptotics, Ewald evaluator adapted read-only into `checks.py`), earlier report/earlier report/earlier report/earlier report, earlier report consumer quantifiers. No external unlicensed material used; external context unchanged (actual 4D SU(2) Wilson/Clay `OPEN`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
