# report - B1 Breach-Direct, Opening 35: UV-wing `(GC*)`/`(CD-poly-W)`

**Slot:** report (B1 Breach-Direct) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CLAIMED`, `OPEN`.

---

## 0. Verdict

1. **No unconditional proof of `(GC*_1)` / `(CD−_poly-W)` for actual 4D SU(2) Wilson is obtained.** The UV-wing input remains **OPEN**; the full-range `(H2)_diag` no-go therefore remains `PROVED-CONDITIONAL` on `(GC*)`/`(CD−)`. No a candidate result upgrade. This report does not overclaim toy/Gaussian/adjacent-dimension results.
2. **New exact barrier (`PROVED` given `QUOTE` Cor. 166): a coarse-oscillation variance bound** that strictly extends the report averaged-winding-loop obstruction to *all* bounded coarse-visible local observables averaged over coordinate subtori with bounded-density weights, to arbitrary affine coset combinations, and to bounded Lipschitz functions of finitely many such averages.
3. **A new fine/fibre necessity dichotomy:** any BP-failing witness with nonvanishing variance must carry either (a) nonvanishing coarse conditional-projection cube-oscillation budget, or (b) an essential fibre component `(I-Q)f_k` invisible to the straight-path coarse variables. Coarse-visible averaged local observables are ruled out by the master bound.
4. **Explicit witness beyond averaged winding loops exists in the abelian linear-Gaussian (U(1)/Cartan) testbed:** the low-momentum linear field-strength plane wave has `E_n/Var = O(n²/L²) -> 0`. This is exactly the route that fails for SU(2): **first-chaos gauge-invariant linear functionals of SU(2) links are identically zero (`PROVED` algebra)**; and in a Gaussian second-chaos testbed, the optimized `E_n/Var` over *all* real linear combinations of local quadratic `O_x = phi_x^2 - E phi_x^2` is numerically bounded away from `0` (`NUMERICAL`, min ≈ 0.021-0.024 for `m²=0.01`, stable in `L`), quantifying the contact-term obstruction. The nonconstructive free-field BP witness must be nonlocal and/or higher chaos.
5. **Barriers verified/proved:** reflection positivity (exact polynomial-covariance RP spectral measure `Cov(d)=2/((d+1)(d+2))`; RP is one-sided), SPIN/character expansion (β_k ≥ 14 far outside every strong-coupling radius; exact negative 6j `{1/2 1/2 1;1 1 1/2} = -1/3`, 180/363 nonzero negative in twice-spins `1..4`), random-walk (exact `SU(2)` holonomy `-I` four-cycle cancellation), linear-Gaussian/contact (above), Balaban/UV-RG (quoted prior obstructions).
6. **report integration:** all verified external sources (Clay/KITP, an external public claim Oct package, Alpoge-Sussman, Shoal #8/#11, rStation #2/#4/#10/#11/#19/#20, Yi Yu Zenodo 25530047, arhancanli, Francescato, Goldstein-Guevara, Misumi, Shen, Piazza-Shen, Nissim, etc.) were checked for applicability; **none closes `(GC*)`, `(CD−)`, or any `E/H1/H2/P` input for the UV-wing sequence.** Details and required credit lines in §5.

---

## 1. Pinned sequence and quoted inputs

Work on `Λ_L=(Z/LZ)^4`, SU(2) Wilson measure with `β_W=4/g²`, `S(U)=Σ_p[1-½ReTr U_p]`. Fix `n_0≥2`, even `k≥12`:
\[
\beta_k=k+2,\quad L_{0,k}=2^{k/2},\quad b_k=2^k,\quad L_k=b_kL_{0,k}=2^{3k/2},\quad n_k=b_kn_0=2^kn_0,\quad \mu_k=\mu_{\Lambda_{L_k},\beta_k}^{\rm Wilson}.
\tag{1.1}
\]
Then `δ_k:=β_k-c_G\log L_k = 2 + (1 - (3/2)c_G\log2)k = 2 + 0.613732289750... k -> +∞`, `c_G=11/(3π²)`.

**Quoted inputs (`QUOTE`):**
- **Cor. 166 (v7 p. 87, as pinned in `UV_H2_NOGO` §1.1 and `CD_POLY_PROOF` §1.2):** for `k≥12`, `b=2^k`, `0≤β_W≤k+2`, `n≥2`, even `L` with `2n+4≤L≤e^{2^k/(17k)}`, the straight-path block-variable law of the SU(2) Wilson measure on `Λ_{bL}` satisfies `BP(n,1/2)`.
- **`BP(n,ϖ)`:** `ϖ Var_μ(f) ≤ E_n(f):= n^{-4} Σ_{x∈X} μ((f-P_xf)^2)` for all real gauge-invariant `f`, where `P_x=E[·|outside cube V_x]`.
- Cor. 102 composes `(H1)` with split inequalities; full-range `(H2)_diag` + Cor. 166 + `(GC*_1)` gives the contradiction of earlier working reports/report (`PROVED-CONDITIONAL`).
- report: the two averaged winding loops `\bar W_{0,k}` (temporal, transverse average) and `\bar W_{1,k}` (spatial winding at time 0) have `Var ≤ 8n_0²2^{-k}` and `≤ 8n_0 2^{-k/2}`; hence the report averaged winding-loop route is false.

For every even `k≥12`, `2n_0+4≤L_{0,k}` for all sufficiently large even `k` (at `n_0=2` already `k=12`), `L_{0,k}` even, `L_{0,k}≤e^{2^k/(17k)}` (verified at `k=12,20,40,100,200` in `checks.log` §A). Thus Cor. 166 gives `BP_{\mu^c_k}(n_0,1/2)` on the coarse block law `μ^c_k=(c_k)_*μ_k`.

---

## 2. New Theorem A - Coarse-oscillation master bound and extensions

### 2.1 Master bound (`PROVED` from `QUOTE` Cor. 166)

For a real bounded function `f` of the coarse block variables on `Λ_{L0}` (`L0:=L_{0,k}`) define the cube oscillation
\[
\mathrm{osc}_x(f):=\sup\{|f(U)-f(U')|:\ U,U'\text{ agree outside the coarse cube }V_x\},\qquad x\in\Lambda_{L0}.
\]
Since `Var(f|outside V_x)≤osc_x(f)^2/4` (Popoviciu) and `BP(n0,1/2)` gives `Var_{\mu^c}(f)≤2E^c_{n0}(f)`,
\[
\boxed{\ \mathrm{Var}_{\mu^c}(f)\ \le\ \frac{1}{2n_0^4}\sum_{x\in\Lambda_{L0}}\mathrm{osc}_x(f)^2\ } \tag{2.1}
\]
for every bounded coarse gauge-invariant `f`. Equivalently, every coarse-visible fine pullback `f∘c_k` has the same bound (`PROVED`).

### 2.2 Corollaries (`PROVED` given `QUOTE` Cor. 166)

**(i) Winding loops recovered.** For `F_0^c` (coarse temporal winding average), every coarse cube affects `n_0^3` loops with range ≤4, so `osc≤4n_0^3/L_0^3` for all `L_0^4` cubes; (2.1) gives `Var≤8n_0²/L_0²=8n_0²2^{-k}`. For `F_1^c` (fixed-time spatial winding average), only `n_0L_0^3` cubes meet time 0, each affecting `n_0²` loops, `osc≤4n_0²/L_0²`; (2.1) gives `Var≤8n_0/L_0=8n_0 2^{-k/2}`. This exactly reproduces report Theorem 2.4 from one static inequality.

**(ii) All bounded local observables averaged over coordinate subtori.** Let `Φ` be any bounded gauge-invariant function of the coarse links at one coarse site (or fixed finite stencil), `|Φ|≤M`, and for `d'∈{1,2,3,4}` let
\[
\bar\Phi_{d'}:=\frac{1}{L_0^{d'}}\sum_{s\in S_{d'}}\Phi_s,
\]
where `S_{d'}` is a `d'`-dimensional coordinate sub-torus of `Λ_{L0}^4` (or any translate). At most `n_0^{d'}` terms meet a cube `V_x`; hence `osc_x≤2M n_0^{d'}/L_0^{d'}` for the `n_0^{4-d'}L_0^{d'}` intersecting cubes, and (2.1) yields
\[
\mathrm{Var}_{\mu^c}(\bar\Phi_{d'})\ \le\ 2M^2\Bigl(\frac{n_0}{L_0}\Bigr)^{d'}=2M^2\Bigl(\frac{n_0}{2^{k/2}}\Bigr)^{d'}\longrightarrow0. \tag{2.2}
\]
This includes `d'=4` (full torus average), `d'=3` (fixed-time spatial average / slab), `d'=2,1` (line/plane averages), and arbitrary bounded-density weights `w_s` with `0≤w_s≤C/L_0^{d'}` and `Σ w_s=1` (same oscillation bound). Exact cube/intersection counts were enumerated at `(L_0,n_0)=(8,2)` (`checks.log` §B: `64/256/1024/4096` cubes, max `2/4/8/16` sites per cube). This strictly goes beyond averaged winding loops.

**(iii) Affine coset combinations and bounded Lipschitz functions.** Let `g_r` (`r∈{0,...,b-1}^s`, `s=3` temporal or `s=2` spatial) be the sublattice translates of the coarse pullback average (`g_0=F^c∘c_k`). Translation invariance gives equal variances `V=Var(g_r)≤8n_0²2^{-k}` (temporal) or `≤8n_0 2^{-k/2}` (spatial), and `Cov(g_r,g_s)≤V`. Hence for any real coefficients `c_r` (with `Σc_r` unrestricted):
\[
\mathrm{Var}_{\mu_k}\Bigl(\sum_r c_rg_r\Bigr)\le\Bigl(\sum_r|c_r|\Bigr)^2V. \tag{2.3}
\]
Consequences: any convex (or signed, total-variation-normalized) coset weighting has `Var≤V -> 0`; any `ℓ1`-bounded combination with `Σ|c_r|≤C` decays; coefficients of growth `2^{ak}` decay temporally if `a<1/2`, spatially if `a<1/4`. More generally, if `G=(g^{(1)},...,g^{(m)})` is any finite vector of such coset averages or coarse local averages with component oscillation `R_x`, then for every function `Φ:[-2,2]^m→R` bounded and `L`-Lipschitz in `ℓ∞`, `osc_x(Φ(G))≤L max_j R_x^{(j)}`, so (2.1) still forces `Var(Φ(G))->0`; e.g. products `g_1g_2`, `|g|`, smooth nonlinear combinations.

**Sharp boundary (`PROVED` limitation).** (2.3) does not kill arbitrary `ℓ2`-normalized Fourier modes across cosets: for `c_r=b^{-s/2}e^{iθ·r}`, `Σ|c_r|=b^{s/2}=2^{sk/2}` (temporal `a=3/2`, spatial `a=1`), and the Cauchy-Schwarz bound is huge. This is the precise boundary where a fine/fibre witness could live.

### 2.3 Fine/fibre necessity dichotomy (`PROVED`, elementary)

Let `Qf:=E_μ[f|c_k]` be the coarse straight-path conditional projection and `f=Qf+h`, `Qh=0`. Since `Var(f)=Var(Qf)+Var(h)`:
- If `Var(Qf_k)->0`, the variance is asymptotically pure fibre (`h_k`); any BP witness with `Var(f_k)≥c>0` must have `liminf Var(h_k)≥c`.
- If `limsup Var(Qf_k)>0`, then the coarse projection must have nonvanishing oscillation budget `limsup (2n_0^4)^{-1}Σ_x osc_x(Qf_k)^2 ≥ limsup Var(Qf_k)>0` (contrapositive of (2.1)); in particular it cannot belong to the coarse-visible averaged-local classes of §2.2(ii).
Thus a genuine witness beyond averaged winding loops must use fine/fibre fluctuations not determined by coarse straight-path variables, or non-averaged coarse oscillations. This isolates the exact open object; it does not itself construct a Wilson witness.

---

## 3. Linear-Gaussian, second-chaos, RP, SPIN, random-walk barriers

### 3.1 Explicit abelian linear-Gaussian witness, and the SU(2) first-chaos barrier

In the noncompact abelian Gaussian model (U(1)/a Cartan direction), `F=dA` is itself gauge-invariant and linear in `A`; a lowest Fourier plane-wave test `f=Σ a_p F_p` with `a_p` at momentum `k=2π/L` has (standard Dirichlet-cube Poincaré estimate, `QUOTE U1_FAILURE_THEOREM` Thm 2)
\[
\frac{E_n(f)}{\mathrm{Var}(f)}\le C_P'(2\pi)^2\frac{n^2}{L^2}\longrightarrow0
\quad\text{when } n/L\to0.
\tag{3.1}
\]
Exact 1D free-scalar Gaussian check (`checks.log` §E, `NUMERICAL`): mean-zero linear plane wave ratio `0.038279` at `L=32` vs `0.009714` at `L=64` (`n=2`, `m²=10^{-4}`), consistent with `~L^{-2}`; massive (`m²=1`) ratio `0.5167` at `n=2` bounded away from 0. This is a concrete fine witness in the linear-Gaussian surrogate beyond averaged winding loops, and it explains why the U(1) Coulomb phase cannot satisfy uniform BP.

**SU(2) barrier (`PROVED` algebra).** For compact `SU(2)`, a gauge-invariant first-chaos (linear) functional of link variables `L(A)=Σ_{x,μ}⟨J_μ(x),A_μ(x)⟩`:
- invariance under infinitesimal gauge transformations `A_μ(x)→A_μ(x)+α(x)-α(x+μ)` forces the discrete divergence of `J` to vanish, so on a torus `J_μ(x)=J_μ` is constant in `x`;
- invariance under constant gauge conjugations `A→Ad_g A` forces `J_μ` to be an `Ad_{SU(2)}`-invariant vector in `su(2)`; the adjoint representation is irreducible and nontrivial, so `J_μ=0`.
Hence the space of gauge-invariant linear functionals of `A` is `{0}` for SU(2) (unlike U(1), where harmonic constant `J` survives). No linear plane-wave witness exists for SU(2); compact nonabelian gauge invariance forces at least quadratic/higher-chaos observables.

### 3.2 Second-chaos / contact barrier (`NUMERICAL` generalized-eigenvalue certificate)

UV_H2_NOGO §3.1 showed a *smooth* plane-wave bilinear `O_p=1-½ReTr U_p` is contact-dominated and fails to give `E_n/Var→0`. We strengthen this from smooth waves to **all real linear combinations** of local quadratic observables in a 1D periodic free-scalar Gaussian testbed (`φ_x`, precision `m²+2-S-S^T`, `O_x=φ_x²-Eφ_x²`, `f_a=Σ a_x O_x`). For Gaussian `φ`, exact conditional-variance algebra gives
\[
\mathrm{Var}(f_a)=2\operatorname{Tr}((C D)^2)=a^{T}Va,\qquad
E_n(f_a)=\frac1n\sum_{\text{cubes }I}\Bigl[2\operatorname{Tr}((\Sigma_I D_I)^2)+4\operatorname{Tr}(D_I\Sigma_I D_I(C_{II}-\Sigma_I))\Bigr]=a^{T}Qa,
\]
with `C=A^{-1}`, `Σ_I=A_{II}^{-1}`, `D_I=diag(a_I)`. Minimizing `E_n/Var` over all real `a` is the smallest generalized eigenvalue of `(Q,V)`:

| `L` | `n` | `m²` | min `E_n/Var` over all `a` | max |
|---:|---:|---:|---:|---:|
| 12 | 2 | 0.01 | 0.021030 | 1.464460 |
| 16 | 2 | 0.01 | 0.022287 | 1.442423 |
| 20 | 2 | 0.01 | 0.023816 | 1.449817 |
| 16 | 2 | 0.10 | 0.251214 | 1.322084 |
| 16 | 2 | 1.00 | 0.826840 | 1.125000 |
| 16 | 4 | 0.01 | 0.052457 | 1.223881 |

`NUMERICAL` (float generalized eigenvalue, deterministic pure-stdlib Jacobi). The minimum stays bounded away from `0` and stable in `L` (`12→20`), so in this Gaussian surrogate **no linear combination of local second-chaos bilinear observables is a BP witness**; the free-field BP failure (which is nonconstructive via Theorem 64 + `r^{-8}` covariance) requires nonlocal/higher-chaos test functions. Not a 4D Wilson theorem; no overclaim.

### 3.3 Reflection positivity (RP) barrier (`PROVED` exact examples)

RP gives a positive spectral measure `ν≥0` on `[0,1]`: `Cov(O_0,O_{de_0})=∫_0^1 λ^d dν(λ)`, `ν([0,1])=Var(O)`. It provides no lower bound near `λ=1` (and no upper bound against power laws):
- `β=0` product-Haar Wilson is RP with `Var(ReTr U_p)=1` (SU(2) Haar: `E[Tr U]=0`, `E[Tr²]=1`, `E[Tr⁴]=2`) and zero covariance for disjoint plaquettes (`PROVED` exact; product Haar loop average variance `1/L^3`, e.g. `1/512` at `L=8`).
- Two-state RP chain: `Cov(d)=¼2^{-d}` (`PROVED`).
- **Power-law RP spectral measure (`PROVED`):** density `2(1-λ)dλ` on `[0,1]` is positive, normalized, and gives
  \[
  \mathrm{Cov}(d)=2\int_0^1\lambda^d(1-\lambda)d\lambda=\frac{2}{(d+1)(d+2)},\qquad
  \mathrm{Cov}(0)=1,\ \mathrm{Cov}(10)=\frac1{66}.
  \]
  Thus RP alone is compatible with polynomial covariance and cannot force exponential clustering (nor supply the needed lower bound).
- **Necessary spectral weight for `(CD−)` (`PROVED`, report (4.4)):** if `Cov(d_k)≥c_k`, then for `δ_k=log(2Var(O)/c_k)/d_k`, `ν_k([1-δ_k,1])≥c_k/2`. For polynomial `c_k` a proof must exhibit spectral weight `≳c_k` within `1-λ=O(k/d_k)` of the vacuum; RP/positivity alone never guarantees this.

### 3.4 SPIN/character expansion barrier (`PROVED` algebra + `QUOTE` radius)

- Every strong-coupling spin/character/polymer expansion has a finite radius in `β_W`: classical v7 strong coupling `β_W<2/9=0.2222`, internal star `0.3637`, hybrid `0.539`. Our UV-wing has `β_k=k+2≥14` for all `k≥12`, i.e. **25.97×-168× above** all these windows (`checks.log` §A/H). At any finite truncation, spin expansion yields exponential clustering/covariance decay and thus cannot lower-bound `(CD−)`.
- Termwise-positive recoupling/spin-network lower bounds are obstructed by exact negative 6j symbols (`PROVED` Racah algebra): `{1/2 1/2 1; 1 1 1/2}={1/2 1/2 1; 1/2 3/2 1}=-1/3`, positive control `{1/2 1/2 1; 1/2 1/2 1}=1/6`; scanning twice-spins `1..4` gives `180/363` nonzero symbols negative (reproduces report). Also the exact SU(2) Wilson link tensor has negative pair coefficients `(1/3,-1/6,-1/6,1/3)` in the strand-pairing basis (`QUOTE` report), so no positive loop/random-cluster/spin lower bound is available.

### 3.5 Random-walk barrier (`PROVED` exact Fractions)

Balaban's Gaussian random-walk/resolvent expansions are upper bounds with SU(2) parallel transports, not termwise-positive kernels. Exact `SU(2)` holonomy `-I` four-cycle (`A-B` via `p` with `+I/2` edges and `q` with `+I/2,-I/2`):
\[
N=\frac12\begin{pmatrix}1&1\\1&-1\end{pmatrix},\qquad NN^T=\frac12 I_2,
\]
so `(P^{2m})_{AB}=0` for all `m≥1`, individual length-2 walks `+1/4` and `-1/4` cancel, `(P^k)_{AB}=0` for `k=1..8` (verified exact Fractions), and truncated resolvent `(Σ_{k=0}^{13}(1/3)^kP^k)_{AB}=0`. No termwise-positive random-walk lower bound for a gauge-covariant kernel is valid.

### 3.6 UV-RG/Balaban barrier (`QUOTE` earlier working reports)

Balaban `(B1)-(B4)`/L9 supply background minimizers, Gaussian upper/kernel-decay bounds and action-cost stability, but no gauge-invariant two-point or Dirichlet-form lower bound, no volume-uniform constants, norm mismatch (action-cost vs unweighted `L∞`), and phase blindness (also valid in U(1) Coulomb phase). Fixed-torus large-β Laplace is non-uniform (`V_k/β_k→∞`), and U(1) TV comparison fails super-exponentially on our sequence. Hence no audited UV-RG input closes `(CD−)`/`(SVG-W)`.

---

## 4. Relation to adjacent verified report finding (free-Maxwell fibre thresholds)

report (`QUOTE`/`NUMERICAL` there) records: in the free Maxwell straight-path model, `C_A^{min}≈0.79002 L^2` (`n=2`, 4D), so any fixed `C_A^0` is exceeded once `L>√(C_A^0/0.79002)` (at legal `L=8` already `C_A≈47.19`); and weak-coupling fibre variance `Δ_b/Z_b→1` at rate `β^{-N_fib/2}` (`N_fib=42` for 4D SU(2) `2^3→1^3`, exponent 21). These corroborate our §2.3 dichotomy: weak-coupling fibre control is hostile on fixed tori, and any uniform `(H2)` bound must let the torus/cube scale with `β`; free Maxwell straight-path already fails fixed-`C_A` fibre control, so a Wilson proof cannot treat the fibre as perturbatively trivial.

---

## 5. Integration of verified report external findings (applicability audit)

`CLAIMED` = author assertion, unrefereed; `FACT` = metadata/behaviour verified by report raw fetch; none is an input/proof for our sequence.

| Source (report verified locator) | Verified content | Bearing on UV-wing `(GC*)`/`(CD-poly-W)` |
|---|---|---|
| Clay CMI page; KITP 3rd (Nov 9) & 4th (Nov 25) statements | Problem **Unsolved**; no proof known; an external public claim formal theorem "initially a bit too weak", release "not an endorsement" | Baseline only; no covariance/BP input |
| an external public claim Oct package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, 9,477 Lean files) | Wightman QFT from 4D Wilson lattice for simple compact G; **no unique infinite-volume limit, no mass gap** | Existence comparison only; no `(GC*)`/`(CD−)` |
| Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; **cite only, do not copy**) | SU(2) only, subsequential, one observable, OS axioms, asymptotic freedom; no gap; Shoal #11 replay ~9h54m, standard axioms | No gap/covariance; statement table only |
| Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5) | Mode-separated rerun + second-party rerun; full Alpoge build; no mass gap; never say "half solved"; frozen statement satisfied by free field | Verification protocol/statement fidelity only |
| rStation papers (#2, #4, #10, #11, #19, #20; AI-generated, unrefereed, no explicit licence, cite only) | Claimed strong-coupling 4D SU(2) LSI/Dobrushin: #2 `β_W<1/8`, #10 Dobrushin `β<1/9`, #11 forced Hessian `β_W<9/56≈0.161`; #4 total-purity recursion `1−Q≤1/69`, 1/450 etc.; fixed spacing/strong coupling | **Inapplicable**: our `β_k≥14` is `87×` (`#11`), `112×` (`#2`), `126×` (`#10`) above their windows; claims are strong-coupling comparators only, not weak-coupling two-point lower bounds |
| Yi Yu Zenodo `25530047` (created 2026-12-22; **no licence, cite only**, unrefereed) | Certified SU(3) β=6 plaquette intervals: general `[0.262983,0.721948]`, RP/unique `[0.428520,0.638572]`; exact rational certificates, two checkers, 16 certs; fixed spacing, no continuum/gap, no SU(2), no covariance | Not usable as input; rational-certificate + independent-checker packaging is a workflow template only |
| arhancanli `yang-mills-mass-gap` (`8e419872`, no licence, cite only, WIP) | Conditional reduction vs an external public claim Nov 15; threshold 0.058; `step-a` 1/46; small box `2×4³` up to `b≤0.91`; "mass gap NOT proved"; obstructions (uniformity, Higgs, θ=π, odd Q) | Candidate cross-checks only; no estimate for `E/H1/H2/P`/UV-wing |
| Conditional reductions: Smith Zenodo 24094979, One Cube/Hexagon `2610.00341v7`, v4 six-author Preprints `.v4`, da Silva Jr 25508176 (MIT), SYLforge, Rémondière, Maloney, George, Agience/Sessford | One-box/purity criteria with open inputs (seed defects, doubling, one-box estimates); no weak-coupling seed | No input; all conditional/open |
| Adjacent rigorous/formalized: Goldstein-Guevara `marikgoldstein/qed3-mass-gap` + `balaban-lean` (3D abelian Higgs, Lean no sorry); Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2`; Aronow-Lopatto `2610.00512v1`; Misumi `2612.00849`; Shen `2611.39042`; Piazza-Shen `2610.35286` (2D LSI all β); Nissim `2510.22788`; Adhikari-Cao 2025 | 2D/3D/quasi-2D or large-N, finite gauge group, strong-coupling/one-box results; not 4D R⁴ weak coupling | Method templates/testbeds only; **do not import as 4D SU(2) Wilson proofs** |
| an external public claim Nov 15 informal `continuum-yang-mills-theory.pdf`; an external public claim Haldane gap; Grover `2611.07400`; Meurice `2612.06189`; tensor geometry follow-ups; `math-commons/sym`; full-claim flood (wirkung-research, umpolungfish, Eriksson, etc.) | Informal/adjacent/numerical/flood; none independently verified; no 4D mass gap | No bearing; treat as `CLAIMED`/not authority |

**Conclusion of audit:** no external result found by report supplies `(GC*)`, `(CD−_poly-W)`, or a fine/fibre witness for actual 4D SU(2) Wilson at the UV-wing sequence; all remain **OPEN** (see also `external_research/HANDOFF.md` "no new external estimate closes E, H1, H2, P").

**Required credit lines for public text:** Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); an external public claim Yang-Mills Lean package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpoge & E. Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, do not copy); KITP statements 3/4; rStation papers (AI-generated, unrefereed, cite URLs, no copy); Yi Yu Zenodo 25530047 (no licence, cite only); arhancanli/yang-mills-mass-gap (no licence, cite only); M. Goldstein & A. Guevara `marikgoldstein/qed3-mass-gap` + S. Armstrong `balaban-lean` (Apache-2.0) + Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); A. Francescato Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); T. Grover arXiv:2611.07400; an external public claim Haldane gap (openai/math); Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Cohen "One phase or many?"; bharathsrivats `fisher-lorentz-formalization` (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); scottnarmstrong/humanise-yang-mills (CC-BY-4.0).

---

## 6. Scope / status table

| Claim | Label | Basis / scope |
|---|---|---|
| Sequence `β_k=k+2`, `L_{0,k}=2^{k/2}`, Cor.166 legality, `δ_k/k→0.61373228975` | `PROVED`/`NUMERICAL` | §1; `checks.log` §A |
| Master bound `Var_{\mu^c}(f)≤(2n_0^4)^{-1}Σ osc_x(f)^2` | `PROVED` given `QUOTE` Cor.166 | §2.1 (2.1) |
| Subtorus/local-observable averages `Var≤2M²(n_0/L_0)^{d'}→0`; bounded Lipschitz combinations; affine coset combinations `Var≤(Σ|c|)²V` | `PROVED` given `QUOTE` Cor.166 | §2.2; extends report beyond averaged winding loops |
| Fibre-necessity dichotomy | `PROVED` elementary | §2.3 |
| Explicit abelian linear-Gaussian witness `E_n/Var=O(n²/L²)→0` | `PROVED` in U(1)/Gaussian benchmark (`NUMERICAL` 1D check) | §3.1; not SU(2) Wilson |
| SU(2) gauge-invariant first-chaos linear functional = 0 | `PROVED` algebra | §3.1 |
| Optimized local quadratic `O_x` ratio bounded away from 0 (Gaussian testbed) | `NUMERICAL` finite tori | §3.2 table; not a theorem for 4D Wilson |
| RP examples: Haar zero covariance, two-state exp, Beta(1,2) power law `2/((d+1)(d+2))`, spectral-weight necessity | `PROVED` exact | §3.3 |
| SPIN: strong-coupling radius `β<2/9,0.3637,0.539` vs `β_k≥14`; negative 6j `-1/3`, `180/363` | `PROVED`/`QUOTE` | §3.4; `checks.log` §H |
| Random-walk holonomy `-I` exact cancellation | `PROVED` exact Fractions | §3.5; `checks.log` §G |
| `(GC*_1)`, `(CD−_poly-W)`, `(CD−_subexp-subseq-W)` for actual 4D SU(2) Wilson | **OPEN** | no proof/counterexample obtained |
| Full-range `(H2)_diag` false for actual Wilson | `PROVED-CONDITIONAL` on `(GC*)`/`(CD−)` | earlier working reports/report; not unconditional |
| Any external report source closes the gap or `(CD−)` | **NO** (`CLAIMED`/adjacent only) | §5 |

---

## 7. Files and reproducibility

- `the working archive` - this report.
- `the working archive` - pure Python 3 stdlib; deterministic; sections A-H; **50 PASS / 0 FAIL**. Recomputes sequence/external applicability arithmetic, master-bound cube enumeration (`L=8,n=2`), affine PSD/coset tests, rational product-Haar moments, Gaussian linear-vs-quadratic testbed (dense Cholesky/Jacobi pure stdlib), exact RP Beta-integral, exact Fraction random-walk cancellation, Racah 6j values and `180/363` sign scan.
- `the working archive` - captured output of `python3 checks.py` (exit 0).
- `the working archive` - exploratory Gaussian probe used during development; its functions are superseded by the clean `checks.py` §E (kept for provenance).

## 8. Open / blockers

1. **Actual-Wilson `(CD−_poly-W)` / `(SVG-W)` remains OPEN.** Proving a mesoscopic covariance lower bound or small-volume weak-coupling Gaussian comparison for β_k=k+2, L_0=2^{k/2} requires a new gauge-invariant two-point/Dirichlet-form theorem not supplied by Balaban, RP, random-walk, spin, or any report source.
2. **Constructing the fibre witness is OPEN.** Our master bound rules out all coarse-visible averaged/local observables; what remains is a genuinely fine/fibre (or non-averaged oscillatory) gauge-invariant function with small `E_{n_k}(f_k)/Var(f_k)`. The Gaussian second-chaos numeric suggests local bilinear combinations will not suffice; nonlocal/higher-chaos candidates remain untested for Wilson.
3. **No unconditional `(GC*)` for SU(2) Wilson; no Wilson counterexample either.** Full-range `(H2)_diag` no-go stays `PROVED-CONDITIONAL`.
4. **External claims are not usable inputs:** rStation strong-coupling LSI/Dobrushin and Yi Yu finite-β SU(3) certificates are unrefereed/cite-only/out-of-window relative to the UV-wing sequence; no external proof found.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
