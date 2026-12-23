# report - Campaign C03 (P2): Hausdorff-moment time-cutoff theorem, Hankel no-escape test, all-L anisotropic sector equivariance, and exact 3D Z2 certification

**Slot:** report (Campaign C03, Proof/Breach 2 - independent second method) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `NUMERICAL`, `OPEN`; inherited/external claims are `QUOTE`/`CLAIMED`. No actual 4D SU(2) Wilson theorem is claimed; `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)` for principal-tuned 4D SU(2) Wilson remain `OPEN`.

---

## 0. One-screen answer

1. **New independent method: Hausdorff moments in `λ=e^{-sE}`.** Suppose the integer box-time traces `p_m^{(N)}=L_N(ms)=Σ_j λ_{N,j}^m` converge for every `m≥1` (raw twisted torus free-energy data), and define the tightness exponent
   \[
   T_*:=\inf\{t>0:\ M(t):=\sup_N L_N(t)<\infty\}\in[0,s].
   \]
   Then `L_N(t)` converges finitely for **every** `t>T_*`; hence
   \[
   \boxed{\ (CTL)_s \iff \bigl[\forall e,\forall m\ge1:\ L_{e,N}(ms)\text{ converges}\bigr]\ \wedge\ \bigl[T_*^e=0\ \forall e\bigr]\ }
   \]
   (`PROVED`, Theorem A). The all-`t` hypothesis of `(CTL)_s` can therefore be replaced by **integer-time sample convergence plus all-small-time tightness**; `(MOM)` alone is insufficient, and `(U)` alone is insufficient. The threshold `T_*` is sharp and the boundary `t=T_*` is genuinely undecided even when `M(T_*)<∞` (exact rational counterexamples, `COUNTEREXAMPLE`).

2. **New exact finite-moment extrapolation (`PROVED`, explicit constants).** For every `γ>γ0>0` and cutoff `δ∈(0,1)`, a polynomial `P` (constructed from a Bernstein/Weierstrass approximation on `[δ,1]`, vanishing at `0`) gives an explicit bound of the form
   \[
   |L_N(t)-O_P(\{p_k^{(N)}\}_{k\le d})|
   \le \bigl[\eta_d+\delta^{\gamma-\gamma_0}+C_Q\delta^{m-\gamma_0}\bigr]\,M(t_0),
   \]
   with `t0=γ0 s<t`, `M(t0)<∞`, `m>γ0`. Thus finite integer moments control all `t>t0` quantitatively whenever tightness at `t0` is known; this explains and sharpens the report finite-sampling barriers (PTE/Thue-Morse).

3. **New algebraic no-escape (`P`) criterion (`PROVED`, Theorem B).** Under `(CTL)_s`, let `p_m^{(e)}=lim_N L_{e,N}(ms)` and `H_k^{(e)}=(p_{i+j}^{(e)})_{1≤i,j≤k}`. Then
   \[
   (P)\text{ in sector }e \iff \det H_k^{(e)}>0\ \text{for every }k\ge1,
   \]
   and failure of `(P)` (finitely many atoms) is equivalent to `det H_k^{(e)}=0` for some `k` (the first zero occurs at `k=` number of distinct surviving energies `+1`). Proof exact via Cauchy-Binet and Vandermonde. This gives a machine-checkable algebraic `(FV-LIM)` test from moment limits alone once tightness is present.

4. **All-L anisotropic sectorwise equivariance (`PROVED`, Theorem C).** For the straight-path block map with arbitrary spatial/time block factors `L_μ≥1` (no oddness restriction), every aligned coarse spatial/temporal Polyakov loop equals the fine loop as a group element; aligned plane twists intertwine `Q_b∘C_k^{f}=C_k^{c}∘Q_b` for every `L_μ`, including even factors. Hence `spec_{≠0}(T_fine^{L_0})_e = spec_{≠0}(T_coarse)_e` with the **same** centre label `e`, for every compact connected gauge group with finite centre. This consolidates and extends report/034/036/039; no agreement gap found.

5. **Certified computations (`69 PASS / 0 FAIL`, pure stdlib):**
   - exact constants `c=1/8192`, `δ=1.220777633837710765…×10^{-4}`, `a_*=9.010852311502157306…` (report values confirmed);
   - sharp pulse counterexamples: `λ_N=2^{-N}`, `M_N=2^{⌊N/2⌋}` has `T_*=1/2`, all integer moments `→0`, yet `L_N(1/2)` oscillates `1` vs `2^{-1/2}`; a passing-boundary pulse `M_N=⌊√(2^N)⌋` gives `L_N(1/2)→1`; `T_*=1` pulse has `p_1≡1`, `p_m→0 (m≥2)`, below-boundary divergence;
   - PTE(4,3) exact `p1,p2,p3` equality and `p4` gap `720/28561`; Hankel `H_1..H_4>0`, `H_5=0` exactly for the 4-atom spectra; Thue-Morse `m=1..6` moment gaps exact;
   - Bernstein bounds verified for `γ=1.5,2.5,3.5` at `n=5,20,80`;
   - exact 2D SU(2) principal tuning: refined threshold `s*=2.1225989508054868832…/√σ` (report value `2.122598951` confirmed; `u*=2s²/3=3.003617537307…`); Hankel determinants for both sectors strictly positive through `k=4`;
   - **exact 3D (2+1D) Z2 gauge computation:** on fine `2×2×2 → coarse 2×2×1` (time block `L_t=2`) and fine `4×2×1`/`2×4×1 → coarse 2×2×1` (even spatial blocks `L_x=2`, `L_y=2`), all 4 spatial centre twists align exactly and the gauge-orbit map is exactly **256-to-1 onto all 512 coarse orbits** (`131072` fine orbits), confirming uniform fibres and even-block sector matching in a genuine 3D finite-group system.

6. **Actual 4D SU(2) Wilson status:** `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)` remain `OPEN`. The new reduction identifies exactly what remains: `(MOM)_s` (integer-time twisted free-energy convergence, already expressible via raw torus partition ratios) plus `(U)_s` (`T_*=0`, uniform small-`t` tightness at every `t>0`), plus Hankel strict positivity for `(P)`. No actual-Wilson estimate of `(MOM)` or `(U)` is proved here.

---

## 1. Exact setting and inherited definitions

Fix `s>0`, `N→∞`, a centre sector `e` and the normalized positive trace-class finite-`N` Wilson transfer operator `R_{N,s}=T_{N,s}/‖T_{N,s}‖=e^{-H_{N,s}/N}`, `H_{N,s}=⊕_e H_{N,s,e}`, energies `E_{e,j}^{(N,s)}≥0`, excited traces
\[
L_{e,N}^{(s)}(t)=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}\quad(t>0),\qquad
X_N(s)=\log\!\bigl(1+\sum_e L_{e,N}^{(s)}(s_N)\bigr),
\]
with `j_0=1`, `j_{e≠0}=0` (`QUOTE`/`PROVED` finite-`N` identities, CONTINUUM_HAM §1; report/034/036/039). `(CTL)_s` is `∀e∀t>0: L_{e,N}^{(s)}(t)→L_{e,\infty}^{(s)}(t)<∞`; under `(CTL)_s`, `(P)` is equivalent to infinitely many atoms in every sector, and `(FV-LIM)_s ⇔ (CTL)_s∧(P)` (`QUOTE` CONTINUUM_HAM Thm 2.1/2.2, Cor. 2.2; re-derived in report/036/039).

For fixed sector `e` (dropped below), define `λ_{N,j}:=e^{-sE_{N,j}}\in(0,1]`. Then
\[
L_N(t)=\sum_j\lambda_{N,j}^{\,t/s},\qquad
p_m^{(N)}:=L_N(ms)=\sum_j\lambda_{N,j}^{m}\quad(m\in\mathbb N_{\ge1}).
\]
Write `(MOM)_s` for convergence of `p_m^{(N)}→p_m∈[0,\infty)` for every `m≥1` (all sectors), and `(U)_s` for `∀t>0: sup_N Σ_e L_{e,N}(t)<∞` (equivalently `T_*^e=0` in every sector; note monotonicity `L_N(t')≤L_N(t)` for `t'≥t` makes `{t:M(t)<∞}` upward closed).

---

## 2. New independent method: Hausdorff moments and the tightness exponent

### 2.1 Theorem A (time-cutoff / moment criterion; `PROVED`)

Assume `(MOM)_s` in sector `e`. Let `M(t)=sup_N L_N(t)` and `T_*=inf{t>0:M(t)<∞}` (with `inf∅=∞`). Then:

1. `T_*≤s<∞`: convergence of `p_1^{(N)}=L_N(s)` gives `M(s)<∞`.
2. For every `t>T_*`, `L_N(t)` converges to a finite limit `L(t)`. In particular, if `T_*=0`, then `L_N(t)` converges finite for every `t>0`, i.e. `(CTL)_s` holds in sector `e`.
3. Conversely `(CTL)_s` in sector `e` implies `(MOM)_s` and `T_*=0`. Hence
   \[
   \boxed{\ (CTL)_s\iff (MOM)_s\ \wedge\ (U)_s\ } \qquad\text{(all sectors).}
   \]
4. If `T_*>0`, convergence at the boundary `t=T_*` is not decided by `(MOM)_s`: it holds if `T_*/s∈ℕ` (sample point), examples below give both convergence and nonconvergence at `t=T_*` even with `M(T_*)<∞`, while all sample moments converge.

**Proof.** Let `t>T_*`. By definition of `T_*` and monotonicity choose `t_0` with `T_*<t_0<t` and `M(t_0)<∞`. Set `γ=t/s`, `γ_0=t_0/s∈(0,γ)`, and pick an integer `m>γ_0`. Fix `δ∈(0,1)`. On `[δ,1]`, `x↦x^{γ-m}` is continuous; Weierstrass (e.g. Bernstein on a rescaled interval) gives polynomials `Q_d` with
\[
\eta_d:=\sup_{x∈[δ,1]}\bigl|x^{m}Q_d(x)-x^\gamma\bigr|/x^\gamma\to0\quad(d\to\infty)
\qquad\text{(explicit rate in §2.2).}
\]
Put `P_d(x)=x^mQ_d(x)` (a polynomial with `P_d(0)=0`, all powers `≥m≥1`). For every `N` split at `λ<δ`:
\[
\bigl|L_N(t)-\sum_jP_d(\lambda_{N,j})\bigr|
\le \underbrace{\sum_{\lambda\ge\delta}\lambda^{\gamma}\bigl|1-\lambda^{m-\gamma}Q_d(\lambda)\bigr|}_{\le\,\eta_d\,L_N(t_0)}
+\underbrace{\sum_{\lambda<\delta}\lambda^{\gamma}}_{\le\,\delta^{\gamma-\gamma_0}L_N(t_0)}
+\underbrace{\sum_{\lambda<\delta}|P_d(\lambda)|}_{\le\,C_{Q_d}\delta^{m-\gamma_0}L_N(t_0)},
\]
using `λ^γ≤λ^{γ0}` on `[0,1]` and `λ^{m-γ0}≤δ^{m-γ0}` for `λ<δ`. Therefore
\[
\bigl|L_N(t)-\sum_jP_d(\lambda_{N,j})\bigr|\le
E_d(\delta)\,M(t_0),\qquad
E_d(\delta):=\eta_d+\delta^{\gamma-\gamma_0}+C_{Q_d}\delta^{m-\gamma_0}.
\tag{A1}
\]
For each fixed `d`, `Σ_jP_d(λ_{N,j})` is a finite linear combination of sample moments `p_k^{(N)}` with `m≤k≤m+\deg Q_d`; by `(MOM)_s` it converges as `N→∞`. Choose `δ_k→0` and `d_k→∞` fast enough that `E_{d_k}(δ_k)→0`. Then `(L_N(t))_N` is Cauchy: for `N,N'`, `|L_N-L_{N'}|≤2E_{d_k}(δ_k)M(t0)+|Q_{d_k}(N)-Q_{d_k}(N')|`; take `N,N'→∞` then `k→∞`. Its limit is finite since `L_N(t)≤M(t0)<∞` (for `t≥t0`). This proves (2). Items 1 and 3 are immediate; item 4 by the pulses of §2.3. ∎

**Interpretation and relation to report.** report Theorem A1 expressed `(CTL)_s` via raw twisted torus partition ratios at integer time multiples `ms` and gave a counterexample to integer-time convergence alone (their `E_N=N`, `M_N≈e^{0.75N}`). Theorem A identifies the missing hypothesis exactly: the single scalar exponent `T_*=0` (all-small-`t` tightness `(U)`). report's Vitali propagation used convergence at a sequence with finite accumulation point; Theorem A instead exploits **positivity and integer sample accumulation at ∞**, obtaining convergence on `(T_*,∞)` from moments plus one tightness level, with explicit quantitative error. Both agree on the logical strength; neither proves `(U)` or `(MOM)` for actual Wilson.

### 2.2 Quantitative finite-moment extrapolation (`PROVED`)

The proof of Theorem A supplies an explicit construction and bound. On `[δ,1]`, put `u=(x-δ)/(1-δ)` and `g(u)=(δ+(1-δ)u)^{γ-m}`. Its Bernstein polynomial `B_n g(u)=Σ_{k=0}^n g(k/n)C(n,k)u^k(1-u)^{n-k}` satisfies the elementary Taylor bound
\[
\sup_{u∈[0,1]}|B_ng(u)-g(u)|\le\frac{1}{8n}\sup_{u∈[0,1]}|g''(u)|
=\frac{(1-\delta)^2}{8n}\sup_{x∈[δ,1]}|\gamma-m|\,|\gamma-m-1|\,x^{\gamma-m-2}.
\tag{A2}
\]
Setting `Q_n(x):=B_ng((x-δ)/(1-δ))` and `P_n(x)=x^mQ_n(x)` yields (A1) with an explicit `η_n=O(n^{-1})` (for `γ-m∉{0,1}`) and explicit `C_{Q_n}=sup_{u∈[0,1]}|B_ng(u)|≤sup_{x∈[δ,1]}x^{γ-m}`. In particular, for any fixed `t0∈(0,t)`, `δ,N→∞`,
\[
|L_N(t)-L(t)|\le 2E_{d}(\delta)M(t_0)
+\sum_{k\le m+\deg Q_d}|c_k|\,|p_k^{(N)}-p_k|,
\]
where `P_d(x)=Σc_kx^k`. Checks S3 verify (A2) for `γ=1.5,2.5,3.5` (also the Lipschitz bound `γ/(2√n)` for `γ=1.5`) and verify that any degree-≤3 polynomial with zero constant term has equal expectation on the PTE pair (first differing moment is `p4`).

### 2.3 Sharpness counterexamples (`COUNTEREXAMPLE`, exact rational families)

Let `s=1` and take a single excited energy `E_N=N\log2` with multiplicity `M_N` (i.e. `λ_N=2^{-N}`), so `L_N(t)=M_N2^{-Nt}`.

- **Boundary oscillation with finite `M(1/2)` and `(MOM)` holding:** `M_N=2^{⌊N/2⌋}`. Then `L_N(m)=2^{⌊N/2⌋-Nm}→0` for every `m≥1` (`p_m=0`), `L_N(t)→0` for every `t>1/2`, `L_N(t)→∞` for every `0<t<1/2`, and `L_N(1/2)=1` (`N` even) vs `2^{-1/2}` (`N` odd). Thus `T_*=1/2`, `M(1/2)=1<∞`, `L_N(1/2)` does not converge: the theorem's `t>T_*` restriction and the boundary caveat are sharp. (`checks` S1 exact.)
- **Boundary convergence:** `M_N=⌊√(2^N)⌋` (`isqrt`). Then `L_N(m)→0` all `m≥1`, `T_*=1/2`, and `L_N(1/2)=M_N2^{-N/2}→1`; for `t<1/2` it diverges. Boundary can pass or fail.
- **Boundary at a sample point `T_*=1`:** `M_N=2^N`. Then `L_N(1)=1` exactly, `L_N(m)=2^{N(1-m)}→0` for all `m≥2`, `L_N(t)→∞` for `t<1`, `→0` for `t>1`; so `(MOM)` holds, `T_*=1`, and below-boundary `(CTL)` fails while `t=1` converges.
- **All moments zero, mass escaping:** the first pulse has `p_m=0` for all `m≥1`, yet no finite trace limit at `t<1/2`. Hence moments alone (without `(U)`) cannot detect escaping mass or define a limit spectrum. This complements report/034/036/039 escape/pile-up examples by locating them relative to `T_*`.

---

## 3. Hankel no-escape criterion (`PROVED`)

Assume `(CTL)_s` in sector `e`. By CONTINUUM_HAM Thm 2.1, `L_{e,N}(ms)→p_m=Σ_a c_aλ_a^m`, where `{λ_a∈(0,1]}` are the distinct surviving energies (`λ=e^{-sE}`) with finite positive integer multiplicities `c_a`, and the number of distinct `λ_a` is finite iff `(P)` fails in sector `e`. Define the Hankel matrix
\[
H_k:=(p_{i+j})_{1≤i,j≤k}\in\mathbb R^{k×k}\quad(k\ge1).
\]
**Theorem B.** For every `k≥1`,
\[
\det H_k=\sum_{a_1<\cdots<a_k}\Bigl(\prod_{r=1}^kc_{a_r}\lambda_{a_r}^2\Bigr)
\Bigl(\det[\lambda_{a_r}^{\,i}]_{1≤i,r≤k}\Bigr)^2\ge0
\tag{B1}
\]
(Cauchy-Binet with `H_k=V\,diag(c_aλ_a²)\,V^T`, `V_{i,a}=λ_a^i`). Hence `det H_k>0` iff at least `k` distinct surviving energies exist. Therefore:
\[
\boxed{\ (P)\text{ in sector }e\iff \det H_k^{(e)}>0\ \ \forall k\ge1\ }
\]
and if the limit has exactly `r_e` distinct finite atoms, `det H_k>0` for `k≤r_e` and `det H_k=0` for `k≥r_e+1`. Equivalently `(FV-LIM)_s ⇔ (MOM)_s∧(U)_s` plus strict positivity of all sector Hankel minors. The criterion uses only sample moments, not re-summation; it is a finite-rank/Sylvester-Kronecker test in moment form.

**Exact certificates (`checks` S2):**
- PTE(4,3): `A={1,5,8,12}/13`, `B={2,3,10,11}/13`; `p1=2`, `p2=18/13`, `p3=14/13` agree; `p4(A)-p4(B)=720/28561` (`25458/28561` vs `24738/28561`); `H1>0`, `H2>0`, `H3>0`, `H4>0` differ first in the `(2,2)` entry; `det H5=0` exactly for both (rank 4).
- Thue-Morse `m=1..6`: equal power sums through `m-1`, exact gap at `m` (`-1,4,-48,1536,-122880,23592960`).
- 2D SU(2) principal limits (below): both centre sectors have `det H_k>0` through `k=4` (numerically `~10^{-5}` down to `~10^{-144}`; high-precision Decimal evaluation).

---

## 4. All-L anisotropic block-spin equivariance (`PROVED`)

Let `G` be a compact connected gauge group with finite centre `Z(G)`, `A` any positive gauge-invariant action on the periodic four-torus of lattice sizes `(L_1S_1,L_2S_2,L_3S_3;L_0M)` with trace-class positive transfer operator, and `L_0,L_1,L_2,L_3≥1`. Let `Q_b` be the aligned straight-path map
\[
V_{y,\mu}:=\prod_{j=0}^{L_\mu-1}U_{\,L y+j e_\mu,\ \mu}\quad(\mu=0,1,2,3),\qquad
L y:=(L_1y_1,L_2y_2,L_3y_3,L_0y_0),
\]
with exact pushforward `e^{-(\mathcal B_{\mathbf L}A)(V)}:=∫_{Q_b^{-1}(V)}e^{-A(U)}\,dν_V(U)` (conditional Haar probability on the fibre).

**Theorem C (all-L anisotropic sectorwise equivariance).**
1. **Total power traces:** `Z^{\rm tor}_{\rm fine}((L_iS_i);L_0M;A)=Z^{\rm tor}_{\rm coarse}((S_i);M;\mathcal B_{\mathbf L}A)` for every `M≥1`; hence `spec_{≠0}(T_A(L_1S_1,L_2S_2,L_3S_3)^{L_0})=spec_{≠0}(T_{\mathcal B_{\mathbf L}A}(S_1,S_2,S_3))` with multiplicities.
2. **Twist intertwining:** for every centre twist `k` around any spatial cycle and every aligned coarse plane `x_ν=c`, the fine aligned plane `x_ν=L_νc` satisfies
   \[
   Q_b\circ C_k^{f}(L_\nu c)=C_k^{c}(c)\circ Q_b,
   \]
   for every `L_ν≥1` (even or odd). Consequently all centre-sector projections `Π_e^c,Π_e^f` (dual to spatial Polyakov holonomies in `H_1(T^3;Z(G))`) intertwine, and for all `M≥1`
   \[
   \operatorname{Tr}(\Pi_e^c\,T_{\mathcal B_{\mathbf L}A}(S)^M)
   =\operatorname{Tr}(\Pi_e^f\,T_A(L_1S_1,L_2S_2,L_3S_3)^{L_0M}),
   \]
   i.e. `spec_{≠0}(T_A(L_1S_1,L_2S_2,L_3S_3)^{L_0})_e = spec_{≠0}(T_{\mathcal B_{\mathbf L}A}(S_1,S_2,S_3))_e` with the **same** label `e` for all `L_\mu≥1`.
3. **Physical normalizations:** for isotropic `L_0=L_1=L_2=L_3=L` and `N'=N/L`, `E_{e,j}^{(N',s)}(\mathcal B_LA)=E_{e,j}^{(N,s)}(A)` and `L_{e,N'}^{(s)}(t;\mathcal B_LA)=L_{e,N}^{(s)}(t;A)`; for spatial-only `L_0=1,L_i=L`, one gets equality `spec_{≠0}(T_A(LS)) = spec_{≠0}(T_{\mathcal B_LA}(S))` at the same temporal spacing. `(CTL)_s` along `N_K=L^KN_0` is equivalent to fixed-coarse trace convergence `(RG-LIM)_s` for every `L≥2` (no oddness).

**Proof.** (1) `Q_b` is a surjective compact-group homomorphism on link variables; Fubini over Haar fibres gives partition-function equality for all M; equality of all positive power traces determines the nonzero eigenvalue multiset by the Fredholm determinant. (2) A fine link based at `x_ν=L_νc` in direction `ν` is the first factor (`j=0`) of exactly one coarse link in the plane `y_ν=c`, and no other coarse link contains it; flipping all such fine links by a centre element `z` multiplies each coarse link in the plane by `z` once, so `Q_b(C_k^f(L_\nu c)U)=C_k^c(c)Q_b(U)` for every `L_ν≥1`. Hence twisted partition functions (or pushforward with twist insertions) agree for all `M`, and Fourier inversion over centre characters gives the sectorwise trace identity. (3) Specialize the spectral identity and use `E=-N'\log r_c=-N\log r_f` (with `r_c=r_f^{L}`). ∎

**Cofinal-sequence caveat (`PROVED`/`COUNTEREXAMPLE` abstract).** `(RG-LIM)_s` along a **single** cofinal sequence `{L^KN_0}` is equivalent to `(CTL)_s` along that subsequence, not automatically along all `N`: choosing independently a positive trace-class operator tower along even `N` with convergent traces and along odd `N` with an `O(1)` oscillating level (each tower admitting positive `N`-th roots as in report §3) satisfies the dyadic block relation while full `(CTL)_s` fails. Full `(CTL)_s` requires all cofinal bases or direct all-`N` convergence, as noted in report/036; no conflict found.

---

## 5. Certified computation (independently reproducible)

`checks.py` is pure Python 3 stdlib, deterministic, reads no files; `checks.log` records **69 PASS / 0 FAIL**. Summary:

### 5.1 Inherited constants and 2D SU(2) principal benchmark
- Exact `c=1/8192`, `2c=1/4096`; 60-digit `Decimal`: `δ=e^c−1=0.0001220777633837710765035…`, `a_*=log(1/δ)=9.01085231150215730609079738…` - matches report/366/417 authoritative digits.
- Exact 2D SU(2) principal tuning (`σ=1`): from `Z(u)=Σ_{m≥0}e^{-u m(m+2)}`, solving `log Z(u)=c` gives `u*=3.003617537307035817174…`, hence
  \[
  s_*=\sqrt{3u_*/2}=2.1225989508054868832175916\ldots
  \]
  confirming report/039 value `2.122598951` to `1.95×10^{-10}` (quote refined digits; the 9-digit report value is correct rounding).
- At `s=1`, sector traces `L_0(s=1)=0.004828062529…` (even `m≥2`), `L_1(s=1)=0.135380683239…` (odd `m`). Both sectors' Hankel determinants `det H_k`, `k=1..4`, are strictly positive in 55-digit arithmetic (e.g. `e=1`: `1.83e-2, 6.91e-13, 1.41e-43, 4.77e-105`), certifying `(P)` in the 2D model via Theorem B alongside exact Bessel asymptotics (`QUOTE`/`PROVED` 2D only).

### 5.2 Exact 3D (2+1D) Z2 gauge orbit/fibre/twist verification
We enumerate gauge orbits exactly on periodic 2+1D Z2 lattices with periodic temporal and twisted spatial boundary conditions `k=(kx,ky)∈Z2^2` (four spatial twist sectors). Gauge fixing uses a non-wrapping spanning tree; `131072=2^{17}` fine orbits and `512=2^9` coarse orbits are exact integers.

| blocking `L=(Lx,Ly,Lt)` | fine lattice | coarse lattice | twist alignment all k | orbit fibre map |
|---|---|---|---|---|
| `(1,1,2)` (even time block) | `2×2×2`, E=24 | `2×2×1`, E=12 | exact | 131072 → 512, **256 preimages each** |
| `(2,1,1)` (even x block) | `4×2×1`, E=24 | `2×2×1`, E=12 | exact | 131072 → 512, **256 preimages each** |
| `(1,2,1)` (even y block) | `2×4×1`, E=24 | `2×2×1`, E=12 | exact | 131072 → 512, **256 preimages each** |

For all four spatial twists `(0,0),(1,0),(0,1),(1,1)`, the blocked physical link map sends the fine twist mask to the coarse twist mask exactly (`S5.twist_align_*`), and each coarse orbit has exactly `256` fine orbit preimages (`S5.uniform_fibre_*`). This is an exact finite-group 3D check of even-factor sectorwise equivariance and axis-anisotropic spatial/time blocking, beyond the 2D checks of report/034/036/039. (It certifies orbit/fibre structure, not an interacting 4D Wilson bound.)

---

## 6. Red-team audit, agreements, and consumer bridge

**Agreements / inherited checks.**
- `T_*=0` criterion agrees with report's `(CTL)⇔(U)+(V)` and Vitali corollary; ours substitutes integer moments + tightness threshold and proves sharpness of `T_*` and the boundary caveat.
- PTE/Thue-Morse exact differences and `H_k` positivity agree with report §2.1-2.2; we add the exact Hankel rank characterization of `(P)` and check `H_5=0` exactly for 4-atom spectra.
- All-L even sectorwise equivariance agrees with report/036/039; we extend it to arbitrary anisotropic `L_i≥1`, arbitrary compact connected finite-centre `G`, and certify even blocks in a 3D Z2 model. No correction to report/036/039 is needed on this point; report's anisotropic total identity is recovered and sectorwise refined.
- Refined `s*=2.122598950805486883…` confirms report's 9-digit `2.122598951`; no erratum. No conflict with report/376/417 constants.

**Failure points / what is *not* proved.**
- `(MOM)_s` alone is strictly weaker than `(CTL)_s` (pulse examples; report integer-time counterexample).
- `(U)_s` at one fixed `t0>0` is not enough for `(CTL)_s` below `t0`; Theorem A only concludes `(CTL)` on `(T_*,∞)`.
- The boundary `t=T_*` is not decided by `(MOM)` even with bounded `M(T_*)`; do not assert convergence there without a direct argument (e.g. integer sample point).
- Hankel positivity applies only **after** `(CTL)` gives a finite counting-measure limit; `(MOM)` alone with escaping mass gives all `p_m=0` and degenerate Hankel matrices, so the Hankel test cannot replace `(U)_s`.
- `(RG-LIM)` along one cofinal block sequence is not equivalent to full all-`N` `(CTL)` without all-base agreement.
- Linear transfer/positivity/block bookkeeping alone cannot supply `(MOM)` or `(U)` for actual 4D Wilson; fixed-`β` 2D Z2/SU(2) and strong-coupling escape show RP+block roots alone have no compactness.

**Consumer bridge (minimal named targets for actual 4D SU(2) Wilson).**
1. **Target M (integer-time twisted free energies):** at fixed `s>0`, for every `e∈Z2^3` and `m≥1`, prove convergence of `L_{e,N}(ms)` (equivalently by the centre-character dictionary: convergence of the eight bulk-subtracted twisted torus partition ratios at time extents `ms`; report Thm A1). Use raw torus partition/cluster/RG bounds; no all-real-`t` analytic continuation is needed here.
2. **Target U (UV tightness threshold):** prove `T_*^e=0`, i.e. `∀t>0 sup_N L_{e,N}(t)<∞` (equivalently a uniform small-`t` trace/density-of-states bound, not implied by single-time `(B_tun)` at `s`). Adaptive spin/tail truncation or coarse-action compactness `(UB)_s`/`(ALIM)_s` would feed this; a single `(B_tun)` bound is insufficient (Hölder with growing Hilbert dimension loses uniformity).
3. **Target P (no escape):** once M+U hold, verify `det H_k^{(e)}>0` for all `k` in every sector (or prove the small-`t` limit is non-finite / limit transfer operator injective with infinite-rank spectrum). Equivalently `(FV-LIM)`.
4. **Target R (all-L fixed-coarse convergence):** by Theorem C one may use any `L≥2` including `L=2` and anisotropic blocks; prove convergence of the eight sector traces of `A_K^{(N_0)}` at fixed coarse torus for all cofinal bases (or direct all-N traces). The shortest concrete circularity-free target remains fixed-coarse `L=2` exact coarse-action convergence plus tightness; neither is known for actual 4D Wilson.

---

## 7. Ledger

| Item | Label | Location |
|---|---|---|
| Time-cutoff/moment criterion `(CTL)_s⇔(MOM)_s∧(U)_s`, `T_*` threshold, boundary caveat | `PROVED` + explicit `COUNTEREXAMPLE` pulses | §2.1, §2.3; checks S1 |
| Quantitative Bernstein finite-moment extrapolation (A1)-(A2) | `PROVED`; numeric bounds | §2.2; checks S3 |
| Hankel no-escape `(P)` criterion and exact Cauchy-Binet proof | `PROVED`; exact PTE/Thue-Morse certificates | §3; checks S2 |
| All-L anisotropic straight-path sectorwise equivariance, aligned twist intertwining, arbitrary compact connected finite-centre group | `PROVED` | §4; checks S5 |
| Cofinal-sequence caveat for `(RG-LIM)` | `PROVED`/abstract counterexample; agrees report/036 | §4 |
| 2D SU(2) exact `s*` refined and Hankel positivity; 3D Z2 exact orbit/fibre/twist table | `PROVED` exact/numeric/Certified computation | §5; checks S4-S5 |
| Inherited constants `c,δ,a_*`; report even-L correction; PTE/Thue-Morse | audited/confirmed | §5-§6; checks S0/S2 |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`; minimal targets M+U+P | **`OPEN`** | §0, §6 |

**Final line:** Independent Hausdorff-moment method proves the sharp equivalence `(CTL)_s ⇔` integer-time moment convergence `+` all-small-time tightness `T_*=0`, an explicit finite-moment extrapolation bound, and the exact Hankel no-escape criterion; all-L anisotropic sectorwise block-spin equivariance (even factors) is proved and certified in exact 2D SU(2) and 3D Z2 gauge computations, while actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)` remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
