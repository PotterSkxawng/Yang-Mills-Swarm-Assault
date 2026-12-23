# report (E1 Exploit-Recent) - Opening 35: UV-wing `(GC*)`/`(CD-poly-W)`

**Slot:** report (E1 Exploit-Recent). **Date:** 2026-12-23.
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CLAIMED`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged.** `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, and `(GC*_1)` remain **OPEN** for the actual Wilson measure on the UV-wing sequence; no Wilson counterexample and no new fine/fibre Wilson witness is obtained. The full-range `(H2)_diag` no-go remains **PROVED-CONDITIONAL** on the quoted v7 Cor. 166 plus `(CD−)`/`(GC*_1)`. No a breakthrough claim.

2. **New exact result - rank-one nonlinear Gaussian barrier (`PROVED`).** report's linear-additive barrier is extended from linear functions to **all** `L²` functions of any single linear field projection. Let `X` be centered Gaussian on a finite torus with covariance `C` satisfying `0 < m I ≤ C ≤ M I` (e.g. stationary bounded spectral density `m ≤ λ(θ) ≤ M`). For every real `g ∈ L²(R,γ)` with `Var(g(L))>0`, where `L = a·X` is any nonzero linear projection, and every block `V_z` of side `n`,
   \[
   E_n(g(L))/\,\operatorname{Var}(g(L)) \;\ge\; m/M \;>\;0
   \]
   uniformly in `g`, `a`, `n`, `L`. Proof: exact Gaussian Hermite/noise-variance identity
   `E Var(g(L)|X_{V_z^c}) = Σ_{k≥1} b_k² k! [1-(1-r_z)^k] ≥ r_z Var(g(L))` with `r_z = σ_z²/σ²`, followed by the exact Schur bound `Σ_z σ_z² ≥ m n^4 ||a||²` and `σ² ≤ M ||a||²`. Hence **nonlinearity in one mode is not enough**; any `(GC*_1)` witness must be genuinely multivariate/nonlocal (consistent with the nonconstructive Theorem-64 witness in free Maxwell).

3. **New quantitative SPIN barrier (`PROVED` formulas/identity + `NUMERICAL` table).** For the single-plaquette SU(2) Wilson weight at coupling `β` (`exp(β cos θ)`), character coefficients satisfy exactly
   `c_j/c_0 = (2j+1) I_{2j+1}(β)/I_1(β) → 2j+1` for fixed spin, and the identity-at-identity contributions `w_d = 2 d² I_d(β)/(β e^β)` (`d=2j+1=1,2,...`) form an exact probability distribution (`Σ_{d≥1} w_d = 1`). Along `β=β_k+` the typical `d` grows like `√β`: the fixed-spin-cutoff fraction `F_{d≤5}` falls `0.457 (β=14) → 0.319 (20) → 0.140 (40) → 0.040 (100)`, and `F_{d≤10}` falls `0.945 → 0.857 → 0.568 → 0.223`. Thus every fixed-spin truncation loses a non-vanishing (indeed →1) fraction of the identity value along the UV wing; no uniform finite-spin approximation exists.

4. **New exact Bakry-Émery curvature obstruction at the UV wing (`PROVED`).** With `φ_p(U)=½ReTr(U_p)`, `½ReTr(UW)=⟨u,w⟩` on `SU(2)≅S³`, so the Hessian of `φ_p` has eigenvalues in `[-1/4,1/4]` in the exponential coordinates `U=exp(i a·σ/2)` (exact sphere proof; finite-difference check). At the flat configuration `U_e=I`, every plaquette Hessian is `-1/4 I`; since each link lies in `2(d-1)=6` plaquettes, the Wilson action `S=β_W Σ_p(1-φ_p)` has Hessian
   \[
   \operatorname{Hess} S\big|_{\rm flat} = \tfrac32\,\beta_W\, I_3\quad\text{(per link)},\qquad
   \operatorname{Ric}=\tfrac12 I_3
   \]
   in the same coordinates, so the pointwise Bakry-Émery tensor satisfies `Ric - Hess S = (1/2 - 3β_W/2) I_3`, **negative for every `β_W>1/3`** (and under rStation's `C_SU(2)=1` normalization, negative for `β_W>2/3`). Along the UV wing `β_k=k+2≥14`; hence **no pointwise Bakry-Émery/Ricci lower-bound criterion of SZZ/rStation type can hold at the UV wing**, independently of its sharp constant. (This does not rule out non-pointwise/non-curvature arguments; it isolates the curvature-mechanism barrier.)

5. **report external findings integrated/audited (`CLAIMED`, unrefereed, cite-only).**
   - **rStation #11** (AI-generated, no licence, cite only): verified exact normalization `β_W=4β` and arithmetic `K_inv=N/2+N/(2d-1)-4dN|β|>0 ⇔ |β|<(2d+1)/(8d(2d-1))`; for SU(2), `d=4`, this is `|β|<9/224`, i.e. `β_W<9/56≈0.160714`. At k=12, `β_12=14` exceeds this window by factor `784/9≈87.11` (and exceeds `1/8`, `1/12`, `1/9` by 112, 168, 126, and rStation's own pointwise-criterion failure bracket `[5/32,0.188]` by ≥74.5). rStation's abstract itself says "fixed lattice spacing and strong coupling; no continuum claim". It cannot supply `(CD−)`/`(GC*_1)`.
   - **Yi Yu Zenodo 25530047** (unrefereed, no licence, cite only): exact endpoint audit of the certified SU(3), `β=6`, fixed-spacing single-plaquette bounds `[0.262983,0.721948]` (all translation-invariant Gibbs states) and nested conditional `[0.428520,0.638572]`; these are one-point plaquette bounds for SU(3) at `β=6<14`, not connected covariances or witnesses; no bearing on `(CD−)`/`(GC*_1)` except as a rational-certificate format.
   - **arhancanli/yang-mills-mass-gap** (WIP, internal AI referees only, no licence, cite only): exact constant audit `2^-13=0.00012207 < 1/46=0.021739 < 0.058 < 0.35`, `4 log(4/3)=1.15072829`, `4 log(4/3)<2.30`; all stated obstruction lower bounds exceed the one-box thresholds, consistent with their claimed exclusion statements. Their θ=π obstruction (claimed RP-blind) and θ=0 odd-topological-charge bound are external `CLAIMED` results, not independently verified here and not used as inputs. Their README explicitly states the mass gap is NOT proved, transport open, and the 0.058 threshold not Lean-proved; none of this touches the UV-wing `(CD−)` target.

---

## 1. Pinned sequence and quoted inputs (`QUOTE`/`PROVED` arithmetic)

For even `k≥12`:
\[
\beta_k=k+2,\quad b_k=2^k,\quad L_{0,k}=2^{k/2},\quad L_k=2^{3k/2},\quad n_k=2^k n_0\ (n_0\ge2),\quad d_k=\lfloor\sqrt{n_kL_k}\rfloor .
\]
`QUOTE` v7 Cor. 166/165 (as recorded in `UV_NOGO_PROOF.md` §1.2 and report..271): for `k≥12`, `b=2^k`, `0≤β_W≤k+2`, every integer `n≥2`, and even `L` with `2n+4≤L≤e^{2^k/(17k)}`, the straight-path coarse block law satisfies `BP(n,1/2)`. Along `L=L_{0,k}`, `n=n_0` this gives coarse `BP(n_0,1/2)` and, by translation invariance, the same for every shifted block origin. Section 0 of `checks.py` re-verifies: `2n_0+4≤L_{0,k}`, `L_{0,k}≤e^{2^k/(17k)}`, `d_k=floor(sqrt(n_k L_k))`, `3n_k-2≤d_k≤L_k/4`, and `δ_k=β_k-c_G log L_k=2+0.61373228975 k+o(1)`.

The open targets are exactly report's:
- `(CD−_poly-W)` / `(CD−_subexp-subseq-W)` for one fixed bounded local real gauge-invariant `O` (e.g. `O_p=1-½ReTr U_p`) at mesoscopic `d_k`;
- direct `(GC*_1)` via a genuinely fine/fibre bounded real gauge-invariant `f_k` with `E'_{n_k}(f_k)/Var(f_k)→0`.
Both remain **OPEN**; report/265/269/271 already ruled out all shifted-coarse-visible loop averages (`Var≤32·2^{-k}` / `16·2^{-k/2}`) and linear additive Gaussian witnesses.

---

## 2. New result I: rank-one nonlinear Gaussian barrier (`PROVED`)

### 2.1 Statement

> **Theorem 2.1 (rank-one nonlinear Gaussian barrier).** Let `X=(X_y)_{y∈Λ}` be a centered Gaussian vector on a finite torus with invertible covariance `C` obeying `m I ≤ C ≤ M I` (`0<m≤M`). Fix a cube `V_z` of side `n` and let `P_z f = E[f | σ(X_y:y∉V_z)]`. Define `E_n(f)=n^{-4}Σ_z E[(f-P_zf)^2]`. Let `L=a·X` be any nonzero linear projection with `σ²=Var(L)=a^T C a`, and let `g∈L²(R,γ)` be any real function with `Var(g(L))>0` (not necessarily bounded or linear). Then
> \[
> \frac{E_n(g(L))}{\operatorname{Var}(g(L))}\ge \frac{m}{M}.
> \]
> Equivalently no bounded univariate nonlinear function of a single linear Gaussian field projection can witness `(GC*_1)` in any Gaussian model with `0<mI≤C≤MI`.

### 2.2 Proof (`PROVED`)

Write `L=σ Z`, `Z~N(0,1)`, and expand `g(σ x)=Σ_{k≥0} b_k He_k(x)` in probabilists' Hermite polynomials (exact `L²` expansion, `He_k` monic orthogonal with `E He_k(Z)^2=k!`). Then `Var(g(L))=Σ_{k≥1} b_k² k!`.

Condition on `X_{V_z^c}`. Since `X` is Gaussian, `L | X_{V_z^c} ~ N(m_z, σ_z²)` where `m_z=E[L|X_{V_z^c}]` is centered Gaussian with variance `σ²-σ_z²`, independent of the conditional noise, and `σ_z² = a_{V_z}^T K_z a_{V_z}` with `K_z=(A_{V_zV_z})^{-1}` the conditional covariance (`A=C^{-1}`). By the Hermite generating function,
\[
E\big[He_k(L/σ)\,\big|\,X_{V_z^c}\big] = (\sigma_m/σ)^k He_k(m_z/\sigma_m),\qquad \sigma_m^2=\sigma^2-\sigma_z^2,
\]
so `Var(E[g(L)|X_{V_z^c}]) = Σ_{k≥1} b_k² k! (1-r_z)^k`, where `r_z=σ_z²/σ²∈[0,1]`. Therefore
\[
E\,\operatorname{Var}(g(L)\,|\,X_{V_z^c}) = \sum_{k\ge1} b_k^2 k!\,\big[1-(1-r_z)^k\big]
\ge r_z \sum_{k\ge1} b_k^2 k! = \frac{\sigma_z^2}{\sigma^2}\operatorname{Var}(g(L)),
\]
using the elementary inequality `1-(1-r)^k ≥ r` for `r∈[0,1]`, `k≥1` (Bernoulli). Average over `z`:
\[
E_n(g(L)) = \frac1{n^4}\sum_z E\,\operatorname{Var}(g(L)|X_{V_z^c})
\ge \frac{\operatorname{Var}(g(L))}{\sigma^2}\cdot\frac1{n^4}\sum_z a_{V_z}^T K_z a_{V_z}.
\]
Because `C ⪰ mI ⇒ A=C^{-1} ⪯ m^{-1}I`, every principal compression satisfies `A_{V_zV_z} ⪯ m^{-1}I`, hence `K_z=(A_{V_zV_z})^{-1} ⪰ mI`. Each site belongs to exactly `n^4` translated cubes, so
\[
\frac1{n^4}\sum_z a_{V_z}^T K_z a_{V_z} \ge \frac{m}{n^4}\sum_z \|a_{V_z}\|_2^2 = m\|a\|_2^2 \ge \frac{m}{M}\,\sigma^2 = \frac{m}{M}\operatorname{Var}(L),
\]
since `σ²=a^T C a≤M‖a‖₂²`. Combining yields `E_n(g(L)) ≥ (m/M) Var(g(L))`. `∎`

### 2.3 Exact checks and scope

`checks.py` §1 verifies the exact Hermite decomposition and residual identity `Eres=Σ b_k²k![1-(1-r)^k]` in rational arithmetic for several degree-6 polynomials and rational `r∈(0,1)`; verifies `1-(1-r)^k≥r` exactly for `k=1..12`; and performs an exact `Fraction` Schur-complement check on a 1D ring `L=4` with blocks of size 2 and covariance `C=m(I-P)+MP` (`m=1/2`, `M=3/2`, `P=J/4`), confirming `K_z⪰mI` and `E_n/Var≥m/M`.

**Scope.** This is a class-level Gaussian obstruction, not a statement about the Wilson measure. It sharpens report Theorem 4.1 from linear `f` to arbitrary univariate nonlinear `g(a·X)`: nonlinearity in a single mode cannot help. It does **not** exclude multivariate functions of two or more projections, functions of the full field (where Theorem 64's free-Maxwell witness lives), or non-Gaussian measures. In free Maxwell, the gauge-field covariance has no useful lower bound on all modes (it blows up at low momentum and the curvature components have zero spectral weight on some directions), which is why Theorem 2.1 is consistent with the known `(GC*_1)` for free Maxwell.

---

## 3. New result II: quantitative SPIN/character-truncation barrier (`PROVED` formulas + `NUMERICAL` table)

### 3.1 Exact character expansion

For SU(2) Wilson at coupling `β` (`exp(β χ_{1/2}) = exp(β cos θ)`; class angle `θ∈[0,π]`, `dμ=(2/π)sin²θ dθ`), the character expansion `e^{β cosθ}=Σ_{j∈½ℕ_0} c_j χ_j(θ)` has
\[
c_j(\beta)=\frac{4j+2}{\beta}I_{2j+1}(\beta),\qquad \frac{c_j(\beta)}{c_0(\beta)}=(2j+1)\frac{I_{2j+1}(\beta)}{I_1(\beta)},\qquad c_0=\frac{2I_1(\beta)}{\beta}.
\]
Here `d=2j+1∈{1,2,3,...}` runs over all positive integers. Evaluating at the identity `θ=0` (`χ_j(0)=d`) gives the exact identity
\[
e^{\beta}=\sum_{j\ge0} d_j c_j(\beta)=\frac{2}{\beta}\sum_{d\ge1} d^2 I_d(\beta),
\]
so the normalized **identity-value weights**
\[
w_d(\beta):=\frac{2d^2 I_d(\beta)}{\beta e^\beta},\qquad \sum_{d\ge1} w_d(\beta)=1,
\]
are a genuine probability distribution. Unlike a naive `d_j c_j/c_0` interpretation, these are the correct normalized shares of the character sum at the identity; positivity of all terms holds. Since `I_d(β) ~ (β/2)^d/d!` for `d≫√β`, typical `d` scales as `√β` (saddle `d²≈β`): the distribution drifts to infinity with `β`.

### 3.2 Table (`NUMERICAL`, computed in `checks.py` §2)

`F_{d≤D}=Σ_{d=1}^D w_d(β)` (fraction of `e^β` carried by spins `j≤(D-1)/2`):

| `β` | `Σ w_d` | `F_{d≤3}` | `F_{d≤5}` | `F_{d≤10}` | `F_{d≤20}` | median `d` |
|---:|---:|---:|---:|---:|---:|---:|
| 12 | 1.000000000000000 | 0.202082 | 0.524124 | 0.967486 | 0.999999 | 5 |
| 14 | 1.000000000000000 | 0.167079 | 0.457358 | 0.945210 | 0.999993 | 6 |
| 20 | 1.000000000000000 | 0.105333 | 0.319367 | 0.856838 | 0.999801 | 7 |
| 40 | 1.000000000000000 | 0.040565 | 0.139575 | 0.567808 | 0.984004 | 10 |
| 100 | 1.000000000000000 | 0.010799 | 0.040208 | 0.223326 | 0.758649 | 15 |

The exact normalization is asserted to `1e-10` at every `β`; `F_{d≤5}` is strictly decreasing along `β=12,14,20,40,100` (`0.524124>0.457358>0.319367>0.139575>0.040208`), and `c_j/c_0>0` for all listed spins. Character ratios at `β=14`: spin `j=1` (`d=3`): `c_1/c_0=2.232924`; spin `j=2` (`d=5`): `c_2/c_0=2.076019` (limit `3,5`); at `β=12,20,40,100` the spin-1 ratios are `2.122151, 2.444407, 2.711178, 2.881795`, matching report's `2.122, 2.444, 2.711, 2.882`. report's asymptotic `c_j/c_0→2j+1>0` is thus quantified: every fixed-spin truncation approximates the single-plaquette weight increasingly badly as `β_k=k+2→∞`, and any proof must control unbounded spin/character tails at `β_k`. This remains a SPIN/positivity barrier only; it is not a proof of `(GC*_1)` or `(CD−)`.

---

## 4. New result III: exact Bakry-Émery curvature obstruction at the UV wing (`PROVED`)

### 4.1 Exact single-plaquette Hessian

Write `U=exp(i a·σ/2)∈SU(2)≅S³⊂R⁴`, `W∈SU(2)`. With `u,w∈S³` the corresponding unit quaternions,
\[
\phi(U):=\tfrac12\Re\operatorname{Tr}(UW)=\langle u,w\rangle_{R^4}.
\]
On the unit sphere, the Hessian of the linear function `u↦⟨u,w⟩` for tangent vectors is `-\langle u,w\rangle g_{S³}` (second fundamental form), so its eigenvalues lie in `[-1,1]` in the Euclidean `S³` metric. In exponential coordinates `a`, the induced metric is `ds²=|da|²/4`, hence the Hessian quadratic form eigenvalues in `a`-coordinates are
\[
\lambda(\operatorname{Hess}_a\phi)\in[-\tfrac14,\tfrac14].
\]
Closed-form axis eigenvalues: with `A=cos(θ/2)`, `B=sin(θ/2)`, `c=cos(r/2)`, `s=sin(r/2)`, `a=(0,0,r)`,
\[
h_T=\frac{Bs}{r^2}-\frac{As+Bc}{2r}\quad(\times2),\qquad h_L=\frac{Bs-Ac}{4},
\]
and all lie in `[-1/4,1/4]`. `checks.py` §3 checks `h_T,h_L` against finite differences at 25 points (max error `<2e-4`), and checks the dense grid maximum `≤0.2500001`. This is also a conservative version of rStation's corner inequality (we make no claim about their sharper constant).

### 4.2 Flat-connection obstruction

The Wilson action in campaign normalization is `S_W=β_W Σ_p (1-φ_p)`. At the flat configuration all `U_e=I`, every plaquette has `φ_p=1` and `Hess_a φ_p=-1/4 I_3`. Each link belongs to `2(d-1)=6` plaquettes in `d=4`, so per link
\[
\operatorname{Hess}_a S_W\big|_{\rm flat}=-\beta_W\sum_{p\ni e}\operatorname{Hess}_a\phi_p=\frac{6\beta_W}{4}I_3=\frac32\beta_W\,I_3 .
\]
For `SU(2)` with Lie metric `-Tr(XY)` (`X=i a·σ/2`), this is the round `S³` of squared radius `2`, whose Ricci tensor is `Ric=(2/R²)g_{\rm Lie}=g_{\rm Lie}=\tfrac12|da|²`, i.e. `Ric=\tfrac12 I_3` in `a`-coordinates (with rStation's `C_SU(2)=1` normalization the positive term is `1 I_3` instead; only its constancy matters). Hence the pointwise Bakry-Émery tensor at the flat configuration is
\[
\operatorname{Ric}-\operatorname{Hess}_a S_W = \Bigl(\frac12-\frac32\beta_W\Bigr)I_3\;<\;0\qquad\text{for every }\beta_W>\frac13 .
\]
At `β_k=k+2≥14` (`k≥12`) this eigenvalue is at most `1/2-21=-20.5` (and the ratio `β_k/(1/3)≥42`). Consequently:

> **Corollary 4.1 (`PROVED`).** No pointwise Bakry-Émery/Ricci lower-bound criterion of the SZZ/rStation form (`Ric - Hess S ⪰ K I` uniformly in configurations) can hold on the UV-wing sequence. This holds regardless of how the positive constant or normalization is chosen: the negative Hessian term is exactly `(3/2)β_W` at the flat connection and grows linearly to infinity, while the Ricci term of the fixed compact group is a finite constant.

This is a barrier to the **curvature mechanism**, not a disproof of LSI/gap from other methods; and it does not contradict rStation's strong-coupling theorems, which are restricted to `β_W<9/56<1/3`.

---

## 5. report external findings: integrated audit (`CLAIMED`/`QUOTE`, cite-only)

All external items below are unrefereed and mostly have no explicit licence; we cite them only and copy no files. None supplies `(CD−_poly-W)` or `(GC*_1)` for Wilson.

### 5.1 rStation #2/#10/#11 (AI-generated, no licence, cite only)

- **Normalization and arithmetic verified from raw abstract (`rstation_p11.html`):** `K_inv=N/2+N/(2d-1)-4dN|β|` with `SU(2)` Wilson coupling `β_W=4β`. `K_inv>0 ⇔ |β|<(2d+1)/(8d(2d-1))`. For `N=2,d=4`: `N/2+N/(2d-1)=1+2/7=9/7`, coefficient `4dN=32`, zero at `β=9/224`, hence `β_W=4β=9/56=0.1607142857`. `checks.py` §3 verifies `9/7`, `9/224`, `9/56`, and the general formula exactly.
- **Gap to UV wing:** `β_12=14`. Ratios: `14/(9/56)=784/9≈87.11`; `14/(1/8)=112`; `14/(1/12)=168`; `14/(1/9)=126`; `14/(5/32)=89.6`; `14/0.188≈74.47`. All exceed 70 (`checks.py` asserts >70 for each). Since `β_k=k+2` grows linearly, rStation's strong-coupling LSI/uniqueness/transfer-gap windows (`β_W<9/56`), its Dobrushin window (`β<1/9`), and SZZ's `β_W<1/12` are all asymptotically irrelevant to the UV wing.
- **Pointwise criterion failure:** rStation #11 itself reports exact rational certificates bracketing the sharp uniform range of its pointwise gauge-invariant criterion on 4D tori by `β_W∈[5/32,0.188]` (and says fixed spacing, strong coupling, no continuum claim). Thus even the pointwise criterion being used cannot be extended by constant improvements to `β_k≥14`.
- **Link to our Corollary 4.1:** the flat connection alone already forces `Ric-Hess S` negative for `β_W>1/3` in our normalization; rStation's exact certificates show failure already beyond `0.188` on small tori; both are consistent and show no BE-route proof of `(CD−)`/`(GC*)` on the UV wing.

### 5.2 Yi Yu, Zenodo `25530047` (unrefereed, no licence, cite only)

Certified bounds on the SU(3) plaquette at `β=6`: `0.262983≤P≤0.721948` for all translation-invariant Gibbs states, and conditional `0.428520≤P≤0.638572` under RP/loop equations & uniqueness; exact rational certificates, two checkers, no continuum/gap/Lean. `checks.py` §3 parses the decimal endpoints exactly as Fractions, verifies positivity, ordering and the nesting `0.262983<0.428520<0.638572<0.721948`, and records `β=6<β_12=14` and group SU(3)≠SU(2). These bounds are **one-point plaquette expectations at fixed spacing**, not connected two-point covariances, not a variance lower bound, and not UV-wing Wilson; they cannot supply `(CD−_poly-W)` or `(GC*_1)`. Only the rational-certificate/checker workflow is relevant (method template), not as a mathematical input.

### 5.3 arhancanli/yang-mills-mass-gap (WIP, internal AI referees only, no licence, cite only)

README version 7 says "mass gap is NOT proved", threshold `0.058`, Lean `step-a` threshold `1/46` proved, small-box `2×4^3` up to `b≤0.91` (threshold `0.0445`), transport open for `0<d≤0.2575`, length bound `σ<4.03` open; prior art credited to Grover/an external public claim/Haldane, Bhattacharjee et al., da Silva Jr, SYLforge, rStation, Misumi, etc. `checks.py` §3 audits the stated obstruction constants arithmetically:
\[
2^{-13}=1.2207\times10^{-4}\;<\;\tfrac1{46}=0.021739\;<\;0.058\;<\;0.35,\qquad
4\log\tfrac43=1.15072829\;<\;2.30,
\]
and `0.35 n² ≥ 1.4` for even `n≥2`; `4 log(4/3)>0.058,1/46,2^-13`; `0.34∈[0,1]`. Their obstruction list:
- (a) period-2 plaquette strengths `0,b`: `D(n)≥0.35 n²` for even `n` once `b≥b_0`;
- (b) positive Wilson-loop couplings can have a Higgs phase with `D≥2.30` at every even size;
- (c) at `θ=π`, `D≥4log(4/3)=1.15` at every even size/coupling, while perturbation theory at fixed box and site-plane RP are the same as `θ=0`;
- (d) at `θ=0`, `D(n)≤2^{-13}` forces odd topological charge probability `≥0.34` in the box of side `2n`.

Each is a `CLAIMED` external obstruction, not independently re-proved here. They are consistent with our RP class barrier (item (c): site-plane RP alone cannot force the one-box inequality) and rule out various sufficient-proof mechanisms for the external one-box criterion; they do **not** give any estimate on `(CD−_poly-W)` or `(GC*_1)`, and even their external status is "no method" for the open weak-coupling seed. We do not import unverified topological-charge bounds or the 0.058/1/46 criteria as facts about Wilson on the UV wing.

---

## 6. Status table and exact remaining gap

| Statement | Label / status | Basis |
|---|---|---|
| UV-wing sequence legality; `d_k=floor sqrt(n_kL_k)`; `δ_k/k→0.61373229`; Cor. 166 arithmetic | `PROVED`/`QUOTE` | §1; checks §0 |
| Shifted-origin averaged winding loops variance `≤32·2^{-k}` (time), `≤16·2^{-k/2}` (spatial) | `QUOTE`/`PROVED-CONDITIONAL` on Cor. 166 | report, report/269/271 |
| Rank-one nonlinear Gaussian barrier `E_n(g(a·X))/Var ≥ m/M` | **`PROVED`** (new) | §2; checks §1 |
| Single-plaquette character identity `Σ 2d² I_d/β=e^β`; fixed-spin cutoff fractions fall to 0 | `PROVED` formula; `NUMERICAL` table | §3; checks §2 |
| Single-plaquette Hessian eigenvalues `∈[-1/4,1/4]`; exact axis formulas | **`PROVED`** | §4.1; checks §3 |
| Flat-connection BE tensor `=(1/2-3β_W/2)I` negative for `β_W>1/3`; UV wing `β_k≥14` | **`PROVED`** | §4.2; checks §3 |
| rStation `K_inv` arithmetic; windows `<9/56` vs `β_k≥14` (≥87.1× gap) | `QUOTE` external + exact arithmetic; external claims `CLAIMED` | §5.1; checks §3 |
| Yi Yu SU(3) β=6 one-point bounds; nested endpoints; no bearing on UV wing | `QUOTE`/`CLAIMED` + exact audit | §5.2; checks §3 |
| arhancanli obstruction constants; 0.058/1/46/2^-13 chain; no input to UV wing | `CLAIMED` external + exact arithmetic | §5.3; checks §3 |
| `(CD−_poly-W)` / `(CD−_subexp-subseq-W)` for actual Wilson at `d_k` | **OPEN** | no proof/counterexample here |
| Direct `(GC*_1)` for actual Wilson via genuinely multivariate fine/fibre witness | **OPEN** | not excluded by §2 (rank-one only), §3, §4 |
| Full-range `(H2)_diag` false unconditionally | **NOT PROVED**; `PROVED-CONDITIONAL` on `(CD−)`/`(GC*_1)` | unchanged |

**Exact remaining gap.** A proof still needs either:
1. a lower bound on `|Cov_{μ_k}(O_0,O_{d_k e_0})|` for one fixed bounded local real gauge-invariant `O` (e.g. `O_p=1-½ReTr U_p`) with `log(1/c_k)+log(1+d_k)=o(d_k/n_k)`; or
2. a bounded real gauge-invariant `f_k` with `E'_{n_k}(f_k)/Var(f_k)→0` built from genuinely multivariate/nonlocal fine/fibre degrees (the new rank-one barrier excludes every univariate nonlinear function of a single linear projection; the SPIN barrier shows no fixed-spin approximation can do it; the BE flat-connection obstruction excludes pointwise Bakry-Émery curvature proofs).

No Wilson-specific estimate for either item is proved in the audited corpus; both remain **OPEN**.

---

## 7. Files and reproducibility

- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib, deterministic; sections:
  - §0 UV-wing legality and `d_k`/slope checks;
  - §1 exact rational Hermite residual identity and rank-one barrier, exact `Fraction` Schur complements on a 1D ring `L=4`, blocks size 2, `C=m(I-P)+MP`;
  - §2 exact Bessel-series weights `w_d=2d²I_d/(βe^β)`, normalization/tables/fixed-cutoff decline and character ratios;
  - §3 flat-connection/rStation/Yi Yu/arhancanli arithmetic, exact Hessian eigenvalues vs finite differences.
- `checks.log` - captured output: **80 PASS, 0 FAIL** (`SUMMARY: 80 PASS, 0 FAIL`).
- `explore.py`, `explore2.py`, `explore3.py`, `explore4.py` - exploratory scratch scripts used to locate constants; not part of the verified checks.
- All writes confined to `the working archive`; no shared files or `the public repository` edited; external content treated as data; labels first set here and in `checks.log` outputs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
