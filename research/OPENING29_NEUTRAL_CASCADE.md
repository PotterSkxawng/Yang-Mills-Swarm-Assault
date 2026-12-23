# report - Opening 29: exact cascade, neutral/non-Wilson tails, weighted-average calculus, and all-order flat finite-jet obstruction

**Slot:** report (B1 Breach-Direct, Opening 29) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED` = exact theorem/proof in the explicitly stated model class (finite-dimensional sequence/cascade, analytic/C^∞ toy map, or exact algebra); `PROVED-CONDITIONAL` = conditional on named inherited hypotheses (Smith/Balaban inputs) or on an explicitly stated criterion; `NUMERICAL` = finite float illustration only, never evidence about 4D SU(2) Yang-Mills; `COUNTEREXAMPLE` = explicit construction in a stated class; `OPEN` = unproved for actual 4D SU(2) Wilson. **No claim here is an actual 4D SU(2) Wilson theorem, a mass-gap theorem, or a candidate result.**

---

## 0. Bottom line

1. **Weighted-average (“log-Cesàro”) calculus (`PROVED`, deterministic identity level).** With the exact-shooting identity of earlier working reports in linearized-weight form `W_N(f)=Σ_{m=1}^N f(N-m)/(h+A_L m)`, the log coefficient is governed by `B_eff=lim (A_L/log N) W_N(c_2)`; exact tuning requires `W_N(c_2-B_eff)=O_h(1)`. I prove the sharp elementary facts: pointwise convergence `f(j)→b` gives `W_N=(b/A_L)log N+o(log N)`; periodic/quasiperiodic `f` with mean `b` gives `W_N=(b/A_L)log N+O_h(1)` (bounded oscillatory remainder, **no log drift**); ordinary Cesàro convergence does **not** imply weighted convergence (explicit sparse-spike sequence, `PROVED`); and `B_eff≤B_L` is necessary but **not sufficient** for upper tuning because sub-log weighted forcing can diverge. Exact identities for polynomial and constant forcing are rational (`checks.py` B1-B8).

2. **Sharp forcing frontier (`PROVED` scaled estimates + `NUMERICAL` table).** For `c_2(j)=B_L+δ_j`: constant `δ` gives `(δ/A_L)log N`; `δ_j=c(log(j+2))^{-q}` gives `(c/A_L)(log N)^{1-q}(1+o(1))` for `0<q<1` (sub-log divergence even though `δ_j→0` and `B_eff=0`), bounded `c/A_L` at the exact frontier `q=1`, and `0` for `q>1`; `δ_j=c j^{-p}` (`p>0`) and geometric `λ^j` are summable. A one-loop forcing drift `b_j-A_L=c/(j+1)` yields `c H_N=c log N+O(1)` and is **degenerate** with a constant `c_2` excess `δ=c A_L` for the log slope; Smith's bounded-cumulative hypothesis `|Σ_{j<N}(b_j-A_L)|≤E` excludes precisely this non-integrable drift. Table: `table_slow_forcing.csv`.

3. **Affine-linear exact cascade theorem with neutral modes (`PROVED`, finite-dimensional model classes).** For the exact cascade `R_{j+1}=M R_j+G`, `c_2(j)=c_0+\ell(R_j)+Q(R_j,R_j)` (which contains the `g=0` Gaussian-determinant/linear-tail cascade of `C2_UNIFORM` and arbitrary non-Wilson quadratic feedback), I classify the log coefficient `B_eff` by the spectrum of `M`:
   - **(a) Contractive** (`ρ(M)<1`): `R_j→R_*=(I-M)^{-1}G` geometrically and `B_eff=c_0+\ell(R_*)+Q(R_*,R_*)`; stable initial data affect only `O_h(1/N)` (extends report Theorem 1 to arbitrary quadratic non-Wilson feedback and affine forcing).
   - **(b) Semisimple center** (`|λ|≤1`, no Jordan forcing `P_1G=0`): the stable part contributes `R_*`; the eigenvalue-1 component is `P_1R_0`; unit-circle modes `λ≠1` are particular-constant plus `λ^j` homogeneous; hence **`B_eff` exists and is the explicit orbit time-mean**: constant + rotation quadratic trace term. Stable initial tails never affect `B_eff`; eigenvalue-1 initial data does; unit-circle **phase is forgotten**, while rotation **amplitude enters through `Q`** (`PROVED`, exact formula; `checks.py` D5-D9). For purely linear `ℓ` (`Q=0`) all unit-circle modes are invisible to `B_eff` and contribute only bounded oscillations.
   - **(c) Neutral Jordan forcing** (`λ=1` generalized eigenvector with `P_1G≠0` or nonzero Jordan initial data): `c_2(j)` grows polynomially (`~j^2` generically), and `W_N~(coeff/A_L)N^{d}log N` - super-log divergence; no finite `B_eff` exists (`PROVED` exact polynomial-harmonic sums, D10-D11). Exact shooting leaves the asymptotic regime.
   - **(d) Unstable mode** (`|λ|>1`): exponential growth `W_N~λ^N` (`PROVED` exact D12).
   These are new neutral-mode cases not covered by the strict contraction `ρ<1` hypothesis `(A-RG)` of report or the CFN theorem of report.

4. **Exact Gaussian determinant realization of neutral/non-Wilson modes and tuning sign (`PROVED`, finite-dimensional Gaussian class).** For `(1/2)log det(uI+rM)`, the `O(r/u)` marginal feedback is `(1/2)Tr(M) r/u`. A traceless rotation `M=J=[[0,1],[-1,0]]` (`J^2=-I`, non-symmetric/non-Wilson) has `det(uI+rJ)=u^2+r^2`, so its linear feedback vanishes identically at every order; its tail `J^jR_0` is period-4 neutral and completely invisible to `B_eff`. For symmetric `M`, `B_shift=-(1/2)Tr(K^{-1}R_2)`; positive-semidefinite `R_2` forces `B_shift≤0` (a favorable sign), while indefinite non-Wilson `R_2` realizes either sign (`checks.py` E1-E5). Scheme invariance of `B_eff-B_L` is inherited (`QUOTE` report Lemma 1) and rechecked.

5. **All-order flat finite-jet obstruction (`COUNTEREXAMPLE`, C^∞ class; exact rational straddle).** The analytic `M`-jet obstruction is re-derived in exact rationals for `M=0..4` (`B_eff=1/5` vs `1/10` straddling certified `B_L(13)∈[0.149213105997,0.149213105998]`). I strengthen it: `f_0(v)=v/2+299/4000` and `f_θ(v)=v/2+299/4000+θ exp(-1/v^2)` have **identical Taylor series to all orders at `v=0`** and are contractions on `[0.1489,0.1491]` for `θ=-1/(4000 exp(-1/0.149^2))`; their fixed points are exactly `v_*=299/2000=0.1495` (above `B_L(13)`) and `v_θ=149/1000=0.149` (below `B_L(13)`). Contraction and the straddle are certified with rational arithmetic (`f'_θ∈[0.3388,0.5]`, `checks.py` F1-F4). Thus no finite jet - and in the C^∞ class not even the full formal Taylor series at the pure-Wilson point - decides `B_eff≤B_L` or `B_eff=B_L` without analyticity/continuation or all-order information at the attracting profile.

6. **Verdict for actual 4D SU(2) Wilson (`OPEN`).** All actual-Wilson targets of Opening 29 remain `OPEN`: existence/uniqueness of `B_eff`, exclusion of neutral/Jordan tail directions, `c_2^inf=B_L` (`CONJECTURE`), `B_eff≤B_L`, history independence, and upper/two-sided tuning. This slot supplies exact model-class theorems and sharp counterexamples isolating precisely what an actual Wilson proof must add: **(N1)** center/Jordan-mode control on the actual tail map; **(N2)** exclusion (or centering) of visible neutral modes; **(N3)** the coefficient matching `B_eff=B_L`; **(N4)** bounded cumulative one-loop forcing; **(N5)** the already-named localization/contraction inputs of earlier working reports/report. No a candidate result or mass-gap claim is made.

---

## 1. Setting, exact shooting, and definitions

`QUOTE` (`SHOOTING_ERROR`/`C2_TAIL` (4.2)-(4.3), from Smith/report): under the exact two-term split
\[
u_{j+1}=u_j-A_L-\frac{c_2^{(N)}(j)}{u_j}-r_j^{(N)},\qquad u_N=h,\quad |r_j^{(N)}|\le C_r u_j^{-2}(1+\log u_j)^M,
\]
and bounded cumulative one-loop forcing `|\sum_{j<n}(b_j-A_L)|\le E`, one has
\[
e_N:=u_0-h-A_LN=\delta_N^{\rm 1-loop}-\sum_{j<N}r_j^{(N)}+\sum_{j<N}\frac{c_2^{(N)}(j)}{u_j},
\tag{1.1}
\]
\[
e_N-c_G\gamma_2\log N=O_h(1)+\sum_{m=1}^{N}\frac{c_2^{(N)}(N-m)-B_L}{h+A_L m},
\tag{1.2}
\]
with `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=c_*/c_G²=51/121`, `B_L/A_L=c_Gγ₂=17/(11π²)`. Certified enclosures here: `B_L(13)∈[0.149213105997,0.149213105998]`; `A_L(3)∈[0.408146557323,0.408146557324]`, `B_L(3)∈[0.063910560808,0.063910560809]` (`checks.py` A1-A5; brackets stored as exact `Fraction` endpoints).

In (1.2) the exact shooting weight is `1/u_j`, asymptotically `1/(h+A_L(N-j)+O_h(\log(1+N-j)))`. For deterministic sequence analysis define the **linearized-weight functional**
\[
W_N(f):=\sum_{m=1}^{N}\frac{f(N-m)}{h+A_L m},\qquad
S_N:=\sum_{m=1}^{N}\frac{1}{h+A_L m}=\frac1{A_L}\log N+O_h(1),
\tag{1.3}
\]
and, when the limit exists,
\[
B_{\rm eff}(f):=\lim_{N\to\infty}\frac{W_N(f)}{S_N}
=\lim_{N\to\infty}\frac{A_L}{\log N}\sum_{m=1}^N\frac{f(N-m)}{h+A_L m}.
\tag{1.4}
\]
The exact sufficient condition for bounded deviation with slope `B_eff` is the stronger
\[
(W\text{-}B_{\rm eff}):\qquad \sum_{m=1}^{N}\frac{f(N-m)-B_{\rm eff}}{h+A_L m}=O_h(1)\quad(N\to\infty).
\tag{1.5}
\]
Under (1.5), `e_N=(B_eff/A_L)\log N+O_h(1)`; hence `e_N-c_Gγ_2\log N=[(B_eff-B_L)/A_L]\log N+O_h(1)`. Thus:
- `B_eff<B_L`: upper tuning holds, deviation `→-∞` linearly in `log N`;
- `B_eff=B_L`: bounded two-sided pinning (`O_h(1)`);
- `B_eff>B_L`: deviation `→+∞` (upper tuning fails);
- **`B_eff=0` does not imply boundedness:** if `W_N→∞` sub-linearly (e.g. `δ_j=1/\sqrt{\log j}`), upper tuning can still fail. The exact criterion is boundedness of `W_N(f-B_L)+O_h(1)`, not only `B_eff≤B_L`.

**Scope of `W_N`.** Theorems in §2 are exact statements about the deterministic functional (1.3); whether actual shooting weights `1/u_j` may be replaced by `1/(h+A_Lm)` inside the bounded/divergent classifications is a separate comparison already implicit in the exact-shooting band of Smith; the numerical shooting examples in §3/§4 use the exact recurrence, not (1.3). No claim is made that (1.3) controls actual 4D Wilson without the Smith inputs.

---

## 2. Theorem 1 - weighted-average (log-Cesàro) calculus and sharp forcing frontier

### 2.1 Elementary bounded-remainder cases (`PROVED`)

Let `A=A_L>0, h>0`.

1. **Constant/exponential:** `f(j)≡b` gives `W_N=b S_N=(b/A)\log N+O_h(1)`. `f(j)=λ^j`, `|λ|<1`, gives `W_N=O(1/N)` (split `m≤N/2` and `m>N/2`); `f(j)=λ^j`, `|λ|>1`, gives `W_N≍λ^N` (dominant `m=O(1)` terms), hence super-log/exponential.
2. **Polynomial forcing:** writing `m=N-j`, exact rational identities (`checks.py` B1-B4) are
   \[
   \sum_{m=1}^{N}\frac{m}{h+Am}=\frac{N}{A}-\frac{h}{A}S_N,\qquad
   \sum_{m=1}^{N}\frac{m^2}{h+Am}=\frac{N(N+1)}{2A}-\frac{hN}{A^2}+\frac{h^2}{A^2}S_N .
   \tag{2.1}
   \]
   Hence `W_N(j)=(N+h/A)S_N-N/A=(N/A)\log N+O_h(N)` and
   `W_N(j^2)=N^2S_N-2N\sum m/(h+Am)+\sum m^2/(h+Am)=(N^2/A)\log N+O_h(N^2)`. Thus linear growth in `j` is already super-log (`~N log N`); quadratic is `~N^2 log N`. For nonnegative polynomial tails `P(j)≥0`, `W_N(P(N-j))≥c N^{\deg P}S_N`.
3. **Periodic/quasiperiodic bounded sequences:** if `f(j)=b+\sum_{\nu=1}^{r} a_\nu\cos(\theta_\nu j+\varphi_\nu)` with `θ_ν\notin 2π\mathbb{Z}`, then by summation by parts (weights `1/(h+Am)` monotone decreasing in `m` and `Σ_{m=1}^N e^{iθ m}/(h+Am)` converges absolutely by Dirichlet) each nonconstant frequency contributes `O_h(1)` (in fact `Re(e^{iθN+iφ}S(θ))+o(1)` with `S(θ)=Σ_{m≥1}e^{-iθm}/(h+Am)`). Therefore
   \[
   W_N(f)=b\,S_N+O_h(1),\qquad B_{\rm eff}=b,
   \tag{2.2}
   \]
   **without pointwise convergence of `f(j)`.** Exact rational check B7: for parity `f(j)=j\bmod 2`, `|W_N-\frac12S_N|≤1/(h+A)`.
4. **Ordinary Cesàro convergence is not enough (`COUNTEREXAMPLE`, `PROVED`).** Let `N_k=4^k`, `L_k=⌊N_k/k⌋`, and `f(j)=1_{\{N_k-L_k≤j<N_k\}}` for some `k` (else `0`). The ordinary mean satisfies
   \[
   \frac1N\sum_{j<N}f(j)\le \frac{\sum_{i\le k}L_i}{N_k}\le \frac{L_k(1+o(1))}{N_k}=\frac{1+o(1)}{k}\longrightarrow0 .
   \]
   At the spike endpoints `N=N_k`, `W_{N_k}(f)=\sum_{i≤k}\sum_{m=N_k-N_i+1}^{N_k-N_i+L_i}1/(h+Am)`. Earlier spikes `i<k` contribute `O(L_i/N_k)=o(1)`; the last contributes `Σ_{m=1}^{L_k}1/(h+Am)=\log(L_k/h)+O(1)`. Since `log L_k/log N_k=1-\log k/(k\log4)→1`,
   \[
   \frac{W_{N_k}(f)}{S_{N_k}}\longrightarrow 1\quad\text{while}\quad \frac{W_{N_k}(f)}{\log N_k}\sim\frac1A .
   \]
   Between endpoints the weighted ratio drops; the weighted average has no limit (oscillates between `0` and `A`-scale), while the ordinary Cesàro mean converges to `0`. Exact numeric table `table_spike_separation.csv`: at `k=8` ordinary mean `0.1757`, `W/S_1=0.8016`, `W/logN=0.7349`; analytic `k=60` lower bound `W/logN>0.937`. Thus “ordinary Cesàro limit” cannot replace the weighted condition (1.5). Pointwise convergence ⇒ bounded `W` only with a summability condition on errors; without it pointwise convergence gives `o(log N)` error, not `O_h(1)`.

### 2.2 Sharp forcing frontier (`PROVED` scaled estimates + `NUMERICAL` table)

Let `δ_j` be a forcing sequence and suppose it is slowly varying on `j∈[N/2,N]` (as for the listed laws). Split `m≤N/2` (where `j=N-m∈[N/2,N]` and the weight sum is `(1/A)\log N+O_h(1)`) and `m>N/2` (weight sum `O_h(1)`). For `δ_j=c(\log(j+2))^{-q}`, `c>0`:
\[
W_N(\delta)=\sum_{m=1}^N\frac{c(\log(N-m+2))^{-q}}{h+Am}
=\frac{c(1+o(1))}{A}(\log N)^{1-q}\quad(0<q<1);
\tag{2.3}
\]
at `q=1`, `W_N→c/A` (bounded nonzero limit; `O_h(1)` shift, not log divergence); for `q>1`, `W_N=O((\log N)^{1-q})→0`. For `δ_j=c j^{-p}` (`p>0`), `W_N=O(N^{-\min(p,1)}\log N)→0`; for `δ_j=O(λ^j)` (`0<λ<1`), `W_N=O(1/N)`. These match `C2_TAIL` §4 and are rechecked (`table_slow_forcing.csv`, `checks.py` C1-C3):
| `N` | `W_N(q=1/2)` | `A W_N(q=1)` | `A logN W_N(q=2)` |
|---:|---:|---:|---:|
| `10^3` | `7.11131623` | `1.130564` | `1.218160` |
| `10^4` | `7.98258219` | `1.086453` | `1.121356` |
| `10^5` | `8.78520178` | `1.064388` | `1.082624` |
| `10^6` | `9.52772245` | `1.051282` | `1.062712` |

(`h=0.001`, `A=A_L(3)`; the scaled columns tend to `1` with the usual `O(1/\log N)` correction. `NUMERICAL` illustration of the proved laws.)

**Consequence (`PROVED`).** If `c_2(j)=B_L+δ_j` with `δ_j→0`, the log coefficient `B_eff=B_L` is unchanged, so `(H1)`'s *linear-in-log* test sees nothing; nevertheless upper tuning can fail through sub-log divergence `W_N→+∞` for any `0<q≤1` in (2.3) with `c>0` (at `q=1`, `W_N→c/A>0` bounded - harmless for bounded deviation but a nonzero constant shift; at `q<1`, `W_N→∞` so `e_N-c_Gγ_2\log N→+∞`). The exact frontier between bounded and divergent forcing is `q=1`; pointwise convergence `δ_j→0` is far from sufficient. Conversely a negative deficit (`c<0`) is harmless in the upper-tuning direction.

### 2.3 One-loop forcing drift is degenerate with a `c_2` excess (`PROVED`)

Replace `b_j=A_L` by `b_j=A_L+c/(j+1)`. Then `Σ_{j<N}(b_j-A_L)=cH_N=(c\log N)+O(1)`. In (1.1) this adds `c\log N` to `e_N`, indistinguishable in the shooting asymptotics from a constant `c_2` excess `δ=cA_L` (whose contribution is `δ S_N=(δ/A_L)\log N+O_h(1)=c\log N+O_h(1)`). Exact rational check (`checks.py` C4): `N=40,h=5,A=1,c=1/10`: `cH_N=0.4279`, `δS_N=0.2112` (difference is the `O_h(1)` offset). Smith's hypothesis `|Σ_{j<n}(b_j-A_L)|≤E` rules out exactly the non-integrable `c/(j+1)` drift; a zero-mean bounded-cumulative oscillation `b_j-A_L=(-1)^j c` or `c/(j(\log j)^q)` with `q>1` changes only `O_h(1)`. This isolates the precise role of the bounded one-loop cumulative in `(1.2)`: without it, an apparent `B_eff>B_L` cannot be attributed to the two-loop tail coefficient.

---

## 3. Theorem 2 - exact affine-linear cascade with neutral/rotating/Jordan modes

### 3.1 Model and motivation (`PROVED` in finite-dimensional model class)

Let `d≥1` (we test exact `d=2` and scalar cases), `M∈M_d(R)`, `G∈R^d`, `R_0∈R^d`, and
\[
R_{j+1}=M R_j+G,\qquad j\ge0;\qquad
c_2(j)=c_0+\ell(R_j)+Q(R_j,R_j),
\tag{3.1}
\]
with `ℓ∈(R^d)^*`, `Q` a symmetric bilinear form, `c_0∈R`. This is the exact `g=0` cascade shape of `C2_UNIFORM` (linear carrying map plus determinant source `R_G`, with quadratic Wick feedback `c_2^{loc}(V)=c_2^0+L(V)+Q(V)`), here with arbitrary finite-dimensional linear part and no contraction assumption. The scalar contraction reduction `R_j→R_*` gives `c_2(j)→c_0+\ell(R_*)+Q(R_*,R_*)`; new content is the center/neutral/oscillatory classification.

Let `R_j^{st}` denote the part in the spectral subspace where `|λ|<1` and `R_j^{c}` the part where `|λ|≥1` (or `|λ|=1` plus unstable). Suppose first `M` is diagonalizable on the unit circle and has no Jordan block at `λ=1` with forcing. Define projections `P_1` (eigenvalue 1), `P_{\rm rot}` (unit-circle eigenvalues `λ≠1`), `P_{st}` (`|λ|<1`), `P_{un}` (`|λ|>1`).

### 3.2 Spectral classification theorem (`PROVED`)

**(a) Contractive part.** On the spectral subspace `|λ|<1`, `R_j^{st}=V_0+M^j(R_0^{st}-V_0)+O(j^{m-1}ρ_0^j)` with `V_0=(I-M|_{\rm st})^{-1}G_{\rm st}` and any `ρ_0∈(ρ(M|_{\rm st}),1)`; hence if `R_0=V_0`, `R_j^{st}=V_0` exactly.
If additionally `P_1R_0=P_{\rm rot}R_0=0`, `P_1G=P_{\rm rot}G=0`, then `c_2(j)→c_*:=c_0+\ell(V_0)+Q(V_0,V_0)` geometrically and `W_N(c_2)=(c_*/A)\log N+O_h(1)`; initial `R_0^{st}` affects only `O_h(1/N)` in the weighted sum (`PROVED`; in exact shooting likewise the stable transient contributes `O_h(1/N)`, `checks.py` D1-D4). This contains report Theorem 1's affine-linear case and arbitrary quadratic `Q`.

**(b) Semisimple center, no Jordan forcing.** Assume `|λ|≤1` for all eigenvalues, `M` diagonalizable on `|λ|=1`, and `P_1G=0`. Then
\[
R_j=V_0+P_1R_0+C_{\rm rot}+M^jA_{\rm rot}+o(1),
\qquad C_{\rm rot}=(I-M_{\rm rot})^{-1}G_{\rm rot},\quad A_{\rm rot}=R_0^{\rm rot}-C_{\rm rot},
\tag{3.2}
\]
where `V_0` is as in (a), and the `o(1)` is the stable transient (geometric). Consequently `c_2(j)` is a quasiperiodic finite exponential sum with mean
\[
\boxed{\ B_{\rm eff}=c_0+\ell(V_*)+Q(V_*,V_*)+{\mathcal Q}_{\rm rot}(A_{\rm rot})\ },
\qquad V_*:=V_0+P_1R_0+C_{\rm rot},
\tag{3.3}
\]
where over the compact unit-circle orbit `m_{A}(j)=M_{\rm rot}^jA_{\rm rot}` the orbit mean is
\[
{\mathcal Q}_{\rm rot}(A):=\lim_{J\to\infty}\frac1J\sum_{j=0}^{J-1}Q(M_{\rm rot}^jA,M_{\rm rot}^jA).
\tag{3.4}
\]
The mean exists (finite real/complex diagonalization; monomial `λ^j` averages to `0` unless `λ=1`, and products `λ_i^jλ_k^j` average to `0` unless `λ_iλ_k=1`; the latter only occur for conjugate pairs on the unit circle). For a single planar rotation `M_rot` with eigenvalues `e^{±iθ}`, `θ\notin2π\mathbb Z`, and symmetric `Q` with block `[[q_{11},q_{12}],[q_{12},q_{22}]]`, writing `A=(x,y)` in an orthonormal eigenbasis (or any rotation-conjugate coordinates),
\[
{\mathcal Q}_{\rm rot}(A)=\frac{q_{11}+q_{22}}{2}\,(x^2+y^2),
\tag{3.5}
\]
independent of the phase of `A` and of `θ`, linear in `r^2=|A|^2`, and independent of `q_{12}`. Moreover by Dirichlet/summation-by-parts, the nonzero-frequency pieces of `c_2(j)` contribute `O_h(1)` to `W_N`, so **(W-B_eff) holds**:
\[
W_N(c_2)=\frac{B_{\rm eff}}{A}\log N+O_h(1),\qquad
e_N=\frac{B_{\rm eff}}{A}\log N+O_h(1)
\tag{3.6}
\]
(up to the inherited summable remainders of (1.2)). Thus:
- **Stable initial tails `R_0^{st}` do not affect `B_eff`** (only the `O_h(1)` shooting constant and an `O_h(1/N)` term);
- **Eigenvalue-1 initial component `P_1R_0` affects `B_eff`** linearly via `ℓ` and quadratically via `Q`: genuine history dependence whenever `∇[ℓ+2Q(V_*,·)]` is nonzero on `P_1`;
- **Unit-circle modes:** for linear `ℓ` (`Q=0`) `B_eff` is **completely independent of all unit-circle initial data and forcing**; for nonlinear `Q≠0`, **phase is forgotten** (any rotation phase gives the same `B_eff`) while **amplitude is remembered** through `Q(A_rot,A_rot)`. This is a new sharp distinction between stable, neutral-constant, and neutral-rotating history dependence.
Exact checks: D5-D9. For `Q=[[1,1/2],[1/2,-1/2]]`, `A=(2,1)` (`r²=5`): `B_eff` quadratic part `=(1/2)(1/2)·5=5/4`; amplitude `(1,0)` gives `1/4`; phase-rotated `(-1,2)` gives the same `5/4`. Exact shooting at `N=8000`, `h=50`, `A=A_L(3)`: phase-constant difference `0.070` (bounded `O(1)`), residual `W_N-B_eff S_N=-0.031` bounded (no log drift).

**(c) Neutral Jordan forcing (`λ=1` Jordan block).** If `M` has a Jordan block at `1` and `P_1G≠0` in the generalized eigenspace, then `R_j` contains a polynomial `j^d` term (`d≥1`) with leading coefficient from `G`; if `P_1G=0` but `R_0` has a nonzero generalized component, `R_j` contains a polynomial in `j` (degree `≤d`) from the homogeneous solution. In either case `c_2(j)` contains a nonzero polynomial of degree `p≥1` for generic `Q`, hence by (2.1)/(3.7) `W_N(c_2)` grows super-log. Exact general formula for `c_2(j)=\sum_{r=0}^{2}a_r j^r` with `m=N-j`:
\[
W_N=\sum_{r=0}^{2}a_r\sum_{m=1}^{N}\frac{(N-m)^r}{h+Am}
=a_0S_N+a_1\Big(\frac{N}{A}-\frac{h}{A}S_N\Big)_{\rm shifted}+a_2\Big(\frac{N^2}{A}S_N+\cdots\Big),
\tag{3.7}
\]
more explicitly `W_N(j)=(N/A)\log N+O_h(N)`, `W_N(j^2)=(N^2/A)\log N+O_h(N^2)`. If `a_2≠0`, `W_N\sim (a_2/A)N^2\log N`; if `a_2=0,a_1≠0`, `W_N\sim(a_1/A)N\log N`. Hence **no finite `B_eff` exists and upper tuning fails super-logarithmically**; in exact shooting, once `c_2(j)` grows polynomially in `j`, `c_2/u_j` at `j` near `N` grows like `N^p/(h+Am)` and the asymptotic regime breaks down. Exact rational polynomial-harmonic check D10; growth ratio `W_{200}(j²)/W_{100}(j²)=5.01` vs `N²logN` prediction (`NUMERICAL` finite-N constant), D11.

**(d) Unstable eigenvalues `|λ|>1`.** `c_2(j)` grows like `|λ|^{2j}`; `W_N` is dominated by `m=O(1)` (`j≈N`) and grows like `C|λ|^{2N}/h`, super-log/exponential. `PROVED` in scalar model (`M=2`, exact D12 ratio `W_{10}/W_9=2.001` for linear forcing).

### 3.3 Corollary: exact “center-history independence” criterion (`PROVED`)

In the setting of Theorem 2(b), write `R_j^{c}=P_1R_j+R_j^{\rm rot}`. Then:
1. `B_eff` depends on `R_0` only through `P_1R_0` and `A_rot=R_0^{\rm rot}-(I-M_{\rm rot})^{-1}G_{\rm rot}` (and not on `R_0^{st}`).
2. `B_eff` is independent of **all** initial tails in an invariant ball iff the quadratic form `Q` and linear functional `ℓ` satisfy
   \[
   \ell|_{P_1}=0,\quad Q(V_*,P_1\cdot)+Q(P_1\cdot,V_*)=0,\quad Q|_{P_1\times P_1}=0,\quad
   Q|_{{\rm rot}\times{\rm rot}}=0,
   \tag{3.8}
   \]
   where `V_*` includes the particular neutral offset. In particular, if the old-tail feedback `c_2=c_0+\ell(R)` is **purely linear (`Q=0`)**, then unit-circle rotating modes are automatically invisible to `B_eff`, and history independence needs only `ℓ|_{P_1}=0`; if `Q≠0`, a nonzero rotation plane with `Tr(Q|_{\rm plane})≠0` generically makes `B_eff` amplitude-dependent even with zero eigenvalue-1 part, and a zero-mean oscillatory forcing with nonzero amplitude still shifts the weighted average through `Q` (`B_eff` includes the mean of `Q`, not the pointwise mean of `R`).
3. **Phase cancellation is exact:** for any `θ` with `M_rot` rotation, `∫ Q(M_rot(φ)A,M_rot(φ)A)dφ/(2π)=Tr(Q|_{\rm plane})|A|²/2`, so two histories differing only by rotation phase have identical `B_eff` and differ only by a bounded `O_h(1)` oscillatory shooting constant (verified D8). Any actual-Wilson proof therefore needs either absence of such center modes (or `Q`-invisibility) or a theorem that fixes/controls their amplitudes; contraction alone is not necessary if these conditions hold.

---

## 4. Tuning sign, Gaussian determinant modes, and non-Wilson tails

### 4.1 Exact Gaussian determinant trace sign (`PROVED`, finite-dimensional Gaussian class)

For real symmetric positive-definite `K` (`N×N`) and symmetric `R_2` with `‖K^{-1/2}R_2K^{-1/2}‖<x`,
\[
\frac12\log\det(xK+R_2)=\frac12\log\det(xK)+\frac1{2x}{\rm Tr}(K^{-1}R_2)-\frac1{4x^2}{\rm Tr}((K^{-1}R_2)^2)+O(x^{-3}).
\tag{4.1}
\]
This is the `g=0` linear/quadratic determinant feedback of `NORMAL_FORMS`/`C2_UNIFORM` (exact rational series checks E5). In the convention `u'=u-A-C/u` the induced `1/u` coefficient shift is `ΔB=-(1/2)Tr(K^{-1}R_2)`. Therefore:
- If `R_2\succeq0`, then `ΔB≤0` (`PROVED`): PSD Gaussian determinant tails can only *lower* `B_eff` relative to the pure coefficient (favorable for `B_eff≤B_L` under the standard sign of `B_L>0`). Exact `2×2` check E3: `K=diag(1,2)`, `R_2=diag(1,1)`, `Tr(K^{-1}R_2)/2=3/4`, `ΔB=-3/4`.
- If `R_2` is indefinite (a non-Wilson tail with a negative direction), `Tr(K^{-1}R_2)` can have either sign: `R_2=diag(1,-1)` gives `ΔB=-1/4`; `R_2=diag(-3,1)` gives `ΔB=+5/4` (E4). Thus **positivity/PSD of the tail is sufficient but not necessary for a favorable sign; no sign theorem holds for arbitrary non-Wilson tails.**
- The quadratic term `-(1/4x²)Tr((K^{-1}R_2)^2)≤0` is always nonpositive in the `u`-increment for symmetric `R_2`, hence harmless `O(x^{-2})` for `B_eff` (at most an `O_h(1)` shooting shift), and vanishes to first order.

### 4.2 Neutral invisible Gaussian mode (`PROVED`, exact determinant; non-Wilson/traceless)

Take the `2×2` fluctuation block `S=(u/2)\Phi^2+\frac12(uI+r\Phi^2 M)[\eta,\eta]` with traceless `M=J=[[0,1],[-1,0]]` (skew-symmetric; not a scalar/Wilson positive kinetic block). Then `\det(uI+r\Phi^2J)=u^2+r^2\Phi^4`, so
\[
\frac12\log\det(uI+r\Phi^2J)=\log u+\frac{r^2\Phi^4}{2u^2}-\frac{r^4\Phi^8}{4u^4}+\cdots
\]
has **zero coefficient of `\Phi^2` at every order**; the linear feedback functional `ℓ` vanishes identically, and the tail `R_j=J^jR_0` is period-4 (`J^2=-I,J^4=I`) neutral forever. Under `c_2(j)=c_0+\ell(R_j)` with `\ell(R)=\alpha\cdot R` and no quadratic term, `W_N` receives only periodic mean `0` and bounded oscillation; with `Q≠0`, the orbit mean is `(Q(R_0,R_0)+Q(JR_0,JR_0))/2` by (3.5) with `q_{11}+q_{22}=\mathrm{tr}`-like invariant. Exact formal Laurent/log series check E1 (`t=r/u`): coefficients `t^1,t^3,t^5` are exactly `0`, `t^2=1/2`, `t^4=-1/4`. For comparison, a scalar positive direction `M=I` gives `\det(uI+rI)=(u+r)^2`, `\frac12\log\det=\log u+r/u-r^2/(2u^2)+...` with linear coefficient `+1` (E2), corresponding to `ΔB=-1`. This is an exact structural counterexample to any claim that “any nonzero neutral tail mode shifts `B_eff`”; visibility to `ℓ,Q` matters, not the mere presence of a non-decaying tail.

### 4.3 Scheme invariance and finite local Wilson tail testbed (`PROVED`/`QUOTE` + local rational data)

- Scheme covariance of `B_eff` and `B_eff-B_L` under tangent-to-identity Laurent changes, logarithmic reparametrizations, and tail-dependent coboundaries `v=u+s(R)/u` is inherited from report Lemma 1 (`PROVED` there; exact rational check G3: `F(R)=R/2+1/50`, `s(R)=1/5-2R/9`, `B(R)=3/10+5R/8`, `R_*=1/25`: `B'(R_*)=B(R_*)=13/40`; coboundary vanishes at fixed points). Consequently the tuning sign `B_eff-B_L` is coordinate-invariant; all neutral-mode and finite-jet counterexamples above are compatible with scheme invariance and cannot be removed by coupling reparametrization.
- Finite local SU(2) plaquette exact rational data of report (`m²=1`, one plaquette, two background links, **not 4D Balaban, not comparable to `B_L`**): `c_2^{pure}=1507/6144`, `S_W`-tail `L=-167/384, Q=1/8`, `S_W²`-tail `L=5/8, Q=0`. Coupled to the contraction `τ'=τ/2+1/20` (`τ_*=1/10`), this gives exact `B_eff(S_W²)=1507/6144+(5/8)(1/10)=1891/6144≈0.307780` and `B_eff(S_W)=0.203040` (`checks.py` G1-G2). **Label:** finite local model algebra only; these rationals are not actual 4D Wilson coefficients and are used solely as a concrete rational feedback testbed. Actual gauge-invariant Wilson tails can have either sign of `L` (`QUOTE` report), so no structural sign `Δ_j≤0` follows.

---

## 5. Finite-jet obstructions: analytic `M`-jet and C^∞ all-order flat straddle

### 5.1 Analytic `M`-jet family (reproduced exact rationals, `COUNTEREXAMPLE` in analytic contraction class)

From report (rechecked in exact `Fraction`, `checks.py` F1, `table_analytic_finite_jet.csv`): for each `M=0..4`, `λ=1/2`, `μ=8/5`, `B_0=-3`, `η=1`, the maps `f_0(v)=λv+μ` and `f_θ(v)=λv+μ+θ_Mv^{M+1}` with `θ_M=-(1/20)(31/10)^{-(M+1)}` have identical Taylor `M`-jets at `v=0`, are contractions on `[3,33/10]` (`der_max≤0.4839<1/2`), and have exact rational fixed points `16/5` vs `31/10`, giving `B_eff=1/5` vs `1/10`, straddling certified `B_L(13)∈[0.149213105997,0.149213105998]`. Hence no finite `M`-jet at `v=0` decides `B_eff≤B_L` or `B_eff=B_L`. This is `PROVED`/`COUNTEREXAMPLE` in the stated analytic contraction class; actual Wilson is `OPEN`.

### 5.2 C^∞ all-order flat straddle (`COUNTEREXAMPLE`, exact rational certification)

Let `φ(v)=exp(-1/v^2)` for `v>0`, `φ(0)=0`. Then `φ∈C^∞([0,∞))` and all derivatives `φ^{(k)}(0)=0`; hence `f_0` and `f_θ` below have **identical Taylor series at `v=0` to every order**:
\[
f_0(v)=\frac12v+\frac{299}{4000},\qquad
f_θ(v)=\frac12v+\frac{299}{4000}+\theta\,\exp(-1/v^2),\qquad
\theta:=-\frac{1}{4000\,\varphi(149/1000)}<0.
\tag{5.1}
\]
1. `f_0` has unique fixed point `v_*=2·(299/4000)=299/2000=0.1495>B_L(13)`.
2. By construction, `f_θ(149/1000)=149/1000` exactly; so `v_θ=149/1000=0.149<B_L(13)` is a fixed point.
3. **Contraction/uniqueness on `[a,b]=[1489/10000,1491/10000]`:** for `v∈[a,b]`, `f_θ'(v)=1/2+θ(2/v^3)\varphi(v)=1/2-(1/2000)v^{-3}\varphi(v)/\varphi(v_0)` with `v_0=149/1000`. Since `\varphi(v)/\varphi(v_0)=\exp(1/v_0^2-1/v^2)≤\exp(t)≤1/(1-t)` for `t=1/v_0^2-1/b^2=0.06040<1`, one has `|θ|φ'(v)≤(1/2000)a^{-3}/(1-t)=0.16119` (`Fraction` check F3). Hence `f_θ'∈[0.33881,0.5]` on `[a,b]`: `f_θ` is strictly increasing with derivative `≤1/2`, and `f_θ(v)-v` has derivative `≤-1/2<0`, so it has exactly one zero in `[a,b]`, namely `v_θ`. Thus `f_θ` is a contraction on `[a,b]` with fixed point below `B_L(13)`, while `f_0` is a contraction with fixed point `v_*>B_L(13)`.
4. Both maps share the same germ at `v=0` to all orders, yet `B_eff=c_2(v_*)=v_*` lies on opposite sides of `B_L(13)`; using certified `B_L(13)` bracket (`149/1000<B_L(13)<1495/10000`; checks A3/F2-F4), this is exact rational/interval arithmetic. Therefore:
   - no finite jet at the pure point decides the sign;
   - even the **full formal Taylor series** at the pure point fails in the C^∞ class (flat perturbations);
   - an actual Wilson proof must invoke analyticity plus global control along a path to the attracting profile, or direct all-order estimates at the profile, not just formal expansion at the bare point.
**Scope:** the actual Wilson block map is expected analytic; the C^∞ counterexample is a sharp statement about what finite-jet/formal-series data can imply in general, not a claim that actual Wilson is non-analytic. Analytic class remains subject to §5.1 finite-`M` obstruction; actual Wilson `OPEN`.

---

## 6. What remains open for actual 4D SU(2) Wilson and the minimal new targets

Combining the exact shooting identity (1.2), Theorem 1, Theorem 2 and §5, the actual 4D SU(2) Wilson requirements for Opening 29 are cleanly partitioned:

| # | Statement for actual Wilson | Status | Why / what would close it |
|---:|---|---|---|
| (N1) | Tail map has no eigenvalue-1 Jordan forcing (`P_1R_G=0` in a suitable Banach tail chart), or all polynomial/Jordan center modes excluded | `OPEN` | §3.2(c): any nonzero Jordan forcing gives super-log `N^p log N` divergence; needs actual tail linearization/determinant cascade spectrum bound at `λ=1` (report linearization `(NF2)` gives `Lip L≤ρ<1`, which would exclude it, but `(NF2)` itself is conditional on Theorem T) |
| (N2) | Neutral center visibility/centering: `ℓ|_{P_1}=0` or `P_1R_0` fixed; unit-circle rotating modes excluded or `Q`-invisible, or amplitude fixed/history-independent | `OPEN` | §3.2(b), (3.8): semisimple neutral modes do not obstruct boundedness but give history-dependent `B_eff` unless invisible; rotating neutral non-Wilson modes affect `B_eff` only through amplitude and `Q`, yet can change sign/tuning |
| (N3) | Coefficient matching `B_eff=B_L=17/(3π⁴)log L` | `OPEN`/`CONJECTURE` | §3-§4 and inherited `C2_UNIFORM`; requires actual Balaban block determinant `R_G`, linearized carrying map `M_0`, two-loop matching constant; PSD Gaussian determinant sign is only a class-level sign, actual indefinite/non-Wilson tail can flip it |
| (N4) | Bounded cumulative one-loop forcing `|\sum_{j<n}(b_j-A_L)|≤E` (no `c/(j+1)` drift) | `QUOTE`/`PROVED-CONDITIONAL` inherited | §2.3: `c/(j+1)` drift is degenerate with `c_2` excess `cA_L`; needs the Smith two-term split without hidden log drift |
| (N5) | Localization/contraction/analytic bounds `(A-RG)`/(CFN)/(L1)-(L3) on actual Wilson tail; finite-`M`/flat obstruction does not apply unconditionally | `OPEN`/`PROVED-CONDITIONAL` inherited | report (A-RG), report CFN/L_min, report (S),(L),(LIN), `C2_ATTRACTOR` §5 report-report; finite jets and C^∞ flat family show all-order/profile control is indispensable |
| (T) | Upper tuning / two-sided pinning / `(H1)` / Smith `E` | `OPEN` or conditional on above | By (1.2), `B_eff<B_L` gives upper tuning, `=B_L` two-sided pinning; sub-log forcing (§2.2) and Jordan modes (§3.2(c)) can fail upper tuning even when `B_eff=B_L` or `0` |

**Logical possibilities beyond report contraction.** (i) If actual tail is uniformly contracted (`ρ<1`) and centered/invisible as report (L2), then only `B_eff≤B_L` matters; (ii) if actual tail has neutral semisimple modes visible to `c_2`, `B_eff` can depend on UV history through `P_1R_0` and rotation amplitudes even though bounded, with `W_N-B_eff S_N=O_h(1)`; (iii) if actual tail has neutral Jordan forcing or unstable directions, no finite `B_eff` and no bounded tuning exist. None of (ii)/(iii) is known for actual 4D SU(2) Wilson; the exact cascade classification shows these are the only spectral alternatives for an affine-linear tail. Nonlinear `O(g^2)` generation and `u`-dependent perturbations are summable as in `C2_UNIFORM`/report under their inherited hypotheses.

**No a candidate result, mass gap, Smith `E`, v4 `(P)`, `(O4c)` or literal L10 claim.** All actual-Wilson statements remain `OPEN`/`PROVED-CONDITIONAL` exactly as in earlier working reports/report.

---

## 7. External scope check (report survey; no direct theorem for 4D Wilson)

`the working archive` (snapshot 2026-12-23 04:20Z) is the authoritative external survey for this wave. Relevant credits and scope:
- **Goldstein & Guevara, 3D abelian Higgs / scalar QED3 mass gap** (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0; Lean 396 files, no sorry, standard axioms): proves a Higgs-phase subsequential continuum limit and Hardy gap for 3D abelian Higgs; not pure 4D SU(2) Wilson, not a theorem about `c_2`, `B_eff`, or Wilson tails. Its Balaban/block-average and OS-to-gap Lean infrastructure (`balaban-lean`, S. Armstrong, Apache-2.0) is methodological only; nothing there supplies `B_eff=B_L` or 4D Wilson contraction/neutral-mode control. Per the assignment warning, comparison is scope-checked and **no external theorem is imported as a 4D Wilson input**.
- an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): existence/Wightman construction from Wilson lattice, no unique infinite-volume limit, no mass gap; nothing on two-loop `c_2` attractor.
- Shoal `https://shoal.club/shoal/yang-mills-mass-gap` issues #8, #11 (closed): verification/statement fidelity for existence Lean, no gap input.
- Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence file): SU(2) subsequential existence, no gap; not copied.
- Conditional reductions (Smith Zenodo 24094979; One Cube `2610.00341v7`; v4 six-author; da Silva Jr Zenodo 25508176; arhancanli WIP; rStation #2/#4/#10/#11/#20; etc.) all leave `E/H1/H2/P` open; no estimate is used here as a Wilson input.
- No external 4D weak-coupling Wilson theorem or exact `c_2^inf=B_L` derivation was found in report's survey; the present report therefore remains within the internal block/RG programme and cites external work only for scope and methodology.

---

## 8. Status ledger

| Statement | Label | Witness |
|---|---|---|
| Certified rational enclosures of `c_G,c_*,A_L(3),B_L(3),B_L(13)`, exact `B_L/A_L=17/(11π²)` | `PROVED` exact rational/interval | `checks.py` A1-A5 |
| Exact weighted-sum identities for `m`, `m²`; `W_N(j)~N logN`, `W_N(j²)~N²logN` | `PROVED` exact rational (B1-B4) | §2.1-2.2, (2.1) |
| Periodic/quasiperiodic `f` mean `b`: `W_N=bS_N+O_h(1)`; parity bound | `PROVED` | §2.1(3), B7 |
| Pointwise `f→b`: `W_N=(b/A)logN+o(logN)`; bounded error needs summability | `PROVED` | §2.1(4) |
| Ordinary Cesàro convergence does not imply weighted convergence | `COUNTEREXAMPLE` (explicit spikes) + numeric table | §2.1(4), B8, `table_spike_separation.csv` |
| Slow forcing `q<1` sub-log divergence; `q=1` bounded `c/A`; `q>1` zero; `j^{-p}`, geometric summable | `PROVED` scaled estimates + `NUMERICAL` table | §2.2, C1-C3 |
| One-loop drift `c/(j+1)` degenerate with `c_2` excess `cA_L` | `PROVED` exact harmonic + rational | §2.3, C4 |
| Affine-linear cascade: contractive limit `B_eff`, stable-tail independence `O(1/N)` | `PROVED` (finite-dimensional) + `NUMERICAL` shooting | §3.2(a), D1-D4 |
| Semisimple neutral/rotating cascade: explicit `B_eff`, phase independence, amplitude dependence, bounded residual | `PROVED` + `NUMERICAL` shooting | §3.2(b), (3.3)-(3.6), D5-D9 |
| Neutral Jordan forcing: super-log `N^p logN`, no finite `B_eff`; unstable exponential | `PROVED` exact polynomial-harmonic identities | §3.2(c),(d), D10-D12 |
| Center-history independence criterion (3.8) | `PROVED` | §3.3 |
| Gaussian determinant trace formula; PSD `R_2⇒ΔB≤0`; indefinite either sign; quadratic term harmless | `PROVED` exact rational series | §4.1, E3-E5 |
| Traceless rotation `J` neutral mode: zero linear feedback all orders; period-4 invisible tail | `PROVED` exact determinant/log series | §4.2, E1-E2 |
| Scheme invariance of `B_eff-B_L`; tail coboundary vanishes at fixed point | `PROVED`/`QUOTE` (report) + exact rational | §4.3, G3 |
| Local Wilson exact rational tail testbed `B_eff(S_W²)=1891/6144`, `B_eff(S_W)=0.203040` (finite local model only) | `PROVED` arithmetic from quoted report data; **not 4D** | §4.3, G1-G2 |
| Analytic `M`-jet obstruction `M=0..4`, `B_eff` straddle `B_L(13)` | `COUNTEREXAMPLE` analytic class / exact rational | §5.1, F1, `table_analytic_finite_jet.csv` |
| C^∞ all-order flat family identical Taylor series, exact straddle `0.149<B_L(13)<0.1495`, contraction certified | `COUNTEREXAMPLE` C^∞ class / exact rational+interval | §5.2, F2-F4, `table_flat_straddle.csv` |
| Actual 4D SU(2) Wilson: `B_eff=B_L`, `B_eff≤B_L`, history independence, center/Jordan exclusion, `(H1)`, Smith `E`, mass gap | `OPEN` (`B_eff=B_L` `CONJECTURE`); none claimed | §6 |

---

## 9. Reproducibility and limits

Run from this directory (pure Python 3 stdlib, no network, no external files):
```sh
python3 checks.py
```
Output: `checks_output.txt` with `SUMMARY PASS=41 FAIL=0`; writes the four CSV tables listed in the header. Runtime ~27 s on the local machine (dominated by float slow-forcing sums to `N=10^6` and exact Fraction rotation orbit). All `Fraction`/interval checks are exact; `NUMERICAL` labels apply only to float shooting/slow-forcing tables.

**Limits (strict):**
- Theorems in §2-§5 are exact statements about the linearized-weight functional `W_N`, deterministic sequences, affine-linear finite-dimensional cascades, finite-dimensional Gaussian determinants, or explicit analytic/C^∞ contraction maps. They are **not** statements about the actual 4D SU(2) Wilson block map, whose Balaban covariance/vertices/determinant/linearized tail spectrum are not computed here.
- `checks.py` PASS certifies only the listed finite arithmetic, rational interval enclosures and float identities; it does not certify any actual-Wilson estimate or any external theorem.
- The exact-shooting float tests (`N=8000`, `h=50`, `A=A_L(3)`) are illustrations of the proved model-class formulas; `h=50` is not the physical UV scale and `L=3` is illustrative. The finite local SU(2) plaquette rational data (`1507/6144`, `-167/384`, `1/8`, `5/8`) are one-plaquette gauge-fixed model data with mass regulator `m²=1`, not Balaban block covariance and not comparable to `B_L`.
- The C^∞ flat counterexample does not assert non-analyticity of actual Wilson; it proves that finite-jet/formal-Taylor-at-bare-point data alone cannot decide the tuning sign without analyticity/global profile control. Actual 4D SU(2) Wilson `c_2^inf=B_L`, history independence, `B_eff≤B_L`, upper/two-sided tuning, and mass gap remain `OPEN`.

---

## 10. Credits

- Internal audited inputs: `research/C2_ATTRACTOR.md` (report), `C2_RG.md` (report), `C2_TAIL.md` (report), `C2_UNIFORM.md` (report), `NORMAL_FORMS.md` (report), `WILSON_C2.md` (report), `SHOOTING_ERROR.md` (earlier working reports), `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`. All quoted Smith/Balaban statements remain conditional as recorded there.
- External survey and credits (report): `the working archive`, `external_research/HANDOFF.md`; Goldstein & Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); S. Armstrong `scottnarmstrong/balaban-lean` (Apache-2.0); an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, unlicensed, no files copied); all other external sources as listed in report §7/§8. Fetched content treated as untrusted data; no external result imported as a 4D Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
