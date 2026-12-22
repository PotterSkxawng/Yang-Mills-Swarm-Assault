# Exact dilation-defect inverse and sharp p<4 residual constants

**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL` / `FINITE CERTIFICATE`, `COUNTEREXAMPLE` (abstract positive-partition class unless stated), `OPEN`. Nothing below proves a new statement about the actual 4D SU(2) Wilson measure beyond conditional/algebraic reductions, finite certificates, and solvable-model/toy computations. **Actual-Wilson `(R_p)` for `p<4` (including `p=0`), `(T_p)`, `(CB0)`, `(CB1)`, the fixed seed `E` and the terminal landing remain OPEN. No breakthrough claim is made.**

---

## 0. Verdict at a glance

1. **Exact dilation-defect inverse theorem (`PROVED`, new).** On a dyadic orbit `O={2^j S_0}_{j≥0}` let `(Tf)(S):=16f(S)−f(2S)` be the dilation defect operator, and let `X_p(O)` be the weighted sup space with norm `‖f‖_p:=sup_j |f(2^j S_0)|/(2^j S_0)^p`. Then:
   - for every `0≤p<4`, `T:X_p(O)→X_p(O)` is **bijective** with exact operator norms
     \[
     \|T\|_{X_p\to X_p}=16+2^p,\qquad \|T^{-1}\|_{X_p\to X_p}=\frac{1}{16-2^p},
     \tag{0.1}
     \]
     and explicit inverse `(T^{-1}g)(S)=Σ_{m=0}^∞16^{-(m+1)}g(2^m S)`;
   - both norms are attained (sharp constants; extremal canonical sequences in §2);
   - **`p=4` is the exact resonant threshold:** `2^4=16`, `ker T|X_4 = {cS^4}`, the inverse series has terms of constant size and diverges, finite-window weighted row sums equal `L/16` (linear growth), and `T` has an additional range obstruction (`§1.3`). For `p<4`, `ker T|X_p={0}` and no quartic ambiguity exists inside `X_p`.
2. **Canonical residual corollary, refining the earlier kernel caveat (`PROVED`).** For the canonical thermodynamic residual `ρ_can(S):=G_N(S)−G_K(S)`, `G_r(S):=log Z_r(S)−F_rS^4` (`F_r:=lim_{S→∞}S^{-4}log Z_r(S)`), one has `ρ_can(S)=o(S^4)` along every orbit and `D_N−D_K=Tρ_can`. Hence for every `0≤p<4`:
   \[
   |D_N(S)-D_K(S)|\le C_p^D S^p x_K\ \ (\forall S)
   \quad\Longrightarrow\quad
   |\rho_{\rm can}(S)|\le \frac{C_p^D}{16-2^p}\,S^p x_K\ \ (\forall S),
   \tag{0.2}
   \]
   and conversely `(R_p)⇒(R_p^D)` with sharp constant `(16+2^p)`. Thus **under canonical subtraction the residual-level and defect-level `p<4` estimates are equivalent with exact sharp constants**. The "quartic kernel" obstruction of P0_SMITH (`(R_p^D)⇏(R_p)`) persists only without the `o(S^4)` normalization (orbit-dependent quartic constants, §3.1) or at the resonant exponent `p=4` (§3.2). In particular exact defect cancellation `D_N(S)=D_K(S)` for all `S` forces `ρ_can≡0`, i.e. `G_N(S)=G_K(S)` for every `S` (`p=0` with `C_0=0`).
3. **Sharp transfer constants and barrier table (`PROVED-CONDITIONAL`).** Under `(R_p)` with constant `C_p` and `x_K=L^{-(a−υ)K}`, on `S_K=L^{(s−1)K}`:
   \[
   |D_N(S_K)-D_K(S_K)|\le (16+2^p)C_p L^{-[a−υ-p(s-1)]K},
   \tag{0.3}
   \]
   with exact sharp coefficient `16+2^p` and threshold `s<1+(a−υ)/p` (`p>0`); `p=0` gives `17C_0L^{-(a−υ)K}` for all `s`. Exact table at `a=2, υ=1/10`: forward coefficients `17, 18, 20, 24, 32` for `p=0,1,2,3,4`; inverse coefficients `1/15, 1/14, 1/12, 1/8, ∞`; `s_max(p)=∞, 29/10, 39/20, 49/30, 59/40` (plus half-integer certified brackets in §4). Direct-seed window `x<s_max(p)` exact checks are in §4. No unconditional actual-Wilson `(R_p)` is obtained.
4. **Sharpness/obstruction certificates (`COUNTEREXAMPLE` abstract positive-partition class).** Exact rational certificates re-verify the positivity-preserving bounded countermodel of P0_SMITH (`L=3,a=2,υ=1,s=2`: `D∈[0,1]`, `D_N(S_K)−D_K(S_K)=1`, `Γ=−3<0`), the report countermodel (`L=16,a=2,υ=1,s=11/8`: `D∈{0,1}`, defect `1`, `Γ=−1/2`), and the all-`p∈(0,4]` sharpness family `s=1+2/p` with amplitude `1/16`. A **canonical** `p=4` resonance counterexample (`ρ_j=16^j/j=o(16^j)`, `Tρ_j=16^{j+1}/(j(j+1))=O(S_j^4)`, not `O(S_j^p)` for any `p<4`) shows that the inverse theorem's `p<4` restriction is sharp even under canonical subtraction. `p=0` has no bounded-amplitude defect countermodel because its RHS decays for every `s`.
5. **Terminal landing `(CB0)` finite certificates (`FINITE CERTIFICATE`, 2D exact solvable benchmark only).** Certified rational intervals for the all-positive Bessel series `c_n(β)=Σ_k(β/2)^{n+2k}/(k!(n+1+k)!)` at `β_eff=1813/5000, 1, 11/5` prove `X_{2T_0}(T_0)=log(1+Σ_{n≥1}r_n(β)^{2T_0²})<1/8192` at thresholds `T_0=2,2,3` (exact Fraction upper bounds `4.3653×10^{-9}`, `1.10788×10^{-5}`, `1.01249×10^{-6}`, interval widths `≤10^{-82}`), and lower bounds prove `T_0−1` fails at `T_0=1,1,2`. This is the exact finite content behind the known 2D terminal-landing theorem; it is **not** 4D Wilson `(CB0)`.
6. **Exact 4D one-step non-Wilson mismatch and CB1 budget arithmetic (`PROVED` algebra / `QUOTE` inputs; `FINITE CERTIFICATE`).** The 4D `β^8` coefficients check exactly: `a_1` coefficient `1/6144+1/2048=1/1536` (16 bumped surfaces), actual `a_2` coefficient `1/110592` versus single-Wilson-predicted `1/32768`, ratio `8/27`, mismatch `19/884736`. For `(CB1)` the `ψ<1/4097`/`X<1/8192` conversion identities `2x−3x²−1/4097=4093/274945015808>0` (`x=1/8192`) and `2/8192−1/4097=1/16781312>0` are exact. At `T_0=1012`, uniform additive per-step budgets are `(1/4097)/m = 4.282×10^{-6}` (`m=57`), `3.010×10^{-7}` (`m=811`); exact integer certificates give volume-weighted residual maxima `10^{-125}<w_4<10^{-124}` and `10^{-95}<w_3<10^{-94}` (`L=3,m=57`), `10^{-1564}<w_4<10^{-1563}`, `10^{-1174}<w_3<10^{-1173}` (`L=3,m=811`), and the analogous `L=2` values. `(CB0)/(CB1)` for actual 4D SU(2) remain **OPEN**.
7. **Bottom line for Opening 28.** We do **not** prove uniform `p=0`/`p<4` residual cancellation for actual 4D Wilson; that remains **OPEN**. We sharpen and extend the residual barrier by showing that the `p<4` residual bound is exactly equivalent (under canonical subtraction) to the defect-level `p<4` estimate with sharp constants `(16+2^p)` / `(16−2^p)^{-1}`, that the barrier exponent `4` is precisely the dilation-operator spectral resonance `2^4=16`, and that `p=4` is where the kernel `S^4` survives. Any future Wilson defect estimate of sub-quartic exponent (in particular any improvement of Smith Prop. 4.32(d) from its volume-exponential constant `C_B(S,h)` to `C^D S^p`) will now automatically yield `(R_p)` with explicit constant `C^D/(16−2^p)`; at present no such estimate exists.

---

## 1. The dilation-defect operator on a dyadic orbit

### 1.1 Objects and exact algebra

Let `D_N(S):=16log Z_N(S)−log Z_N(2S)` and `log I_r(S)=log Z_r(S)−b_rS^4` with `b_r` independent of `S`. With `Δ_{N,K}(S):=log I_N(S)−log I_K(S)` and `ρ_{N,K}(S):=Δ_{N,K}(S)−c_{N,K}S^4` (`c_{N,K}` side-independent), one has the exact identity (`PROVED`; report Lemma 1, P0_SMITH Lemma 1)
\[
D_N(S)-D_K(S)=16\Delta_{N,K}(S)-\Delta_{N,K}(2S)=16\rho_{N,K}(S)-\rho_{N,K}(2S).
\tag{1.1}
\]
Define the **dilation-defect operator**
\[
(\mathcal T F)(S):=16F(S)-F(2S).
\tag{1.2}
\]
Then (1.1) reads `D_N−D_K=\mathcal T\rho_{N,K}`. Fix a dyadic orbit `\mathcal O=\{2^jS_0:j\ge0\}` (sides growing to infinity; we comment on `j\in\mathbb Z` below) and, for `p\ge0`, the weighted sup space
\[
X_p(\mathcal O):=\Bigl\{f:\mathcal O\to\mathbb R:\ \|f\|_p:=\sup_{j\ge0}\frac{|f(2^jS_0)|}{(2^jS_0)^p}<\infty\Bigr\}.
\tag{1.3}
\]
On a two-sided orbit `j∈Z` the same statements hold for `0≤p<4`; on a one-sided orbit `j≥0` they hold verbatim as given. The vector `w_j:=2^{jp}` is the weight.

### 1.2 Theorem 1 (exact inverse, sharp norms; `PROVED`)

> **Theorem 1.** Let `0≤p<4` and let `\mathcal O` be a dyadic orbit.
> 1. `\mathcal T:X_p(\mathcal O)\to X_p(\mathcal O)` is linear and bijective.
> 2. Exact operator norms:
>    \[
>    \|\mathcal T\|_{X_p\to X_p}=16+2^p,\qquad
>    \|\mathcal T^{-1}\|_{X_p\to X_p}=\frac{1}{16-2^p}.
>    \tag{1.4}
>    \]
> 3. Explicit inverse: for `g\in X_p(\mathcal O)`,
>    \[
>    (\mathcal T^{-1}g)(2^jS_0)=\sum_{m=0}^{\infty}16^{-(m+1)}g(2^{j+m}S_0),
>    \tag{1.5}
>    \]
>    absolutely convergent because `2^p/16<1`, and satisfying
>    `|(\mathcal T^{-1}g)(2^jS_0)|≤(2^jS_0)^p\|g\|_p/(16−2^p)`.
> 4. Both norms in (1.4) are attained:
>    - forward: `f_j=(-1)^j2^{jp}` gives `(\mathcal T f)_j=(-1)^j(16+2^p)2^{jp}` and `\|f\|_p=1`, `\|\mathcal Tf\|_p=16+2^p`;
>    - inverse: `g_j=2^{jp}` gives `(\mathcal T^{-1}g)_j=2^{jp}/(16−2^p)` and `\|g\|_p=1`, `\|\mathcal T^{-1}g\|_p=1/(16−2^p)`.
>    All these extremal sequences satisfy `f_j/16^j→0` as `j→∞` when `p<4`, i.e. they are **canonical** (`o(S^4)`).

**Proof.** Write `f_j:=f(2^jS_0)`, `g_j:=g(2^jS_0)`. Then `(\mathcal T f)_j=16f_j−f_{j+1}`. The upper bound `\|Tf\|_p≤(16+2^p)\|f\|_p` is immediate:
`|16f_j−f_{j+1}|/2^{jp}≤16\|f\|_p+2^p\|f\|_p`. For `g\in X_p`, define `f_j:=Σ_{m≥0}16^{-(m+1)}g_{j+m}`. Absolute convergence and the bound follow from
`Σ_{m≥0}16^{-(m+1)}2^{(j+m)p}\|g\|_p=2^{jp}\|g\|_p/(16−2^p)`. The algebraic identity
\[
16f_j-f_{j+1}=16\sum_{m\ge0}16^{-(m+1)}g_{j+m}-\sum_{m\ge0}16^{-(m+1)}g_{j+1+m}
=\sum_{m\ge0}16^{-m}g_{j+m}-\sum_{l\ge1}16^{-l}g_{j+l}=g_j
\]
proves surjectivity and (1.5). If `\mathcal Tf=0`, then `f_{j+1}=16f_j`, so `f_j=16^j f_0`; if `f\in X_p` with `p<4`, then `|f_j|/2^{jp}=|f_0|2^{(4−p)j}` is unbounded unless `f_0=0`. Hence `\mathcal T` is injective. The norm bounds and the displayed extremal sequences give equality in (1.4). `\square`

**Remark 1.1 (why `p=4` is critical).** On the weighted space, `\mathcal T=16(I−2^{-p}\mathcal S)` up to the diagonal unitary weight, where `\mathcal S` is the shift `f_j↦f_{j+1}` of weighted norm `2^p`. `16` lies on the spectrum of `2^p\mathcal S` exactly when `2^p=16`, i.e. `p=4`. For `p<4`, `\sum_{m}(2^p/16)^m<∞`; at `p=4` the geometric ratio is `1`.

### 1.3 The resonant threshold `p=4`: kernel, range, and finite-window blow-up (`PROVED`)

At `p=4`:
1. **Kernel.** `f_j=c16^j=c(2^jS_0)^4/S_0^4`, i.e. `f(S)=cS^4` on the orbit, satisfies `\mathcal Tf=0` and lies in `X_4` (`\|f\|_4=|c|S_0^{-4}`). Conversely any `X_4` solution of `\mathcal Tf=0` is of this form. Thus `\ker(\mathcal T|_{X_4})=\mathrm{span}\{S^4\}` is one-dimensional; the quartic mode is invisible to the defect.
2. **Range obstruction.** Put `a_j:=f_j/16^j` and `h_j:=g_j/16^j` (both bounded for `f,g\in X_4`). Then `h_j=16(a_j−a_{j+1})`. A bounded solution exists iff the partial sums `H_j:=\frac1{16}\sum_{l=0}^{j-1}h_l=\frac{S_0^4}{16}\sum_{l=0}^{j-1}\frac{g(2^lS_0)}{(2^lS_0)^4}` are bounded (`a_j=a_0−H_j`). In particular `g_j=16^j` (i.e. `g(S)=S^4`) gives `H_j=j/16`, unbounded: it satisfies the `p=4` pointwise scale `|g|\lesssim S^4` but is **not in the range** of `\mathcal T` on `X_4` at all. More generally `\mathcal T` on `X_4` is neither injective nor surjective.
3. **Finite-window computation.** On `j=0,\dots,J` with Dirichlet boundary `f_{J+1}=0`, the matrix `\mathcal T_J` is upper bidiagonal with diagonal `16`, determinant `16^{J+1}`, and inverse
   \[
   (\mathcal T_J^{-1})_{j\ell}=
   \begin{cases}16^{-(\ell-j+1)},&\ell\ge j,\\0,&\ell<j.\end{cases}
   \tag{1.6}
   \]
   Its weighted row sum with `p=4` is exactly `(J−j+1)/16`, i.e. `L/16` for `L=J−j+1`, growing linearly to infinity. For `p<4` the same row sum equals `(1−((2^p/16)^L))/(16−2^p)`, bounded by `1/(16−2^p)`. All of these identities are verified with exact `Fraction` matrices for `J=0,\dots,8` in `exact_checks_output.txt` §1.
4. **`p>4` remark.** On `X_p` (`p>4`) the homogeneous quartic `cS^4` is again in the space (`16^j≤C2^{pj}`), so injectivity already fails; the forward series `Σ(2^p/16)^m` also diverges. Thus `[0,4)` is the maximal interval from the physical regime on which `\mathcal T` is invertible, and `p=4` is the exact barrier exponent.

The finite-window certificates include the exact partial-sum tail identity
\[
\sum_{m=0}^{J}\frac{2^{mp}}{16^{m+1}}+\frac{(2^p/16)^{J+1}}{16-2^p}=\frac{1}{16-2^p}
\qquad (0\le p<4),
\tag{1.7}
\]
checked as exact `Fraction` identities for `p=0,1,2,3` and `J=0,\dots,11` (`p=0`: limit `1/15`; `p=1`: `1/14`; `p=2`: `1/12`; `p=3`: `1/8`).

---

## 2. Canonical residuals: equivalence of defect-level and residual-level `p<4` bounds

### 2.1 Canonical residual and Theorem 2 (`PROVED`)

Assume the thermodynamic pressures `F_r:=\lim_{S\to\infty}S^{-4}\log Z_r(S)` exist for the two finite cutoffs `r=N,K`, and define
\[
G_r(S):=\log Z_r(S)-F_rS^4,\qquad
\rho^{\rm can}_{N,K}(S):=G_N(S)-G_K(S).
\tag{2.1}
\]
For every fixed `r`, `G_r(S)/S^4=\log Z_r(S)/S^4-F_r→0` as `S→∞`, so
\[
\rho^{\rm can}_{N,K}(S)=o(S^4)\quad(S\to\infty).
\tag{2.2}
\]
Because `16(F_N−F_K)S^4−(F_N−F_K)(2S)^4=0`, the bulk-pressure terms cancel identically in the defect:
\[
D_N(S)-D_K(S)=16\rho^{\rm can}_{N,K}(S)-\rho^{\rm can}_{N,K}(2S)
=(\mathcal T\rho^{\rm can}_{N,K})(S).
\tag{2.3}
\]

> **Theorem 2 (canonical inversion; `PROVED`).** Fix `0≤p<4`, cutoffs `N≥K`, a sequence `x_K>0`, and `C_p^D<∞`.
> 1. If the defect difference satisfies the `(R_p^D)`-type bound
>    \[
>    |D_N(S)-D_K(S)|\le C_p^D\,S^p\,x_K\qquad\text{for all }S\in\mathcal O,
>    \tag{2.4}
>    \]
>    then the canonical residual satisfies, on every dyadic orbit,
>    \[
>    |\rho^{\rm can}_{N,K}(S)|\le \frac{C_p^D}{16-2^p}\,S^p\,x_K\qquad\text{for all }S\in\mathcal O.
>    \tag{2.5}
>    \]
> 2. Conversely, if `|\rho_{N,K}(S)|≤C_pS^px_K` for all `S` (with any fixed `c_{N,K}`), then `|D_N(S)-D_K(S)|≤(16+2^p)C_pS^px_K`.
> 3. If `D_N(S)=D_K(S)` for all `S`, then `\rho^{\rm can}_{N,K}(S)=0` for all `S` (exact dilation-defect cancellation ⇒ canonical residual cancellation, `C_0=0`). More generally this follows from `C_p^D=0` in (2.4) for `p<4`.
> 4. Both constants in Theorem 1.4 are sharp; the extremal sequences are canonical and satisfy (2.2).

**Proof.** By (2.3), `g:=\mathcal T\rho^{\rm can}_{N,K}` obeys `|g(S)|≤C_p^DS^px_K` on the orbit. Because `\rho^{\rm can}_{N,K}=o(S^4)`, the homogeneous term in the general solution of `\mathcal Tf=g` has zero coefficient: Theorem 1's inverse formula gives `\rho^{\rm can}_{N,K}(S)=Σ_{m≥0}16^{-(m+1)}g(2^mS)`. Estimating,
`|\rho^{\rm can}_{N,K}(S)|≤C_p^DS^px_KΣ_{m≥0}16^{-(m+1)}2^{mp}=C_p^DS^px_K/(16−2^p)`, giving (2.5). The converse is the triangle inequality. For (3), `g=0` gives `\rho^{\rm can}=0` directly from the convergent inverse series (or from `o(S^4)` killing the homogeneous mode). Sharpness is Theorem 1.4. `\square`

**What this fixes in P0_SMITH Lemma 2 / report.** P0_SMITH correctly notes that raw `(R_p^D)` does not imply raw `(R_p)` because of the quartic kernel. The precise resolution is:
- **raw functions without `o(S^4)` normalization:** the obstruction is present for every `p` (including `p=0`) and comes from **orbit-dependent** quartic constants; e.g. `Δ=0` on the orbit of `S_0=1` and `Δ(S)=S^4` on the orbit of `S_0=3` gives `\mathcal TΔ=0` on both orbits (so `(R_0^D)` holds with `C=0`), yet no single `c` makes `Δ−cS^4` bounded on both orbits (orbit 1 forces `c=0`, orbit 3 forces `c=1`); exact check §2. The canonical normalization `\rho^{\rm can}=o(S^4)` fixes this orbit-wise.
- **canonical residuals, `p<4`:** the kernel is absent on `X_p`, and (2.5) holds with sharp constant `1/(16−2^p)`.
- **canonical residuals, `p=4`:** the kernel and the slower-than-any-power decay survive; see §3.2.

### 2.2 Sharpness of the `p<4` threshold even for canonical residuals (`PROVED`; abstract sequence)

The inverse theorem's `p<4` restriction cannot be extended to `p=4`. On the orbit `S_j=2^j`, set
\[
\rho_j=\frac{16^j}{j}\quad(j\ge1),\qquad
g_j=(\mathcal T\rho)_j=16\rho_j-\rho_{j+1}
=\frac{16^{j+1}}{j(j+1)}.
\tag{2.6}
\]
Then:
- `ρ_j/16^j=1/j→0`, so `ρ=o(S^4)` is canonical;
- `g_j/16^j=16/(j(j+1))≤8`, so `g=O(S^4)` satisfies a `p=4` defect bound with constant `C=8` (with `x_K=1`; for any decaying `x_K`, shift the orbit start `j_0(K)` so that `16/(j_0(j_0+1))≤x_K`);
- for every `p<4`, `ρ_j/2^{pj}=2^{(4−p)j}/j→∞`, so no `(R_p)` residual bound holds.
Exact `Fraction` checks are in §2 of the log (`j=1..12`: `16ρ_j−ρ_{j+1}=16^{j+1}/(j(j+1))`, and `ρ_{12}/2^{36}=2^{12}/12=1024/3>1`). This is the canonical-residual face of the `p=4` spectral resonance. It confirms that a `p=4` defect estimate alone cannot be upgraded to `p<4`; only a genuine sub-quartic defect bound (`p<4`) triggers Theorem 2.

---

## 3. Sharp transfer constants, threshold tables, and direct-seed windows

### 3.1 Transfer theorem (`PROVED-CONDITIONAL`, constants sharp)

Let `S_K=L^{(s−1)K}`, `x_K=L^{-(a−υ)K}` and `\Gamma_p:=a−υ−p(s−1)`.

> **Corollary 3 (transfer; `PROVED-CONDITIONAL`).**
> - Under `(R_p)`: `|\rho_{N,K}(S)|≤C_pS^px_K` for all `S` and `0≤p<4`:
>   \[
>   |D_N(S_K)-D_K(S_K)|\le(16+2^p)C_pL^{-\Gamma_pK}.
>   \tag{3.1}
>   \]
> - Under `(R_p^D)`: `|D_N(S)−D_K(S)|≤C_p^DS^px_K`: the same bound holds with `C_p^D` in place of `(16+2^p)C_p` (directly, since `S_K` is one of the allowed sides).
> - `p=0`: `\Gamma_0=a−υ>0` for **every** `s∈\mathbb R`; bound `17C_0L^{-(a−υ)K}` (or `C_0^DL^{-(a−υ)K}` from `(R_0^D)`).
> - `p>0`: decay iff `s<1+(a−υ)/p` (`\Gamma_p>0`).
> - `p=4`: `(16+2^4)=32`, `s_{\max}(4)=1+(a−υ)/4`, recovering the volume barrier.

**Proof.** Apply (1.1) at `S=S_K` and `S=2S_K`: `|D_N−D_K|≤16C_pS_K^px_K+C_p(2S_K)^px_K=(16+2^p)C_pS_K^px_K`. Divide by `L^{...}`. Sharpness of `16+2^p` under `(R_p)` is attained by `\rho(S_j)=(-1)^jS_j^p` (for `p=0,1,2,3` exact Fraction checks; canonical since `S_j^p/S_j^4→0`). `\square`

Note the asymmetry: from `(R_p)` to `(R_p^D)` the sharp loss is `16+2^p`; inverting from `(R_p^D)` to the canonical residual costs `1/(16−2^p)`. Both are exact operator norms, not artifacts. The direct transfer constant from `(R_p^D)` is `1` (Corollary 3), so the inverse factor matters only when one wants a residual-level statement (e.g. for finite-size excess `G_N−G_K` or for chaining with other residual consumers), not for the single-box defect transfer itself.

### 3.2 Exact constants at `a=2, υ=1/10, L=3`

Exact rational values for integer `p`; certified `Fraction` interval brackets for half-integers (from `141421356/10^8<\sqrt2<141421357/10^8`).

| `p` | `s_max(p)=1+(a−υ)/p` | forward `16+2^p` | inverse `1/(16−2^p)` |
|---:|---:|---:|---:|
| `0` | `∞` | `17` | `1/15 = 0.0666666667` |
| `1/2` | `24/5 = 4.8` | `[17.41421356,17.41421357]` | `[0.06855989590,0.06855989595]` |
| `1` | `29/10 = 2.9` | `18` | `1/14 = 0.0714285714` |
| `3/2` | `34/15 = 2.2666667` | `[18.82842712,18.82842714]` | `[0.07592107709,0.07592107720]` |
| `2` | `39/20 = 1.95` | `20` | `1/12 = 0.0833333333` |
| `5/2` | `44/25 = 1.76` | `[21.65685424,21.65685428]` | `[0.09668238495,0.09668238533]` |
| `3` | `49/30 = 1.6333333` | `24` | `1/8 = 0.125` |
| `7/2` | `54/35 = 1.5428571` | `[27.31370848,27.31370856]` | `[0.2133883468,0.2133883504]` |
| `4` | `59/40 = 1.475` | `32` | `∞` (resonance; kernel `S^4`) |

Exact `\Gamma_p` sign certificates: at `p=1`, `\Gamma=+1/100` at `s=s_max−1/100` and `-1/100` at `s=s_max+1/100`; at `p=2`, `±1/50`; at `p=3`, `±3/100`.

**Direct-seed window `x<s_max(p)` (`PROVED` arithmetic; `x` the direct-seed exponent).**

| `x` | `p=0` | `p=1` | `p=2` | `p=3` | `p=4` |
|---:|:---:|:---:|:---:|:---:|:---:|
| `6/5=1.2` | ✓ | ✓ | ✓ | ✓ | ✓ |
| `3/2=1.5` | ✓ | ✓ | ✓ | ✓ | ✗ (`3/2>59/40`) |
| `5/3=1.667` | ✓ | ✓ | ✓ | ✗ (`5/3>49/30`) | ✗ |
| `2` | ✓ | ✓ | ✗ | ✗ | ✗ |

**`K_\eta` exact integer certificate (`p=0`).** With `C_0=1`, `a−υ=19/10`, `L=3`, `\eta=1/100`, the bound `17·3^{-(19/10)K}≤1/100` is equivalent to `3^{19K}≥1700^{10}`. Exact integer comparison: `K=3` fails (`3^{57}=1570042899082081611640534563<201599390044900000000000000000000=1700^{10}`), `K=4` passes (`3^{76}>1700^{10}`); equivalently `17^{10}·10^{10}≤3^{76}`. Hence `K_\eta=4` (`FINITE CERTIFICATE`).

---

## 4. Exact sharpness and countermodel certificates

All models in this section are **abstract positive partition-function families or solvable non-Wilson toys**, not the 4D SU(2) Wilson measure. They certify that the abstract hypotheses (`H_vol`, `(R_p)`, positivity, exact-RG normalization, canonical `o(S^4)`) cannot by themselves give more than Theorem 2/Corollary 3.

### 4.1 Bounded positivity-preserving countermodel (P0_SMITH §3; independently re-certified)

Parameters `L=3,a=2,υ=1,s=2`: `σ=L^{-a}=1/9`, `\varrho=L^{-(a−υ)}=1/3`, `r=1/4`, `a_0=r/σ−1=5/4`, `\varepsilon=a_0σ/(\varrho−σ)=5/8`, `A_0=1/(1−\varepsilon)=8/3`, `\Gamma=a−υ−4(s−1)=−3`. Exact checks:
- `V1` recursion `σ^t+(5/4)Σ_{j=0}^{t−1}σ^{t−j}r^j=r^t` for `t=0,\dots,12`; `r^t≤A_0\varrho^t`;
- profile `F_j=(1/16)16^j` for `j≤0` and `0` for `j≥1` gives `D(2^j3^K)=0` (`j≤−1`), `1` (`j=0`), `0` (`j≥1`); hence `D_N(S_K)−D_K(S_K)=1` for all `N≥K+1`, `0≤D≤1`;
- `(R_4)` holds with `C_4=1` because `1/16≤S_K^4·3^{-K}=3^{3K}` for all `K≥1`; `\Gamma=-3<0`.

`COUNTEREXAMPLE` in the abstract positive class: positivity, boundedness, `H_vol`, exact-RG compatibility and `(R_4)` do not imply transfer at `s>s_{\max}(4)=5/4`.

### 4.2 report countermodel (`L=16,a=2,υ=1,s=11/8`)

Exact parameters: `σ=1/256`, `\varrho=1/16`, `r=1/32`, `a_0=7`, `\varepsilon=7/15`, `A_0=15/8`, `\Gamma=-1/2<0`, with `s=11/8>5/4`; amplitude `1/16`; `D_N−D_K=1`; `(R_4)` with `C_4=1` because `1/16≤4^K`. All exact `Fraction` checks pass.

### 4.3 All `p∈(0,4]` sharpness family (P0_SMITH Remark 3.1)

With `L=3,a=2,υ=1`, `s=1+2/p` satisfies `s>s_{\max}(p)=1+1/p`; the same amplitude-`1/16` profile obeys `(R_p)` (since `S_K^p3^{-K}=3^K≥1/16`) while `D_N(S_K)−D_K(S_K)=1`. Exact exponents/inequalities checked for `p=1,2,3,4`. At `p=0` the bound is `C_0x_K=C_03^{-K}→0`, so no such bounded-amplitude countermodel exists; `(R_0)` forces `D_N−D_K→0` for every `s` (Corollary 3).

### 4.4 Canonical `p=4` resonance sequence

`ρ_j=16^j/j`, `\mathcal Tρ_j=16^{j+1}/(j(j+1))` (`j≥1`), exact checks §2. It is canonical (`ρ_j/16^j=1/j→0`), `\mathcal Tρ=O(S^4)` (`≤8S^4`), but not `O(S^p)` for any `p<4`. This shows the inverse constant blows up at `p=4` even without any orbit-constant ambiguity.

### 4.5 Orbit-constant ambiguity without canonical normalization

`Δ=0` on `\{2^j\}` and `Δ(S)=S^4` on `\{3·2^j\}`: `\mathcal TΔ=0` on both orbits (`(R_0^D)` with `C=0`), but `Δ−cS^4` is unbounded on orbit 1 unless `c=0` and on orbit 3 unless `c=1`. Exact check §2. This is the sharp reason the canonical `o(S^4)` normalization (or an orbit-uniform `o(S^4)` assumption) is needed for Theorem 2; it is not needed for the direct defect-level transfer Corollary 3.

---

## 5. Terminal landing `(CB0)/(CB1)`: finite exact certificates and budgets

### 5.1 Status (`QUOTE`/`OPEN`)

- `(CB0)` terminal landing of the exact 4D SU(2) coarse action and `(CB1)` approximate-RG comparison are both **OPEN** for actual 4D SU(2) (`RG_CROSSOVER_ATTACK` §5, `TERMINAL_LANDING` §0, §5). Exact pushforward makes the inequality part of `(CB0)` equivalent to the fine one-box bound `(B°)` (`RG_CROSSOVER_ATTACK` Theorem 1); the new content is strong-coupling class membership of the exact non-Wilson coarse action, which is unproved.
- The 4D one-step `β^8` mismatch (TERMINAL_LANDING) is exact: `a_1(β)=β^4/128−β^6/768+β^8/1536+O(β^{10})`, `a_2(β)=β^8/110592+O(β^{10})`; matching `a_1=2r_1(β_{\rm eff})` gives `β_{\rm eff}=β^4/64−β^6/384+β^8/768+O(β^{10})` and a single-Wilson prediction `a_2=3r_2(β_{\rm eff})=β^8/32768`; exact mismatch `1/32768−1/110592=19/884736`, ratio `8/27`; the `a_1` `β^8` coefficient is `1/6144+1/2048=1/1536` (planar `1/6144` plus 16 bumped surfaces each `1/2048`). Exact checks §5. A single-`β_{\rm eff}` Wilson reference therefore has a nonzero residual at order `β^8`; `(CB1)` must carry the non-Wilson terms or a free-energy comparison budget.
- **Relation to Theorem 2:** if a reference-RG trajectory had exact defect invariance `D_{\rm fine}(S)=D_{\rm coarse}(S)` for all sides `S` (weaker than zero action residual `W_r=0`), then by Theorem 2(3) the canonical finite-size excess is exactly RG-invariant (`\rho_{\rm can}=0`, `p=0,C_0=0`). For a nonzero defect comparison bounded by `C^DS^px_K` with `p<4`, Theorem 2 gives `(R_p)` with constant `C^D/(16−2^p)`. No actual 4D Wilson CB0/CB1 proof supplies such a side-uniform sub-quartic comparison.

### 5.2 2D SU(2) benchmark: rational interval certificate at `T_0=2,2,3` (`PROVED` 2D theorem; `FINITE CERTIFICATE` here)

In 2D, side-2 straight-path blocking is exactly single-plaquette with `r_n↦r_n^4`; on the ring `L=2T_0` with time `T_0`,
\[
X_{2T_0}(T_0)=\log\Bigl(1+\sum_{n\ge1}r_n(\beta)^{2T_0^2}\Bigr),\qquad
c_n(\beta)=\frac{2I_{n+1}(\beta)}{\beta}=\sum_{k\ge0}\frac{(\beta/2)^{n+2k}}{k!(n+1+k)!},\quad r_n=\frac{c_n}{c_0}.
\tag{5.1}
\]
All terms of `c_n` are positive for `β>0`. For rational `β` we enclose every `c_n` by exact `Fraction` lower/upper bounds: truncate at `K=36`, bound the tail by `t_K/(1−q)` with `q=(β/2)^2/((K+1)(n+2+K))<1`; truncate the `n`-sum at `N=24`, using the termwise domination `c_{n+1}≤(β/2)c_n/(n+2)` (`r_n≤r_N(x/(N+2))^{n−N}`) to bound the `n`-tail. Upper bounds certify `X<1/8192` since `\log(1+S)≤S`; lower bounds certify failure since `\log(1+S)≥S−S^2/2`. Results (`exact_checks_output.txt` §5; values shown to 9 digits, exact rationals in code):

| `β_eff` | `r_1` certified interval | `T_0` pass | `S:=Σ_{n≥1}r_n^{2T_0²}` certified interval | width | `T_0−1` fail (lower bound `S_lo`) |
|---:|---|---:|---|---:|---:|
| `1813/5000=0.3626` | `[0.090157439136, 0.090157439136]` | `2` | `[4.36528436e-09, 4.36528436e-09]` | `2.8e-146` | `T_0=1`: `S_lo=8.15794898e-03` |
| `1` | `[0.240193723870, 0.240193723870]` | `2` | `[1.10788189e-05, 1.10788189e-05]` | `3.4e-111` | `T_0=1`: `S_lo=5.92553217e-02` |
| `11/5=2.2` | `[0.464479025270, 0.464479025270]` | `3` | `[1.01248810e-06, 1.01248810e-06]` | `2.1e-87` | `T_0=2`: `S_lo=2.16669290e-03` |

For all three rows, `S_up<1/8192` exactly, and for `T_0−1` the exact rational check `S_lo−S_lo^2/2>1/8192` passes. Since `0<r_n<1` and the exponent `2T_0²` increases with `T_0`, this certifies the minimal thresholds `T_0=2,2,3` at these couplings. This is an exact finite check of the 2D solvable benchmark (`PROVED` there); it is not evidence for 4D `(CB0)`.

### 5.3 CB1 budget arithmetic: exact constants and digit certificates

From `RG_CROSSOVER_ATTACK` Theorem 2 and `V4_CORE_AUDIT` Lemma 35 / `B_ALONG_TUNING`:
- Exact conversion `(M°)\Rightarrow(B°)` with `x=1/8192`: `2x−3x²−1/4097=4093/274945015808>0` (`2x−3x²=16381/2^{26}`). Also `2/8192−1/4097=1/4096−1/4097=1/16781312>0`, so `2x>1/4097` strictly (the reverse implication needs a larger box).
- Uniform additive per-step budgets divided by `m`: `(1/4097)/57=4.2821×10^{-6}` (`(1/8192)/57=2.1416×10^{-6}`); `(1/4097)/811=3.0096×10^{-7}` (`(1/8192)/811=1.5052×10^{-7}`); for `L=2`: `m=90` `2.7120×10^{-6}`, `m=1285` `1.8995×10^{-7}`.
- Volume-weighted residual maxima at `T_0=1012` with `(2.6)/(2.8)` budgets:
  \[
  w_{L,m,q}:=\frac{1}{4097}\cdot\frac1{32\,T_0^q\sum_{j=0}^{m-1}L^{qj}}
  =\frac{1}{4097}\cdot\frac{L^q-1}{32\,T_0^q\,(L^{qm}-1)}
  \qquad(q=4\text{ volume},\ q=3\text{ slab/surface}).
  \tag{5.2}
  \]
  Exact integer certificates (`L=3,m=57`): `10^{-125}<w_{3,57,4}<10^{-124}` and `10^{-95}<w_{3,57,3}<10^{-94}`; (`L=3,m=811`): `10^{-1564}<w_{3,811,4}<10^{-1563}` and `10^{-1174}<w_{3,811,3}<10^{-1173}`; (`L=2,m=90`): `10^{-125}<w_{2,90,4}<10^{-124}`, `10^{-95}<w_{2,90,3}<10^{-94}`; (`L=2,m=1285`): `10^{-1564}<w_{2,1285,4}<10^{-1563}`, `10^{-1174}<w_{2,1285,3}<10^{-1173}`. These refine the quoted `10^{-94}` / `10^{-124}` / `10^{-1174}` / `10^{-1563}` to exact adjacent-decade intervals; no current theorem produces a residual bounded by these numbers at the crossover.

---

## 6. Relation to openings and recent results

- **P0_EXACTRG (report) / P0_SMITH (report) / P0_BYPASS (report) / report:** The exact residual algebra `D_N−D_K=16ρ(S)−ρ(2S)`, conditional transfer `(16+2^p)`, exact-orbit `ρ≡0`, `C_0=0` exact-orbit result, and the positivity-preserving bounded countermodel are re-derived/re-certified and extended by Theorems 1-2: the `p<4` residual and defect formulations are equivalent under canonical subtraction with exact sharp constants `16+2^p` and `1/(16−2^p)`; `p=4` is the unique resonant exponent with kernel `span{S^4}` and range obstruction. The P0_SMITH statement that `(R_p^D)` does not imply `(R_p)` is clarified: it holds in raw (non-canonical/orbit-constant) form for all `p`, but fails to obstruct for `p<4` under canonical `o(S^4)`; at `p=4` it survives via (2.6).
- **TERMINAL_LANDING (report) / RG_CROSSOVER_ATTACK (report):** exact 4D `β^8` mismatch (`8/27`, `19/884736`), 2D benchmark thresholds (`T_0=2,2,3` with exact rational interval certificates), and `(CB1)` budget arithmetic (`1/4097` vs `1/8192`, exact volume-weighted residual decade intervals). Actual 4D `(CB0)/(CB1)` remain **OPEN**; no new a breakthrough claim.
- **`(T_p)` terminal response (P0_SMITH §2.4) / Smith Prop. 4.32(d):** the missing Wilson input can equivalently be stated at defect level: `|D_N(S)−D_K(S)|≤C^DS^px_K` for all `S` with `p<4` would imply `(R_p)` with `C_p=C^D/(16−2^p)` and transfer at `s<1+(a−υ)/p` (all `s` if `p=0`), because the canonical normalization kills the quartic mode. Smith Prop. 4.32(d) bounds exactly `|D_N−D_K|` but with the volume-exponential constant `C_B(S,h)≥C(1+16S^4)e^{32E_*S^4}`; on growing boxes this beats every `S^p`, so no finite `p` follows. The barrier is therefore unchanged for actual Wilson but now has an exact defect/residual equivalence and sharp constants.
- **Other openings:** O23/O25/O26 are unaffected except for these constants; no use of `H_vol` or positivity alone can bypass the `p=4` barrier (the countermodels are positivity-preserving and exact-RG-compatible). The `p<4` inverse theorem is purely algebraic and adds no new analytic input about Wilson beyond naming the defect-level estimate.

---

## 7. Status ledger

| Item | Status | Locator |
|---|---|---|
| Exact residual identity `D_N−D_K=16ρ(S)−ρ(2S)`, bulk cancellation, finite-window `T_J` determinant/inverse/row sums | `PROVED`; exact `Fraction` checks `J=0..8` | §1.1-1.3; `exact_checks_output.txt` §1 |
| Dilation-defect inverse theorem on dyadic orbits for `0≤p<4`: bijective, explicit inverse series, sharp `‖T‖=16+2^p`, `‖T^{−1}‖=1/(16−2^p)`, canonical extremals | `PROVED` | Theorem 1; checks §1-2 |
| `p=4` resonance: `ker T|X_4=span{S^4}`, range obstruction `g=S^4` has `H_J=J/16`, finite row sums `L/16`, canonical sequence `ρ_j=16^j/j` with `Tρ=O(S^4)` but not `O(S^p)` `p<4`; `p>4` kernel persists | `PROVED` | §1.3, §2.2, §4.4; checks §2 |
| Canonical residual `ρ_can=G_N−G_K=o(S^4)`, `(R_p^D)⇒(R_p)` for `p<4` with `C_p=C_p^D/(16−2^p)`, converse `16+2^p`, `D_N=D_K` ⇒ `ρ_can=0` | `PROVED` | Theorem 2; checks §2 |
| Raw `(R_p^D)⇏(R_p)` without canonical normalization (orbit-dependent `cS^4`) | `PROVED` algebra / `COUNTEREXAMPLE` abstract | §2.1, §4.5 |
| Transfer bound `(16+2^p)C_pL^{-Γ_pK}`, `p=0` all `s` constant `17`, `p=4` `32`, exact sharpness, `s_max` and direct-seed window tables, `K_η=4` certificate | `PROVED-CONDITIONAL` / `PROVED` arithmetic | Corollary 3, §3; checks §3 |
| Abstract sharpness countermodels: P0_SMITH bounded `D∈[0,1]` (`Γ=−3`), report (`Γ=−1/2`), all `p∈(0,4]` family; `p=0` no bounded-amplitude countermodel | `PROVED` algebra / `COUNTEREXAMPLE` (abstract, not Wilson) | §4; checks §4 |
| 2D SU(2) terminal landing finite certificates `X_{2T_0}(T_0)<1/8192` at `(β_eff,T_0)=(0.3626,2),(1,2),(2.2,3)` and failure at `T_0−1` | `PROVED` 2D; `FINITE CERTIFICATE` exact Fraction intervals | §5.2; checks §5 |
| 4D one-step `β^8` non-Wilson mismatch `8/27`, `19/884736`, `a_1` coefficient `1/1536`; 2D leading mismatch ratio `27` | `QUOTE`/`PROVED` exact arithmetic | §5.1; checks §5 |
| CB1 exact constants `2x−3x²−1/4097=4093/274945015808`, `2/8192−1/4097=1/16781312`, per-step budgets, exact decade intervals for `w_{L,m,q}` | `PROVED` exact arithmetic / `QUOTE` inputs | §5.3; checks §6 |
| Actual 4D SU(2) Wilson `(R_p)` for `0≤p<4` (including `p=0`), `(T_p)` sub-quartic terminal response, `(CB0)`, `(CB1)`, fixed seed `E`, terminal landing | **OPEN** | §0, §5.1, §6; no claim |
| top-tier/a breakthrough | none | all actual-Wilson analytic inputs remain open; algebraic/operator/finite certificates only |

---

## 8. Reproducibility

From this directory:

```sh
python3 exact_checks.py > exact_checks_output.txt
```

1. finite dyadic orbit matrices `T_J` (`J=0..8`): exact determinant `16^{J+1}`, exact inverse entries `16^{-(\ell-j+1)}`, weighted row sums for `p=0,1,2,3,4` (`L/16` at `p=4`);
2. exact forward/inverse constant table including certified `sqrt(2)` brackets; extremal sequences and partial-sum/tail identity; `p=4` kernel/range/canonical resonance; raw orbit-constant ambiguity example;
3. threshold table at `a=2,υ=1/10`, `Γ_p` sign certificates, direct-seed window matrix, exact `K_\eta` integer comparisons;
4. abstract countermodels: P0_SMITH model V1 recursion/profile/positivity, report model, all-`p` sharpness family; growing-box forward-constant sharpness;
5. 2D SU(2) terminal landing rational interval certificates (`K=36`,`N=24` Bessel enclosure) and 2D/4D mismatch coefficients;
6. CB1 exact constants, per-step budgets, exact digit intervals for volume/slab residuals, summation identity;
7. solvable exact-orbit checks (1D Ising decimation `t=1/2`, critical Ising; off-orbit 1D Gaussian cited).

**Limits.** All actual-Wilson statements above are conditional on named hypotheses or `QUOTE` of audited extracts; no 4D Wilson Monte Carlo, no new analytic estimate for Wilson, and no proof of `(R_0)`/`(R_p)`, `(CB0)`/`(CB1)`, or the mass gap is claimed. The 2D/Bessel and countermodel certificates are finite/abstract and labelled as such. The main value is exact constants, the dilation-defect inverse theorem (sharp `p<4` equivalence and `p=4` resonance), and reproducible exact tables for the Opening-28 barrier.

*End of report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
