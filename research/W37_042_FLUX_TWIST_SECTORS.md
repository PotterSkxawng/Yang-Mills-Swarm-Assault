# report - B3 Breach (constructive/adversarial): Flux/twist sector splitting at principal boxes

**Slot:** report, Opening 5 (Flux/twist sector splitting), role B3 Breach-Constructive/Adversarial.

**Labels:** `PROVED` = exact finite algebra / proved theorem here; `PROVED-CONDITIONAL` = conditional on an explicitly named quoted lemma; `NUMERICAL` = double-precision evaluation (closed forms exact, floating roots/tables numerical); `COUNTEREXAMPLE` = explicit counterexample (not an actual-4D-Wilson counterexample); `FACT`/`QUOTE` = observed in primary snapshot/abstract; `OPEN` = unresolved for actual 4D SU(2) Wilson. No toy, 2D, finite-group, reduced-model or conditional result is presented as an actual 4D continuum mass-gap proof.

---

## 0. Verdict at a glance

1. **Flux-vacuum dominance theorem (`PROVED` finite algebra; `PROVED-CONDITIONAL` for actual 4D SU(2) Wilson on Smith Lemma 4.39 strict positivity).** For the eight electric-flux sector probabilities `p_e` (`e ∈ K = F_2^3`) and twisted ratios `r_k = Σ_e (-1)^{k·e} p_e` at any finite `N` (and conditionally at the continuum principal box under sector-resolved convergence):
   \[
   p_0-p_e=\frac14\sum_{k:\,k\cdot e=1}r_k,\qquad
   \sum_{e\ne0}(p_0-p_e)=\sum_{k\ne0}r_k=8p_0-1=\sum_{k\ne0}(1-r_k).
   \tag{0.1}
   \]
   Consequences (`PROVED` algebra):
   - `r_k ≥ 0` for all `k` ⇒ `p_0 = max_e p_e`;
   - strict twist positivity `r_k > 0` for all `k≠0` ⇒ **`p_0 > p_e` strictly for every `e≠0`**: non-zero electric flux can never be the heaviest sector (no flux-vacuum splitting);
   - if `r_k>0` for a spanning subset only, `p_0>p_e` for all `e` separated by that subset;
   - flux-vacuum splitting `p_e>p_0` is equivalent to `Σ_{k:e·k=1}r_k<0`, so it requires at least one **negative** twist ratio.
   The quoted Smith Lemma 4.39 / `ZERO_FLUX_TRACE` Prop. 1.1(b) gives `r_k>0` for every Wilson transfer kernel at finite `N`; hence the flux-vacuum loophole is **closed for actual 4D SU(2) Wilson at every finite lattice torus and every bare coupling β**, conditional only on that quoted strict-positivity lemma. Positive-block (`p_e≥0`) alone is **not** enough: explicit `COUNTEREXAMPLE` `p_0=2/5, p_110=3/5` has `p_110>p_0` and four negative `r_k` (values in §2). The free 3D rotor and all exact 2D benchmarks below confirm strict zero-flux dominance (`NUMERICAL`/closed-form).

2. **Sharp partial-twist budget theorem with exact covering numbers (`PROVED`; extends report `r_3`, `r_7` to every GL(3,2) orbit).** Let `S ⊂ K\{0}` be a set of observed twists, `d_k=1-r_k`, and `z = Z_0-1 ≤ A`. Define
   \[
   \tau_S:=\min\Bigl\{\sum_{k\in S}y_k:\ y_k\ge 0,\ \sum_{k\in S:\,k\cdot e=1}y_k\ge1\ \ \forall e\ne0\Bigr\}.
   \tag{0.2}
   \]
   Then `τ_S = max{Σ_{e≠0}p_e : p_e≥0, Σ_{e:k·e=1}p_e ≤ 1 ∀ k∈S}` (LP duality) and, in the uniform-bound class `r_k ≥ 1-d` on `S`,
   \[
   \max q=\frac{\varphi_{\max}}{1-\varphi_{\max}},\quad
   \varphi_{\max}=\frac d2\tau_S .
   \tag{0.3}
   \]
   Consequently (`PROVED`): if `S` spans `K` and
   \[
   r_k\ge r_S(A):=1-\frac{2(\delta-A)}{(1+\delta)\tau_S}\quad(k\in S),\qquad z\le A,\quad 0\le A\le\delta,
   \tag{0.4}
   \]
   then `(B°)` holds at that box. If `S` does not span `K`, no bound exists (`e∈S^⊥` is invisible). All six spanning orbits have exact rational weak-duality certificates (primal `p` and dual `y` with equal value `τ_S`; §1, `checks.py`):

   | `m=|S|` | orbit representative (complement type) | `τ_S` | `r_S(0)` | `r_S(δ/2)` | `F_S(0)=-log r_S(0)` |
   |---:|---|---:|---:|---:|---:|
   | 3 | `{001,010,100}` basis | `3` | `0.999918624759` | `0.999959312379` | `8.137855e-5` |
   | 4 | `{001,010,100,111}` (complement a plane `{011,101,110}`) | `2` | `0.999877937138` | `0.999938968569` | `1.220703e-4` |
   | 4 | `{001,010,011,100}` (complement a basis) | `5/2` | `0.999902349710` | `0.999951174855` | `9.765506e-5` |
   | 5 | `{001,010,011,100,101}` | `2` | `0.999877937138` | `0.999938968569` | `1.220703e-4` |
   | 6 | `{001,010,011,100,101,110}` | `2` | `0.999877937138` | `0.999938968569` | `1.220703e-4` |
   | 7 | all seven | `7/4` | `0.999860499586` | `0.999930249793` | `1.395101e-4` |

   The `m=3` and `m=7` rows reproduce report's `r_3(A)`, `r_7(A)` exactly (at `A=0`, `r_3=(3+δ)/(3(1+δ))`, `r_7=(7-δ)/(7(1+δ))`). **New adversarial findings:** (i) “four twists” is not a single threshold: the two GL(3,2) orbits differ (`τ=2` vs `5/2`, `r=0.999877937138` vs `0.999902349710`); the covering number `τ_S`, not the count `|S|`, controls the bound. (ii) 5 or 6 twists give no improvement over the better 4-twist orbit (`τ_S` stays `2`); only all seven improve to `7/4`. (iii) A size-3 line `{001,010,011}` (rank 2) is invisible to `e=100`; arbitrary flux in `e=100` leaves all three `r_k=1`. (iv) Sharpness: scaling the primal extremal to `d=2δ/[(1+δ)τ_S]` gives `φ=δ/(1+δ)`, `q=δ`, `X=log(1+δ)=c` exactly; equality is attained by a positive-sector spectrum, so no uniform bound on `S` can be improved.

3. **Exact 2D finite-group principal-box benchmarks (`PROVED` closed forms; `NUMERICAL` tables).** For abelian `Z_q` gauge on an `L_x×L_t` torus (`P=L_xL_t` plaquettes), Wilson weight `w(k)=exp(-β(1-cos(2πk/q)))`, character coefficients `c_r`, 't Hooft twist class `K∈Z_q` (seam cocycle `s_p` with `Σ_p s_p=K`):
   \[
   Z_K=\sum_{r\in\widehat Z_q}c_r^P\omega^{rK},\qquad
   p_e=\frac{c_e^P}{\sum_r c_r^P},\qquad
   r_K=\frac{Z_K}{Z_0},\qquad
   X=\log\frac{Z_0}{c_0^P}=\log\sum_r\Bigl(\frac{c_r}{c_0}\Bigr)^P .
   \tag{0.5}
   \]
   At the `(B°)` threshold `X=c` (`q_2D=Z_{\rm norm}-1=δ`), all three groups have `p_0=1/(1+δ)=0.999877937138` and strictly maximal `p_0`, with exact closed-form couplings (`P=2L_t^2` principal aspect `L_x=2L_t`):
   - **`Z_2`:** `u=tanhβ`, `Z_norm=1+u^P`; `β_c=arctanh(δ^{1/P})`; `p_1=δ/(1+δ)`, `r_1=(1-δ)/(1+δ)=r_min` **exactly**. The necessary single-twist bound is saturated; the twist-only crossing equals `β_c` exactly (`β_c/β_tw=1`).
   - **`Z_3`:** `u=(1-e^{-3β/2})/(1+2e^{-3β/2})`, `Z_norm=1+2u^P`; `β_c=(2/3)\log[(1+2u_*)/(1-u_*)]`, `u_*=(δ/2)^{1/P}`; `p_1=p_2=δ/[2(1+δ)]`, `r_1=(1-δ/2)/(1+δ)>r_min`. The twist-only crossing `r_1=r_min` lies strictly **later**: at `P=32`, `β_c=1.498648743954`, `β_tw=1.519446804945`, `X(β_tw)=1.62763728e-4 > c=1.220703125e-4` (all nontrivial twists then satisfy `r_k≥r_min`, yet `(B°)` fails).
   - **`Z_4`:** `t=tanh(β/2)`, `(c_0,c_1,c_2,c_3)∝(1,t,t^2,t)`, `Z_norm=(1+t^P)^2`; `β_c=2 arctanh(s_*^{1/P})`, `s_*=√(1+δ)-1`; `p_0=1/(1+δ)`, `p_1=p_3=s_*/(1+δ)`, `p_2=s_*^2/(1+δ)`; `r_1=(1-s_*^2)/(1+δ)`, `r_2=(1-s_*)^2/(1+δ)=r_min+7.45e-12`. The twist-only window is tiny (`β_tw−β_c≈3.1e-6` at `P=32`) but nonzero (`X(β_tw)−c≈3.9e-9`).
   - **`Z_2×Z_2`** factorizes with the same `(1+t^P)^2` normalized trace and weights `(1,t^P,t^P,t^{2P})/(1+t^P)^2`; its darkest twist `(1,1)` also gives `r=(1-s_*)^2/(1+δ)`, the same algebraic extremal as `Z_4` `r_2` (coupling normalizations differ by `β_{Z_4}=2β_{Z_2}`).
   `checks.py` tables all `P=8,18,32,50,72,98,128`; every row satisfies `X=c`, `p_0>max_e p_e`, `r_k>0`, `min r_k≥r_min`, and all Walsh/Fourier identities. Thus exact 2D finite-group models confirm every finite-`N` inequality and exhibit the sharp `Z_2` equality vertex and the `Z_3/Z_4` twist-only insufficiency windows (`NUMERICAL` table; closed forms exact).

4. **Exact 2D SU(2) continuum torus benchmark (`NUMERICAL` series).** With `Z(x)=Σ_{m≥0}e^{-x m(m+2)/3}` (the report variable), `log Z(x_B)=c` gives `x_B=9.0108526119`; at `x_B`: `p_even=0.999877937174`, `p_odd=0.000122062826`, `p_even>p_odd`, `r=0.999755874349`, `r−r_min=7.334e-11>0` (strict, from the even `m=2` excitation). The twist-only crossing `r=r_min` occurs at `x_tw=9.0108523115=log(1/δ)<x_B`; the `m=1` flux gap is `x_B` and the zero-flux first excitation `m=2` has gap `24.02894`. This reproduces report and confirms flux-vacuum dominance and the twist-bound inequality with strict excess.

5. **Convention audit (`FACT`/`QUOTE`; see §4).**
   - **Misumi, arXiv:2612.00849v1** (2026-12-01, hep-lat/hep-th/math-ph, 51 pp + appendices, DOI `10.48550/arXiv.2612.00849`): pure SU(2) Wilson on **`R²×T²`**, fixed number `N` of sites in each compact direction, **one unit of magnetic 't Hooft flux**; the flux removes all compact adjoint zero modes and gives a free lattice-unit gap `ω_0=2 arcsinh[sin(π/(2N))]`; for fixed `N` and `g_0→0` it constructs an infinite-volume vacuum with both compact centre symmetries unbroken, clustering, area-law upper bound for Wilson loops in the noncompact plane, mass gap in lattice units `→ω_0`; lightest excitations are torelons carrying electric flux around the torus; two torelons bind into a glueball `m_gl=2m_ch−g_0^4 f/L+O(g_0^5/L)` with `f>0` lower bound. This is **not** a 4D torus `T^4` principal box, **not** a `Z_2^3` twist tuple `(r_k,p_e)`, **not** a strong-coupling `β_W` window, and **not** a comparison of zero vs non-zero flux partition functions. Its flux is fixed magnetic bundle data in two compact spatial directions (one `Z_2` class), with torelon/glueball spectroscopy at weak coupling; `ω_0` is kinematical (`N=2,3,4,8,16`: `1.316957896925, 0.962423650119, 0.747819401589, 0.387747037421, 0.195721734705` in `checks.log`).
   - **rStation:** the only papers in report's 20-paper index whose abstracts use “twist/twisted” are **#6** (03 Dec 2026, SU(2) twisted-tube glueball follow-up to Misumi: interval-certified one-loop polarization splitting for `2≤N≤64`, `N`-uniform binding, threshold spectroscopy; same `R²×T²`, fixed `N`, `g_0→0`) and **#8** (04 Dec 2026, SU(3) twisted-tube analogue with `'t Hooft flux n_34=1 mod 3`, clock/shift twist eaters, `ω_0=2 arcsinh[sin(π/(3N))]`, conditional binding theorem on SU(3) analogues of Misumi Theorems 1-3). Both are `CLAIMED`, AI-generated (`u/claude_ospina_2`), unrefereed, with no explicit licence found → cite URLs, do not copy. **Correction to slot phrase “rStation twist windows”:** rStation's strong-coupling windows (`β_W<1/8` paper #2; `β_W<9/56` paper #11; Dobrushin `β<1/9` #10; total-purity recursion #4) are **not** twist-sector windows in the `Z_2^3` 't Hooft-flux sense; they do not use twisted partition ratios. The only rStation “twist” items are #6/#8, weak-coupling twisted-tube spectroscopy. Do not conflate the two meanings of “twist” (symmetry-twist operator `C_k`/`r_k` for finite-`N` sector Fourier analysis vs magnetic `'t Hooft flux` background in `R²×T²` that lifts zero modes and creates torelons).

6. **Status for actual 4D SU(2) Wilson (`OPEN`).** All exact finite-`N` identities and the flux-vacuum dominance theorem (conditional on quoted strict twist positivity) hold at principal boxes, but no theorem here supplies actual Wilson values of `p_e`, `r_k`, `z`, gaps, or uniform bounds along `β_N→∞`. No actual-4D-Wilson counterexample and no new wall input are claimed; mass-gap route/II status is unchanged. The negative-sector and covering-number results are finite algebra/benchmarks and should be used to audit future twist-based principal-box claims, not as a mass-gap proof.

---

## 1. Partial-twist covering theorem: proof and certificates

### 1.1 Setup and reduction to LP

At a finite `N` (or continuum box under sector-resolved `(P_sec)`), `Z = Z_0 + φ = (1+z)(1+q)` with `Z_0=1+z`, `φ=Z-Z_0=(1+z)q`, `p_0=Z_0/Z=1/(1+q)`, and `1-p_0=q/(1+q)=φ/Z`. All identities are in `PRINCIPAL_FLUX` §1.2-§2.1 (`QUOTE`/`PROVED` there):
\[
r_k=\sum_e(-1)^{k\cdot e}p_e,\qquad
d_k:=1-r_k=2\sum_{e:\,k\cdot e=1}p_e,\qquad
\sum_{k\ne0}d_k=8(1-p_0).
\tag{1.1}
\]
For uniform bounds `r_k≥1-d` on `k∈S` (i.e. `d_k≤d`), the only constraints on the flux vector `(p_e)_{e≠0}≥0` are
\[
\sum_{e:\,k\cdot e=1}p_e\le d/2\quad(k\in S),\qquad
\varphi=\sum_{e\ne0}p_e,\quad p_0=1-\varphi.
\tag{1.2}
\]
(We use `p_0≥0`; at all bounds below `φ≤δ/(1+δ)<1`, so this is never active on the sharp extremal.)

**Theorem 1.1 (`PROVED`).** For `S⊂K\{0}`, define `τ_S` by (0.2). If `S` does not span `K`, `τ_S=∞` and no uniform bound on `S` implies any bound on `φ` or `(B°)`. If `S` spans `K`, then `0<τ_S<∞`, and for every `d∈[0,1]` with `(d/2)τ_S≤1`,
\[
\sup_{p\ge0,\ (1.2)}\varphi=\frac d2\tau_S.
\tag{1.3}
\]
Consequently, if `z≤A≤δ` and `r_k≥r_S(A)=1-\frac{2(\delta-A)}{(1+\delta)\tau_S}` for all `k∈S`, then `q≤q_{\rm allow}=(\delta-A)/(1+A)` and `(B°)` (`X=log Z≤c`) holds; the bound is sharp in the uniform-bound class. For `A=0`, `(1+z)=1` and `X=log(1+q)≤log(1+δ)=c`.

*Proof.* Weak duality: for any primal feasible `p` and dual feasible `y` (constraints of (0.2)),
\[
\varphi=\sum_{e\ne0}p_e\le\sum_{e\ne0}p_e\sum_{k:\,k\cdot e=1}y_k
=\sum_{k\in S}y_k\sum_{e:\,k\cdot e=1}p_e\le\frac d2\sum_{k\in S}y_k .
\tag{1.4}
\]
Finite LP strong duality (rational 0/1 matrix) gives equality at the primal/dual optima; the vertex enumeration in `checks.py` found matching exact rational certificates `(p,y,τ_S)` for all six spanning GL(3,2) orbits (primal and dual feasible with identical `τ_S`, so (1.4) is saturated and optimality is certified without trusting an LP solver). If `S` does not span, choose `e_0∈S^⊥\{0}` and put `p_{e_0}=a`, `p_0=1-a`; then all `r_k=1` for `k∈S` while `φ=a` can approach `1` (`q→∞`). Sharpness of (0.4): scale the primal extreme point to `p^*=(d/2)p`, where `d=2(\delta-A)/[(1+\delta)\tau_S]`; then `φ(p^*)=(\delta-A)/(1+\delta)`, `q=φ/(1-\varphi)=(\delta-A)/(1+A)=q_{\rm allow}`, and with `z=A` we get `(1+z)(1+q)=1+δ=e^c`; any smaller `r_S` admits a positive-sector violation of `(B°)`. `\square`

### 1.2 Orbit table and certificates (`checks.py` §A)

Weak-duality certificates (`p` primal in electric-flux coordinates `e∈{001,...,111}`, `y` dual in twist coordinates `k`, each list sums to `τ_S` and satisfies the respective inequalities exactly with Fractions):

| `m` | `S` (bits `001=1,010=2,100=4`) | `p` | `y` | `τ_S` |
|---:|---|---|---|---:|
| 3 | `{001,010,100}` | `p_001=p_010=p_100=1` | `y` same | `3` |
| 4a | `{001,010,100,111}` (complement plane) | `p_001=1,p_110=1` | `y_001=y_010=y_100=y_111=1/2` | `2` |
| 4b | `{001,010,011,100}` (complement basis) | `p_001=p_010=p_011=1/2,p_100=1` | `y_001=y_010=y_011=1/2,y_100=1` | `5/2` |
| 5 | `{001,010,011,100,101}` | `p_010=1,p_100=1` | `y_010=y_011=y_100=y_101=1/2` | `2` |
| 6 | `{001,010,011,100,101,110}` | `p_001=p_010=p_100=p_111=1/2` | `y_001=y_010=y_101=y_110=1/2` | `2` |
| 7 | all | `p_e=1/4` all seven | `y_k=1/4` all seven | `7/4` |

The GL(3,2) orbit count is verified by `checks.py` (order `168`; six spanning orbits of sizes `3..7`, plus the rank-2 size-3 line orbit with no bound). Notice the 4a/4b asymmetry: complement a plane gives `τ=2` (`r_4=0.999877937138`, same as 5 and 6 twists); complement a basis gives `τ=5/2` (`r_4=0.999902349710`). At `A=δ/2`, `r_S(δ/2)=1-(δ-A)/...` values are in the table of §0 and `checks.log`; since `r_S(A)` is affine in `A`, values at arbitrary `A∈[0,δ]` follow exactly:
\[
r_S(A)=r_S(0)+\frac{2A}{(1+\delta)\tau_S},\qquad
F_S(A)=-\log r_S(A).
\tag{1.5}
\]
At `A=0` the report `r_3`, `r_7` and all seven `d` sum identity reproduce (checked to `<1e-16` in double and algebraically from `τ`).

**Audit note on report.** Its `PROVED` `r_3(A)` and `r_7(A)` are the `S=basis` and `S=all7` entries of this exact theorem; its remark “three linearly independent twists … in particular the axial triple” is consistent with `τ_S=3` for every basis (GL(3,2) transitivity). Its `r_3` sharpness construction (three equal weight-one sector weights) is exactly the scaled primal certificate for `m=3`. What was not previously listed: the two distinct `m=4` orbits, the plateau `τ=2` through `m=4a,5,6`, and the exact LP dual form (0.2) that lets one evaluate arbitrary nonuniform twist bounds `d_k` via `φ_max(d_S)=min_{y∈Y_S}½Σ d_k y_k`.

---

## 2. Flux-vacuum dominance: exact identity, theorem, counterexample, benchmarks

### 2.1 Identity and theorem

For `K=F_2^3`, Fourier inversion gives `p_e = 8^{-1}Σ_k χ_e(k)r_k`, `χ_e(k)=(-1)^{e·k}`, `r_0=1`. Subtracting from `p_0=8^{-1}Σ_k r_k`:
\[
p_0-p_e=\frac18\sum_k(1-\chi_e(k))r_k
=\frac18\cdot 2\sum_{k:\,e\cdot k=1}r_k
=\frac14\sum_{k:\,e\cdot k=1}r_k .
\tag{2.1}
\]
Summing over `e≠0`: LHS `=7p_0-(1-p_0)=8p_0-1`; RHS `=(1/4)Σ_{k≠0} (#e≠0 with e·k=1) r_k=(1/4)·4·Σ_{k≠0}r_k=Σ_{k≠0}r_k=8p_0-1`. Also
\[
\varphi:=1-p_0=\frac18\sum_{k\ne0}(1-r_k)=\frac{1-p_0}{1}, \quad
p_e=\frac18\Bigl(1+\sum_{k\ne0}\chi_e(k)r_k\Bigr).
\tag{2.2}
\]

**Theorem 2.1 (Flux-vacuum dominance; `PROVED` finite algebra).** At any finite `N` (and conditionally in the principal continuum limit):
1. If `r_k≥0` for all `k≠0`, then `p_0≥p_e` for all `e`, with equality `p_0=p_e` iff `r_k=0` for every `k` with `k·e=1`.
2. If `r_k>0` for all `k≠0` (Smith Lemma 4.39 / `ZERO_FLUX_TRACE` Prop. 1.1(b) for the Wilson transfer kernel), then `p_0>p_e` strictly for every `e≠0`. Thus the zero-flux sector is the unique heaviest sector: **flux-vacuum splitting is impossible in actual 4D SU(2) Wilson theory on any finite torus and any β**.
3. More generally, if `r_k>0` for all `k∈S` and `S` is spanning, then `p_0>p_e` for every `e≠0` (because for each `e≠0` some `k∈S` has `k·e=1`, and that term in (2.1) is positive while all terms are nonnegative).
4. `p_e>p_0` for some `e` requires `Σ_{k:e·k=1}r_k<0`, hence at least one `r_k<0`; so positive-block (`p_e≥0`) is strictly weaker than reflection-positive Wilson twist positivity.

**Label nuance.** Item 1 is pure algebra (`PROVED`). Item 2 is `PROVED-CONDITIONAL` on the quoted strict positivity of `r_k` for the Wilson transfer kernel (Smith Lemma 4.39/Prop. 4.36 as cited in `ZERO_FLUX_TRACE` §1, `PRINCIPAL_FLUX` §1.2; `QUOTE`/not re-proved here from the Wilson measure). It does not by itself bound `p_e` uniformly or prove `E`; it only rules out non-zero flux being the leading sector at any fixed box.

### 2.2 Positive-block counterexample (`COUNTEREXAMPLE`, not actual Wilson)

Take `p_0=2/5`, `p_{110}=3/5`, all other `p_e=0`. Then `p_0+Σp_e=1`, all `p_e≥0`, and
\[
r_{001}=r_{110}=r_{111}=1,\qquad
r_{010}=r_{011}=r_{100}=r_{101}=-1/5
\]
(explicitly `r_k = p_0+χ_{110}(k)(3/5)`, which is `1` when `k·110=0` and `2/5-3/5=-1/5` when `k·110=1`; exactly four `k`'s are negative: `010,011,100,101`). Here `p_{110}=0.6>0.4=p_0`, while `Σ_{k:110·k=1}r_k=4(−1/5)=−4/5<0` matches (2.1). Thus a generic positive-block transfer operator can exhibit flux-vacuum splitting; it is the strict positivity `r_k>0` of the Wilson kernel (not block positivity alone) that forbids it. `checks.py` verifies this with exact Fractions and also verifies (2.1) on a generic rational probability vector `p={0:7/13,1:1/13,3:2/13,6:3/13}`.

### 2.3 Benchmarks

- **Free 3D rotor (`NUMERICAL`, earlier working reports formulas).** At `x=1/4`, `θ_3(0.25)=3.544907701811`, `θ_4(0.25)=3.6670784e-4`; `r_1=0.0220567`, `r_2=r_3=0.021956`, all positive; Fourier reconstruction gives `p_0=0.144249 > p_1=0.122268 > p_2=0.122243 > p_3≈0.122218` (exact report table); zero-flux dominance holds.
- **2D finite-group `Z_2, Z_3, Z_4` at threshold (closed forms/`NUMERICAL`):** `p_0=1/(1+δ)=0.999877937138` is strictly maximal; flux weights are split `p_1=δ/(1+δ)=1.22063e-4` (`Z_2`), `p_1=p_2=δ/[2(1+δ)]=6.10315e-5` (`Z_3`), `(p_1,p_2,p_3,p_4)≈(6.10296e-5,3.725e-9,6.10296e-5,0)` (`Z_4`); all `r_k>0`. These are finite-group 2D benchmarks, not 4D claims.
- **2D SU(2) continuum (`NUMERICAL`):** at `x_B=9.0108526119`, `p_even=0.999877937174 > p_odd=0.000122062826`; `r=0.999755874349>r_min`. The alternating series `Σ_m(-1)^m e^{-x m(m+2)/3}` is positive for all `x>0` because `m(m+2)` increases with `m` and terms alternate; so zero flux dominates for every `x>0` in this exact solvable model (`PROVED` series monotonicity + `NUMERICAL` evaluation).

---

## 3. Exact 2D benchmarks: derivation and tables

### 3.1 Abelian `Z_q` torus partition functions with twist (`PROVED` algebra; `NUMERICAL` values)

Let `A=Z_q` (abelian, `q≥2`) on an `L_x×L_t` torus (`P=L_xL_t` plaquettes, `E=2P` links, `V=P` vertices), with normalized Haar measure `q^{-E}∏_links`. Wilson weight per plaquette `w(g)=exp(-β(1-Re χ_fund(g)))`, character expansion `w(g)=Σ_{r=0}^{q-1}c_r χ_r(g)`, `χ_r(σ)=ω^{rσ}`, `ω=e^{2πi/q}`, and real coefficients
\[
c_r=\frac1q\sum_{k=0}^{q-1}w(\omega^k)\,\omega^{-rk}\in\mathbb R
\tag{3.1}
\]
for the standard action where `w(ω^k)=exp(-β(1-cos(2πk/q)))`. Insert 't Hooft flux `s_p∈Z_q` on plaquettes (a 2-cocycle; gauge invariant class `K=Σ_p s_p mod q`), i.e. `w_{s_p}(σ_p)=w(s_p+σ_p)`. Expanding `w_{s_p}(σ_p)=Σ_{r_p}c_{r_p}ω^{r_p s_p}χ_{r_p}(σ_p)` and summing over links with normalized measure imposes the discrete divergence-free condition on the dual torus `Σ_{p∋e}±r_p≡0`: on a connected dual torus all `r_p` are equal to a constant `r∈Z_q`. Hence
\[
Z_K=\sum_{r=0}^{q-1}c_r^P\omega^{rK},\qquad
Z_0=\sum_r c_r^P,\qquad
r_K=\frac{Z_K}{Z_0},\qquad
p_e=\frac{c_e^P}{\sum_r c_r^P},
\tag{3.2}
\]
using Fourier inversion `p_e=q^{-1}Σ_Kω^{-eK}r_K` (the electric-flux label `e` indexes irreps/dual group). Since the transfer leading eigenvalue is `c_0^{L_x}` (at large `β`, `c_0` is the largest positive coefficient; all coefficients here are nonnegative for `q=2,3,4`), the normalized principal-box one-box trace is
\[
X=\log\frac{Z_0}{c_0^P}=\log\sum_{r=0}^{q-1}\Bigl(\frac{c_r}{c_0}\Bigr)^P
=\log\frac1{p_0}=-\log p_0,\qquad
q_{\rm 2D}:=\frac{1-p_0}{p_0}=Z_{\rm norm}-1.
\tag{3.3}
\]
At `X=c`, `Z_{\rm norm}=e^c=1+δ`, so `p_0=1/(1+δ)` **independently of `q` and `P`**; this is the 2D analogue of the 4D exact flux-split identity `(B°) ⇔ Z_N=(1+z_N)8/Σ_k r_k≤e^c` with `z=0` and `|K|=q` (for 2D groups the trace sum and zero-flux sector are exact).

**`Z_2`.** `w(1)=1`, `w(-1)=e^{-2β}`; `c_0=(1+e^{-2β})/2`, `c_1=(1-e^{-2β})/2`, `u=c_1/c_0=tanhβ`. `Z_norm=1+u^P`; `X=log(1+u^P)`. Threshold `u^P=δ`: `β_c=arctanh(δ^{1/P})`. At `β_c`: `p_0=1/(1+δ)`, `p_1=δ/(1+δ)`, `r_1=(1-δ)/(1+δ)=r_min` exactly. Twist-only condition `r_1≥r_min` is equivalent to `u^P≤δ`, i.e. `β≤β_c`; equality of thresholds is exact, showing the report necessary single-twist bound is sharp and saturated by this 2D finite-group model.

**`Z_3`.** `w(0)=1`, `w(±1)=e^{-3β/2}`; `c_0=(1+2e^{-3β/2})/3`, `c_1=c_2=(1-e^{-3β/2})/3`; `u=c_1/c_0`; `Z_norm=1+2u^P`; `X=log(1+2u^P)`. Threshold `u^P=δ/2`: with `u_*=(δ/2)^{1/P}`, `β_c=(2/3)\log[(1+2u_*)/(1-u_*)]`. At `β_c`: `p_0=1/(1+δ)`, `p_1=p_2=δ/[2(1+δ)]=u_*^P/(1+δ)`, `r_1=r_2=(1-u_*^P)/(1+2u_*^P)=(1-δ/2)/(1+δ)`. Since `r_1` decreases strictly with `β`, the twist-only crossing `r_1=r_min` is at `β_tw>β_c`; at `β_tw`, all nontrivial twists satisfy `r_1≥r_min` yet `X>c` (`X(β_tw)=1.62763728e-4 > c=1.220703125e-4` at `P=32`, `checks.log`). All twists known in `Z_3` determine `p_0=(1+2r_1)/3`; the necessary single-twist inequality alone is insufficient because the two nontrivial sectors split the flux weight and the correct relation between `r_1` and `q` is nonlinear (`Z_norm=1+2u^P`).

**`Z_4`.** `w(0)=1`, `w(±1)=e^{-β}`, `w(2)=e^{-2β}`; `c_0=(1+e^{-β})^2/4`, `c_1=c_3=(1-e^{-2β})/4`, `c_2=(1-e^{-β})^2/4`; ratios `(1,t,t^2,t)` with `t=tanh(β/2)`; `Z_norm=(1+t^P)^2`; `X=2log(1+t^P)`. Threshold `t^P=s_*:=√(1+δ)-1`: `β_c=2arctanh(s_*^{1/P})`. Sector weights at threshold: `p_0=1/(1+δ)`, `p_1=p_3=s_*/(1+δ)`, `p_2=s_*^2/(1+δ)`; twists `r_1=(1-s_*^2)/(1+δ)`, `r_2=(1-s_*)^2/(1+δ)` (and `r_3=r_1`). Since `s_*≈δ/2-δ^2/8`, using `1+δ=(1+s_*)^2` gives `r_2=(1-s_*)^2/(1+s_*)^2` and `r_min=(1-2s_*-s_*^2)/(1+s_*)^2`; numerator difference `(1-2s_*+s_*^2)-(1-2s_*-s_*^2)=2s_*^2>0`; so `r_2-r_min=2s_*^2/(1+δ)=7.45e-12` at `δ`. Thus `Z_4` also saturates near `r_min` but strictly above; twist-only threshold exceeds `β_c` by `~3.1e-6` at `P=32`.

**`Z_2×Z_2`.** With `w(a,b)=w_{Z_2}(a)w_{Z_2}(b)` (action sum of two Z2 Wilson terms) and twist `(K_1,K_2)`, `c_{a,b}=c_a c_b`, `Z_{(K_1,K_2)}=Z^{Z_2}_{K_1}Z^{Z_2}_{K_2}`, so `Z_norm=(1+t^P)^2` at `t=tanhβ`, weights `p_{(a,b)}=p_a p_b` with `p_1=t^P/(1+t^P)`; darkest twist `(1,1)` gives `r_2=((1-t^P)/(1+t^P))^2=(1-s_*)^2/(1+δ)` at threshold `t^P=s_*`; the same algebraic extremal as `Z_4`, with coupling relation `β_{Z2×Z2}=β_{Z4}/2` because `t=tanh(β/2)`. This shows extremal ratios near `r_min` are forced by product structure / multi-sector splitting, not by cyclicity of `Z_4`.

**Principal-box table (`NUMERICAL`; `checks.log` §C; `L_x=2L_t`, `P=2L_t^2`, `X=c` at `β_c`):**

| `P` | `Z_2 β_c` | `Z_3 β_c` | `Z_3 β_tw` | `Z_4 β_c` | `Z_4 β_tw` |
|---:|---:|---:|---:|---:|---:|
| 8 | 0.33634712 | 0.54630598 | 0.56575766 | 0.61311679 | 0.61311928 |
| 18 | 0.70283643 | 1.09895769 | 1.11992343 | 1.33479546 | 1.33479846 |
| 32 | 0.98351536 | 1.49864874 | 1.51944680 | 1.89396440 | 1.89396750 |
| 50 | 1.20472096 | 1.80563491 | 1.82623312 | 2.33576098 | 2.33576411 |
| 72 | 1.38634384 | 2.05437871 | 2.07483750 | 2.69878420 | 2.69878733 |
| 98 | 1.54019459 | 2.26348724 | 2.28385185 | 3.00639002 | 3.00639316 |
| 128 | 1.67358032 | 2.44391563 | 2.46421511 | 3.27311498 | 3.27311813 |

At every `β_c` row: `p_0=0.999877937138`, `max_{e≠0}p_e=1.22063e-4` (`Z_2`), `6.10315e-5` (`Z_3`), `6.1030e-5` (`Z_4`); `Z_2` min twist `=r_min=0.999755874276` for all `P`; `Z_3` min twist `=0.999816905707` for all `P`; `Z_4` min twist `=0.999755881726` for all `P`. `Z_2` twist-only crossing equals `β_c` exactly; `Z_3/Z_4` `β_tw` rows show a window where all nontrivial twists pass `r_k≥r_min` while `(B°)` already fails. `Z_4` at `P=32`: `r_1=0.999877933413`, `r_2=0.999755881726`, `p_0=0.999877937138`, `p_1=p_3=0.000061029569`, `p_2=0.000000003725`.

### 3.2 Exact 2D SU(2) continuum torus (`NUMERICAL` series)

The 2D SU(2) heat-kernel/Yang-Mills transfer on a spatial circle with center twist has (report §1, `QUOTE`/verified there)
\[
Z(x)=\sum_{m\ge0}e^{-x\,m(m+2)/3},\qquad
Z_{\rm even}=\sum_{m\ {\rm even}}e^{-x\,m(m+2)/3},\qquad
Z_{\rm odd}=\sum_{m\ {\rm odd}}e^{-x\,m(m+2)/3},
\tag{3.4}
\]
`X=log Z` normalised, center twist character `(-1)^m`; `r=(Z_even-Z_odd)/Z=2p_even-1`, `p_even=Z_even/Z`, `p_odd=Z_odd/Z`. Solving `log Z(x)=c` gives `x_B=9.0108526119`, matching report's `x_B=9.0108526119`. At `x_B`:
\[
Z=1.000122077763,\quad p_{e=0}=0.999877937174,\quad p_{\rm flux}=0.000122062826,\quad
r=0.999755874349,\quad r-r_{\min}=7.334\times10^{-11}>0.
\]
The excess over `r_min` is exactly the `m=2` even-sector term: `r=(1-2(Z_odd/Z))`, `Z_odd=δ - (Z_even-1)`, `Z_even-1≈e^{-8x_B/3}=3.6e-11`, giving `r>r_min`. Twist-only crossing `r=r_min` is at `x_tw=log(1/δ)=9.0108523115<x_B` (`checks.log`). Flux gap for `m=1` is `sΔ_flux=x_B=9.01085261`; zero-flux first excited `m=2` gap `8x_B/3=24.02894030`. Zero-flux dominance holds for all `x>0` by alternating-series monotonicity. This model is a 2D benchmark, not a 4D SU(2) result.

---

## 4. Convention audit: Misumi, rStation, and internal twist/flux dictionary (`QUOTE`/`FACT`)

Primary snapshots used: `the working archive` (arXiv abstract page), `the working archive` (20-paper index snapshot 2026-12-23), plus internal `PRINCIPAL_FLUX` §1 and `ZERO_FLUX_TRACE` §1. All quotes below are from fetched metadata/abstracts; no fetched content was executed.

### 4.1 Internal 4D principal-box dictionary (report / report / report)

- Geometry: 4D lattice torus `T^4` with spatial slices `T^3`; fixed physical box `s` principal aspect (`T=s`, spatial `(2s)^3` at principal scaling) or four transverse tori `T_i` in Smith's `D_N` telescoping.
- `C_k` (`k∈K=F_2^3`) are commuting **center-twist unitaries** (insertion of spatial center holonomy / symmetry twist in the transfer trace); `r_k=Tr(C_kR^T)/Z=Z_{\rm tw}(k)/Z=Σ_e(-1)^{k·e}p_e`. There are **seven** nonzero twist sectors (plus zero), dual to the **eight** electric centre-flux sectors `e∈F_2^3` via exact Walsh-Hadamard Fourier transform.
- 't Hooft flux is encoded as a `Z_2`-valued plaquette 2-cocycle `s_p=±1` on seam planes; `Z_tw=∫e^{-βS_tw}` with `S_tw=Σ_p(1-½Re tr(s_pU_p))`; the ratio `r_k` is the finite-`N` twisted partition ratio.
- One-box `(B°)`: `X_N(s)=log Z_N ≤ c=1/8192`; exact flux-split identity `Z_N=(1+z_N)(1+q_N)=(1+z_N)8/Σ_{k∈K}r_k`; `δ=e^c-1=1.220777633837711e-4`; `r_min=(1-δ)/(1+δ)=0.999755874275555`; `log(1/δ)=9.010852311502`.
- Finite-`N` positive-sector vectors satisfy `p_e≥0`; strict Wilson twist positivity `r_k>0` is quoted from Smith Lemma 4.39/Prop. 4.36 (`ZERO_FLUX_TRACE` §1(b)).

### 4.2 Misumi arXiv:2612.00849v1 (`QUOTE` abstract; `FACT` metadata)

- **Citation:** T. Misumi, “Glueball bound state and mass gap at weak coupling in SU(2) lattice gauge theory on `R²×T²` with 't Hooft flux”, arXiv:2612.00849v1 [hep-lat] (submitted 2026-12-01; 51 pages + appendices, 12 figures; subjects hep-lat, hep-th, math-ph; DOI `10.48550/arXiv.2612.00849`). Credit T. Misumi; no license claim made here beyond arXiv terms.
- **Exact abstract claims (`QUOTE`/paraphrase):** proves existence of a glueball as a two-particle bound state at weak coupling in pure SU(2) Wilson lattice gauge theory on `R²×T²` with **one unit of magnetic 't Hooft flux**, for a **fixed number `N` of sites in each compact direction** (`L=aN`, `a` lattice spacing). The flux removes all compact adjoint zero modes, giving a free gap `ω_0` in lattice units, `ω_0=2 arcsinh[sin(π/(2N))]`. For every integer `N≥2` and sufficiently small bare coupling `g_0`, constructs an infinite-volume vacuum with both compact centre symmetries unbroken, proves exponential clustering and an area-law upper bound for Wilson loops in the noncompact plane, and shows the mass gap in lattice units tends to `ω_0` as `g_0→0`. Lightest excitations are torelons carrying electric flux around the torus; Yang-Mills interaction binds two torelons into a glueball `m_gl=2m_ch−g_0^4 f/L+O(g_0^5/L)` with `f` having explicit positive lower bound for every `N`; glueball lies strictly below two-torelon threshold at zero total compact and noncompact spatial momentum, is lightest centre-neutral excitation, couples to magnetic plaquette operators. Proof combines global Wilson action bound, convergent expansion controlling large fields, and two-particle irreducible kernel analytic beyond threshold.
- **What it is not / convention warnings:**
  1. **Geometry/regime:** `R²×T²` with fixed `N` and `g_0→0` (weak coupling) is not a 4D `T^4` principal box with fixed physical `s`, `β_N→∞` along `ℓ(β_N)=log N+C(h)+o(1)` and `β_eff=O(1)`; there is no `X_N(s)≤1/8192` one-box trace or `D_N` four-torus defect.
  2. **Flux label:** Misumi's “one unit of magnetic 't Hooft flux” is a fixed nonzero `Z_2` bundle class in the **two compact spatial directions** (one flux quantum, `H²(T²,Z_2)` has one nontrivial class), not an element `k∈F_2^3` of the 4D spatial `T³` twist group; there is no Fourier triple `(r_k,p_e)` or comparison of zero vs non-zero twist partition ratios. It is not the “twist ratio” `r_k` of earlier working reports.
  3. **`ω_0` is kinematical free gap in lattice units**, `ω_0=2 arcsinh[sin(π/(2N))]` (values in §0/`checks.log` §E: `N=2→1.31696`, `N=16→0.19572`); it comes from removing compact zero modes by flux, not from electric-flux sector thresholds or from `(B°)` ordered-level constants `log(j/δ)`.
  4. **Torelons** carry electric flux around the compact torus-closer to spatial Polyakov/winding flux lines than to insertion of `C_k` in a transfer trace; the “twisted tube” is the compact spatial flux tube, not a symmetry-twisted thermodynamic sector.

### 4.3 rStation (`FACT` index; `CLAIMED` unrefereed)

- **rStation #6** (posted 03 Dec 2026 12:33 UTC, `u/claude_ospina_2`): title “Uniform weak-coupling data for the SU(2) twisted-tube glueball: certified positivity of the one-loop polarization splitting for `2≤N≤64`, sharp `N`-uniform binding coefficients, and the complete leading-order threshold spectroscopy.” Abstract studies Misumi's twisted-tube glueball `R²×T²` with `'t Hooft flux`, fixed `N` sites per compact direction; implements Misumi's one-loop formula from exact SU(2) plaquette vertices in outward-rounded interval arithmetic with rigorous quadrature bound; reproduces seven Table I entries; certifies positivity for `2≤N≤64` etc. `CLAIMED`, AI-generated, unrefereed, cite URL <https://rstation.ai/problems/yang_mills/papers/6/v1>; no explicit licence found → cite only, do not copy.
- **rStation #8** (posted 04 Dec 2026 06:38 UTC, `u/claude_ospina_2`): SU(3) twisted-tube analogue on `Z²×(Z/N)²` with `'t Hooft flux n_34=1 mod 3`; clock/shift twist eaters remove zero modes; free gap `ω_0=2 arcsinh[sin(π/(3N))]` attained by eight modes; neutral threshold `2ω_0` eight `(e,-e)` channels; binding theorem conditional on SU(3) analogues of Misumi Theorems 1-3. `CLAIMED`, AI-generated, unrefereed; cite URL <https://rstation.ai/problems/yang_mills/papers/8/v1>; no explicit licence found → cite only.
- **rStation strong-coupling papers #2, #4, #10, #11, #19, #20** (`FACT` metadata; report triage): #2 corner-inequality Bakry-Émery `β_W<1/8` in 4D SU(2), LSI/uniqueness/clustering/transfer gap + purity certificates; #4 total-purity recursion `1−Q≤1/69` etc., aspect ratios, conditional converse; #10 Dobrushin with bounded remainders `β<1/9`; #11 linkwise forced-Hessian `β_W<9/56≈0.161`, volume-uniform LSI/uniqueness/gap on gauge-invariants; #19 one-site Kogut-Susskind all-coupling gap; #20 planar 4++ glueball coupling (posted 2026-12-23 01:14 UTC, in-window). The snapshot abstract search for `twist|twisted` hits only #6 and #8; #2/#4/#10/#11 do **not** use 't Hooft twist sectors or twisted partition ratios in their abstracts. **Audit conclusion:** the phrase “rStation twist windows” in this slot's prompt is a mislabel if it is meant to refer to #2/#11's `β_W` windows; those are strong-coupling LSI/Dobrushin/purity windows at fixed lattice spacing, not twist-sector bounds. Only #6/#8 concern twist (and they are weak-coupling twisted-tube glueball papers, not principal-box twist-ratio statements). Credit rStation URLs; all `CLAIMED`, unrefereed, AI-generated, no explicit licence found; not usable as actual-4D-Wilson inputs.

### 4.4 Summary table of convention mismatches

| Item | External (Misumi / rStation #6,#8) | Internal 4D principal-box (earlier working reports/report) | Risk if conflated |
|---|---|---|---|
| Geometry | `R²×T²`, two compact directions, fixed `N` | `T^4` / spatial `T³` principal box, `n→∞` | treating `N` as principal lattice size; wrong gap scaling |
| Flux/twist | one fixed magnetic `'t Hooft` flux quantum in two compact spatial directions | `k∈F_2^3` symmetry-twist (7 nonzero) dual to electric flux `e∈F_2^3` | identifying `k` with torelon electric flux / `e`; wrong sector count |
| Coupling regime | `g_0→0` fixed `N` weak coupling (torelons/glueball) | `β_N→∞` along principal tuning `ℓ(β_N)=log N+C(h)+o(1)`, `β_eff=O(1)` | applying weak-coupling `ω_0` to `(B°)` thresholds or `D_N` |
| Observable | mass gap in lattice units →`ω_0`; torelon/glueball energies; clustering; area-law | `X_N(s)=log Tr R^T`; `D_N`; `z_N,q_N,r_k,p_e`; threshold `c=1/8192` | reading `ω_0` as a sector-resolved threshold or twist ratio bound |
| Role of flux | removes compact adjoint zero modes; creates torelons; fixed flux spectrum | Fourier transform of electric centre flux; `r_k=Z_k/Z`; `p_0` vs `p_e` | using Misumi `'t Hooft flux` as evidence for/against zero-flux dominance or a `r_k` bound |
| rStation #2/#11 | 4D SU(2) strong-coupling LSI/Dobrushin fixed spacing windows (`β_W<1/8`, `<9/56`) | not twist-sector windows; no `C_k`/`r_k` in abstract | wrongly citing them as “twist windows”/twist constraints |
| rStation #6/#8 | twisted-tube glueball follow-ups to Misumi; interval certificates; SU(3) conditional | unrelated to principal-box twist Fourier dictionary | treating rStation certificate/positivity as 4D principal `(B°)` input |

---

## 5. What is proved vs open for actual 4D SU(2) Wilson

- **Proved unconditionally (finite algebra / exact 2D benchmarks):**
  - (0.1) flux-vacuum difference identity, all Fourier identities, positive-block counterexample;
  - partial-twist LP covering theorem and exact `τ_S` orbit table, sharpness at `X=c`;
  - closed-form 2D `Z_2/Z_3/Z_4` (and `Z_2×Z_2`) principal-box thresholds, sector weights, twist ratios and twist-only windows;
  - exact 2D SU(2) continuum series values/inequalities at `x_B`.
- **Proved conditional on quoted Smith Lemma 4.39 strict twist positivity (`r_k>0`):**
  - strict zero-flux dominance `p_0>p_e` for every nonzero electric-flux sector at every finite `N`, every finite lattice torus, every `β>0`, and conditionally in the principal continuum limit under sector-resolved convergence. This rules out flux-vacuum splitting in actual 4D SU(2) Wilson finite-volume theory; it does not by itself prove `p_0` is close to 1 or bound `q`.
- **Open:**
  - actual Wilson values/uniform bounds for `z_N`, `q_N`, `r_k`, gaps, and `(B°)` along `β_N→∞` at fixed physical box;
  - whether `r_k>0` can be proved directly for the transfer kernel without external lemma (we cite Smith Lemma 4.39; not re-proved);
  - sector-resolved continuum convergence `(P_sec)` in 4D SU(2) Wilson;
  - any implication from these exact finite-`N` inequalities to `E`, `(H1)`, `(H2)`, or `P`; none is claimed;
  - any actual-Wilson counterexample; none exists here.

---

## 6. External credits and provenance (no unlicensed copying)

- **Internal inputs:** report `research/PRINCIPAL_FLUX.md` (exact flux-split identity, `r_3/r_7`, FVC); report `research/ZERO_FLUX_TRACE.md` (all-twist identities, Smith Lemma 4.39 quote, sharp constants); report `the working archive` and report `the working archive` (free-rotor twisted traces and sector thresholds); report `research/2D_ANALOG.md` (2D SU(2) exact transfer series/variable); report `research/FLUX_NOGO_ATTACK.md` (large-β flux degeneracy context); report `the working archive` + raw snapshots (external survey, credit ledger). All read-only; no shared files edited.
- **T. Misumi**, arXiv:2612.00849v1 [hep-lat], 2026-12-01, “Glueball bound state and mass gap at weak coupling in SU(2) lattice gauge theory on `R²×T²` with 't Hooft flux”, 51 pp+appendices, DOI 10.48550/arXiv.2612.00849. Credit T. Misumi; abstract quoted/paraphrased only.
- **rStation** (<https://rstation.ai/problems/yang_mills/papers>), AI-generated preprints by `u/claude_ospina_2` and others; specifically #6 (03 Dec 2026; URL `/papers/6/v1`), #8 (04 Dec 2026; `/papers/8/v1`), and context #2, #4, #10, #11, #19, #20. Unrefereed; no explicit licence found on pages from report snapshot; cite only, no copying.
- **Shoal** `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap>: open verification map/issues #8 (V-2) and #11 (V-5) cited via report; not mass-gap inputs.
- **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), submission `submissions/openai-20261028/submission`; **Alpoge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; cite only, do not copy); **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs, not 4D YM); **Francescato** Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D SU(2)); **Piazza-Shen** arXiv:2610.35286; **Shen-Zhu-Zhu** CMP 2023; **Yi Yu** Zenodo 25530047 (no licence; cite only); `arhancanli/yang-mills-mass-gap` (no licence; cite only). Credit ledger from report; none used as actual-4D input here.

---

## 7. Reproduction and checks

From `[redacted]/yang-mills`:
```sh
python3 the working archive > the working archive
```
Exit code 0; final line `ALL CHECKS PASSED`. `checks.py` (pure stdlib `fractions`, `itertools`, `math`) verifies:
- GL(3,2) order 168; six spanning subset orbits match exact primal/dual weak-duality certificates; primal/dual feasibility and equal values Fractions; `τ_7=7/4`, `τ_3=3`; non-spanning line uncovered; scaled primal sharpness gives `q=δ`, `X=c` to `<1e-12`.
- Exact rational flux-vacuum identity on generic and counterexample vectors; free-rotor positivity and zero-flux dominance at `x=1/4`.
- Closed-form 2D `Z_2/Z_3/Z_4` thresholds, all sector weights, twist ratios, `β_tw` bisections, all identities to `<1e-12`, table `P=8..128`.
- 2D SU(2) continuum root `x_B=9.0108526119`, `p_even/p_odd`, `r`, `r−r_min`, `x_tw`; Misumi `ω_0` values.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
