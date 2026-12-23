# R3 all-N exponential closure impossibility, exact m4/t^16, bent-pair beta^10 and all-b trade-off

**Slot:** report (E1 Exploit-Recent) · **Wave:** report · **Opening 9 (R3)** · **Date:** 2026-12-23

---

## 0. Verdict at a glance

1. **All-`N` single-plaquette exponential closure is killed, with an exact first-mismatch formula (`PROVED`).** For every `N≥1`, no `N`-coupling character exponential `q_λ∝exp(Σ_{k=1}^N λ_kχ_k)` can match the exact one-step SU(2) blocked single-plaquette marginals beyond the first `N` leading orders. Let `m_n(t)=E_{A'}[χ_n]` and let `c_n=(n+1)/((n+1)!)^4`; then `m_n(t)=c_n t^{4n}+O(t^{4n+2})` with `t=t_{1/2}=2r_1`. For `C(z)=1+Σ_{n≥1}c_n z^n` and `log C(z)=Σ_{n≥1}L_n z^n`, matching `m_1,…,m_N` by `q_λ` gives
   \[
   \big[m_{N+1}^{\rm pred}\big]_{t^{4(N+1)}}=c_{N+1}-L_{N+1}\neq c_{N+1},
   \]
   and the mismatch is `-L_{N+1}`. Every `L_n` is nonzero: writing `L_n=(-1)^{n-1}A_n`, an explicit induction proves `A_n>0` and `1/2≤A_n/D_n≤2` for all `n≥2` with `D_n=((n-1)/n)A_{n-1}c_1`. This is the sharp moment/log-cumulant-rank obstruction; `C(z)` is not `exp(polynomial)` of any finite degree. The Hankel matrices of `c_n` also have full rank through order 6 (ensured nonzero determinants; note `det H_2=-23/1728<0`, so `c_n` is not itself a PSD moment sequence - the obstruction is the infinite log-cumulant rank).
2. **Exact `m_4/t^16` and the `N=3` kill (`PROVED` exact rational arithmetic).**
   \[
   m_4(t)=\frac{t^{16}}{41472000}+O(t^{18}),\qquad
   \frac1{41472000}=\frac1{5^3(4!)^4}=\frac1{125\cdot24^4},\qquad
   m_4(\beta)=\frac{\beta^{16}}{2717908992000}+O(\beta^{18}).
   \]
   The `N=3` exponential closure predicts `m_4[t^16]=347/11943936` versus exact `1/41472000`: ratio `pred/exact=43375/36≈1204.86111`, mismatch `43339/1492992000` (`=-L_4`), so the three-coupling single-plaquette closure is killed at `t^16`. This continues the exact sequence `N=1: pred/exact=27/8` at `t^8`, `N=2: -30` at `t^12`, `N=3: 43375/36` at `t^16`, `N=4: -215855/2` at `t^20`, …
3. **Bent orthogonal adjacent-pair connected term at `β^10` (`PROVED` computer-assisted exact).** For `B=∂P_1+∂P_2` with `P_1,P_2` orthogonal adjacent coarse plaquettes sharing a coarse link, independent surface enumeration (two windows, 1920/9072 candidate plaquettes, stable) gives exactly one area-8 surface of integral `1/128` and three area-10 surfaces of integral `1/512` each (all link-degree 2); coplanar adjacent pair has one area-8 surface and no area-10. Therefore
   \[
   E_{\rm fine}[\chi_{1/2}(W_B)]=2r_1^8+6r_1^{10}+O(\beta^{12}),\qquad
   \tfrac12 a_1^2=2r_1^8+O(r_1^{12}),
   \]
   and the connected difference is `6r_1^{10}=3β^{10}/524288+O(β^{12})` (`6r_1^{10}`β^12 coefficient is `-5/2097152` before any area-12 connected contribution). **report is correct; the report §4 item-6 "`factor 1024`" flag is itself wrong** because it used `r_1∼β/2` instead of the true `r_1=I_2/I_1∼β/4`. Separately, the adjacent/diagonal `χ_1χ_1` two-plaquette covariance (report) is **zero through `t^12`**; the old `t^8/288=11/576-1/64` is retracted (`COUNTEREXAMPLE` to old arithmetic). Do not conflate the bent-loop connected action term `6r_1^10` with that `χ_1χ_1` covariance.
4. **All-`b` block-factor trade-off settled (`PROVED` leading germs for all `b≥2`).** For planar `b×b` blocks, convolution of the `b²` independent face holonomies gives `m_n^{planar}(β;b)=(n+1)r_n^{b²}`; matching `a_1=2r_1^{b²}` to a single Wilson coupling gives
   \[
   \frac{a_2^{\rm exact}}{a_2^{\rm Wilson}}=\Bigl(\frac23\Bigr)^{b^2-1}\quad(b\ge2),
   \]
   strictly decreasing in `b`: `8/27, 256/6561, 32768/14348907, …` (`0.2963, 0.03902, 0.002284, 5.940e-5, 6.868e-7, 3.529e-9, 8.058e-12` for `b=2..8`). Leading mismatch coefficient is `2^{1-4b^2}(1-(2/3)^{b^2-1})β^{2b^2}`, giving `19β^8/884736` at `b=2`. The bumped/leading ratio `4b²r_1^4` at `β=2.2` is `0.7447` (`b=2`) and exceeds 1 for every `b≥3` (`1.676, 2.979, 4.654, 6.702, 9.123, 11.915`). Since exact transfer is `b`-invariant (only rescales lattice units) while single-Wilson mismatch worsens exponentially in `b²` and step count falls only as `log_b`, **`b=2` is the unique least non-Wilson block factor; no `b≥3` helps.**
5. **Reconciliation of earlier working reports/report completed** (§4). Corrected series through `β^14` (earlier working reports/report) and report's all-half area-16 sum `15007/4096` are recorded; full `β^16` remains `OPEN` due to the two higher-spin cost-16 terms. Our `m4/t^16` result does not depend on those terms (boundary spin `2` forces all boundary-touching faces spin `2`; only the planar `2×2` all-spin-2 support contributes at `t^16`).
6. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** Nothing here proves coarse-action membership `(M)/(U)`, terminal landing `(CB0)`, `(B°)`, or any mass-gap statement; all results are exact statements about formal one-step blocked series, finite support enumeration, and non-Wilson closure classes.

---

## 1. Conventions and exact leading marginal coefficients

Let `χ_n=U_n(cosθ)` (`χ_0=1`, `χ_1=χ_{1/2}`, `χ_2` spin 1, `χ_4` spin 2), `r_n(β)=I_{n+1}(β)/I_1(β)`, and `t:=t_{1/2}=2r_1(β)=β/2-β^3/48+…`. The single-plaquette density is `q=Σ_{n≥0}(n+1)r_n χ_n`. Put `τ_n=(n+1)r_n`; then `τ_n=(t^n/n!)(1+O(t^2))` and `r_n=t^n/(n+1)!+…`.

**Proposition 1 (`PROVED`, leading planar marginal).** For every `n≥1`, the exact one-step `b=2` blocked marginal satisfies
\[
m_n(t):=\mathbb E_{A'_β}[\chi_n(W_P)]=c_n t^{4n}+O(t^{4n+2}),\qquad
c_n=\frac{n+1}{((n+1)!)^4}=\frac{1}{(n+1)^3(n!)^4}.
\]
Equivalently in the variable `τ_n`: the unique planar `2×2` all-spin-`n/2` support contributes `τ_n^4/(n+1)^3=(n+1)r_n^4`.

*Proof.* The `2×2` planar block has cycle rank `4`; after spanning-tree gauge fixing its four face holonomies are independent Haar (product measure), and the boundary holonomy is their ordered product up to conjugation. All face densities are central, so the boundary distribution is the 4-fold convolution of a single-central-face law whose Fourier scalar on `χ_n` is `r_n`; the character moment is `(n+1)r_n^4`. Since `χ_n(W_boundary)` places the representation `n` on each boundary link, every face touching the boundary must also carry representation `n`; filling the 8-link coarse boundary needs at least four faces. Equality (total `t`-order `4n`) occurs only for the flat four-face block with all faces in representation `n`, giving `c_n t^{4n}`. Lower components in character products or extra faces cost at least two further powers of `t` (respectively at least four); hence `O(t^{4n+2})`. ∎

Examples checked by exact rational code: `c_1=1/8`, `c_2=1/432`, `c_3=1/82944`, `c_4=1/41472000`, `c_5=1/44789760000`, `c_6=1/92177326080000`. Thus **`m_4/t^{16}=1/41472000` (`PROVED`)** and `m_4[β^{16}]=c_4/2^{16}=1/2717908992000`.

---

## 2. All-`N` closure impossibility (moment/log-cumulant-rank obstruction)

### 2.1 Exact theorem

**Theorem 2 (`PROVED`).** Let `C(z)=1+Σ_{n≥1}c_n z^n` and `log C(z)=Σ_{n≥1}L_n z^n` as formal power series over `Q`. For every `N≥1`, any formal `N`-coupling character exponential family `q_λ(g)∝exp(Σ_{k=1}^N λ_k χ_k(g))` whose formal parameters `λ_k(t)` are chosen to match `m_1,…,m_N` satisfies
\[
m_{N+1}^{\rm pred}(t)=c_{N+1}t^{4(N+1)}-L_{N+1}t^{4(N+1)}+O(t^{4(N+1)+2}),
\]
so `m_{N+1}^{\rm pred}[t^{4(N+1)}]=c_{N+1}-L_{N+1}\ne c_{N+1}`. In particular, no finite `N` single-plaquette exponential closure matches all exact blocked marginals.

*Proof.* (i) Formal matching: at `λ=0`, the coefficient of `χ_i` in `exp(Σ λ_kχ_k)` is `λ_i+O(λ²)` and the normalizing constant is `1+O(λ²)`, so the Jacobian `∂m_i/∂λ_j` is `δ_{ij}`; the formal implicit-function theorem gives unique `λ_k(t)` matching `m_1,…,m_N` to all orders.

(ii) Leading weights: assign `λ_k(in χ_k)` degree `k`. A product `χ_{k_1}⋯χ_{k_r}` has maximal component `χ_{k_1+…+k_r}` with coefficient `1`; every other component has index `≤k_1+…+k_r-2`, hence strictly smaller degree. A term of total `t`-order `4M` containing `χ_M` must have `Σk_i≥M`; equality holds only when the top component is taken and only leading λ-coefficients `λ_k[t^{4k}]` appear (higher Bessel corrections start at `t^{4k+2}`). Thus the leading-weight equations are exactly the ordinary power-series identity in one variable:
`exp(Σ_{k≥1} λ_k^{(0)} z^k) = C(z) mod z^{N+1}`, so by uniqueness of the formal logarithm `λ_k^{(0)}=L_k` for `k≤N`, and `λ_k^{(0)}=0` for `k>N`. Hence the predicted `χ_{N+1}` coefficient at `t^{4(N+1)}` is `[z^{N+1}]exp(Σ_{k=1}^N L_k z^k)`. Since
\[
\exp\Bigl(\sum_{k=1}^N L_k z^k\Bigr)
=C(z)\exp\Bigl(-\sum_{k\ge N+1}L_kz^k\Bigr)
=C(z)-L_{N+1}z^{N+1}+O(z^{N+2}),
\]
the coefficient is `c_{N+1}-L_{N+1}`. ∎

### 2.2 Nonvanishing of every `L_n` (explicit induction)

**Lemma 3 (`PROVED`).** Write `L_n=(-1)^{n-1}A_n`. Then `A_n>0` for all `n≥1`, and with `D_n:=((n-1)/n)A_{n-1}c_1` (`c_1=1/8`) one has
\[
\tfrac12 D_n\le A_n\le 2D_n\quad(n\ge2),\qquad c_n/D_n\le1/38<1/32\quad(n\ge3).
\]

*Proof.* Use `C'=L'C`: `n c_n=Σ_{k=1}^n k L_k c_{n-k}`, i.e.
\[
L_n=c_n-\frac1n\sum_{k=1}^{n-1} kL_k c_{n-k}.
\]
Base `n=2`: `L_2=c_2-c_1^2/2=1/432-1/128=-19/3456`; `A_2=19/3456`, `D_2=1/128`, `A_2/D_2=19/27∈[1/2,2]`. Base `n=3` is direct: `L_3=31/82944`, `D_3=A_2/12=19/41472`, `A_3/D_3=31/38≈0.8158∈[1/2,2]`, `c_3/D_3=1/38<1/32`. For `n≥3`, isolate the `k=n-1` term:
\[
A_n=(-1)^{n-1}c_n+D_n+\frac{(-1)^{n-1}}n\sum_{k=1}^{n-2}(-1)^{k-1}kA_kc_{n-k}.
\]
(Explicit signs are immaterial for the absolute bound below.) Put `T_k=kA_kc_{n-k}`. For `2≤k≤n-2`, using the induction hypothesis `A_k/D_k∈[1/2,2]` with `D_k=((k-1)/k)A_{k-1}c_1`,
\[
\frac{T_{k-1}}{T_k}
=\frac1{c_1(A_k/D_k)}\,\frac{c_{n-k+1}}{c_{n-k}}
\le 16\cdot\frac1{54}=\frac8{27},
\]
because `c_{m+1}/c_m=1/[(m+1)(m+2)^3]≤1/54` for `m≥1`. Hence the alternating tail is bounded in absolute value by `n^{-1}Σ_{k≤n-2}T_k ≤ n^{-1}(27/19)T_{n-2} ≤ n^{-1}(27/19)(8/27)T_{n-1}=(8/19)D_n`, using `T_{n-1}=(n-1)A_{n-1}c_1=nD_n`. Also `c_m/D_m` is nonincreasing for `m≥3`: `c_n/c_{n-1}=1/[n(n+1)^3]` while `D_n/D_{n-1}≥(n-1)/(16n)` from `A_{n-1}/A_{n-2}≥(n-2)/(16(n-1))`, and `1/[n(n+1)^3]≤(n-1)/(16n)` for all `n≥3`. Thus `c_n/D_n≤c_3/D_3=1/38` for `n≥3`. Therefore
\[
A_n\ge\bigl(1-\tfrac8{19}-\tfrac1{38}\bigr)D_n=\tfrac{21}{38}D_n>\tfrac12D_n,\qquad
A_n\le\bigl(1+\tfrac8{19}+\tfrac1{32}\bigr)D_n<2D_n,
\]
because `c_n≤D_n/38`. This closes the induction and proves `A_n>0` for all `n`. ∎

Consequences (`PROVED`): `L_n=(-1)^{n-1}A_n` alternates in sign and never vanishes; `-L_{N+1}` has sign `(-1)^{N+1}`; the first mismatch of the `N`-coupling closure is nonzero for every finite `N`. Exact values (`checks.py` Section 1-2):
`L_1=1/8`, `L_2=-19/3456`, `L_3=31/82944`, `L_4=-43339/1492992000`, `L_5=215857/89579520000`, `L_6=-1106586611/5309413982208000`, `L_7=11026439129/594654366007296000` (full fractions in `checks.log`).

### 2.3 Explicit `N=1..6` predictions and the `N=3` kill

`checks.py` Section 2 evaluates the full SU(2) character ring (not only top components) as a graded series and verifies `pred-c_{N+1}=-L_{N+1}`:

| `N` | order | `m_{N+1}^{pred}[t^{4(N+1)}]` | exact `c_{N+1}` | `pred/exact` | mismatch `-L_{N+1}` |
|---:|---:|---:|---:|---:|---:|
| 1 | `t^8` | `1/128` | `1/432` | `27/8` | `19/3456` |
| 2 | `t^12` | `-5/13824` | `1/82944` | `-30` | `-31/82944` |
| 3 | `t^16` | `347/11943936` | `1/41472000` | `43375/36` | `43339/1492992000` |
| 4 | `t^20` | `-43171/17915904000` | `1/44789760000` | `-215855/2` | `-215857/89579520000` |
| 5 | `t^24` | `16131001/77396705280000` | `1/92177326080000` | `5532933343/288` | `1106586611/5309413982208000` |
| 6 | `t^28` | `-1969006987/106188279644160000` | `1/330363536670720000` | `-55132195636/9` | `-11026439129/594654366007296000` |

Rows `N=1,2` reproduce earlier working reports/report (`27/8` is the reciprocal of `exact/Wilson=8/27`; `-30` is the `C_W2` kill). Row `N=3` is the new 3-coupling kill, requiring exact `m_4[t^16]=1/41472000`. Higher rows are exact-extrapolation checks; they do not require unknown `β^16` higher-spin amplitudes because only the leading planar coefficients enter.

---

## 3. `β^10` bent-pair connected term and covariance reconciliation

### 3.1 Exact enumeration (`PROVED` computer-assisted exact)

Using the `L=2` straight-path block and `B=∂P_1+∂P_2` for orthogonal adjacent `P_1` in `(0,1)`, `P_2` in `(0,2)` at the same coarse origin (12-link simple cycle), `bent_part.py` (copy of report Section B, attributed) enumerates all fine-plaquette fillings with boundary `B` through area 10 on two windows `((-1,4),(-1,3))` (1920 plaquettes) and `((-2,5),(-2,4))` (9072 plaquettes):

| boundary | area 8 | area 10 | area >10 |
|---|---:|---:|---:|
| bent orthogonal pair `B` | `1 × 1/128` | `3 × 1/512` | not needed for `β^10` |
| coplanar adjacent pair | `1 × 1/128` | none | - |
| single coarse plaquette (validation) | `16 × 1/128` | `16×1/512` + `24` degree-4 | - |

All four bent/coplanar surfaces have every link degree exactly 2, so the exact fundamental spin-network evaluator applies without recoupling. With `t=2r_1`,
\[
E_{\rm fine}[\chi_{1/2}(W_B)]
=\frac{t^8}{128}+3\frac{t^{10}}{512}+O(t^{12})
=2r_1^8+6r_1^{10}+O(r_1^{12}).
\]
The exact one-step `χ_{1/2}` marginal is `a_1=2r_1^4+32r_1^8+O(r_1^{12})`; an ultra-local single-plaquette action predicts `(1/2)a_1^2=2r_1^8+64r_1^{12}+…`, so the connected difference at `β^10` is
\[
E_{\rm fine}[\chi_{1/2}(W_B)]-\tfrac12a_1^2
=6r_1^{10}+O(r_1^{12})
=\frac{3\beta^{10}}{524288}+O(\beta^{12})\neq0.
\]
`checks.py` Section 3 verifies exact `Fraction` coefficients: `[β^8]` both `1/32768`; `[β^10]` bent `-7/1572864`, single `-1/98304`, difference `3/524288`; `[β^10](6r_1^{10})=3/524288`, `[β^12](6r_1^{10})=-5/2097152` (the latter is only the Bessel correction of this surface, not the full connected β^12 coefficient, which receives area-12 contributions not enumerated here - `OPEN`).

**Normalization flag reconciled (`PROVED` arithmetic):** `r_1=I_2/I_1=β/4-β^3/96+…` (`checks.log`), so `6r_1^{10}=6(β/4)^{10}+…=6β^{10}/4^{10}=3β^{10}/524288`. report §4 item 6 claimed factor 1024 by using `r_1∼β/2`; that flag is erroneous. report's printed `3/524288` is correct.

### 3.2 Do not conflate with the `χ_1χ_1` adjacent/diagonal pair covariance

report's full cube-toggle enumeration proves that the **two-plaquette `χ_1χ_1` covariance** of adjacent/diagonal coarse plaquettes vanishes at `t^8,t^10,t^12`; the old `11/576-1/64=1/288` was a coordinate/evaluator bug and is retracted (`COUNTEREXAMPLE` to old arithmetic). Thus its `β^10` coefficient is `0`, not `6r_1^10`. The `6r_1^10` computed above is the connected **bent-loop** coupling in the action/observable `χ_{1/2}(W_{∂P_1+∂P_2})`, which already kills single-plaquette/ultra-local classes at `β^10` independently of the `β^8` `8/27` Wilson mismatch. First connected `χ_1χ_1` pair term starts at cost `≥14` and remains `OPEN` (not computed in this slot).

---

## 4. All-`b` block-factor trade-off (`PROVED` leading germs, all `b≥2`)

Let `b≥2` be the isotropic straight-path block factor. For a planar `b×b` block the cycle rank is `b²` and the boundary holonomy is a convolution of `b²` independent face measures, so `m_n^{planar}(β;b)=(n+1)r_n^{b²}`. In particular
\[
a_1(\beta;b)=2r_1(\beta)^{b^2}+O(\beta^{b^2+4}),\qquad
a_2(\beta;b)=3r_2(\beta)^{b^2}+O(\beta^{2b^2+2}),
\]
with `r_1∼β/4`, `r_2∼β²/24`. Matching `2r_1(β_{\rm eff})=a_1` gives
\[
\beta_{\rm eff}\sim4r_1(\beta)^{b^2}=4^{1-b^2}\beta^{b^2},\qquad
a_2^{\rm Wilson}\sim \frac{\beta_{\rm eff}^2}{8}=2^{1-4b^2}\beta^{2b^2},\qquad
a_2^{\rm exact}\sim\frac{3\beta^{2b^2}}{24^{b^2}},
\]
hence
\[
\frac{a_2^{\rm exact}}{a_2^{\rm Wilson}}=\Bigl(\frac23\Bigr)^{b^2-1},\qquad
a_2^{\rm Wilson}-a_2^{\rm exact}=2^{1-4b^2}\Bigl(1-\Bigl(\frac23\Bigr)^{b^2-1}\Bigr)\beta^{2b^2}+\cdots .
\]

| `b` | `M=b²` | `a_2^exact/a_2^Wilson` | exact value | mismatch factor `1-ratio` | leading mismatch coefficient (β^{2M}) | `4b²r_1(2.2)^4` (`NUMERICAL`) |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 4 | `(2/3)^3` | `8/27=0.296296` | `19/27` | `19/884736=2.147533e-5` | `0.7447` |
| 3 | 9 | `(2/3)^8` | `256/6561=0.039018` | `6305/6561` | `2.796824e-11` | `1.6756` |
| 4 | 16 | `(2/3)^15` | `32768/14348907=0.0022837` | `0.997716` | `1.081726e-19` | `2.9788` |
| 5 | 25 | `(2/3)^24` | `5.940319e-5` | `0.9999406` | `1.577628e-30` | `4.6544` |
| 6 | 36 | `(2/3)^35` | `6.867615e-7` | `0.9999993` | `8.968304e-44` | `6.7023` |
| 7 | 49 | `(2/3)^48` | `3.528739e-9` | `≈1` | `1.991365e-59` | `9.1226` |
| 8 | 64 | `(2/3)^63` | `8.058434e-12` | `≈1` | `1.727234e-77` | `11.9153` |

**Settlement (`PROVED` for leading ratio; `NUMERICAL` bump ratio).** `(2/3)^{b²-1}` is strictly decreasing in `b≥2`, so `b=2` is the unique least non-Wilson block factor. The first bumped surface count/amplitude (`8b²r_1^{b²+4}`, report; `b=2` exact and rechecked by our area-8 support count; `b≥3` bump classification quoted `PROOF SKETCH WITH GAPS` from report) makes the series expansion parameter `4b²r_1^4` grow linearly in `b²`; at the indicative crossover `β=2.2` it is already `<1` only at `b=2` and `>1` for every `b≥3`. Exact transfer-renormalization identities are `b`-invariant (they only rescale lattice units: `E_coarse=bE_fine`), so changing `b` cannot enlarge the feasible spectral/one-box region; while the step count falls as `m=log_b(L/n)`, the non-Wilson mismatch per step worsens exponentially in `b²`. Therefore no `b≥3` improves the single-Wilson/terminal certificate situation; `b=2` is optimal.

---

## 5. Reconciliation ledger (report vs earlier working reports; stale coefficients)

| Item | Stale / flagged value | Authoritative corrected value | Status/source |
|---|---|---|---|
| earlier working reports evaluator `∫χ_{1/2}^4` | `86/27` (single-pairing bug) | `2` (Gram projector) | `COUNTEREXAMPLE` to report; report/026/028/307/339 |
| Area-12 all-half sum | `235/1536` (report) | `77/512 = 308×1/2048` | `PROVED` exact, earlier working reports |
| Area-14 all-half sum | `1651/1152` (report) | `89/64 = 800/8192+2600/2048+24/1024` | `PROVED`, report/339 |
| Area-16 all-half sum | `137023/36864` (report) | `15007/4096 = 7160/32768+3136/8192+6272/2048` | `PROVED` all-half, report; full β^16 `OPEN` (two higher-spin cost-16 terms uncertified) |
| `E_{c1}[β^12]` | `-164737/849346560` | `-165277/849346560` (diff `-1/1572864`) | `PROVED`, report/339 |
| `E_{c1}[β^14]` | `1542923/11890851840` | `1515833/11890851840` (diff `-43/18874368`) | `PROVED`, report/339 |
| `E_{c1}[β^16]` | report `-10111943129/24965081255116800`; report `-3427667/11415217766400` (includes old higher-spin); report all-half `-4103867/11415217766400` | **full value `OPEN`**; do not quote as `PROVED` | report §0/§1 |
| report support count area 10 | `36` (`t^10=3/16`, `β^10=11/4423680`, `β^12=-3277/849346560`) | `96` (`t^10=21/32`, `β^10=509/1105920`, `β^12=-165277/849346560`) | `COUNTEREXAMPLE` to report printed high-order values; report/026/028 |
| Two-coupling `C_W2` | stale `λ_1[10]=3/16`, `λ_1[8]=15/128` in report/023 | `λ_1=1/8t^4+1/8t^8+21/32t^10+2093/13824t^12`, `λ_2=-19/3456t^8+…` (report); kill unchanged `m_3^{pred}=-5/13824t^12` vs `+1/82944t^12`, ratio `-30` | `PROVED`, report |
| Adjacent/diagonal `χ_1χ_1` covariance | `11/576-1/64=1/288` at `t^8` (report) | `0` through `t^12`; first connected `≥t^14` `OPEN` | `COUNTEREXAMPLE` to stale; report |
| report factor-1024 flag on `6r_1^{10}` | claims `r_1∼β/2` gives factor 1024 mismatch | `r_1∼β/4`, so `6r_1^{10}[β^10]=6/4^{10}=3/524288`; **report correct, flag wrong** | `PROVED` arithmetic, this slot |
| Exact `m_4/t^16` | not previously computed (report next check) | `1/41472000`; `N=3` prediction `347/11943936`, ratio `43375/36` | `PROVED`, this slot |

The corrected `E_{c1}` through `β^14` is
`E_{c1}(β)=β^4/128-β^6/768+β^8/1536+509β^10/1105920-165277β^12/849346560+1515833β^14/11890851840+O(β^16)`.
Our `m_4/t^16` calculation is independent of the unresolved higher-spin cost-16 amplitudes for `E_{c1}` because `χ_4` forces every boundary-touching fine face to spin `2`; the unique minimal-cost filling is the planar `2×2` all-spin-2 flip (cost 16), and any nonplanar/mixed support has cost `≥20` (or extra Bessel corrections start at `t^18`).

---

## 6. What is killed, what survives, and blockers

| Claim | Status | Evidence |
|---|---|---|
| Exact leading planar marginal `m_n(t)=c_n t^{4n}+O(t^{4n+2})`, `c_n=(n+1)/((n+1)!)^4` | `PROVED` | Prop. 1; `checks.py` Sec. 1-2 |
| All-`N` single-plaquette exponential closure killed; first mismatch `-L_{N+1}` at `t^{4(N+1)}` | `PROVED` | Thm. 2, Lemma 3 induction; `checks.py` Sec. 1-2 |
| Exact `m_4/t^16=1/41472000`; `N=3` pred `347/11943936`, ratio `43375/36`, mismatch `43339/1492992000` | `PROVED` exact | `checks.py` Sec. 2 |
| Bent orthogonal pair connected term `6r_1^{10}=3β^{10}/524288+O(β^{12})`; kills single-plaquette action at `β^10` | `PROVED` exact enumeration + series | `checks.py` Sec. 0, 3; `bent_part.py` |
| Adjacent/diagonal `χ_1χ_1` covariance zero through `t^12`; first term `≥t^14` `OPEN` | `PROVED` (zero part)/`OPEN` (cost-14) | report; `checks.py` Sec. 3 |
| All-`b` ratio `(2/3)^{b^2-1}` strictly decreasing; `b=2` unique optimum; no `b≥3` helps | `PROVED` leading germs; bump `b≥3` `PROOF SKETCH WITH GAPS`; numeric bump ratio | §4; `checks.py` Sec. 4 |
| Reconciliation of earlier working reports/report series and pair flags | `PROVED` arithmetic/errata | §5; `checks.py` Sec. 3 |
| Actual 4D SU(2) Wilson coarse-action membership `(M)/(U)`, terminal landing `(CB0)`, `(B°)`, mass gap | **`OPEN`** | no actual-SU(2) theorem/counterexample in this slot |
| Full `β^16` `E_{c1}` higher-spin cost-16 terms | **`OPEN`** | report §0 |
| Full `β^12` connected bent-pair coefficient (area-12 connected surfaces) | **`OPEN`** | only Bessel correction of area-8/10 surfaces recorded |

**Blockers/scope.** The only blockers are the pre-existing actual-Wilson walls: no intrinsic uniform class theorem for the exact `N`-fold pushforward `A_p^{(N)}` at `β_eff=O(1)`, no constructible coarse action/tail certificate, and no continuum/mass-gap step. The all-`N` closure impossibility proved here removes only the finite-dimensional single-plaquette exponential escape; it does not address the infinite-dimensional/nonlocal class needed for actual Wilson.

---

## 7. Files and reproduction

All files in `[redacted]/yang-mills/[internal archive]`:

- `REPORT.md` - this report.
- `checks.py` - pure-stdlib deterministic checks (4 sections; imports `bent_part.py` Section 0); output `checks.log` ends `ALL CHECKS PASSED` (exit 0). Runtime ≈45-50 s (dominated by the exact 4D surface enumeration copied from report Section B).
- `bent_part.py` - read-only copy of report `checks.py` lines 1-29 + 54-321 (exact SU(2) fundamental spin-network evaluator/enumerator) with `hr` restored; attribution to report. `w36_020_copy.py` is the full read-only reference copy.
- `checks.log` - captured output of `python3 checks.py` (`ALL CHECKS PASSED`).
- `explore_log.py` - earlier quick exploration of `L_n` (superseded by `checks.py`; kept for provenance).

Run:
```sh
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log 2>&1
tail -5 checks.log   # ALL CHECKS PASSED
```

**Public submission:** submitted via `the release process/submit_public.py --wave report --slot report` (see final reply / submission log); integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push. No edits made to `the public repository`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
