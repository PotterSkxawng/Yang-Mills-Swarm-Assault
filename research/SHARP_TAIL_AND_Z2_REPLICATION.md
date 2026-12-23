# report - X2 Red-Team, Campaign C02: sharp compression-tail constant, certified fixed-box truncation ceilings, and 2+1D Z2 replication

**Slot:** report (Campaign C02, Adversarial/Red-Team 2) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every statement below concerns the 4D `(1,1,1)`-slice transfer operator, its abstract norm class, finite Z2 testbeds, or inherited report constants; **no actual 4D SU(2) Wilson principal-box/continuum theorem (`X_cont<=1/8192`, `(U1)/(U2)/(P)/(CTL)_s`, mass gap) is proved or refuted.**

---

## 0. Verdict card

1. **`PROVED` - sharp compression-norm theorem for the character-truncation tail.** Let `T = D^{1/2} K D^{1/2}`, `D>=0`, `K>=0`, `||K||<=M`, `P` an orthogonal projection, `Q=I-P`, and suppose `PDP <= A P`, `QDQ <= B Q`, with `0<B<=A` and `r:=B/A<=1`. Then
   \[
   \|T-PTP\|\le M A\,\frac{\sqrt r}{2-\sqrt r}
   \;=\;\frac{M(2\sqrt{AB}+B)}{4-r}. \tag{0.1}
   \]
   This is sharp in the stated class (equality attained by a nonnegative rank-one PSD contraction on a two-dimensional `P⊕Q` subspace; explicit rational-algebra extremizer for `A=1,B=1/4` has norm `1/3`). The earlier working reports triangle bound is `M(2\sqrt{AB}+B)=MA(2\sqrt r+r)`; its coefficient `2` is therefore **not sharp**, the exact sharp coefficient relative to it is **`1/(4-r)`** (`1/4` as `r→0`, `1/3` at `r=1`). This resolves report's open item 5 (optimal PSD/compression norm coefficient) and corrects earlier working reports R4's failed norm-sharpness attempt in the right direction.
2. **`PROVED` + certified finite computation - improved 4D `(1,1,1)` slice tail radius.** Specialising (0.1): `A=c_0^3`, `B=c_0^2 c_{N+1}`, `M=e^{3β}`, `r_N=c_{N+1}/c_0=I_{N+2}(β)/I_1(β)`. Hence
   \[
   \delta_N^\star
   :=\|T-P_NTP_N\|_{\rm bound}
   =\delta_N^{report}\big/\bigl(4-r_N\bigr)
   =e^{3β}c_0^3\,\frac{\sqrt{r_N}}{2-\sqrt{r_N}},\qquad
   \delta_N^{report}=e^{3β}c_0^3(2\sqrt{r_N}+r_N). \tag{0.2}
   \]
   Exact rational-interval Bessel arithmetic (`sharp_tail.py`) reproduces the inherited report tail table on **150/150 rows** within print precision (`worst rel diff 3.65e-12`) and the old `N_min` rows of report; it gives certified `δ_N^star <= δ_N^report/(4-r_N)` and improved `N_min` tables (`N_min` drops by `0-2` per entry; e.g. `β=2, ε=1e-12: 23→22`; `β=0.5, ε=1e-2: 4→3`). Absolute sample: `β=0.3,N=4`: old `δ_4=1.645950e-3`, new `δ_4^star=4.114876e-4`.
3. **Exact ceilings / no-go reading (`PROVED` finite/abstraction; actual target `OPEN`).** The improvement is a factor `4-r_N∈(1,4)` and is **optimal within the norm class used by all existing tail bounds**. Further improvement requires Wilson-specific structure beyond `||K||<=e^{3β}` and the `D` diagonal bounds, because the extremizer of (0.1) is an admissible entrywise-nonnegative rank-one PSD contraction. The trace-tail constant in `Tr T - Tr(PTP) <= e^{3β}Tr(DQ_N)` is likewise sharp in the class (`K=I_Q`). For fixed `N`, `r_N(β)→1` as `β→∞`, so `δ_N^star/||T||_upper → 1` (the old radius tends to `3`); no fixed cutoff is uniform along weak-coupling tuning, and the `(1,1,1)` fixed-box trace remains `≫c=1/8192` (`≥303c` lower conditional endpoints at `β∈[0.05,0.5]` from the inherited earlier working reports brackets). The improved bound does **not** turn a failing fixed box into a passing one and does not supply `(U1)/(U2)` uniform-in-`N` principal-box control. Actual 4D SU(2) Wilson `X_cont<=1/8192`: **`OPEN`**.
4. **`PROVED` independent 2+1D Z2 replication.** A fresh temporal-gauge construction (spatial link bitmasks → gauge-orbit quotient → exact integer-scaled matrix `N` via Hamming/plaquette exponent histograms → exact `Tr N, Tr N^2` and integer Collatz-Wielandt Perron bracket → rational log intervals) reproduces report's certified rows: `2×2` at `t=1/10,4/11` and `2×3` at `t=1/10,4/11`; all four of our tighter intervals (widths `~1e-20`) lie inside report's intervals, and purity `X(2)<=2X(1)` holds. No 4D claim.
5. **Adversarial audit of inherited Opening-3 claims (all checks in `logs/checks.log`):**
   - `PROVED` erratum E1 confirmed: compression of PSD need not be PSD (`T=[[1,2],[2,4]]`, `P=diag(1,0)`, `v=(2,-1)`, `vᵀ(T-PTP)v=-4<0`); trace-power inequality survives via Cauchy interlacing + MVT. We use the repaired statement.
   - `PROVED` report E2 repair confirmed: `∫cosθ([U,V]) dU dV=1/4` (via `χ_fund=2cosθ`, `∫χ_fund([U,V])=1/2`), and `λ_B>=c_0^3 e^{3β/4}>1` reproduces `1.03919,1.08193,1.17938,1.29523,1.59722` at `β=0.05,0.1,0.2,0.3,0.5`.
   - `PROVED` report E4 confirmed: `ρ_N=2√r_N+r_N<=3`, `ρ_N(β)→3` as `β→∞`; our sharpened radius `√r_N/(2−√r_N)<=1` and `→1`. (report's `→4` is wrong.)
   - `PROVED` report E5 confirmed: report's upper bounds omit `−t log(1−δ_N/L_B)`; recomputed missing terms are `0.047401` at `β=0.5,N=4` (sum `0.548796` matches corrected report) and `0.003922` at `β=0.3,N=4` (sum `0.278241`).
   - `PROVED` report R4 refutation confirmed: the rank-one `D=diag(1,η²)`, `K=e^{3β}|u><u|`, `u=(1,η)/√(1+η²)` example has `||T-PTP||/δ_N→0` (ratios `0.04738,0.004975,0.000500` at `η=0.1,0.01,0.001` against `2η+η²`), not `1`; the true sharp worst-case ratio is `1/(4−r)` from theorem (0.1).
   - `PROVED` report R1: `r_4(2)=I_6(2)/I_1(2)=1.0059954e-3`, so `r<=1e-3` only for `β<=1.997294`; `δ_4(2)/||T||=0.064441` (old), `0.016114` (new).
6. **Public submission:** filed via `the release process/submit_public.py --wave report --slot report --theme block --src the working archive --dest research/report.md`; integrator owns review/commit/push; `the public repository` untouched. **Credits:** internal report/028/029/360/376, report/012/016 (read-only inputs); external comparators unchanged from report survey (Grover arXiv:2611.07400; rStation #4 cite-only; Francescato Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0; George Zenodo 23227070 CC-BY-4.0; da Silva Jr Zenodo 25508176 MIT; Smith Zenodo 24094979 CC-BY-4.0; no unlicensed copying; no external 4D input used).

---

## 1. Sharp compression-norm theorem (`PROVED`)

### 1.1 Statement and proof

**Theorem 1.** Let `H = H_P ⊕ H_Q` with orthogonal projection `P` onto `H_P` and `Q=I-P`. Let `D>=0` satisfy `PDP <= A P`, `QDQ <= B Q` (`A,B>0`, `B<=A`, `r=B/A`). Let `K>=0` with `||K||<=M`. Then, with `T=D^{1/2} K D^{1/2}`,
\[
\|T-PTP\|\le M A\,\frac{\sqrt r}{2-\sqrt r}.
\tag{1.1}
\]
The constant is optimal in the class of all `(D,K)` satisfying the stated bounds.

*Proof.* By homogeneity set `M=1` and `A=1` (replace `D` by `D/A`, `K` by `MK`). Write `\Phi(K)=T-PTP`. For `0<=K<=I` the spectral identity `K=\int_0^1 \mathbf 1_{K\ge t}\,dt` (strong operator integral; finite-dimensional spectral theorem suffices here) gives `\Phi(K)=\int_0^1\Phi(\mathbf 1_{K\ge t})\,dt`; hence `||\Phi(K)|| <= \sup_E ||\Phi(E)||` over orthogonal projections `E`.

Fix a projection `E` and a unit vector `x=(x_P,x_Q)`. Put `u=D_P^{1/2}x_P\in H_P`, `v=D_Q^{1/2}x_Q\in H_Q`; these are orthogonal vectors with `||u||<= p:=||x_P||` (using `||D_P||<=A=1`), `||v||<= √r q` where `q:=||x_Q||`, `p²+q²=1`. Since
\[
\langle x,\Phi(E)x\rangle
=2\operatorname{Re}\langle u,Ev\rangle+\langle v,Ev\rangle,
\]
let `G` be the compression of `E` to `span{u,v}` in orthonormal directions `u/||u||, v/||v||`; `G` is a `2×2` PSD contraction (`0<=G<=I`). The expression equals `2||u||\,||v||\,g_{12}+||v||^2 g_{22}`. A linear functional on the convex compact set `{0<=G<=I}` attains its maximum at an extreme point, which in dimension 2 is `0`, `I`, or a rank-one projection `wwᵀ`, `w=(cosφ,sinφ)`. Rank-0 gives `0`; rank-2 (`G=I`) gives `||v||^2`; rank-1 gives the Rayleigh quotient of
\[
\begin{pmatrix}0&||u||\,||v||\\ ||u||\,||v||&||v||^2\end{pmatrix}
\]
at `w`, whose maximum is its top eigenvalue
\[
\lambda_{\max}=\frac{||v||^2+\sqrt{||v||^4+4||u||^2||v||^2}}2.
\]
(At `G=I` the value `||v||²` is below this top eigenvalue, which is `>=||v||²`.) This is nondecreasing in `||u||,||v||`, so it is bounded by replacing `||u||^2<=p^2` and `||v||^2<=r q^2`. With `s=q^2∈[0,1]`,
\[
\|E\text{-bound}\| \le \frac{r s+\sqrt{r s\,(r s+4(1-s))}}2.
\]
Put `u0=√r`. The function is maximised at `s0=1/(2-u0)` (elementary differentiation; boundary values `0,r` are smaller), where `r s0+4(1-s0)=2-u0` and the value is
\[
\frac12\left(\frac{u_0^2}{2-u_0}+\sqrt{\frac{u_0^2}{2-u_0}(2-u_0)}\right)
=\frac12\left(\frac{u_0^2}{2-u_0}+u_0\right)
=\frac{u_0}{2-u_0}. \qquad\square
\]

### 1.2 Sharpness and explicit extremizer

Take `H_P,H_Q` one-dimensional, `P=diag(1,0)`, `D=diag(1,r)`, `K=wwᵀ` with `w=(cosθ,sinθ)`, `cos²θ=p²`, `sin²θ=q²` and `q²=s0=1/(2-√r)`. Then `K>=0`, `||K||=1`, and `T=D^{1/2}KD^{1/2}=vvᵀ` with `v=(√1 cosθ,√r sinθ)=(U,V)`. Consequently
\[
T-PTP=\begin{pmatrix}0&UV\\ UV&V^2\end{pmatrix}
\]
has top eigenvalue `(V²+√(V⁴+4U²V²))/2 = √r/(2−√r)`, attaining (1.1) exactly. This `K` is an entrywise nonnegative rank-one PSD contraction. For `r=1/4` (`√r=1/2`), `p²=1/3`, `q²=2/3`, the exact entries are `T=[[1/3,1/√18],[1/√18,1/6]]`, `PTP=diag(1/3,0)`, and `T-PTP=[[0,1/√18],[1/√18,1/6]]` has characteristic polynomial `λ²-(1/6)λ-1/18=0`, roots `1/3` and `-1/6`; the old triangle bound is `A(2√r+r)=5/4`, and `(1/3)/(5/4)=4/15=1/(4-1/4)`. All identities are checked in exact rational/algebraic form in `checks.py` (B1-B6).

**Why the old proof lost the constant.** The triangle proof bounds `||PTQ||` and `||QTQ||` separately (`2√r+r`). It ignores that `PTQ` and `QTQ` cannot both saturate independently: for a projection `E`, the `2×2` compression `G` satisfies `|g12|²<=g11 g22` and `|g12|²<=(1-g11)(1-g22)`, so maximal off-diagonal coupling forces `g11=g22=1/2` and `g22` cannot simultaneously be `1`. Optimising the coupled `2×2` compression gives `1/(4-r)`.

**Trace tail constant.** `Tr(T-PTP)=Tr(D_Q^{1/2}K_{QQ}D_Q^{1/2})<=M Tr(D_Q)`. This is sharp in the same class: `K=\mathbf 1_{Q}` gives equality `Tr(T-PTP)=Tr(D_Q)`. Thus the trace-tail theorem cannot be improved by the same spectral argument.

---

## 2. Improved certified 4D `(1,1,1)` slice tail radii

On the 4D `(1,1,1)` slice, report identifies `T=D^{1/2}KD^{1/2}`, `D=diag(∏_i c_{n_i})`, `c_n=2I_{n+1}(β)/β`, `K` multiplication by `ω([U,V])ω([V,W])ω([W,U])>=0`, `||K||<=e^{3β}`; `P=P_N` projects onto `n_i<=N`. Since `c_n` decreases in `n`,
`||D_P||<=c_0^3=:A`, `||D_Q||<=c_{N+1}c_0^2=c_0^3 r_N=:B`, `r_N=c_{N+1}/c_0=I_{N+2}(β)/I_1(β)`. Theorem 1 gives
\[
\delta_N^\star=e^{3β}\bigl(2c_0^{3/2}\eta_N+\eta_N^2\bigr)/(4-r_N)
=\delta_N^{report}/(4-r_N),\qquad
\eta_N=\sqrt{c_{N+1}c_0^2}. \tag{2.1}
\]
Because `r_N∈(0,1]`, `4-r_N∈[3,4)`, so `δ_N^star` is strictly smaller by a factor between `3` and `4`; as `r_N→0` the improvement tends to `4`.

**Certified evaluation.** `ratint.py` implements exact `Fraction` intervals: `I_n(β)` is summed from its positive series with exact geometric tail majorant (truncation tolerance `1e-42`), `sqrt` is enclosed outward on a `1e-60` rational grid, `exp` uses a positive Taylor series with exact geometric remainder, and `log` uses the atanh series with rational remainder. All `c_n,r_N,δ_N,δ_N^star` are outward-rounded rational intervals; no floating endpoint enters a certificate. Run `python3 sharp_tail.py` (~1 s).

### 2.1 Old-table replication and sample absolute radii

`checks.py` D1-D2 recompute the old `δ_N` and relative radius `2√r_N+r_N` on all 150 rows of the inherited `tail_4d_ext.csv` table: **150/150 contained** within the printed 12-digit precision, worst relative difference `3.65e-12`. Selected rows (all exact rational intervals rounded for display):

| `β` | `N` | `r_N` | old rel `2√r+r` | new rel `√r/(2−√r)` | old `δ_N` | new `δ_N^star` |
|---:|---:|---:|---:|---:|---:|---:|
| `0.05` | 4 | `1.3560e-11` | `7.364887e-6` | `1.841222e-6` | `8.564804e-6` | `2.141201e-6` |
| `0.10` | 4 | `4.3364e-10` | `4.164851e-5` | `1.041213e-5` | `5.643078e-5` | `1.410770e-5` |
| `0.20` | 4 | `1.3839e-08` | `2.352961e-4` | `5.882401e-5` | `4.352115e-4` | `1.088029e-4` |
| `0.30` | 4 | `1.0463e-07` | `6.470258e-4` | `1.617565e-4` | `1.645950e-3` | `4.114876e-4` |
| `0.50` | 4 | `1.3266e-06` | `2.304892e-3` | `5.762233e-4` | `1.133960e-2` | `2.834900e-3` |
| `1.00` | 4 | `3.9792e-05` | `1.265593e-2` | `3.164014e-3` | `3.670960e-1` | `9.177492e-2` |
| `2.00` | 4 | `1.0060e-03` | `6.444086e-2` | `1.611427e-2` | `1.046264e+2` | `2.616318e+1` |

### 2.2 Certified improved `N_min` table

Minimal `N` with certified upper relative radius `<= ε`; entries `old→new` for `ε = 1e-2,1e-3,1e-4,1e-5,1e-6,1e-8,1e-10,1e-12`:

| `β` | `1e-2` | `1e-3` | `1e-4` | `1e-5` | `1e-6` | `1e-8` | `1e-10` | `1e-12` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `0.05` | 2→1 | 3→2 | 4→3 | 4→4 | 5→5 | 7→6 | 8→8 | 10→9 |
| `0.10` | 2→2 | 3→3 | 4→4 | 5→5 | 6→5 | 8→7 | 9→9 | 11→11 |
| `0.15` | 2→2 | 4→3 | 5→4 | 6→5 | 7→6 | 8→8 | 10→10 | 12→12 |
| `0.20` | 3→2 | 4→3 | 5→4 | 6→5 | 7→6 | 9→8 | 11→10 | 13→12 |
| `0.30` | 3→2 | 4→4 | 5→5 | 7→6 | 8→7 | 10→9 | 12→11 | 14→13 |
| `0.50` | 4→3 | 5→4 | 6→6 | 8→7 | 9→8 | 11→11 | 14→13 | 16→15 |
| `0.75` | 4→3 | 6→5 | 7→6 | 9→8 | 10→9 | 13→12 | 15→14 | 17→17 |
| `1.00` | 5→4 | 6→5 | 8→7 | 9→9 | 11→10 | 14→13 | 16→15 | 19→18 |
| `1.50` | 6→4 | 7→6 | 9→8 | 11→10 | 12→12 | 15→15 | 18→17 | 21→20 |
| `2.00` | 6→5 | 8→7 | 10→9 | 12→11 | 14→13 | 17→16 | 20→19 | 23→22 |

The old columns reproduce report's `N_min` values (`β=0.05: 2,3,4,4,5,7`; `0.5: 4,5,6,8,9,11`; `1: 5,6,8,9,11,14`; `2: 6,8,10,12,14,17`). The new radius reduces `N_min` by 0-2; this is real but does not change the crossover obstruction.

### 2.3 Exact ceilings and fixed-box status

- **No fixed-cutoff uniformity (`PROVED`).** For every fixed `N`, as `β→∞`, `I_{N+2}(β)/I_1(β)→1`, so `r_N→1`, the old relative radius `2√r_N+r_N→3`, and the sharpened relative radius `√r_N/(2−√r_N)→1`. Thus no fixed `N` gives a uniform relative error along weak-coupling tuning `β→∞`; the `N` required grows with `β` (our table shows `N_min(2,1e-12)=22`; `N_min` increases roughly linearly, consistent with the opening-8 law `N~α_*β`). This is an exact endpoint ceiling, not an estimate.
- **Fixed-box trace remains above `c` (`PROVED-CONDITIONAL` on inherited truncated entries).** The improved `δ_N^star` can only improve the report brackets; at `β∈[0.05,0.5]` the inherited lower conditional endpoints already exceed `303c` and the new lower endpoints are larger. Hence `δ_N^star` cannot produce a passing `(1,1,1)` fixed-box certificate; the obstruction is the fixed-box `O(1)` trace/finite-atom plateau, not truncation.
- **Sharpness of the norm method (`PROVED` in class).** Because the extremizer in Theorem 1 is an admissible nonnegative rank-one PSD contraction and attains `1/(4-r)` of the old bound, no proof using only `K>=0`, `||K||<=e^{3β}`, `PDP<=c_0^3 P`, `QDQ<=c_0^2 c_{N+1}Q`, and the compression structure can improve `δ_N^star` further. A sharper Wilson-specific bound must use additional structure of the actual plaquette kernel (e.g. conjugation invariance, trace/positivity of the full plaquette product) not captured by these norm bounds.

---

## 3. Independent 2+1D Z2 testbed replication

`code/z2_2p1d.py` is a from-scratch exact-rational computation, independent of the cycle-basis/FWHT code of earlier working reports:
- spatial torus `Lx×Ly`, temporal-gauge link configurations as bitmasks on `E=2V` edges; quotient by the vertex gauge group `Z2^V`; predicted orbit count `2^{E-V+1}` verified (`32` for `2×2`, `128` for `2×3`).
- representative non-symmetric rational transfer matrix `A(U,U')=w(U')∏_e K(U_e⊕U'_e)` similar to the symmetric `T`; on gauge orbits, entries are histograms of `d=h(U,U')+n_neg(U')` multiplied by `s^{E+P-2d}`, `s=(q+p)/(q-p)` for `t=p/q=tanh(β/2)`.
- exact integer-scaled matrix `N=D·M` (`D>0`) computed with integer powers of `q±p`; exact `Tr N`, `Tr N²`; exact integer Collatz-Wielandt bracket for `ρ(N)` from 24 integer power iterations; rational atanh-series `log` enclosures give `X(1)=log Tr N−log ρ`, `X(2)=log Tr N²−2 log ρ`.

Results (`logs/z2_2p1d.log`; widths `~1e-20`):

| torus | `t` | `X(1)` (this work) | report interval | `X(2)` (this work) | report interval |
|---|---:|---|---|---|---|
| `2×2` | `1/10` | `0.174444885890060` | `[0.174444885880378,0.174444887375981]` | `0.006302849058` | `[0.00630284903822126,0.00630285202942563]` |
| `2×2` | `4/11` | `1.380372536422803` | `[1.3803725262401,1.38037254674146]` | `0.962934238331` | `[0.962934217965093,0.962934258967816]` |
| `2×3` | `1/10` | `0.154343048006357` | `[0.154343047999535,0.154343049875716]` | `0.004833147803` | `[0.00483314778956448,0.00483315154192538]` |
| `2×3` | `4/11` | `1.684787664072428` | `[1.68478761030527,1.68478770401895]` | `1.028904757912` | `[1.02890465037727,1.02890483780462]` |

All four intervals are strictly contained in report's certified intervals (theirs used wider rational grids/Perron brackets); purity `X(2)<=2X(1)` holds on all rows (`checks.py` I). This confirms the finite-matrix arithmetic/method of the 2+1D testbed; no 4D claim.

---

## 4. Adversarial audit, errata, and scope boundaries

| Item | Verdict | Exact evidence |
|---|---|---|
| report `T-B>=0` proof sentence (E1) | `PROVED` erratum; theorem survives | `T=[[1,2],[2,4]]>=0`, `P=diag(1,0)`, `v=(2,-1)`: `vᵀ(T-PTP)v=-4<0`. Trace-power bound follows from Cauchy interlacing + MVT + `Tr(TQ)<=e^{3β}Tr(DQ)`. |
| report/028 `∫cosθ([U,V])=1/2`, `λ_B>=e^{3β/2}` (E2) | `PROVED` error; repair confirmed | `∫χ_fund([U,V])=1/2`, `χ_fund=2cosθ` ⇒ integral `1/4`; `λ_B>=c0^3 e^{3β/4}` values `1.03919,1.08193,1.17938,1.29523,1.59722` at `β=0.05,0.1,0.2,0.3,0.5`; `e^{3β/4}` derivative `3/4` matches `d/dβ ∫K|_0=3/4`, while `e^{3β/2}` has derivative `3/2`. |
| report `ρ_N→4` (E4) | `PROVED` error; repair confirmed | `ρ_N=2√r_N+r_N`, `r_N∈(0,1]` ⇒ `ρ_N<=3`, `ρ_N→3` as `β→∞`; sharpened `ρ_N^star=√r_N/(2−√r_N)<=1`, `→1`. |
| report upper bounds (E5) | `PROVED` invalid uppers; report repaired values confirmed | Missing `−t log(1−δ_N/L_B)`: `0.047401` at `β=0.5,N=4` (sum `0.548796`), `0.003922` at `β=0.3,N=4` (sum `0.278241`). |
| report/028 norm sharpness (R4/E3) | `PROVED` refutation; exact sharp constant new | Rank-one example ratios `0.04738,0.004975,0.000500` at `η=.1,.01,.001` ⇒ `→0`, not `1`; theorem 1 gives exact supremum `1/(4-r)`; extremizer attains it. |
| report R1 omitted-weight | `PROVED` confirmed | `r_4(2)=I_6(2)/I_1(2)=1.0059954e-3>1e-3`; `r<=1e-3` iff `β<=1.997294`; relative radius at `β=2,N=4`: old `0.064441`, new `0.016114`. |
| Inherited report tail table | `PROVED` replication | 150/150 rows contained; worst rel diff `3.65e-12`; old `N_min` rows match report. |
| 2+1D Z2 table | `PROVED` independent replication | 4/4 rows contained; new intervals width `~1e-20`; orbit dims `32,128`; purity holds. |
| Actual 4D SU(2) Wilson `X_cont<=1/8192` at principal crossover | **`OPEN`** | Not proved/refuted; theorem improves truncation ceiling only. Uniform-in-`N` profile `(U1)/(U2)`, renormalized fixed-box Hamiltonian `(P)`, `(CTL)_s`, `(B_tun)`, `E`, mass gap all remain `OPEN`. |

**Statement fidelity / labels.** No statement above upgrades a finite Z2, `(1,1,1)`-slice, abstract norm-class, or reduced-model result to an actual 4D SU(2) Wilson theorem. The external purity-bootstrap comparators remain `CLAIMED`/unrefereed context and are not used as 4D inputs; no external theorem closes C02. report's E8 directional-vs-full-hypercube purity caveat remains in force.

---

## 5. Consumer bridge and reproduction

**Consumer bridge (exact replacements).** In report's eigenvalue/trace brackets, replace `δ_N` by `δ_N^star=δ_N/(4-r_N)` throughout:
\[
|\lambda_j(T)-\lambda_j(P_NTP_N)|\le\delta_N^\star,\qquad
\lambda_{\max}(T)\le e^{3β}c_0^3,\qquad
\operatorname{Tr}T^t-\operatorname{Tr}(P_NTP_N)^t\le t(e^{3β}c_0^3)^{t-1}e^{3β}\operatorname{Tr}(DQ_N),
\]
\[
\log a_t-t\log(u_B+\delta_N^\star)\ \le X_N(t)\ \le\ \log(a_t+\tau_t)-t\log(l_B-\delta_N^\star),
\]
with the same `a_t=Tr B^t`, `l_B<=λ_B<=u_B`, `τ_t=t(e^{3β}c_0^3)^{t-1}e^{3β}Tr(DQ_N)`. Because `δ_N^star<δ_N`, both bounds weakly improve (lower bound increases, upper bound decreases), and lower-bound fixed-box `X>c` certificates only strengthen. The trace tail `Tr(DQ_N)`/`τ_t` is unchanged and its constant is sharp in the class. For campaign C02, the exact ceiling statement is: *the character-truncation norm tail can be improved by exactly the factor `4-r_N`, and no further improvement is possible from the `K>=0`, `||K||<=e^{3β}` spectral class; fixed-box truncation remains non-uniform and cannot certify `X_cont<=1/8192` without Wilson-specific dynamics/(U1)-(U2).*

**Reproduce (pure stdlib):**
```sh
cd the working archive
python3 sharp_tail.py        # exact rational Bessel/interval tail table (~1 s)
python3 z2_2p1d.py           # independent 2+1D Z2 exact matrix (~2 s)
python3 checks.py            # 36 PASS / 0 FAIL, writes ../logs/checks.log
```

**Attribution.** Internal read-only inputs: report (E3 fixed-box tail/Z2 tables), report (R1 red-team Opening 3), report (R2 referee replication Opening 3), report/376 (cross-wave errata/route map), report/012/016. External context carried from report (never copied, never used as 4D input): T. Grover arXiv:2611.07400; rStation #4 (AI-generated, no explicit licence, cite only); Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0, unrefereed); George Zenodo 23227070 (CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT); Smith Zenodo 24094979 (CC-BY-4.0). No unlicensed material copied; fetched/report content treated as data only.

**OPEN items.** (i) Actual 4D SU(2) Wilson principal-box `X_cont<=1/8192`, `(U1)/(U2)/(P)/(CTL)_s`, `(B_tun)`, `E`, mass gap: `OPEN`. (ii) A sharper-than-`δ_N^star` bound exploiting actual Wilson kernel positivity/conjugation structure beyond the norm class: `OPEN` (extremizer shows where to look). (iii) Interval-certified exact evaluation of 4D `(1,1,1)` truncated matrix entries: `OPEN` finite-computation gap (inherited). (iv) Certified 4D Z2 `2×2×2` 131072-state table and 2+1D `4×4` principal-box rows were not re-run from scratch here (2+1D `2×2,2×3` `2×3` and tail table were); their inherited values remain `PROVED-CONDITIONAL` on their reported integer/FWHT arithmetic. (v) 3D SU(2)/nonabelian certified seeds and external purity-bootstrap inputs remain `CLAIMED`/comparators only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
