# THEOREM_A_VERIFIED - independent audit of report Theorem A

**Labels:** `QUOTE`, `PROVED`, `PROOF SKETCH WITH GAPS`, `COUNTEREXAMPLE`, `GAP` (repairable gap in written statement/proof; explicitly not a proved counterexample).

---

## 0. Verdict

**Verdict: `PROVED` after explicit repairs; no fatal flaw in the mathematical mechanism.** The finite-torus covariance-to-gap implication for canonical smeared bounded local fields (`(M3-2pt-canon)`) is valid in the Wilson/plaquette-Gibbs class, with constants exactly as stated. The literal wording of report Theorem A has two substantive missing hypotheses (D1, D2 below) and several precision/proof-bookkeeping defects (D3-D9). After repairing them, the clean theorem and proof below are self-contained and rigorous (taking Theorem 64 of v7, in its stated product-Gibbs/finite-speed setting, as the lattice input).

**What is established.**

- For diagonal fine tori with `BP(n_k,ϖ)` (or corrected `BP_loc(n_k,ϖ)` for local fields) and `n_k a_k ≤ ℓ`, `L_k a_k → ∞`, any diagonal Def.-44 limit built from finitely many canonical smeared bounded fixed-stencil gauge-invariant fields with **uniformly bounded renormalization** `sup_k max_j |Z_{k,j}| < ∞` satisfies
  \[
  \sigma(H)\subset\{0\}\cup[m_*,\infty),\qquad m_*=\frac{16\varpi}{625e^2\ell},
  \]
  with `0` simple; if nontrivial, the mass gap is at least `m_*`. If `n_k→∞`, the rate improves to `m_*^{imp}=\varpi/(16e^2\ell)`.
- No operator-level gap `(M3-op)` is proved. No finite-torus transfer-matrix spectral gap is asserted. The finite-dimensional toy of `M3_PROBE` §4.1 remains a valid `COUNTEREXAMPLE` to the inference “fixed-family local decay ⇒ operator gap”, and does not touch this theorem.
- This is a conditional finite-torus covariance-to-gap reduction. It does **not** prove `BP` on the diagonal tori, `(H2)`, `(E)`/existence of the limit, or nontriviality. In particular it does not by itself prove a Yang-Mills mass gap.

**Summary of literal-statement defects and their repair.**

| ID | Issue in the literal report statement/proof | Severity | Exact repair |
|---|---|---|---|
| **D1** | `µ_k` are allowed to be arbitrary reflection-positive gauge-invariant probability measures satisfying `BP(n_k,ϖ)`. Theorem 64 is proved in v7 §X.F for finite-volume **plaquette-product** measures `µ(dU)∝∏_p φ(U_p)∏dU_e`; its Lemma 63 finite-speed step needs conditional laws depending only on `∂V_x`. | `GAP` in literal generality (hypothesis mismatch, not a counterexample) | Assume `µ_k` lies in the v7 §X.F class (e.g. Wilson at `β_k`), or add the local covariance estimate (L64) as an explicit interface hypothesis. The intended fine-torus measures in Corollary D are Wilson, so the application is unaffected. |
| **D2** | Identification of the connected limit uses `ω_k(ϑ(\overline{O_k(f)})) = \overline{ω_k(O_k(f))}` and `ω_k(τ_t O_k(g))=ω_k(O_k(g))`, i.e. time-reflection and time-translation invariance of `µ_k`. Reflection **positivity** alone does not imply invariance. | `GAP` in literal generality (hypothesis mismatch) | Add that `µ_k` are time-translation and time-reflection invariant. This holds automatically for torus product-Gibbs measures with real class functions `φ_k(g^{-1})=φ_k(g)`, in particular Wilson (`φ=e^{Nβ ReTr}`); or assume the aligned one-point limits explicitly. |
| **D3** | “The same conclusion holds with `m_*` replaced by `ω_k=ϖ/(e²q_{n_k}ℓ)` (which increases to `ϖ/(16e²ℓ)`)” is not well-typed as a fixed limit-gap constant and needs `n_k→∞`. | `GAP` in improved-rate clause only | State the exact uniform rate as `liminf_k ϖ/(e²q_{n_k}ℓ)` (equivalently any `m<liminf`); add `n_k→∞` to obtain `ϖ/(16e²ℓ)`. Official `m_*` is always valid. |
| **D4** | “Dyadic `τ`” is not defined in Def. 44/Theorem A. | precision | Define `\mathcal D=a_0\mathbb Z[1/2]_{\ge0}=\{m a_0 2^{-r}:m\in\mathbb Z_{\ge0},r\ge0\}`. This is dense in `[0,∞)` and makes `τ/a_k∈\mathbb Z` for all large `k`. If “dyadic” meant powers of two, the spectral step would fail. |
| **D5** | Bound (1) is asserted for all `x,y∈Λ_{L_k}, t≤L_k/2−O(1)` with `Δ'=a_k(x−y−t e_0)`; for wrapping pairs the torus distance is small while the coordinate displacement `|Δ'|` is `O(L_k a_k)`. | precision/overbroad (repairable) | State (1) for pairs whose displacement is non-wrapping, or define `Δ'` as the shortest torus displacement. In the Riemann sum only non-wrapping pairs with `a_k x∈\operatorname{supp}f`, `a_k y∈\operatorname{supp}g` occur; for them the two distances agree up to `O(R_0)` (and, for the time-reflected field, up to the `O_{f,g}(1)` shift in D9). |
| **D6** | Step 4 excludes `ν_f((0,m_*−2η))=0` but concludes `E([0,m_*−η))φ=0`; the atom at `0` must be included explicitly to prove `0` simple. | proof wording | Use the interval `[0,m_*−2η]` in the spectral argument, obtaining `ν_f([0,m_*−2η])=0` and hence `E([0,m_*−2η])φ(f)=0`; then let `η↓0`. |
| **D7** | Notation `(H,\Omega,H,\psi)`, prefactors `Z_{k,f}Z_{k,g}` vs `\overline{Z_{k,f}}Z_{k,g}`, and complex covariance conventions. | notation | Use `(\mathcal H,\Omega,H,\psi)`, `|Z_{k,j}|`, and the covariance convention below; all bounds use absolute values so conjugations are harmless. |
| **D8** | `L_k\ge 2n_k+4` is not listed among the hypotheses. | automatic eventually | Since `L_k a_k→∞` and `n_k a_k≤ℓ`, `L_k/n_k≥(L_k a_k)/ℓ→∞`, so `L_k\ge 2n_k+4` for all large `k`; discard finitely many `k`. |
| **D9** | Step 1 treats `\vartheta(\overline{\Phi^{(j)}_x})` as if supported near `x`; time reflection moves its support to a time-reflected center `x^*` (time `-x_0+O(1)`). Hence the pair displacement is `a_k(x^*-y-t e_0)`, not `a_k(x-y-t e_0)`. | `GAP` in proof bookkeeping, repairable with no loss of rate | Work directly with `\Delta'_\vartheta=a_k(x^*-y-te_0)` in (1); its time component has magnitude `X_0+Y_0+\tau+O(a_k)`. Since the supports of `f,g` have bounded physical time coordinates, the extra term is `O_{f,g}(1)` and is absorbed into `C(f,g)`. See Step 1 below. |

The numerical constants were checked independently with `verify_constants.py` (output `verify_constants_output.txt`): `q_n=(2+1/n)^4∈(16,625/16]`, `k_d` floor inequalities for `n≤200`, `e^{3\varpi/(e^2q_n)}<2` under `\varpi≤4`, the exact/official rate ratio `625/(16q_n)` rising from `1` at `n=2` to `625/256=2.4414` as `n→∞`, and a 1D Riemann-sum check of Jacobian cancellation.

---

## 1. Exact clean theorem

Let `e` be Euler's number and `q_n=(2+1/n)^4`.

**Theorem A′ (diagonal finite-torus covariance-to-gap, canonical smeared fields).** *Let `a_k=2^{-k}a_0` (`a_0>0`), let `n_k≥2` be integers and `ℓ>0` with `n_k a_k≤ℓ`, and let `L_k` be even with `L_k→∞` and `L_k a_k→∞`. Let `\mu_k` be probability measures on `\Lambda_{L_k}` in the finite-volume plaquette-product class of v7 §X.F, with real class functions `\varphi_k` satisfying `\varphi_k(g^{-1})=\varphi_k(g)` (e.g. the Wilson measures at couplings `\beta_k≥0`); or, more generally, assume `\mu_k` are time-translation and time-reflection invariant, satisfy `BP(n_k,\varpi)` for a fixed `\varpi>0`, and satisfy the local covariance bound of Theorem 64 below. Let `\Phi^{(1)},\ldots,\Phi^{(m)}` be bounded gauge-invariant local observables on `\mathbb Z^4` supported in fixed finite link sets, with `\|\Phi^{(j)}\|_\infty≤M`. For `T=C_c^\infty(\{t>0\}\times\mathbb R^3)` and each `j`, define*
\[
O_{k,j}(f)=Z_{k,j}\sum_{x\in\Lambda_{L_k},\,x_0>0} a_k^4 f(a_k x)\,\Phi^{(j)}_x ,
\]
*and allow finite linear combinations `O_k(f)=\sum_j O_{k,j}(f)`. Assume `\sup_k\max_j |Z_{k,j}|<\infty`. Let `\mathcal D=a_0\mathbb Z[1/2]_{\ge0}`. Suppose that for all `f,g\in T` and all `\tau\in\mathcal D` the scaled finite-torus two-point functions converge:*
\[
\langle\psi(f),e^{-\tau H}\psi(g)\rangle
=\lim_{k\to\infty,\;\tau/a_k\in\mathbb Z}
\omega_k\!\left(\vartheta(\overline{O_k(f)})\,\tau_{\tau/a_k}O_k(g)\right),
\qquad
\langle\Omega,\psi(f)\rangle=\lim_{k\to\infty}\omega_k(O_k(f)),
\]
*where `(\mathcal H,\Omega,H,\psi)` is a Def.-44 object with `\psi(T)` of dense linear span in `\mathcal H`. Then*
\[
\sigma(H)\subset\{0\}\cup[m_*,\infty),\qquad
m_*=\frac{16\varpi}{625e^2\ell},
\]
*and `0` is a simple eigenvalue of `H`. If `\mathcal H\ne\mathbb C\Omega`, then `H` has a mass gap of at least `m_*`. Moreover, if `n_k\to\infty`, the conclusion holds with `m_*` replaced by*
\[
m_*^{\mathrm{imp}}=\frac{\varpi}{16e^2\ell};
\]
*without `n_k\to\infty`, any `m<\liminf_k\varpi/(e^2q_{n_k}\ell)` works.* The same proof works under `BP_loc(n_k,\varpi)` for `SU(N)` in this class, using the corrected Theorem 84(ii) (both fields local; see Remark 3.4 of `M3_PROBE`).

**Remark on D1/D2.** If one insists on the literal hypothesis “arbitrary reflection-positive gauge-invariant probability measure with `BP(n_k,\varpi)`”, then Theorem 64 and the connected-covariance identification are not justified by the cited v7 results; this is a genuine `GAP` in the literal statement. The clean theorem above is the minimal repair that covers the intended Wilson application. No counterexample to the literal broader statement was constructed; it is simply not proved by this route.

---

## 2. Inputs taken from v7 / shared re-derivations (exact forms used)

**QUOTE `Thm 64` (normalized from `CORE_REDERIVATION` §1.5 and v7 p. 39; setting v7 §X.F).** In the finite-volume plaquette-product setting with `\Lambda=\Lambda_L` even, `L\ge 2n+4`, if `BP(n,\varpi)` holds for `\mu`, then `\varpi≤4`, and for bounded gauge-invariant `f,g` depending on finite link sets `S_f,S_g` with `d=d(S_f,S_g)\ge 3n-2` and `k_d=\lfloor(d+2)/n\rfloor-2`,
\[
|\operatorname{Cov}_\mu(f,g)|
\le \left(e+\frac{k_d\,|S_f||S_g|}{64e^2}\right)\|f\|_\infty\|g\|_\infty\,
e^{-\varpi k_d/(e^2 q_n)}.
\tag{64}
\]
Complex `f,g` satisfy the same bound with factor four. Here `d` is the torus distance using representatives of base points in `(-L/2,L/2]^4`. The constant `64e^2` and `q_n=(2+1/n)^4` are confirmed in `CORE_REDERIVATION` §2.3 (not the `64e`/`2k` variants in `CUBE_AUDIT`).

**QUOTE `Thm 84(ii)` correction (`CORE_REDERIVATION` §2.6, Flag F1).** The printed “with `f` local” is insufficient; both `f,g` must be local (or `f` local and `g` finite-support with no wrap). In our application both `\vartheta(\overline{\Phi^{(j)}_x})` and `\tau_t\Phi^{(l)}_y` have fixed finite support, hence are local for large `L_k`, so the corrected theorem supplies (64) also under `BP_loc`.

**`Thm 46` / `Def. 44` / Appendix H (`CORE_REDERIVATION` §1.4, §1.7, §2.5.5).** The spectral step uses only: for a self-adjoint `H≥0` on `\mathcal H`, `H\Omega=0`, and spectral measure `\nu_\varphi` of `H` at `\varphi\in\Omega^\perp`, a bound
\[
\langle\varphi,e^{-\tau H}\varphi\rangle=\int_{[0,\infty)}e^{-\tau E}\,d\nu_\varphi(E)
\le C\,e^{-(m-\eta)\tau}\quad(\tau\in\mathcal D)
\]
for every `\eta>0` forces `\nu_\varphi([0,m-2\eta])=0` and, as `\eta\downarrow0`, `E_H([0,m))\varphi=0`. If this holds for a linear family dense in `\Omega^\perp`, then `E_H([0,m))=P_{\mathbb C\Omega}`, i.e. `0` is simple and `\sigma(H)\subset\{0\}\cup[m,\infty)`. This is exactly the continuous-time Laplace version of Appendix H Lemmas 673-674 and of the proof of Theorem 46; it is also the content of the Lean-checked abstract leaf `YM.report.spectral_gap_of_dyadic_bound` (report report) and `YM.report.covariance_decay_of_dyadic_bound` (report report).

**QUOTE Footnote 22 (`M3_PROBE` §1.5).** “The distinction is the one between a spectral gap of the whole generator and a gap on the cyclic subspaces of the observables that are measured.” Theorem A′ realizes exactly this: it controls the cyclic subspaces generated by the smeared canonical fields, not the full finite-torus transfer matrix.

---

## 3. Exact proof of Theorem A′

We discard finitely many `k` so that all asymptotic conditions below hold. Since `L_k a_k\to\infty` and `n_k a_k≤ℓ`, we have `L_k/n_k\ge (L_k a_k)/ℓ\to\infty`; hence `L_k\ge2n_k+4` for all large `k`, so the torus setting of Theorem 64 applies. Also, for every fixed `\tau\in\mathcal D`, `t=\tau/a_k\in\mathbb Z` for large `k`, and `t/L_k=\tau/(L_k a_k)\to0`.

### Step 1. Uniform physical-space pair bound (`PROVED` from (64))

Fix `j,l` and let `S_0=\max_{j}|\operatorname{supp}\Phi^{(j)}|`, and let `R_0` be a common stencil radius: the support of `\Phi^{(j)}_x` is contained in link base points within `R_0` of `x`. Let `x^*` be the time-reflected center of `x` (so `x^*_0=-x_0+O(1)`, `(x^*)_i=x_i`, `i=1,2,3`, with the `O(1)` reflecting the choice of reflection plane). Then `\vartheta(\overline{\Phi^{(j)}_x})` has support within `R_0` of `x^*`, and `\tau_t\Phi^{(l)}_y` has support within `R_0` of `y+t e_0`. Define
\[
\Delta'_\vartheta=a_k(x^*-y-t e_0),\qquad t\ge0 .
\tag{1pre}
\]
(In coordinates, if `X=a_k x`, `Y=a_k y`, the time component of `\Delta'_\vartheta` is `-X_0-Y_0-\tau+O(a_k)`, with absolute value `X_0+Y_0+\tau+O(a_k)`.) For pairs with non-wrapping displacement and large `k`, let `d` be the torus distance between the link supports of `\vartheta(\overline{\Phi^{(j)}_x})` and `\tau_t\Phi^{(l)}_y`. Then
\[
|\Delta'_\vartheta|_\infty/a_k - 2R_0 \le d \le |\Delta'_\vartheta|_\infty/a_k + 2R_0 .
\tag{1a}
\]
(The nearest torus image is the zero image; all shifts by nonzero `L_k` images are farther.)

Set `m_*=16\varpi/(625e^2\ell)`. We claim there is `C_5=C_5(M,S_0,R_0,\ell,\varpi)<\infty` such that, for all large `k`, all `j,l`, all non-wrapping `x,y` and all `t\le L_k/2-O(R_0)`,
\[
\left|\operatorname{Cov}_{\mu_k}\!\left(\vartheta(\overline{\Phi^{(j)}_x}),\tau_t\Phi^{(l)}_y\right)\right|
\le C_5(1+|\Delta'_\vartheta|_\infty)e^{-m_*|\Delta'_\vartheta|_\infty}.
\tag{1}
\]
Proof of (1). If `d<3n_k-2`, boundedness gives `|\operatorname{Cov}|≤4M^2` (using the complex factor-four convention; for real fields `≤M^2`, which is stronger). By (1a), `|\Delta'_\vartheta|_\infty≤a_k(d+2R_0)≤3n_k a_k+O(a_k)≤3\ell+O(R_0)`. Hence
\[
4M^2\le C_4(1+|\Delta'_\vartheta|_\infty)e^{-m_*|\Delta'_\vartheta|_\infty},
\qquad
C_4:=4M^2\max_{0\le r\le3\ell+R_0+1}\frac1{(1+r)e^{-m_*r}}<\infty .
\]
If `d\ge3n_k-2`, apply (64) to the two fixed-stencil bounded complex gauge-invariant local fields, with `|S_f|,|S_g|≤S_0`, `\|f\|_\infty,\|g\|_\infty≤M`, and `n=n_k`:
\[
|\operatorname{Cov}|
\le \left(e+\frac{k_d S_0^2}{64e^2}\right)4M^2\,e^{-\varpi k_d/(e^2 q_{n_k})},
\qquad k_d=\Big\lfloor\frac{d+2}{n_k}\Big\rfloor-2.
\tag{1b}
\]
For `d\ge3n_k-2`, `k_d\ge1` and
\[
\frac d{n_k}-3\le k_d\le \frac d{n_k}.
\tag{1c}
\]
Using `d\le|\Delta'_\vartheta|_\infty/a_k+2R_0` gives
\[
\frac{k_d}{n_k}\le \frac{|\Delta'_\vartheta|_\infty}{n_k a_k}+\frac{2R_0}{n_k}
\le \frac{|\Delta'_\vartheta|_\infty}{\ell}+R_0
\]
(since `n_k a_k≤\ell`), so the polynomial prefactor is bounded by `C_3(1+|\Delta'_\vartheta|_\infty)`. For the exponential, use `d\ge|\Delta'_\vartheta|_\infty/a_k-2R_0` and (1c):
\[
\frac{\varpi k_d}{e^2q_{n_k}}
\ge \frac{\varpi}{e^2q_{n_k}}\left(\frac{|\Delta'_\vartheta|_\infty}{a_k n_k}-\frac{2R_0}{n_k}-3\right)
\ge \frac{\varpi|\Delta'_\vartheta|_\infty}{e^2q_{n_k}\ell}-C_6 .
\]
Since `q_{n_k}≤625/16`,
\[
\frac{\varpi}{e^2q_{n_k}\ell}\ge\frac{16\varpi}{625e^2\ell}=m_* .
\]
Also `\varpi≤4` from (64), so `e^{C_6}` is an absolute constant (indeed `e^{3\varpi/(e^2q_{n_k})}≤e^{3/(4e^2)}<2`; the `R_0` term is also bounded). Absorbing this and `4M^2 e` into `C_5` proves (1). ∎

**Audit notes (D5, D9).** (i) For wrapping pairs in the fundamental cube, `|\Delta'_\vartheta|_\infty` may be `O(L_k a_k)` while `d` is small; (1) is not asserted for them. Only pairs with `a_k x` in a fixed compact set (the support of `f`) and `a_k y` in a fixed compact set (the support of `g`) enter Step 2; for fixed `\tau` and large `k` those pairs are non-wrapping and satisfy (1). (ii) The time-reflection shift in `\Delta'_\vartheta` is exactly why Step 2 estimates `|\Delta'_\vartheta|_\infty` directly: for `X=a_k x`, `Y=a_k y` in the fixed support boxes, its time component has magnitude `X_0+Y_0+\tau+O(a_k)`, so `\tau-O(a_k)\le|\Delta'_\vartheta|_\infty\le\tau+C_{f,g}+O(a_k)`. The additive `C_{f,g}` is `2\max T` from the bounded physical time supports of `f,g`; it is absorbed into `C(f,g)` with no loss of exponential rate. (Equivalently, `|\Delta'_\vartheta|_\infty` and `|a_k(x-y-te_0)|_\infty` differ by at most `O_{f,g}(1)` on these supports.)

### Step 2. Covariance expansion and Jacobian cancellation (`PROVED`)

Let `f,g\in T`, fix `\tau\in\mathcal D`, and put `t=\tau/a_k\in\mathbb Z` for large `k`. Define the covariance with its bilinear convention
\[
\operatorname{Cov}_{\mu_k}(A,B)=\mu_k(AB)-\mu_k(A)\mu_k(B)
\]
(if the conjugate convention is used, conjugate `f,g` below; absolute values are unchanged). Expanding the finite sums (finite linear combinations over `j,l`):
\[
C_k^{f,g}(\tau):=\operatorname{Cov}_{\mu_k}\!\left(\vartheta(\overline{O_k(f)}),\tau_t O_k(g)\right)
=\sum_{j,l} \overline{Z_{k,j}}\,Z_{k,l}
\sum_{x,y\in\Lambda_{L_k}}a_k^8\,
\overline{f(a_k x)}\,g(a_k y)\,
\operatorname{Cov}_{\mu_k}\!\left(\vartheta(\overline{\Phi^{(j)}_x}),\tau_t\Phi^{(l)}_y\right),
\tag{2a}
\]
under the bilinear covariance convention above; if the conjugate convention for the inner product is used, the prefactor is `Z_{k,j}Z_{k,l}` instead, but in all cases the absolute value is bounded by `|Z_{k,j}|\,|Z_{k,l}|`. The sums only receive contributions from `x,y` with `a_k x\in\operatorname{supp}f`, `a_k y\in\operatorname{supp}g`; for large `k` these have `x_0>0`, `y_0+t<L_k`, `x_0+y_0+t\le L_k/2-O(R_0)` (so the reflected pair is non-wrapping), and `t\le L_k/2-O(R_0)`.

We use the following elementary counting bound (the rigorous form of the Jacobian cancellation).

**Lemma (Jacobian cancellation, time-reflected form).** *Let `K:\mathbb R^4\to[0,\infty)` satisfy `K(z)≤C_K(1+|z|_\infty)e^{-m|z|_\infty}` for some `C_K,m>0`. Let `f,g\in C_c(\mathbb R^4)` be bounded with compact supports contained in `\{X_0>0\}`. For `x,y\in\Lambda_{L_k}` put `X=a_k x`, `Y=a_k y`, and let `X^\#` be the time reflection of `X` (time coordinate `-X_0+O(a_k)`, spatial coordinates unchanged). Then for every `\tau\ge0` and every `k` with the supports inside the torus cells and `t=\tau/a_k`,
\[
a_k^8\sum_{x,y\in\Lambda_{L_k}}
|f(a_k x)|\,|g(a_k y)|\,K\!\big(a_k(x^*-y-t e_0)\big)
\le C(f,g)(1+\tau)e^{-m\tau},
\tag{2b}
\]
*with `C(f,g)` independent of `k` and `\tau` (for fixed `f,g`).*

*Proof.* Let `\mathcal B_f,\mathcal B_g` be fixed bounded boxes containing the supports of `f,g`, and put `D=\sup\{|X^\#-Y|_\infty:X\in\mathcal B_f,\ Y\in\mathcal B_g\}<\infty`. For `X\in\mathcal B_f`, `Y\in\mathcal B_g`, the time component of `X^\#-Y-\tau e_0` has absolute value `X_0+Y_0+\tau+O(a_k)\ge\tau-O(a_k)` and its norm is at most `\tau+D`. Hence, for all `0≤\tau` and all `k` large enough that `a_k≤1`,
\[
K(X^\#-Y-\tau e_0)
\le C_K\,e^{m(1+D)}(1+D)(1+\tau)e^{-m\tau}.
\]
(The bound for `\tau≤1+D` is immediate from `K(z)≤C_K(1+D+1)e^{0}` and `(1+\tau)e^{-m\tau}\ge(1+D)^{-1}e^{-m(1+D)}`; for `\tau\ge1+D` use `|z|_\infty\ge\tau-1` and `|z|_\infty≤\tau+D`.) The number of lattice points `x` with `f(a_kx)≠0` is at most `C_f a_k^{-4}` (the fixed physical support is split into `O(a_k^{-4})` cells), and similarly for `g`. Hence the left side of (2b) is at most
\[
a_k^8\cdot C_f a_k^{-4}\cdot C_g a_k^{-4}\cdot
\|f\|_\infty\|g\|_\infty\, C_Ke^{m(1+D)}(1+D)(1+\tau)e^{-m\tau},
\]
which proves (2b) with `C(f,g)=C_KC_fC_g\|f\|_\infty\|g\|_\infty e^{m(1+D)}(1+D)`. The factor `a_k^8 a_k^{-4}a_k^{-4}=1` is the Jacobian cancellation. ∎

Applying (1) and (2b) to (2a), for every fixed `f,g\in T` and `\tau\in\mathcal D`, there is `C_6(f,g)<∞` such that for all sufficiently large `k`,
\[
|C_k^{f,g}(\tau)|
\le C_6(f,g)\left(\sum_j|Z_{k,j}|\right)^2(1+\tau)e^{-m_*\tau}.
\tag{2}
\]
This is uniform in `k` for each fixed `\tau`; the threshold `k_0(\tau)` depends on `\tau` only through `\tau/(L_k a_k)\to0` and `\tau/a_k\in\mathbb Z`.

**Audit note.** report's Step 2 wrote the sum as a Riemann integral and mentioned a possible `(1+\tau)^3`; the box-counting proof above is cleaner and gives the same `(1+\tau)` factor without any smoothness or tightness issue. The polynomial factor `(1+\tau)` is the only time growth, and it is absorbed in Step 4.

### Step 3. Remove the renormalization and pass to the diagonal limit (`PROVED`)

Let `Z_{\max}=\sup_k\max_j|Z_{k,j}|<\infty`. Then (2) gives, for every fixed `f,g\in T`,
\[
|C_k^{f,g}(\tau)|\le C_7(f,g)(1+\tau)e^{-m_*\tau}
\quad\text{for all }\tau\in\mathcal D\text{ and all large }k\ge k_0(\tau).
\tag{3}
\]
Because `\mu_k` is time-translation invariant, `\omega_k(\tau_t O_k(g))=\omega_k(O_k(g))`; because it is time-reflection invariant, `\omega_k(\vartheta(\overline{O_k(f)}))=\overline{\omega_k(O_k(f))}`. Therefore, taking `k\to\infty` along the admissible sequence and using the Def.-44 convergence hypothesis,
\[
C_k^{f,g}(\tau)\longrightarrow
\langle\psi(f),e^{-\tau H}\psi(g)\rangle
-\overline{\langle\Omega,\psi(f)\rangle}\,\langle\Omega,\psi(g)\rangle
=\langle\varphi(f),e^{-\tau H}\varphi(g)\rangle,
\]
where `\varphi(f)=\psi(f)-\langle\Omega,\psi(f)\rangle\Omega\in\Omega^\perp`. Hence
\[
\left|\langle\varphi(f),e^{-\tau H}\varphi(g)\rangle\right|
\le C_7(f,g)(1+\tau)e^{-m_*\tau},
\qquad \tau\in\mathcal D.
\tag{4}
\]
For `g=f` this is real and nonnegative by `H≥0`.

**Audit note (D2).** Without time-translation/reflection invariance, the subtraction in `C_k^{f,g}` is `\omega_k(\vartheta(\overline{O_k(f)}))\,\omega_k(\tau_t O_k(g))`, and its limit need not be the vacuum product in (4). The product-Gibbs class with symmetric real `\varphi_k` (Wilson) gives the needed invariance; otherwise one must add it as a hypothesis.

### Step 4. Spectral measure / cyclic-subspace gap (`PROVED`)

Fix `\eta\in(0,m_*)`. Since `(1+\tau)e^{-\eta\tau}` is bounded on `[0,\infty)`, (4) with `g=f` implies, for every `f\in T`, a constant `C_\eta(f)<∞` with
\[
\langle\varphi(f),e^{-\tau H}\varphi(f)\rangle\le C_\eta(f)e^{-(m_*-\eta)\tau},
\qquad \tau\in\mathcal D.
\tag{5}
\]
Let `\nu_f` be the spectral measure of `H` at `\varphi(f)\in\Omega^\perp`. By the spectral theorem, the left side is
\[
\int_{[0,\infty)}e^{-\tau E}\,d\nu_f(E).
\]
The right side of (5) is continuous in `\tau`; by dominated convergence on the finite measure `\nu_f` (using `0≤e^{-\tau E}≤1` for `\tau≥0`), the left side is also continuous in `\tau`. Since `\mathcal D` is dense in `[0,\infty)`, (5) holds for all `\tau\ge0`.

Suppose `\nu_f([0,m_*-2\eta])>0`. Then for every `\tau\ge0`,
\[
\int_{[0,\infty)}e^{-\tau E}\,d\nu_f(E)
\ge \nu_f([0,m_*-2\eta])\,e^{-(m_*-2\eta)\tau},
\]
which for large `\tau` exceeds `C_\eta(f)e^{-(m_*-\eta)\tau}`. Contradiction. Hence
\[
\nu_f([0,m_*-2\eta])=0,\qquad
E_H([0,m_*-2\eta])\varphi(f)=0
\quad\text{for every }f\in T,\ \eta>0.
\tag{6}
\]
Take a sequence `\eta_m\downarrow0`. The spectral projections `E_H([0,m_*-2\eta_m])` increase strongly to `E_H([0,m_*))`. Thus
\[
E_H([0,m_*))\varphi(f)=0
\quad\text{for every }f\in T.
\]
The map `f\mapsto\varphi(f)` is linear and `\varphi(T)` has dense linear span in `\Omega^\perp` because `\psi(T)` is dense in `\mathcal H` and `\Omega^\perp` is the range of the orthogonal projection `I-P_{\mathbb C\Omega}`. Since `E_H([0,m_*))` is bounded, its kernel is closed, so
\[
E_H([0,m_*))\Omega^\perp=0.
\]
On the other hand, `H\Omega=0`, so `\Omega\in\operatorname{ran}E_H([0,m_*))`. Therefore `E_H([0,m_*))=P_{\mathbb C\Omega}`. Equivalently:

- `\sigma(H)\subset\{0\}\cup[m_*,\infty)`;
- `E_H([0,m_*))` is rank one, so `0` is a simple eigenvalue.

If `\mathcal H\ne\mathbb C\Omega`, then `\Omega^\perp\ne\{0\}`; the restriction of the nonnegative self-adjoint operator `H` to the reducing subspace `\Omega^\perp` has nonempty spectrum contained in `[m_*,\infty)`. Hence `\inf(\sigma(H)\setminus\{0\})\ge m_*`, i.e. the mass gap is at least `m_*`. ∎

**Audit note (D6).** The interval `[0,m_*-2\eta]` (including `0`) is essential. Excluding only `(0,m_*-2\eta)` would leave open the possibility of a second zero-energy state orthogonal to `\Omega`; the bound rules it out because the `E=0` contribution to the Laplace transform does not decay.

### Step 5. Improved rate (`PROVED`, with D3 repair)

Keep `q_{n_k}` instead of replacing it by `625/16` in Step 1. For any `r<\liminf_k \varpi/(e^2q_{n_k}\ell)`, the same computation gives, for all large `k`, a bound
\[
|C_k^{f,g}(\tau)|\le C_{r}(f,g)(1+\tau)e^{-r\tau},
\qquad \tau\in\mathcal D,
\]
where now the prefactor may depend on `r` but not on `k`. (The `O(R_0/n_k)` error in the exponent in Step 1 is absorbed into `C_r` because `r` has a positive margin below the liminf.) Steps 3-4 then give `\sigma(H)\subset\{0\}\cup[r,\infty)` with `0` simple. Letting `r\uparrow\liminf_k\varpi/(e^2q_{n_k}\ell)` proves the claimed rate `\liminf_k\varpi/(e^2q_{n_k}\ell)`. Since `q_n\downarrow16`,
\[
\liminf_k\frac{\varpi}{e^2q_{n_k}\ell}
=\frac{\varpi}{16e^2\ell}
\quad\text{if }n_k\to\infty,
\]
and the right-hand side is `\ge m_*` in all cases. In Corollary D, `n_k=2^kn_0\to\infty` and `n_ka_k=n_0a_0=\ell`, so the exact asymptotic rate is `\varpi/(16e^2\ell)`. ∎

---

## 4. Line-by-line stress test of report's requested points

### 4.1 Uniform `Z_k`

**Status: sufficient and correctly used; necessary for the stated proof; not a consequence of Def. 44.**
Step 3 uses `\sup_k\max_j|Z_{k,j}|<\infty` only to replace the prefactor `(\sum_j|Z_{k,j}|)^2` in (2) by a constant. If `Z_k\to\infty`, (2) still gives a bound `O(Z_k^2(1+\tau)e^{-m_*\tau})`, which is not uniform in `k` and cannot be passed to the diagonal limit term-by-term. report's proposed weakening via the finite-torus spectral measure and `\log Z_k=o(L_k a_k)` is labeled `PROOF SKETCH WITH GAPS` in `M3_ROUND2` §3.3; its gap (periodic-time trace vs. a single vacuum spectral measure) is real and is not needed for Theorem A′. No counterexample with growing `Z_k` was constructed; the hypothesis remains essential to the verified statement.

### 4.2 Riemann-sum Jacobian cancellation

**Status: `PROVED`; no hidden `a_k` divergence.**
The potential divergence in a direct application of Theorem 64 to `O_k(f)` is the prefactor `k_d |S_{O_k}|^2`, where `|S_{O_k}|\sim a_k^{-4}` (the smeared field uses all links in a physical box). The pairwise decomposition replaces this by `|S_{\Phi_x}||S_{\Phi_y}|=S_0^2` and the sum over lattice pairs carries `a_k^8`; the number of contributing pairs is `O(a_k^{-8})`. The net factor is `O(1)`, as made explicit in (2b). The physical support diameter of `f,g` is fixed, so the reflected kernel argument `a_k(x^*-y-t e_0)` corresponds to `X^\#-Y-\tau e_0` with `X,Y` in fixed bounded boxes and has norm `\tau+O_{f,g}(1)`; no `\tau`-dependent support growth occurs. report's `(1+\tau)^3` parenthesis in Step 2 is unnecessary; `(1+\tau)` is enough.

### 4.3 Theorem 64 covariance bounds and constants

**Status: constants verified; one application-domain repair (D1).**
- `q_n=(2+1/n)^4\in(16,625/16]`, so `\varpi/(e^2q_n n)\ge16\varpi/(625e^2 n)`; equality at `n=2`.
- `k_d` floor bounds (1c) hold for all `d\ge3n-2`, `n\ge2` (checked numerically for `n≤200`).
- The factors `e^{3\varpi/(e^2q_n)}` are bounded uniformly using `q_n>16` and `\varpi≤4`; the support-radius error from `d` vs. `|\Delta'_\vartheta|/a_k` (and the `O_{f,g}(1)` time-reflection shift in D9) contributes only a multiplicative constant.
- Complex fields give an extra factor `4`, absorbed into `C_5`; the `M^2` dependence is correct.
- **Domain:** Theorem 64 in v7 is proved for finite-volume plaquette-product measures (its Lemma 63 finite-speed step uses that conditional laws depend only on boundary links). The clean theorem includes this hypothesis. For arbitrary reflection-positive measures with `BP`, Theorem 64 cannot simply be cited; that is the one substantive literal-statement gap (D1). Under `BP_loc` the corrected Theorem 84(ii) needs both fields local, which holds here for every fixed pair because the stencils are fixed and `L_k\to\infty`.

### 4.4 Theorem 46 / Appendix H cyclic-subspace splitting

**Status: `PROVED`; no hidden operator-gap assumption.**
The proof does not need a lower bound on the smallest nonzero eigenvalue of the finite-torus transfer matrix. It bounds the spectral measure of `H` at each `\varphi(f)` on the cyclic subspace generated by `O_k(f)`. The dense linear span of `\varphi(T)` then upgrades the cyclic-subspace statement to `\Omega^\perp`. This is precisely the mechanism of Appendix H Lemmas 673-674 / Theorem 46 and Footnote 22: a decay bound on a spanning family of observables controls the direct integral of their cyclic subspaces, not the whole finite-torus Hilbert space. The endpoint at `0` is handled by using `[0,m_*-2\eta]` rather than `(0,m_*-2\eta)`. The abstract leaf is also formalized in report's `spectral_gap_of_dyadic_bound` (no `sorry`), assuming the dyadic centered bound; Theorem A′ supplies that bound from the lattice estimate.

### 4.5 Rate `ϖ/(16e²ℓ)` vs. `16ϖ/(625e²ℓ)`

**Status: exact rate `PROVED` if `n_k→∞`; official rate always `PROVED`.**
Because `q_n` decreases to `16`, `\varpi/(e^2q_n n)` is slightly larger than `16\varpi/(625e^2 n)`. After physical rescaling the finite-`k` rate is at least `\varpi/(e^2q_{n_k}\ell)`, which increases to `\varpi/(16e^2\ell)`. The polynomial factor `(1+\tau)` does not reduce the spectral gap; it is absorbed into `e^{\eta\tau}` and then removed by `\eta\downarrow0`. The official `m_*` is the worst-case `n=2` constant. Without `n_k→∞`, only the liminf statement is meaningful; see D3.

### 4.6 Diagonal-limit uniformity

**Status: `PROVED`; no uniformity in torus time extent is needed.**
For each fixed `\tau\in\mathcal D`, the proof uses only `k\ge k_0(\tau)` and the limit `L_k a_k\to\infty` to ensure `t=\tau/a_k\le L_k/2-O(1)` and no wrap of the fixed physical supports. The constants `C_5,C_6,C_7` are independent of `k`, `x,y,t` (for non-wrapping pairs) and of `\tau` after extracting the factor `(1+\tau)e^{-m_*\tau}`. No bound on the time extent `L_k` or on a transfer-matrix eigenvalue uniform in time is used. The limit object is assumed to exist; the theorem does not strengthen convergence beyond the fixed-`\tau` Def.-44 limits.

### 4.7 Other checks

- **Exact test space / dyadic times (D4):** With `\mathcal D=a_0\mathbb Z[1/2]_{\ge0}`, every `\tau\in\mathcal D` is admissible for all large `k`, and `\mathcal D` is dense; this is exactly what Step 4 needs.
- **Time reflection of fields:** `\vartheta(\overline{\Phi^{(j)}_x})` is bounded, gauge-invariant, fixed-stencil with norm `≤M`; (1) uses its own support radius, still `R_0`. No assumption that `\Phi` is time-reflection symmetric is needed.
- **Translation invariance of `\mu_k`:** not used in Steps 1-2 (Theorem 64 depends only on support sizes/distance and norms); used only in Step 3 to align one-point functions (D2).
- **Reflection positivity of `\mu_k`:** not used in the covariance-to-gap implication once the Def.-44 object is assumed; it enters only through the standard construction/interpretation of the transfer matrix and Def. 44. This is harmless but worth recording so a formal proof does not demand an unnecessary hypothesis.
- **Nontriviality:** correctly separated; if `\mathcal H=\mathbb C\Omega`, the conclusion is still true (trivial limit, `H=0`, `0` simple), and the mass-gap phrasing is conditional on nontriviality.

---

## 5. Counterexample status and scope

**No counterexample to Theorem A′ was found.** The finite-dimensional toy in `M3_PROBE` §4.1 / `M3_ROUND2` §2.3 (`T_k e_0=e_0`, a gapped `e_1`, a slow `e_{N_k-1}` orthogonal to all fixed observables) shows that a countable fixed family of local-looking two-point functions can decay while the operator gap is `o(1/n_k)`. It does **not** refute Theorem A′: the toy has no gauge-invariant local stencil decomposition with uniformly bounded `Z_k` and no `BP`/Theorem 64 covariance decay; the slow mode is not visible in the canonical smeared fields. Conversely, Theorem A′ does **not** imply `(M3-op)`: the slow modes may lie outside the cyclic subspaces generated by the canonical fields. The remaining open statements are exactly those listed in `M3_PROBE` §4.3: `(M3-op)` on the visible subspace, the arbitrary-`O_k` statement `(M3-2pt-gen)`, and the analytic inputs `(H2)` and `(E)` for the Wilson measures.

**Residual `GAP` in the literal broader reading (D1-D2).** For a general reflection-positive gauge-invariant measure with `BP(n_k,ϖ)` that is neither plaquette-product nor translation/reflection invariant, the proof of Theorem A′ does not establish (1) or (4); this is a proof gap, not a proved counterexample. If a future application needs such measures, either prove a finite-speed/Theorem-64 analogue for them or add the local covariance estimate and one-point alignment as explicit hypotheses.

---

## 6. Bottom line for the campaign

`THEOREM_A_VERIFIED`: **Theorem A of report is confirmed as a valid finite-torus covariance-to-gap theorem for canonical smeared bounded local fields in the Wilson/plaquette-product class, after the explicit repairs D1-D9.** It closes the named sub-lemma `(M3-2pt-canon)` conditional on diagonal `BP`, existence of the Def.-44 limit, and uniform bounded field renormalization (with a standard Wilson/product-Gibbs and invariance hypothesis). It does not add a new proof of `BP`/`(H2)`/`(E)`, does not prove `(M3-op)`, and does not by itself yield an unconditional Yang-Mills mass gap. The abstract spectral leaf is already consistent with the no-`sorry` Lean modules `report.Spectral` and `report.CovarianceDecay`; the lattice covariance/Riemann step is the content verified here.

### Files written
- `THEOREM_A_VERIFIED.md` (this report).
- `verify_constants.py`, `verify_constants_output.txt` (pure-stdlib numerical audit of constants and Riemann-sum sanity check).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
