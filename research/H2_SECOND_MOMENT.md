# H2_SECOND_MOMENT - Spectral/Schur second-moment attack on `(H2)` for the coarse block chain

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Exact operator form.** On a torus with `n'=bn`, write `E'_{n'}(f)=a⟨f,B'f⟩_{µ'}`, `E_n(F)=a⟨F,BF⟩_µ`, `a=(L/n)^d`, `U` for pullback by the block map `c`, `Q=UU^*` the conditional-expectation projection and `P=I−Q`. Then `(H2)`, i.e. `S(n',n;C_A,C_B)`, is the two-block operator inequality
   \[
   (1/(aC_A))\,P+(1/C_B)\,UBU^*\preceq B'\quad\text{on }L^2(\mu').
   \]
   Its exact feasible region is given by a Schur complement: `C_A≥C_A^{min}:=1/(aλ_⊥)`, where `λ_⊥=inf σ(PB'P|_{PH'})` is the **compression** (fibre) gap, and for `λ_A=1/(aC_A)`, `C_B≥λ_max(S_{λ_A}^{-1/2} B S_{λ_A}^{-1/2})` with `S_{λ_A}=B'_{∥∥}−B'_{∥⊥}(B'_{⊥⊥}−λ_AI)^{-1}B'_{⊥∥}`. (`PROVED`, §1.3.) In particular `C_A` and `C_B` are **not** functions of the global Poincaré constants alone; the off-diagonal leakage `B'_{⊥∥}=PB'U` and the compression matter.
2. **Variance/Poincaré dictionary.** If the fine cube chain has normalized gap `λ_f` (`K'=I−B'` has spectral radius `1−λ_f` on mean-zero) and the coarse form has spectral top `Λ_c=a||B||≤a`, then the elementary variance decomposition gives the exact sufficient constants
   \[
   C_A=1/(aλ_f),\qquad C_B=\Lambda_c/(aλ_f).
   \]
   Equivalently `Var(f)≤E'(f)/(aλ_f)`. These are valid but numerically very lossy: in the 4D free-scalar alias test at `n=2`, `C_B=Λ_c/ϖ_f=25.7`, the leakage-corrected spectral bound (1.9) gives `42` at `C_A=∞`, and the exact optimum is `1.35`. (`PROVED` for the implication; `NUMERICAL` for the loss.)
3. **Gaussian alias-block model.** On first chaos the exact problem diagonalizes into `b^d`-dimensional alias blocks with condition `(1/C_A)(I−bb^*)+(1/C_B)R(K)bb^*\preceq\operatorname{diag}(D_\nu)`; we solve it exactly by Schur complement. In 1D (`b=2`, `n'=2n`, `L=2n+4`) `C_A=1` is admissible (`C_A^{min}≈0.86-0.98`), the leakage is tiny (`ℓ²≈10^{-4}`-`10^{-5}`), exact `C_B^{opt}(C_A)=R_B+O(10^{-4})`, and `C_B−1≈(0.73-0.78)/n` (summable along dyadic `n_j`). (`PROVED` for alias reduction; `NUMERICAL` for the tables.)
4. **4D free scalar Gaussian (first chaos).** Unlike 1D, `C_A=1` is **not** admissible: `C_A^{min}=1.571,1.342,1.239` at coarse `n=2,3,4` (mass² `0.1`). The data fit `C_A^{min}≈1+0.71/n` and `C_B^{opt}(∞)=R_B≈1+0.53/n`; at a uniform `C_A=2`, `C_B≈1.350,1.212,1.155`. Along dyadic coarse cubes `n_{j-1}=2^{j-1}n_0` the product is bounded (`≈exp(2·0.53/n_0)<2` for `n_0=2`). (`NUMERICAL`; only first chaos, see caveat §2.4.)
5. **SU(2) perturbation.** At strong coupling v7's `(F),(X),(D)` certificate gives explicit series: `C_A=1+(α_1+η_1)β_W+O(β_W²)`, `C_B=1+η_1β_W+O(β_W²)`, with `α_1=(18n'−3)/(4n'^2)`, `η_1=(9/2)(2+3/n')²→18`. These are lossy and at fixed `β_W` do not tend to 1 as `n'→∞`; they cannot be iterated across intermediate tower laws (which are not Wilson). The fine BP constant alone controls only `(A)` (`C_A=1/ϖ_f`), never `(B)`. At weak coupling, linearization is a vector Gaussian alias problem; no controlled nonabelian weak-coupling `(H2)` estimate exists. (`PROVED-CONDITIONAL` on v7 Thm 114/118-120; weak-coupling part `PROOF SKETCH WITH GAPS`/`CONJECTURE`.)
6. **Dyadic tuning target.** Exact `(H2)` along `n_j=2^j n_0` is equivalent to: `sup_j C_{A,j}^{min}<∞` and a choice `C_{A,j}≤C_A` with `∑_j log C_{B,j}^{min}(C_{A,j})<∞`. A clean sufficient quantitative shape (met by the free scalar) is `C_{A,j}≤C_A`, `C_{B,j}≤1+K/n_{j-1}`, which gives `Γ≤exp(2K/n_0)`. The missing SU(2) inputs are uniform-in-volume bounds on the four spectral/leakage quantities in (1), or equivalently v7's `(F),(X),(D)` for every intermediate block law. (`PROVED-CONDITIONAL`; open.)

---

## 1. Exact second-moment / Dirichlet-form framework

### 1.1 Objects and normalization - definitions

Let `µ'` be a gauge-invariant probability measure on the fine torus `Λ_{bL}` (or a finite box), `c:Λ_{bL}→Λ_L` a block map, `µ=c_*µ'`. Let
\[
E'_{n'}(f)=\frac1{n'^d}\sum_{x'} \mu'\big((f-P'_{x'}f)^2\big),\qquad
E_n(F)=\frac1{n^d}\sum_y \mu\big((F-P_yF)^2\big),
\]
where `P'_{x'},P_y` are conditional expectations given the exterior of a fine/coarse cube. Put
\[
K'=\frac1{|X'|}\sum_{x'}P'_{x'},\quad B'=I-K',\qquad
K=\frac1{|X|}\sum_y P_y,\quad B=I-K,
\]
collecting constants on a torus: `|X'|=(bL)^d`, `|X|=L^d`, and
\[
a'=\frac{|X'|}{n'^d}=\Big(\frac{bL}{n'}\Big)^d,\qquad a=\frac{|X|}{n^d}=\Big(\frac{L}{n}\Big)^d.
\]
Then
\[
E'_{n'}(f)=a'\,\langle f,B'f\rangle_{\mu'},\qquad E_n(F)=a\,\langle F,BF\rangle_\mu,
\]
with `0≤B'≤I`, `0≤B≤I` (average of orthogonal projections). In the dyadic geometry `n'=bn`, `a'=a=(L/n)^d`; from now on `a'=a`. The Poincaré constants are
\[
\varpi':=a\inf\sigma(B'|_{\mathbf1^\perp}),\qquad \varpi:=a\inf\sigma(B|_{\mathbf1^\perp}).
\]
Thus `BP_{µ'}(n',\varpi')` is literally `⟨f,B'f⟩≥(ϖ'/a)Var(f)`. If `λ'` denotes the largest eigenvalue of `K'` on mean-zero, then `ϖ'=a(1−λ')` and
\[
\boxed{\operatorname{Var}_{\mu'}(f)\le \frac{1}{a(1-\lambda')}\,E'_{n'}(f)}
\qquad\text{equivalently}\qquad
\operatorname{Var}_{\mu'}(f)\le \frac{E'_{n'}(f)}{\varpi'}.
\]
(If one normalizes the Dirichlet form by `a=1`, this is literally “variance `≤(1−λ')^{-1}` times energy”; with gap parameter `κ'=1−λ'`, `Var≤E'/κ'`.) The same convention applies to `B` with `λ,κ=1−λ`.

Let `U:L²(µ)→L²(µ')`, `UF=F∘c` (an isometry since `c_*µ'=µ`), and `V=U^*=E[\,\cdot\,|c]`. Then
\[
Q:=UV=UU^*\quad\text{is the orthogonal projection onto }H_\parallel:=\operatorname{Ran}U,\qquad P:=I-Q
\]
onto `H_⊥`. For `f∈L²(µ')` write
\[
f=UF_f+r,\qquad F_f=Vf,\qquad r=Pf,\qquad
\mu'(\operatorname{Var}(f|c))=\|r\|^2,\qquad
\operatorname{Var}_{\mu'}(f)=\|r\|^2+\operatorname{Var}_\mu(F_f).
\]
The last identity is the **law of total variance / second-moment decomposition**. In operator language the lifted coarse form is `U B U^*=U B V` on `H_\parallel`.

### 1.2 Reformulation of `(H2)` - PROVED

Using `n'=bn` (`a'=a`), the split inequality `S(n',n;C_A,C_B)` is
\[
\frac1{C_A}\|Pf\|^2+\frac{a}{C_B}\langle F_f,BF_f\rangle_\mu
\le a\langle f,B'f\rangle_{\mu'}
\]
or, after dividing by `a`,
\[
\boxed{\ \frac1{aC_A}\,\|Pf\|^2+\frac1{C_B}\langle U F_f,UBU^*UF_f\rangle\le \langle f,B'f\rangle\ } \tag{1.1}
\]
for every real `f`. Equivalently
\[
\frac{1}{aC_A}\,P+\frac1{C_B}\,U B U^*\ \preceq\ B' \qquad\text{as quadratic forms on }L²(µ'). \tag{1.2}
\]
This is exact: no Gaussianity or translation invariance was used. The two separate bounds of Definition 99 are the two diagonal restrictions: (A) is `(aC_A)^{-1}P⪯B'`; (B) is `C_B^{-1}UBU^*⪯B'` on all of `L²(µ')` (not only on `H_∥`).

### 1.3 Exact Schur-complement characterization of the optimal constants - PROVED

Decompose `B'` relative to `H'=H_\parallel\oplus H_\perp`:
\[
B'=\begin{pmatrix}B'_{\parallel\parallel}&B'_{\parallel\perp}\\ B'_{\perp\parallel}&B'_{\perp\perp}\end{pmatrix},\quad
B'_{\parallel\parallel}=VB'U,\quad
B'_{\parallel\perp}=VB'P,\quad
B'_{\perp\parallel}=PB'U,\quad
B'_{\perp\perp}=PB'P.
\]
Here `B'_{\parallel\parallel}` acts on `L²(µ)` via `U`; `B'_{\perp\perp}` is an operator on `H_\perp`.

**Theorem 1 (exact feasible set; PROVED).** Let
\[
\lambda_\perp:=\inf\sigma(B'_{\perp\perp})\in[0,1].
\]
For given `C_A>0` set `λ_A:=1/(aC_A)`.
1. `(H2)` with constants `(C_A,C_B)` implies `λ_A≤λ_\perp`, i.e.
   \[
   \boxed{C_A\ge C_A^{\min}:=\frac1{a\lambda_\perp}.} \tag{1.3}
   \]
2. Assume `λ_A<λ_\perp` (or `λ_A=λ_\perp` with the inverse below understood on its support). Define the Schur complement on `L²(µ)`:
   \[
   S_{\lambda_A}:=B'_{\parallel\parallel}-B'_{\parallel\perp}\big(B'_{\perp\perp}-\lambda_A I\big)^{-1}B'_{\perp\parallel}\ \succeq0. \tag{1.4}
   \]
   Then `(H2)` holds with `(C_A,C_B)` if and only if
   \[
   \boxed{\ \frac1{C_B}B\ \preceq\ S_{\lambda_A}\ } \tag{1.5}
   \]
   as forms on coarse mean-zero functions. Thus for fixed admissible `C_A`, the optimal constant is
   \[
   \boxed{C_B^{\min}(C_A)=\lambda_{\max}\!\left(S_{\lambda_A}^{-1/2}\,B\,S_{\lambda_A}^{-1/2}\right)
   =\sup_{F\ne\mathrm{const}}\frac{\langle F,BF\rangle}{\langle F,S_{\lambda_A}F\rangle},} \tag{1.6}
   \]
   and `(H2)` holds exactly for `C_A≥C_A^{\min}`, `C_B≥C_B^{\min}(C_A)` (with `C_B^{\min}=∞` if `S_{\lambda_A}` is not positive definite on coarse mean-zero).
**Proof.** Matrix (1.2) is `diag(λ_A I_⊥,? )` mixed with `C_B^{-1}B` on `H_\parallel`:
\[
\begin{pmatrix}B'_{\parallel\parallel}-C_B^{-1}B&B'_{\parallel\perp}\\ B'_{\perp\parallel}&B'_{\perp\perp}-\lambda_A I\end{pmatrix}\succeq0.
\]
The bottom-right block must be nonnegative giving (1.3); then the Schur complement of the bottom-right block in this block matrix is exactly (1.5). Both are standard Schur-complement facts for bounded self-adjoint operators. ∎

**Consequences.**
- **No-leakage case** `B'_{\perp\parallel}=0` (i.e. `H_\parallel` is `B'`-reducing): `S_{\lambda_A}=B'_{\parallel\parallel}=VB'U` independent of `C_A`; one may take any `C_A≥C_A^{\min}`, and `C_B^{\min}=λ_{\max}((VB'U)^{-1}B)`.
- **Separate bound (A)**: `C_A^{\min}=1/(aλ_\perp)`. It is exactly the sharp constant in `µ'(Var(f|c))≤C_A E'_{n'}(f)`.
- **Separate bound (B)**: taking `C_A=∞` (`λ_A=0`) gives `C_B^{\min}(∞)=λ_{\max}(S_0^{-1}B)`, `S_0=B'_{\parallel\parallel}-B'_{\parallel\perp}B'_{\perp\perp}^{-1}B'_{\perp\parallel}`. Since `S_0⪯B'_{\parallel\parallel}`, generally `C_B^{\min}(∞)≥sup_F⟨F,BF⟩/⟨F,B'_{\parallel\parallel}F⟩`; the gap is precisely the leakage correction. Testing `f=UF` gives the necessary lower bound
  \[
  C_B\ \ge\ R_B:=\sup_{F\ne\mathrm{const}}\frac{\langle F,BF\rangle}{\langle F,VB'UF\rangle}. \tag{1.7}
  \]
- **Product/Gaussian check.** For product Haar at `n'=bn`, v7 Prop. 103(i) gives `E'_{n'}(UF)≥E_n(F)` (`n'=bn`), while v7 Thm 94(i) gives `E'_{n'}(UF)≤(bn/n')^4E_n(F)=E_n(F)`. Hence `B'_{\parallel\parallel}=B` and `S_0≥B`; `C_B^{\min}(∞)=1`. The example in Prop. 103(ii) shows `C_A` cannot be lowered below `(1+2/n')^{-1}` uniformly in `L`, while `C_A=1` is admissible. For the product **Gaussian** on first chaos, `B'=I/a`, `B=I/a`, `B'_{\perp\parallel}=0`, `λ_\perp=1/a`, so `C_A^{\min}=1`, `C_B^{\min}=1` exactly.
- **What fine BP implies.** If `BP_{µ'}(n',\varpi_f)` holds, then `f↦µ'(Var(f|c))≤Var(f)` gives (A) with `C_A=1/ϖ_f`. It gives **no** bound on (B): the coarse energy `E_n(F)` is not controlled by `Varµ(F)` from above from a Poincaré inequality, and Thm 94(i) gives the opposite inequality `E'_{n'}(UF)≤E_n(F)` for general measures. This is the key correction to the naive hope that fine BP alone implies `(H2)`.
- **Variance-to-energy sufficient condition (the “variance ≤ (1−λ)E” boxed condition).** Suppose one has a fine Poincaré constant `ϖ_f>0` and a coarse spectral-top bound `E_n(F)≤Λ_c Varµ(F)` with `Λ_c=a||B||≤a`. Then for every `f`,
  \[
  E'_{n'}(f)\ge \varpi_f\operatorname{Var}_{\mu'}(f)\ge \varpi_f\operatorname{Var}_\mu(F_f)\ge \frac{\varpi_f}{\Lambda_c}E_n(F_f),
  \]
  and also `E'_{n'}(f)≥ϖ_f µ'(Var(f|c))`. Hence `S(n',n;C_A,C_B)` holds with
  \[
  \boxed{C_A=\frac1{\varpi_f},\qquad C_B=\frac{\Lambda_c}{\varpi_f}.} \tag{1.8}
  \]
  (`PROVED`.) In normalized chain language `ϖ_f=a(1−λ_f)`, `Λ_c=a||B||`, so `C_B=||B||/(1−λ_f)`. This is the cleanest spectral sufficient condition using only global Poincaré and spectral-top data. It is valid but very lossy: for the 4D free scalar at `n=2`, `Λ_c/ϖ_f=25.7` (and the leakage-corrected spectral bound (1.9) gives `42` at `C_A=∞`) while exact `C_B^{min}(∞)=1.35` (`NUMERICAL`, §2.3).

### 1.4 Spectral sufficient condition with leakage - PROVED

Define the **normalized spectral coefficients** (dimensionless, using `B'`, `B`):
\[
\varepsilon_\perp:=\inf\sigma(B'_{\perp\perp})=\lambda_\perp,\qquad
\varepsilon_\parallel:=\inf\sigma(B'_{\parallel\parallel})\ \ (\text{on coarse mean-zero}),\qquad
\ell:=\|B'_{\perp\parallel}\|=\|PB'U\|.
\]
Also `β_{\max}:=\|B\|`, so `Λ_c=aβ_{\max}`. Note `ε_∥≥ε_f:=infσ(B')` because `B'≥ε_f I`, and `ε_∥≤ε_c` by Thm 94(i) (`VB'U≤B` in normalized form); also `ε_⊥≥ε_f`. Choose any `γ=λ_A\inf(0,λ_\perp)`, i.e. `C_A=1/(aγ)>C_A^{\min}`. Since `B'_{\perp\perp}−γI≥(λ_\perp−γ)I`, we have
\[
B'_{\parallel\perp}(B'_{\perp\perp}-\gamma I)^{-1}B'_{\perp\parallel}\ \preceq\ \frac{\ell^2}{\lambda_\perp-\gamma}I,
\]
so `S_\gamma⪰(ε_\parallel−\ell^2/(\lambda_\perp−\gamma))I`. Therefore:

**Proposition 2 (spectral sufficient condition; PROVED).** For any `γ\in(0,λ_\perp)` with `\ell^2<ε_\parallel(\lambda_\perp−\gamma)`, `(H2)` holds with
\[
\boxed{C_A=\frac1{a\gamma},\qquad
C_B=\frac{\beta_{\max}}{\varepsilon_\parallel-\ell^2/(\lambda_\perp-\gamma)}.} \tag{1.9}
\]
In unnormalized Poincaré constants `ϖ_\perp=aλ_\perp`, `ϖ_\parallel=aε_\parallel`, `Λ_c=aβ_{\max}`:
\[
C_B=\frac{\Lambda_c}{\varpi_\parallel-a^2\ell^2/(\varpi_\perp-1/C_A)}. \tag{1.10}
\]
In optimized form take `γ=(1−θ)λ_\perp` (`θ∈(0,1)`), so `C_A=1/[a(1−θ)λ_\perp]` and `C_B=\beta_{\max}/[ε_\parallel−\ell^2/(θλ_\perp)]`.

**Remarks.**
- If `\ell=0` (no leakage), (1.9) reduces (for `θ→1`) to any `C_A≥1/(aλ_\perp)` and `C_B≤β_{\max}/ε_\parallel`; the exact `C_B^{\min}` in (1.6) is generally smaller than this norm bound because it is a generalized eigenvalue, not a norm ratio.
- Even with small `\ell`, the denominator can be tiny if `ε_\parallel` is much smaller than `β_{\max}`; this happens badly in 4D (§2.3). Hence (1.9)-(1.10) are qualitative existence criteria, not sharp numerical constants. The sharp characterization is always (1.6).
- The quantities `\lambda_\perp,\varepsilon_\parallel,\ell` are precisely the operator-level versions of the three v7 inputs: `(F)` bounds the fibre term, `(X)`/`(D)` bound the exterior information/leakage; see §3.1.

### 1.5 Dyadic accumulation criterion - PROVED-CONDITIONAL (elementary)

On a dyadic tower `n_j=2^j n_0`, `L_j=2^j L_0`, `n_j=2n_{j−1}`, applying Theorem 1 at every step gives the following exact criterion.

**Corollary 3 (dyadic `(H2)` criterion; PROVED from Theorem 1).** `(H2)` holds along the tower with `C_{A,j}≤C_A` and `∏_{i=j}^k C_{B,i}≤Γ` if and only if there are numbers `C_{A,j}\in[C_{A,j}^{\min},C_A]` for which
\[
\sum_{j=1}^\infty \log C_{B,j}^{\min}(C_{A,j})<\infty,\qquad
\Gamma=\exp\Big(\sum_j\log C_{B,j}^{\min}(C_{A,j})\Big)<\infty. \tag{1.11}
\]
In particular, a sufficient dyadic target is
\[
\boxed{C_{A,j}^{\min}\le C_A\quad\text{for all }j,\qquad
C_{B,j}^{\min}(C_A)-1\le \frac{K}{n_{j-1}}\ \text{for some }K<\infty.} \tag{1.12}
\]
Then `∑_j(C_{B,j}-1)≤2K/n_0` and `Γ≤exp(2K/n_0)`. More generally any summable `b_j=C_{B,j}-1` works, e.g. `O(1/n_{j-1}^p)` for `p>0`-all positive powers are summable because `n_{j-1}=2^{j-1}n_0` grows geometrically; **bounded away from 1 is not** (`C_{B,j}-1≥c>0` gives product `≥(1+c)^k→∞`). The final BP constant is `ϖ_K≥min(ϖ_0,1/C_A)/Γ` and the gap is `m_*=16ϖ/(625e^2ℓ)` with `ℓ=n_0a_0` (v7 Cor. 102, QUOTE).

**Scale-margin warning.** Increasing `C_{A,j}` makes the fibre term weaker (easier) and can lower `C_{B,j}^{\min}(C_{A,j})`; taking `C_{A,j}\to\infty` gives the limit `C_B^{\min}(∞)`. Thus one is free to choose a large uniform `C_A` (at the cost of `min(ϖ_0,1/C_A)`), but if `C_{A,j}^{\text{min}}` is unbounded in `j`, no finite `C_A` works at all. Likewise if `C_B^{\min}(∞)-1≥c>0` for all `j`, product diverges. Both failures are possible for general measures (Prop. 132(iv) forces constants growing with torus volume for a specially constructed measure; this is why uniform-in-volume control is essential).

---

## 2. Gaussian alias-block model

### 2.1 Exact alias-block reduction - PROVED (first chaos)

Let `µ'` be a centred Gaussian scalar field on `Λ_{bL}` with translation-invariant covariance `C_f`, Fourier symbol `\hat C_f(k)`, precision symbol `\hat A_f(k)=1/\hat C_f(k)`. On first chaos `f=h^Tφ`, the fine/coarse Dirichlet forms are diagonal in Fourier:
\[
E'_{n'}(h^Tφ)=h^* Q_f h,\quad Q_f=\operatorname{diag}(q_{n'}(k)),\qquad
E_n(k^Tc)=k^* Q_c k,\quad Q_c=\operatorname{diag}(q_n^{A_c}(K)),
\]
where `q_n(k)=n^{-d}\sum_{r,s\in[0,n)^d}e^{-ik\cdot(r-s)}(A^{Dir}_{V_x})_{rs}^{-1}` and `A_c` is the coarse precision (`\hat A_c(K)=1/\hat C_c(K)`). The block map `P` aliases fine momenta to `K=bk mod 2π`. For block side `b` define
\[
m_b(k)=\frac1{b^d}\sum_{r\in\{0,\dots,b-1\}^d}e^{ik\cdot r},\qquad
w_\nu=\frac{m_b(k_\nu)}{b^{d/2}},\qquad
\hat C_c(K)=\sum_{\nu\in\{0,\dots,b-1\}^d}|w_\nu|^2\hat C_f(k_\nu),
\]
with aliases `k_\nu=(K+2πν)/b`. Define the unit vector `b` in `\mathbb C^{b^d}`,
\[
b_\nu=\frac{w_\nu\sqrt{\hat C_f(k_\nu)}}{\sqrt{\hat C_c(K)}},\qquad \|b\|=1,
\]
and the diagonal fine data and coarse scalar
\[
D_\nu=\frac{q_{n'}(k_\nu)}{\hat C_f(k_\nu)}=q_{n'}(k_\nu)\hat A_f(k_\nu),\qquad
R_K:=\frac{q_n^{A_c}(K)}{\hat C_c(K)}.
\]
Then the first-chaos `(H2)` at momentum `K` is exactly the `b^d×b^d` matrix inequality (the normalized form of `(G4)-(G5)` of `GAUSSIAN_H2.md`)
\[
\boxed{\ \frac1{C_A}(I-bb^*)+\frac1{C_B}R_K\,bb^*\ \preceq\ \operatorname{diag}(D_\nu).\ } \tag{2.1}
\]
Here `bb^*` is the rank-one orthogonal projection (we normalize `b`; `GAUSSIAN_H2`'s `\hat a` has norm `\sqrt{\hat C_c}` and must be normalized to read `I-\hat a\hat a^*` literally). Let `\mathbb D=\operatorname{diag}(D_\nu)`, `\bar D=b^*\mathbb D b`, `P_\perp=I-bb^*` and
\[
\mu_K:=\inf_{v\perp b}\frac{v^*\mathbb D v}{v^*v},\qquad
g_K:=P_\perp\mathbb D b.
\]
By the Schur complement of (2.1) in the basis `{b,b^\perp}`:
\[
\boxed{C_A\ge\max_K\frac1{\mu_K},\qquad
C_B\ge\max_K\frac{R_K}{\bar D_K-\langle g_K,(\mathbb D|_{b^\perp}-\alpha I)^{-1}g_K\rangle},\quad \alpha=\frac1{C_A}\le\min_K\mu_K.} \tag{2.2}
\]
(If the denominator vanishes or is negative at a `K` with `R_K>0`, that `K` is infeasible for that `C_A`.) The condition on `b^\perp` is exactly `α≤μ_K`; the Schur complement encodes the cross term `g_K` (**leakage**) omitted if one only tests `f=UF` (`C_B≥max_K R_K/\bar D_K=R_B`). Note `C_A` has no tradeoff for diagonal alias eigenvalues only if `g_K=0`; generally `C_B` diverges as `α↑μ_K` unless `g_K` is orthogonal to the bottom eigenspace. This is the exact first-chaos analogue of Theorem 1 and is what our code solves.

**Dictionary to §1.** In the `C_f^{1/2}`-normalized coordinates, `B'=\operatorname{diag}(D_\nu)/a`, `H_\parallel=\operatorname{span}(b)`, `B` in the `K` block is `R_K/a`, `λ_\perp=\min_K μ_K/a`, `ε_\parallel=\min_K \bar D_K/a`, `β_{\max}=\max_K R_K/a`, and `\ell^2=\max_K\|g_K\|^2/a^2`. Then (2.2) agrees with (1.6). This was checked numerically to `10^{-8}` in 1D (both full finite-torus coefficient computation and alias computation agree; see `h2_1d.log`, `alias_block.py`).

### 2.2 1D free scalar, full finite-torus and alias tables - NUMERICAL

We used `A_f=m²+2−S−S^*` on the periodic 1D torus, `b=2`, `n'=2n`, coarse torus `L=2n+4` (fine `M=2L`), and computed the exact Schur constants (1.6) plus the spectral quantities. All arithmetic double precision, not interval-certified. Selected outputs (`h2_1d.log`, `h2_1d_alias.log`):

| coarse `n` | `m²` | `C_A^{min}` | `C_B^{opt}(C_A=1)` | `R_B` | `ℓ²` | `ϖ_⊥=aλ_⊥` | `ϖ_∥=aε_∥` | `ϖ_f` | `ϖ_c` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 0.1 | 0.856991 | 1.270305 | 1.270305 | 1.65e-4 | 1.16687 | 0.19847 | 0.19847 | 0.22321 |
| 4 | 0.1 | 0.920283 | 1.163961 | 1.163961 | 3.65e-5 | 1.08662 | 0.41345 | 0.41345 | 0.43957 |
| 8 | 0.1 | 0.958366 | 1.088922 | 1.088922 | 1.12e-5 | 1.04344 | 0.66607 | 0.66607 | 0.68290 |
| 2 | 1.0 | 0.940171 | 1.192647 | 1.192647 | 1.83e-4 | 1.06364 | 0.70000 | 0.70000 | 0.72409 |
| 8 | 1.0 | 0.984334 | 1.051470 | 1.051470 | 2.79e-5 | 1.01591 | 0.92275 | 0.92275 | 0.92912 |

Alias-block extension to larger `n` (`mass=0.1`, `C_A=2`; `h2_1d_alias.log`):
`n=2: C_B=1.270305; n=4: 1.163961; n=8: 1.088922; n=12: 1.060305; n=16: 1.045561`.
Thus `n(C_B−1)=0.540,0.656,0.711,0.724,0.729 →≈0.73` at `m²=0.1`; at `m²=0.05`, `n=16` gives `0.777`. (Near massless prior `GAUSSIAN_H2` gives `≈0.88/n`.) Dyadic product `∏_{n=2,4,8,16}C_B≈1.683`.

**Observations (NUMERICAL, Gaussian first chaos).**
- In 1D, `C_A^{min}<1` for all `n`, so `C_A=1` is comfortably feasible; `ϖ_⊥>1>ϖ_f=ϖ_∥<ϖ_c`. The fiber gap is strictly larger than the global fine gap (fiber modes are UV), while the lifted coarse gap equals the global fine gap in all runs.
- Leakage `ℓ²=O(n^{-2})` is tiny; hence `C_B^{opt}(C_A)` differs from the necessary `R_B` by at most `6·10^{-4}` at `n=2,m²=0.05` and by `<10^{-4}` for `n≥4`. The crude spectral-norm bound (1.9) gives `C_B^{suff}(C_A=1)=15.85,4.87,2.19` at `n=2,4,8` (`m²=0.05`) versus exact `1.284,1.172,1.094`: valid but ~2-12× lossy.
- `C_B−1≈c/n`, hence along `n_j=2^j n_0` it is summable and `Γ=∏(1+c/n_{j-1})` stays bounded. This is the quantitative shape predicted in `GAUSSIAN_H2.md` §2.3, now confirmed with exact Schur constants and alias blocks.
- The exact `C_B^{opt}(C_A)` curve is flat in `C_A` once `C_A` is moderately above `C_A^{min}` (at `n=4,m²=0.1`, `R_B=1.1639607` and `C_B^{opt}=1.1639607` for all grid `C_A∈[0.93,10]`); optimum product is obtained at any `C_A` safely above threshold.

### 2.3 4D free scalar alias-block computation - NUMERICAL (first chaos)

We implemented (2.1)-(2.2) in 4D with `b=2`, `n'=2n`, coarse torus `L=2n+4` (`L=8,10,12` for `n=2,3,4`), using the separable Dirichlet sine basis for the local fine `q_{n'}(k)` and the exact torus Fourier kernel of `A_c=1/\hat C_c` for the coarse `q_n^{A_c}(K)` (hypercubic orbit grouping). All K-orbits are included (`h2_4d.log`; `run_4d_checks.py`).

| coarse `n` | `m²` | `C_A^{min}` | `C_B(C_A=1.6)` | `C_B(C_A=2)` | `R_B=C_B(∞)` | `aε_⊥` | `aε_∥` | `aε_f` | `aε_c` | `ℓ²` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 0.01 | 1.59247 | 1.67258 | 1.35599 | 1.35599 | 0.62795 | 0.00574 | 0.00574 | 0.00654 | 2.1e-7 |
| 2 | 0.1 | 1.57088 | 1.56571 | 1.35004 | 1.35004 | 0.63659 | 0.05435 | 0.05435 | 0.06130 | 2.0e-7 |
| 2 | 1.0 | 1.41949 | 1.30029 | 1.30029 | 1.30029 | 0.70448 | 0.35832 | 0.35832 | 0.38192 | 1.4e-7 |
| 3 | 0.01 | 1.35205 | 1.25006 | 1.21502 | 1.21502 | 0.73962 | 0.00995 | 0.00995 | 0.01135 | 5.3e-7 |
| 3 | 0.1 | 1.34167 | 1.23050 | 1.21179 | 1.21179 | 0.74534 | 0.09026 | 0.09026 | 0.10144 | 5.1e-7 |
| 4 | 0.1 | 1.23906 | 1.16523 | 1.15481 | 1.15144 | 0.80706 | 0.12996 | 0.12996 | 0.14459 | 7.8e-7 |

(`aε` columns are multiplied back by `a=(L/n)^4` from the normalized `ε` values logged; use ratios within a row.) Worst momenta: `C_A^{min}` is attained at `K=(0,0,0,L/2)` (one Nyquist direction), `R_B` at `K=(L/2,L/2,L/2,L/2)` (all-Nyquist, where `μ=d̄` and `R/\bar D≈1.15-1.36`).

**Scaling fit (`m²=0.1`, `n=2,3,4`).**
\[
C_A^{\min}=1+\frac{0.708}{n}+\frac{1.117}{n^2}-\frac{0.500}{n^3}+O(n^{-4}),\qquad
R_B=1+\frac{0.528}{n}+\frac{0.279}{n^2}+\frac{0.131}{n^3}+O(n^{-4}).
\]
Leading behavior `C_A^{min}≈1+0.71/n`, `C_B^{opt}≈1+0.53/n`. Thus along dyadic coarse `n_{j-1}=2^{j-1}n_0`, `C_A` needs only a uniform bound `>1` (taking e.g. `C_A=2` works for all `n≥2`, since `C_A^{min}≤1.6`), and `C_B−1≈0.53/n_{j-1}` gives `∑(C_B−1)≈2·0.53/n_0`, `Γ≤exp(1.06/n_0)` (`≈1.70` at `n_0=2`). Direct available product `C_B(n=2)C_B(n=4)=1.35004·1.15481=1.559`.

**Important qualitative difference from 1D.** In 4D `C_A^{min}>1` (at `n=2`, `1.57`), so `C_A=1` is **not** admissible already for the first-chaos free scalar. Geometrically the normalized fibre gap `aε_⊥` is `≈0.63<1`; the block-average map at `b=2` across 4 dimensions has `b^d=16` aliases and fiber modes with lower normalized energy per variance. This shows `(H2)` genuinely can require `C_A>1` and that `(A)` with `C_A=1` is not automatic. It also means any dyadic bootstrap must allow `C_A>1`; the loss in the final gap `min(ϖ_0,1/C_A)` is harmless as long as `C_A` is uniform.

**Leakage effect in 4D.** `ℓ²` is again tiny (`~10^{-7}`-`10^{-6}`) and `C_B^{opt}(∞)=R_B` to the printed digits because the worst `K` is all-Nyquist where the alias vector aligns with the diagonal (`g_K≈0`). At finite `C_A` near `C_A^{min}`, the worst `K` switches to `(0,0,0,L/2)` with small `μ_K`, and `C_B` rises (`1.67` at `C_A=1.6` for `n=2,m²=.01`), exactly as the Schur denominator in (2.2) predicts. The spectral-norm sufficient bound (1.9) is useless here: at `n=2,m²=.1`, even at `C_A=10` it gives `C_B≤47` and as `C_A→∞`, `42`, versus exact `1.35`; `β_max/ε_∥≈26` already loses a factor ~20 because the operator norm does not see the momentum-wise generalized eigenvalue. **Conclusion:** in Gaussian alias blocks the exact Schur/alias constants are sharp and O(1/n) corrections are small; coarse spectral norms alone are not quantitatively useful for SU(2).

### 2.4 All-chaos caveat - PROOF SKETCH WITH GAPS

The above Gaussian calculations are on **first chaos** (linear functions of `φ`). For all `f∈L²(µ')`, conditional expectations act as tensor powers `Γ(P)` on Gaussian chaos, and the cube Dirichlet form `Σ_x(I−P_x^{⊗m})` is **not** the `m`-th tensor power of the first-chaos operator `Σ_x(I−P_x)`. Thus the alias-block constants are proven only for linear Gaussian variables, not for arbitrary Gaussian `f`. Extending to all chaos requires an Ornstein-Uhlenbeck/tensor-power or `(F),(X),(D)` argument (open; see `GAUSSIAN_H2.md` §2.4 and the report effort). The scalar 4D values should therefore be read as a **first-chaos testbed and perturbative **, not as a theorem about all gauge-invariant functions.

---

## 3. Perturbative SU(2) computation

### 3.1 Strong coupling: v7 certificate and series - PROVED-CONDITIONAL (on v7 Thm 114/118-120)

For SU(2) with v7's normalization of `β_W` (`c=|β_W|/4`, `ξ=18c=9β_W/2`), v7 gives (QUOTE, Thm 114/118/119/120, Cor. 121):
\[
\alpha_{n'}=\frac{c(18n'-3)}{(1-18c)n'^2}=\frac{\beta_W(18n'-3)}{4n'^2(1-\frac92\beta_W)},\qquad
q=\frac{\xi}{1-\xi},\qquad
R_{n'}=(2n'+3)^4+\frac{10(n'+2)^3\xi(8-5\xi+4\xi^2-\xi^3)}{(1-\xi)^5},
\]
\[
\eta=q\sqrt{\frac{R_{n'}}{(1-\alpha_{n'})n'^4}},\qquad
C_A=\frac1{(1-\eta)(1-\alpha_{n'})},\qquad
C_B=\frac{(n'/(bn))^4}{1-q^2-\eta}.
\]
For the dyadic geometry `b=2`, `n'=2n`, `(n'/(bn))^4=1`. This is `S(n',n;C_A,C_B)` for the Wilson measure at the **top step** (`µ'` Wilson) whenever `α_{n'}<1` and `q^2+η<1`.

Writing `x=\xi=\frac92\beta_W` and expanding exactly (`su2_pert.py`, `su2_pert.log`; coefficients rational, converted to float):
\[
\frac{R_{n'}}{R_0}=1+\frac{80(n'+2)^3}{R_0}x+\frac{350(n'+2)^3}{R_0}x^2+\cdots,\quad R_0=(2n'+3)^4,
\]
\[
\alpha_{n'}=\alpha_1\beta_W+\alpha_2\beta_W^2+\cdots,\quad
\alpha_1=\frac{18n'-3}{4n'^2},\quad \alpha_k=\alpha_1\Big(\frac92\Big)^{k-1},
\]
\[
\eta=\eta_1\beta_W+\eta_2\beta_W^2+\cdots,\qquad
\eta_1=\frac92\Big(2+\frac3{n'}\Big)^2,
\]
\[
C_A=1+(\alpha_1+\eta_1)\beta_W+O(\beta_W^2),\qquad
C_B=1+\eta_1\beta_W+O(\beta_W^2)\qquad(n'=2n).
\]
For `n'=8`: `C_A=1+25.9336β_W+817.32β_W²+26225.9β_W³+…`, `C_B=1+25.3828β_W+820.81β_W²+26910.5β_W³+…`. For `n'=64`: `C_A=1+18.9238β_W+445.92β_W²+…`, `C_B=1+18.8536β_W+464.53β_W²+…`. As `n'→∞`, `η_1→18`, `α_1→0`, so the Thm-120 certificate has `C_B−1≈18β_W+O(n'^{-1}β_W)` **not tending to 0 as n'→∞ at fixed β_W**. If one (illegally for intermediate tower laws) iterated this top-step certificate over `n_j=2^j n_0` at fixed `β_W=0.01`, the product would grow `1.593·1.376·1.299⋯≈4.5` by `j=5` (`su2_pert.log`), despite `BP` itself holding directly at strong coupling. This is why the Thm-120 certificate is only a proof of the top step in the strong-coupling range (Cor. 121: e.g. `|β_W|≤10^{-2}` and `n'≥8` gives `C_A<1.39, C_B<1.39`), not a mechanism for the continuum tuning.

**What BP alone gives.** Cor. 74(i) proves directly `BP(n',1−α_{n'})` for the SU(2) Wilson measure in the strong-coupling range (every torus, every cube `n'`), i.e. `ϖ_f≥1−α_{n'}`. By Theorem 1 and §1.3 this yields `(A)` with `C_A=1/(1−α_{n'})=1+α_1β_W+O(β_W²)` and **no** `(B)` bound (`C_B=1` is not implied). The sharp strong-coupling `C_B` is governed by the leakage/exterior information `q,η` (v7 Thm 119), which is nonzero at `O(β_W)`.

### 3.2 Weak coupling: linearization and nonabelian obstacles - PROOF SKETCH WITH GAPS / CONJECTURE

At weak bare coupling `β_W→∞` write `U_e=e^{ia_0A_e}`. The Wilson measure expands around the Gaussian free Maxwell field; the straight-path coarse link is linearized by Abel summation of the `b` link logs (plus BCH commutators at higher order), and the quadratic form is a **vector/transverse** Gaussian alias-block problem. Colour is an adjoint multiplicity (`3` for SU(2)) and factors out of ratios like `D_ν`, `R_K`; overall precision `β_W` also cancels in `D_ν=q\hat A_f` and `R_K=q^{A_c}/\hat C_c`. A scalar/algebraic  for the transverse modes is the 4D free-scalar first-chaos table of §2.3, which gives the expected one-loop/weak-coupling shape
\[
C_{A,j}\approx 1+\frac{0.7}{n_j},\qquad C_{B,j}\approx1+\frac{0.5}{n_j}\qquad(\text{scalar , first chaos}),
\]
hence bounded product along dyadic tuning. But:
- Gauge-invariant functions on links have no nonzero linear term in `A`; the first nonzero gauge-invariant Gaussian chaos is quadratic (field strengths), so the linear scalar calculation is only a , not the SU(2) weak-coupling `(H2)` operator.
- Nonabelianity enters via BCH commutators and `F∧F`; in a 0D two-link block with Gaussian su(2) coordinates of variance `σ²=O(1/β_W)`, `Y=log(e^{X_1}e^{X_2})` has `E[Y^aY^b]=(2σ²+\tfrac12σ^4)δ^{ab}` and a nonzero fourth cumulant `\kappa_4=O(σ^4)`, so the block law is non-Gaussian with relative `O(1/β_W)` corrections and no Gaussian alias diagonalization at higher orders.
- Controlling the weak-coupling expansion of the spectral/leakage quantities uniformly in torus size and across all intermediate block laws would require constructive RG / weak-coupling control of 4D Wilson measure at arbitrary volume, which is not available in v7 (and is at least the crossover/mass-gap problem). No theorem is claimed here; this is a `CONJECTURE`/`PROOF SKETCH WITH GAPS`.

---

## 4. What has to hold along the dyadic tuning

Collecting §1-§3, the exact content of `(H2)` along `n_j=2^j n_0`, `n_j=2n_{j−1}`, `µ^{(j)}=c_{j*}µ^{(j+1)}` is:

1. **Fibre/compression gap (`(A)` plus leakage room).** There must be a uniform constant `C_A<∞` and, for each `j`, a number `λ_{A,j}≤λ_{\perp,j}` with `1/(a_jλ_{A,j})≤C_A`, where
   \[
   \lambda_{\perp,j}=\inf\sigma\big(P_j B'_j P_j|_{H_{\perp,j}}\big).
   \]
   In the optimal regime one wants `λ_{\perp,j}≥1/(a_jC_A)+δ_j` with margin `δ_j>0` (so the Schur denominator is not singular). Equivalently, a fibre Poincaré inequality for the conditional law given coarse variables with uniform constant `C_A^{\min}=1/(a_jλ_{\perp,j})` and room below the chosen `C_A`. The 4D free scalar requires `C_A^{min}≈1+0.71/n_j`; in general `C_A^{min}` could grow.
2. **Lifted coarse form vs leakage (`(B)`/exterior information).** For the chosen `λ_{A,j}` one needs
   \[
   S_{j,\lambda_{A,j}}=B'_{j,\parallel\parallel}-B'_{j,\parallel\perp}(B'_{j,\perp\perp}-\lambda_{A,j}I)^{-1}B'_{j,\perp\parallel}
   \]
   to dominate `(1/C_{B,j})B_{c,j}` with `C_{B,j}-1` summable. Sufficient spectral : `ε_{\parallel,j}` bounded below relative to `ℓ_j²/(λ_{\perp,j}−λ_{A,j})` and the generalized ratio `λ_max(S^{-1}B_c)` close to 1. In the Gaussian free scalar this is automatic to high accuracy (`ℓ²` tiny; `C_B≈R_B=1+O(1/n)`). In SU(2), v7's `(X)` and `(D)` (exterior information `ρ` and almost-orthogonality `R`) are exactly the tools for this term; Remark 123 states neither is proved outside strong coupling for the intermediate tower laws.
3. **Summability, not mere boundedness.** `C_{A,j}≤C_A` alone is not enough; one needs `∑ log C_{B,j}<∞`. The natural quantitative target (satisfied by the Gaussian testbed and consistent with the v7 strong-coupling algebra) is
   \[
   C_{A,j}\le C_A,\qquad C_{B,j}\le 1+\frac{K}{n_{j-1}},
   \]
   giving `Γ≤exp(2K/n_0)`. If instead `C_{B,j}≥1+c` with `c>0` independent of `j`, `∏C_{B,j}` diverges and Cor. 102 gives no positive gap (the separate bounds (A)+(B) also lose a factor `K`, Cor. 104). If `C_A^{\min}` grows or `C_B^{\min}(∞)−1≥c`, failure is immediate.
4. **Uniformity in volume and intermediate scale.** All quantities above must be uniform in the torus side `L_j=2^jL_0` (v7 Cor. 102 uses an infinite set `L_k` of tori at each `k`) and for the actual intermediate block laws `µ^{(j)}_{k,L}`, which are **not Wilson measures** (v7 Remark 123; Prop. 112 shows Wilson ≠ Haar refinement). Prop. 132(iv) proves that arbitrary gauge-invariant measures with local covariance decay/coarse Haar can force `max(C_A,C_B)` to grow with the volume, and Prop. 132(iii) shows `(H2)` can hold exactly while `(H1)` fails; so neither spectral gap nor local convergence can replace the missing uniform nonabelian estimates.
5. **Nonabelianity must enter here or in (H1).** For compact U(1) Villain in the Coulomb phase, `BP` fails on large tori (v7 Cor. 68/Prop. 269); therefore if `(H1)` holds along a U(1) tower then `(H2)` must fail (bounded product impossible). For SU(2), the expected mass gap/confinement must show up as uniform bounds on the four quantities `λ_{⊥},ε_{∥},ℓ`, or on the exact Schur ratio, for all intermediate tower laws. Nothing in the Gaussian/abelian model supplies this; the weak-coupling perturbative argument only gives the `1+O(1/n)` shape.

**Bottom line (labels).** The exact operator/Schur characterization, the spectral sufficient condition (1.9)-(1.10), the variance-energy condition (1.8), and the dyadic criterion (1.11)-(1.12) are `PROVED` abstract Hilbert-space facts. The Gaussian alias-block reduction and 1D/4D numerical tables are `PROVED` (reduction, first chaos)/`NUMERICAL` (tables). For SU(2), the strong-coupling series is `PROVED-CONDITIONAL` on v7 Thm 114/118-120 (and `QUOTE` for their hypotheses); the weak-coupling part is a `PROOF SKETCH WITH GAPS`/`CONJECTURE`. The missing theorem for the continuum tuning is exactly uniform-in-torus control of `(λ_{\perp,j}, ε_{\parallel,j}, \ell_j)` (or of `(F),(X),(D)`) for the intermediate block laws, with `C_A` bounded and `C_{B,j}−1` summable.

---

## 5. Files and reproducibility

- `linalg.py` - dense linear algebra (Cholesky, Jacobi symmetric eigen, generalized eigen, nullspace).
- `h2_1d.py` - full 1D finite-torus Gaussian coefficient-space calculation: exact Schur `C_B^{opt}(C_A)`, `C_A^{min}`, `R_B`, computed leakage `ℓ²`, spectral coefficients, `h2_1d.log`.
- `alias_block.py` - exact alias-block Schur solver `(2.1)-(2.2)`, separable Dirichlet `q_n(k)`, and validation against full 1D torus to `10^{-8}`.
- `run_1d_alias.py`, `h2_1d_alias.log` - 1D alias table `n=2..16`, `m²=0.05,0.1,1`, dyadic product.
- `h2_4d.py`, `run_4d_checks.py`, `h2_4d.log` - 4D alias-block computation with hypercubic orbit grouping and coarse torus kernel; `n=2,3,4`, masses `0.01,0.1,1`, scaling fits.
- `su2_pert.py`, `su2_pert.log` - SU(2) strong-coupling v7 certificate, exact `β_W` series to order 4, numeric table, and top-step product illustration.
- `GAUSSIAN_H2.md` and shared research files were read only (not modified).

**Caveats.** Numerical values are double precision, not interval-certified; 4D scalar numerics are first chaos only; the `(H2)` bootstrapping theorem itself is in v7/CORE_REDERIVATION, not re-proved here. Toy weak-coupling BCH remarks are illustrative and not used in any bound.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
