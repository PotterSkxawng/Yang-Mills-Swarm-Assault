# THEOREM_A_REFEREE - hostile-referee re-derivation of Theorem A after report

**Working directory / all outputs:** `[internal archive]`
**Labels:** `QUOTE`, `PROVED`, `PROOF SKETCH WITH GAPS`, `COUNTEREXAMPLE`, `GAP` (GAP = a missing hypothesis or an unjustified step in the written statement/proof, not a proved counterexample).

---

## 0. Verdict

**Verdict: `PROVED` (repaired clean theorem; no fatal gap), with minor errata in report's write-up.** The theorem that report calls Theorem A′ is mathematically correct in the stated finite-volume plaquette-product / diagonal-BP class. Every step can be re-derived: the cube-resampling finite-speed estimate, the covariance decay constant `64e²`, the pairwise reflected-field bound, the Jacobian cancellation `a_k^8·a_k^{-4}·a_k^{-4}=1`, the connected-limit identification under time-translation/time-reflection invariance, the cyclic-subspace spectral step with the endpoint at `0`, the dyadic time set, and the rate liminf. No counterexample to the repaired theorem was found.

**What changed relative to the literal report theorem.** report correctly identifies two genuine `GAP`s in the literal report statement: (D1) Theorem 64 is proved for plaquette-product measures, not arbitrary reflection-positive measures with `BP`; (D2) connected-limit identification needs time-translation and time-reflection invariance, which reflection positivity alone does not give. After adding either the plaquette-product class (real class `φ_k`, e.g. Wilson) or an explicit (L64)+invariance hypothesis, the theorem is proved. **The literal unrestricted reflection-positive version remains `GAP`**. The other items D3-D9 of report are precision repairs (all accepted below, with one correction to D4's rationale).

**What is not proved.** No diagonal `BP`; no existence or nontriviality of the Def.-44 limit; no proof of `(H2)`/`(E)`; no operator-level finite-torus transfer-matrix gap; no statement for arbitrary `O_k`; no Yang-Mills mass gap. The hypothesis `sup_k max_j |Z_{k,j}| < ∞` is used essentially and is not a consequence of Def. 44.

**Publishability / applicability in one sentence each.** (i) The repaired theorem is a correct but modest conditional lemma: suitable as a proposition/lemma in a specialized paper or technical note on the diagonal bootstrap, not as a standalone breakthrough or unconditional result. (ii) It applies directly to the **Wilson/One Cube diagonal route** iff diagonal `BP(n_k,ϖ)` holds on the fine tori (plus bounded `Z_k` and existence of the Def.-44 limit); it does **not** apply directly to **Smith's chain**, whose inputs are `E`/Hypothesis 10.16 rather than `BP`, and with no known implication either way between `E` and `BP` (details in §6).

### Errata in report's write-up (none fatal)

| ID | Location | Finding | Correction | Fatal? |
|---|---|---|---|---|
| **E1** | `THEOREM_A_VERIFIED` §3 Step 1, lines 141-145 | Displays `k_d/n_k ≤ \|Δ'\|/(n_k a_k)+2R_0/n_k`, then uses it to bound the polynomial prefactor `e + k_d S_0²/(64e²)`. The displayed inequality (while true) bounds only `k_d/n_k`, not `k_d`. | Use `k_d ≤ d/n_k ≤ \|Δ'\|/(n_k a_k)+2R_0/n_k ≤ \|Δ'\|/ℓ+R_0` (from `k_d ≤ d/n_k` and `n_k a_k≤ℓ`). Then the prefactor is `≤C_3(1+\|Δ'\|)`. | No |
| **E2** | D4, line 33 | Claims "If 'dyadic' meant powers of two, the spectral step would fail." **False as stated**: any unbounded set of admissible times (e.g. `{2^r a_0}`) already contradicts spectral mass on `[0,m_*-2η]` as `τ→∞`; admissibility `τ/a_k∈Z` also holds for powers of two. Density is used only to extend the bound to all `τ≥0` by continuity and for the conventional Def.-44 semigroup reading. | Keep `\mathcal D=a_0\mathbb Z[1/2]_{\ge0}` as the correct dense dyadic grid; correct the rationale. | No |
| **E3** | §2 line 84 | "Here `d` is the torus distance using representatives of base points in `(-L/2,L/2]^4`" is not the correct general torus distance: two points near opposite faces can have large principal-coordinate difference and small torus distance. | Define `d_{\mathbb T}(S,S')=\min_{z\in\mathbb Z^4}\|b-b'+Lz\|_\infty` over base points; in the non-wrapping regime used in the proof this equals the coordinate displacement. | No |
| **E4** | Theorem A′ line 48 | "satisfy the local covariance bound of Theorem 64 below" is not a precise stand-alone hypothesis; if (L64) is assumed, `BP` is redundant; complex factor four should be included. Also `BP_loc` works for general `G` in the class, not only `SU(N)` (only the `BP^0⇒BP_loc` route needs `SU(N)`). | State (L64) explicitly as in §1 below (complex local fields, factor 4, `d≥3n_k-2`). | No |
| **E5** | Step 4 (6), Step 5, Step 1 | "(6) for every `f∈T, η>0`" should be `0<η<m_*/2`; "any `m<liminf` works" is elliptical and should read "the conclusion holds with `m_*` replaced by any such `m`"; Lemma 2(b) should quantify "for each fixed `τ` and all sufficiently large `k`" (not all `k` with supports inside cells) because (1) requires the reflected pair non-wrapping. | Explicit quantifiers; no change in mathematical content. | No |
| **E6** | Step 1 (1), line 117 | (1) is stated for `t≤L_k/2−O(R_0)`, but for the reflected pair the needed non-wrapping condition is `x_0+y_0+t ≤ L_k/2−O(R_0)` (as report itself notes in Step 2). The displayed condition alone is not sufficient for pairs with large `x_0+y_0`. | Assume both; for pairs in fixed physical supports and fixed `τ`, both hold for large `k`. | No |

**Erratum checked and retracted:** report's kernel bound constant in Step 2 (`C_K e^{m(1+D)}(1+D)(1+τ)e^{-mτ}`) is valid; its parenthetical derivation via a crude lower bound is loose, but the displayed inequality follows directly from `(1+τ+D)/(1+τ)≤1+D≤(1+D)e^{m(1+D-τ)}` for `τ≤1+D`. See `referee_checks.py` (ALL CHECKS OK).

**Status of report's D1-D9.** D1 (`GAP` in literal generality): accepted; repaired by (H_lat)(i) or explicit (L64). D2 (`GAP`): accepted; repaired by time-translation/reflection invariance, automatic in the Wilson class. D3 (`GAP` in improved clause only): accepted; repaired by the liminf formulation (Theorem 1). D4 (precision): accepted (`\mathcal D=a_0\mathbb Z[1/2]_{\ge0}`), with the rationale corrected in E2. D5 (precision/non-wrapping): accepted, with the torus distance definition corrected in E3. D6 (proof wording; endpoint `0`): accepted and proved in Step 4. D7 (notation/constants): accepted; our clean statement fixes `\mathcal H`, `|Z_{k,j}|`, covariance conventions. D8 (`L_k≥2n_k+4` automatic): accepted. D9 (time-reflection support shift): accepted; absorbed in `C_{f,g}` and proved in Steps 1-2. No other gap in the repaired statement was found.

---

## 1. Clean conventional statement

**Notation.** Let `a_k=2^{-k}a_0` with `a_0>0`; let `n_k≥2` be integers and `ℓ>0` with `n_k a_k≤ℓ`; let `L_k` be even with `L_k a_k→∞`. Discard finitely many `k` (allowed, since finite changes do not affect a `k→∞` limit) so that `L_k≥2n_k+4`. Put `q_n=(2+1/n)^4`, `\Lambda_k=(\mathbb Z/L_k\mathbb Z)^4`, and
\[
\mathcal D=a_0\mathbb Z[1/2]_{\ge0}:=\{m a_0 2^{-r}:m\in\mathbb Z_{\ge0},\ r\in\mathbb Z_{\ge0}\}.
\]
For a finite-torus probability measure `μ_k` write `\langle F\rangle_k=\int F\,d\mu_k`.

**Hypothesis (H_lat).** Either

- (i) each `μ_k` is a finite-volume torus plaquette-product measure of the v7 §X.F class: if `G\subset U(N)` is compact nontrivial and `\varphi_k` is a positive continuous real class function with `\varphi_k(g^{-1})=\varphi_k(g)` (for Wilson, `\varphi_k(U)=\exp(N\beta_k\operatorname{Re}\operatorname{Tr}U)` with `\beta_k\ge0`),
  \[
  \mu_k(dU)=\frac{1}{\mathcal Z_k}\prod_{p\in P(\Lambda_k)}\varphi_k(U_p)\prod_{e\in E(\Lambda_k)}dU_e\, ,
  \]
  (`\mathcal Z_k` the normalization; this is not the field renormalization `Z_{k,j}`), and `BP(n_k,\varpi)` holds for a fixed `\varpi>0`;
- (ii) or, more generally, each `μ_k` is invariant under time translations and time reflections and satisfies the local covariance bound (L64): at `n=n_k` on the torus `\Lambda_{L_k}` (`L_k≥2n_k+4`), for all bounded gauge-invariant complex functions `f,g` depending on finite link sets `S_f,S_g` with torus distance `d=d_{\mathbb T}(S_f,S_g)≥3n_k-2`,
  \[
  |\operatorname{Cov}_{\mu_k}(f,g)|\le
  \left(e+\frac{\kappa\,|S_f||S_g|}{64e^2}\right)\|f\|_\infty\|g\|_\infty
  e^{-\varpi\kappa/(e^2q_n)},\qquad
  \kappa:=\Big\lfloor\frac{d+2}{n}\Big\rfloor-2,
  \tag{L64}
  \]
  for the same fixed `\varpi>0`. (In (i), (L64) is a theorem, Prop. 2.2 below. In (ii), invariance is used only in Step 3.)

**Fields and observables.** Let `\Phi^{(1)},\dots,\Phi^{(m)}` be bounded gauge-invariant local observables on `\mathbb Z^4`, each supported on a fixed finite set of links, with `\|\Phi^{(j)}\|_\infty≤M`; let `S_0=\max_j|\operatorname{supp}\Phi^{(j)}|` and let `R_0\in\mathbb N` be a common stencil radius (support of `\Phi^{(j)}_x` contained in link base points at distance `≤R_0` from `x`). For `T=C_c^\infty(\{t>0\}\times\mathbb R^3)` and each `j`, put
\[
O_{k,j}(f)=Z_{k,j}\sum_{x\in\Lambda_k,\ x_0>0} a_k^4 f(a_k x)\,\Phi^{(j)}_x,
\qquad
O_k(f)=\sum_{j=1}^m O_{k,j}(f),
\]
with `\sup_k\max_j|Z_{k,j}|<∞`. (The condition `x_0>0` is automatically satisfied for all large `k` because `\operatorname{supp}f\subset\{t>0\}` is compact.)

**Limit hypothesis (H_lim).** There is a Def.-44 object `(\mathcal H,\Omega,H,\psi)` - a complex Hilbert space, unit `\Omega`, self-adjoint `H≥0` with `H\Omega=0`, and a linear map `\psi:T\to\mathcal H` with dense range - such that for all `f,g\in T` and all `\tau\in\mathcal D`,
\[
\langle\psi(f),e^{-\tau H}\psi(g)\rangle
=\lim_{\substack{k\to\infty\\ \tau/a_k\in\mathbb Z}}
\langle \vartheta(\overline{O_k(f)})\,\tau_{\tau/a_k}O_k(g)\rangle_k,
\qquad
\langle\Omega,\psi(f)\rangle
=\lim_{k\to\infty}\langle O_k(f)\rangle_k .
\tag{1.1}
\]
(`\vartheta` is lattice time reflection, `\tau_t` lattice time translation by `t` steps. For `\tau\in\mathcal D`, `\tau/a_k\in\mathbb Z` for all sufficiently large `k`, so the restricted limit is a cofinite limit.)

**Theorem 1 (diagonal finite-torus covariance-to-gap, canonical smeared fields; = report Theorem A′).** *Assume (H_lat), the field/observable setup above with `\sup_k\max_j|Z_{k,j}|<∞`, and (H_lim). Then*
\[
\sigma(H)\subset\{0\}\cup[m_*,\infty),\qquad
m_*:=\frac{16\varpi}{625e^2\ell},
\tag{1.2}
\]
*and `0` is a simple eigenvalue of `H`. If `\mathcal H\neq\mathbb C\Omega`, then `H` has a mass gap of at least `m_*` (i.e. `\inf(\sigma(H)\setminus\{0\})≥m_*`).*

*Improved rate.* *If `n_k\to\infty`, (1.2) holds with `m_*` replaced by*
\[
m_*^{\mathrm{imp}}=\frac{\varpi}{16e^2\ell}.
\tag{1.3}
\]
*Without `n_k\to\infty`, the conclusion holds with `m_*` replaced by any `m<\liminf_k \varpi/(e^2 q_{n_k}\ell)` (equivalently: the gap is at least that liminf).*

**Remark 1.1 (BP_loc version).** If `\mu_k` is in the plaquette-product class and satisfies `BP_{\rm loc}(n_k,\varpi)` instead of `BP(n_k,\varpi)`, the same proof works: the corrected Theorem 84(ii) (both fields local) gives (L64) for the fixed-stencil fields once `L_k` is larger than twice their stencil diameters, and `BP_{\rm loc}` for general compact `G` in the class suffices (for the `BP^0` route one uses `SU(N)` and Theorem 84(i)). This is a conditional remark; the local-field wording defect F1 of `CORE_REDERIVATION` must be corrected in any formal statement.

**Remark 1.2 (What Theorem 1 does not say).** It does not assert that `\mu_k` satisfies `BP`, that (H_lim) exists, that the limit is nontrivial, or that `H` has any operator-level transfer-matrix gap on `\Omega^\perp` beyond the visible cyclic subspaces. It concerns only the Def.-44 object built from the canonical smeared fields `O_k(f)`.

---

## 2. Self-contained proof

We write `\langle\cdot\rangle_k=\mu_k(\cdot)` and use the bilinear covariance
\[
\operatorname{Cov}_{\mu_k}(A,B)=\mu_k(AB)-\mu_k(A)\mu_k(B).
\]
All constants below are independent of `k` unless an explicit dependence is shown.

### 2.1 The lattice input: finite speed and covariance decay (Thm 64 re-derived)

We re-derive the lattice facts used by Theorem 1, so that the note is self-contained (and to expose exactly where the plaquette-product assumption enters).

Let `\Lambda=\Lambda_L` with `L` even and `L≥2n+4`, `n≥2`. Links `E`, plaquettes `P`. For `x\in\Lambda`, let `V_x` be the set of all links whose base point lies in `x+\{0,\dots,n-1\}^4` (so `|V_x|=4n^4`; every link belongs to exactly `n^4` cubes `V_x` since `n<L`). Let `\partial V_x` be the set of links in `E\setminus V_x` sharing a plaquette with a link of `V_x`. Let `P_x` be conditional expectation given the `\sigma`-algebra generated by links outside `V_x`. Let `K=|X|^{-1}\sum_{x\in X}P_x` with `X=\Lambda` (so `|X|=L^4`); more generally for any subset `Y\subset X`,
\[
K_Y=\frac1{|X|}\sum_{x\in Y}P_x+\frac{|X|-|Y|}{|X|}I.
\]
Let `\mathcal A` be the gauge-invariant subspace of `L^2(\mu)`.

**Plaquette-product facts.** For the measure in (H_lat)(i):
1. `P_x` preserves `\mathcal A`: gauge transformations do not permute links (they act on group elements link by link), so they preserve the set `V_x` and the `\sigma`-algebra of links outside `V_x`; `\mu` is gauge invariant; hence `P_x` commutes with gauge transformations.
2. The conditional law of the links in `V_x` given the outside links is proportional to `\prod_{p:\,p\cap V_x\ne\emptyset}\varphi(U_p)` with respect to Haar measure on `V_x`. Since every outside link of a plaquette meeting `V_x` lies in `\partial V_x`, this conditional law depends on the outside configuration only through the links in `\partial V_x` ("finite speed"). Positivity and continuity of `\varphi` make it a continuous probability kernel.

**Lemma 2.1 (finite speed of the cube chain; v7 Lemma 63).** *Let `S\subset E` be finite, let `f` be a bounded function of the links in `S`, and let `m_0\ge0` be an integer. Put*
\[
Y_0(S)=\emptyset,\qquad
Y_1(S)=\{y\in X: V_y\cap S\ne\emptyset\},\qquad
Y_{j+1}(S)=Y_j(S)\cup\{y: y\rightsquigarrow z\text{ for some }z\in Y_j(S)\},
\]
*where `y\rightsquigarrow z` means `\partial V_z\cap V_y\ne\emptyset`, and put `Y=Y_{m_0}(S)`. Then `K_Y^t f` depends only on the links of `S\cup\bigcup_{y\in Y}\partial V_y`, and for every integer `t≥0` and every configuration `U`,*
\[
\big|K^t f(U)-K_Y^t f(U)\big|
\le \frac{2|S|}{q_n}\|f\|_\infty
\sum_{m>m_0}\frac{(q_n\tau)^m}{m!},
\qquad
\tau:=\frac{t\,n^4}{|X|},\quad q_n:=\Big(2+\frac1n\Big)^4=\frac{(2n+1)^4}{n^4}.
\tag{2.1}
\]

*Proof.* (Support propagation.) If a function `h` depends only on a link set `W`, then `P_xh=h` when `V_x\cap W=\emptyset`; otherwise `P_xh` depends only on `(W\setminus V_x)\cup\partial V_x`, by finite speed. Starting from `W=S` and applying moves from `Y`, induction on the number of steps shows `K_Y^t f` depends only on `S\cup\bigcup_{y\in Y}\partial V_y`, since for `x\in Y` the new boundary `\partial V_x` is already in the union.

(Coupling.) Run `K` and `K_Y` using the same i.i.d. uniform cube choices `x_s\in X`, `s=1,2,\dots`. If `x_s\notin Y`, the `K_Y` chain keeps its configuration while the `K` chain applies `P_{x_s}`; choose arbitrary independent samples on `V_{x_s}`. If `x_s\in Y` and the two configurations agree on `\partial V_{x_s}`, the conditional laws of the links in `V_{x_s}` agree (finite speed), so use a common sample; no new discrepancy is created in `V_{x_s}`. If `x_s\in Y` and they disagree on `\partial V_{x_s}`, use independent samples. Let `D_t` be the set of links where the two configurations differ at time `t`. Then `D_0=\emptyset`, and a new discrepancy at time `t` inside `V_{x_t}` either starts when `x_t\notin Y`, or is inherited from a discrepancy in `\partial V_{x_t}\cap V_{x_s}` for some earlier time `s<t`. Hence every link of `D_t` lies in a cube chain
\[
x_{s_1}\notin Y,\qquad x_{s_\ell}\rightsquigarrow x_{s_{\ell+1}}\ (\ell<m),\quad s_1<\cdots<s_m\le t.
\]
If `D_t\cap S\ne\emptyset`, the last cube `x_{s_m}` must meet `S` (only a cube meeting `S` can change a link of `S`), so `x_{s_m}\in Y_1(S)`. Backwards induction gives `x_{s_{m-\ell}}\in Y_{\ell+1}(S)`. Since `x_{s_1}\notin Y_{m_0}(S)`, necessarily `m>m_0`.

(Counting.) For a fixed `m`:
- number of choices of times: `\binom{t}{m}≤t^m/m!`;
- number of choices for `x_{s_m}\in Y_1(S)`: each link lies in `n^4` cubes, so `|Y_1(S)|≤n^4|S|`;
- given the next cube `z`, the number of `y` with `y\rightsquigarrow z` (i.e. `\partial V_z\cap V_y\ne\emptyset`) is at most `(2n+1)^4=q_nn^4`: the base point of a link of `\partial V_z` lies within `z+[-1,n]^4`, and for it to lie in `V_y` we need `y_i\in[z_i-n,z_i+n]` for each `i` (at most `2n+1` integers per coordinate);
- each prescribed cube sequence has probability `|X|^{-m}`.

A union bound, together with `|f(U)-f(U')|≤2\|f\|_\infty`, gives
\[
\mathbb P(D_t\cap S\ne\emptyset)
\le \sum_{m>m_0}\binom{t}{m}|S|n^4(q_nn^4)^{m-1}|X|^{-m}
\le \frac{|S|}{q_n}\sum_{m>m_0}\frac{(q_n\tau)^m}{m!}.
\]
This is (2.1). `\square`

For bounded `f,g`, define the covariance decay constants. Let `d=d_{\mathbb T}(S_f,S_g)` be the torus distance between link supports, i.e.
\[
d_{\mathbb T}(S,S')=\min\{|b-b'+Lz|_\infty: b\in S,\ b'\in S',\ z\in\mathbb Z^4\},
\]
where `b` denotes the base point of a link.

**Proposition 2.2 (covariance decay; v7 Theorem 64, re-derived).** *Assume the torus plaquette-product setting above, `L≥2n+4` even, and `BP(n,\varpi)` for `\mu`. Then `\varpi≤4`, and for all bounded gauge-invariant real `f,g` depending on finite link sets `S_f,S_g` with `d=d_{\mathbb T}(S_f,S_g)≥3n-2`, putting*
\[
\kappa=\Big\lfloor\frac{d+2}{n}\Big\rfloor-2\ \ (\ge1),
\tag{2.2}
\]
*one has*
\[
|\operatorname{Cov}_\mu(f,g)|
\le \left(e+\frac{\kappa|S_f||S_g|}{64e^2}\right)\|f\|_\infty\|g\|_\infty
e^{-\varpi\kappa/(e^2q_n)}.
\tag{2.3}
\]
*Complex `f,g` satisfy the same bound with an extra factor `4` on the right side.*

*Proof.* (i) `\varpi≤4`. Take `f=\operatorname{Re}\operatorname{Tr}U_p` for one plaquette `p` (in a faithful matrix realization; `f` is gauge invariant and nonconstant because `\mu` has positive density). For each `x` with `V_x\cap p=\emptyset`, `P_xf=f`; at most `4n^4` cubes meet the four links of `p` (each link lies in `n^4` cubes). Since `I-P_x` is an orthogonal projection killing constants,
\[
E_n(f):=\frac1{n^4}\sum_x\mu((f-P_xf)^2)
\le \frac{4n^4}{n^4}\|f-\mu(f)\|_2^2=4\operatorname{Var}_\mu(f).
\]
`BP` gives `\varpi\operatorname{Var}(f)≤E_n(f)≤4\operatorname{Var}(f)` and `\operatorname{Var}(f)>0`, so `\varpi≤4`.

(ii) Spectral gap for `K`. Let `\mathcal A_0=\{h\in\mathcal A:\mu(h)=0\}`. By the plaquette-product facts, each `P_x` preserves `\mathcal A_0`, is self-adjoint, and `0≤K≤I`. For real `h\in\mathcal A_0`,
\[
\langle h,(I-K)h\rangle_2
=\frac1{|X|}\sum_x\mu((h-P_xh)^2)
=\frac{n^4}{|X|}E_n(h)
\ge \frac{\varpi n^4}{|X|}\|h\|_2^2.
\]
Put `\varepsilon=\varpi n^4/|X|`. By the spectral theorem (or polarization and iteration) `\|K^T h\|_2≤(1-\varepsilon)^T\|h\|_2≤e^{-\varepsilon T}\|h\|_2` for all integer `T≥0` and all real `h\in\mathcal A_0`; the same holds for complex `h` by real/imaginary parts.

(iii) Decomposition. Let `g_0=g-\mu(g)`. Since `K1=1`,
\[
g_0=K^Tg_0+\sum_{t=0}^{T-1}K^t(I-K)g.
\]
Pair with `f_0=f-\mu(f)` and use self-adjointness of `K^t`:
\[
\operatorname{Cov}_\mu(f,g)
=\langle K^T f_0,g_0\rangle+\sum_{t=0}^{T-1}\langle K^t f,(I-K)g\rangle,
\]
because `\langle K^t f_0,(I-K)g\rangle=\langle K^t f,(I-K)g\rangle` (`f-f_0` is constant and `(I-K)g` has mean zero). The spectral term satisfies
\[
|\langle K^Tf_0,g_0\rangle|
\le e^{-\varepsilon T}\|f_0\|_2\|g_0\|_2
\le e^{-\varepsilon T}\|f\|_\infty\|g\|_\infty,
\]
using `\|f_0\|_2^2=\operatorname{Var}(f)≤\|f\|_\infty^2` (and similarly for `g`).

(iv) Local term. Put `Z_g=Y_1(S_g)=\{x:V_x\cap S_g\ne\emptyset\}`; then `|Z_g|≤n^4|S_g|` and
\[
(I-K)g=\frac1{|X|}\sum_{x\in Z_g}(g-P_xg)
\]
since `P_xg=g` for `x\notin Z_g`. Let
\[
m_0=\Big\lfloor\frac{d+2}{n}\Big\rfloor-3\ge0,\qquad \kappa=m_0+1=\Big\lfloor\frac{d+2}{n}\Big\rfloor-2,\qquad Y=Y_{m_0}(S_f).
\]
We claim that no link `w\in V_x` with `x\in Z_g` belongs to `S_f\cup\bigcup_{y\in Y}\partial V_y`. If it did, we would obtain links of `S_f` and `S_g` at torus distance `<d`:
- If `w\in S_f\cap V_x`, let `b` be its base point and `b'` that of a link of `S_g\cap V_x`. Both lie in `x+[0,n-1]^4`, so `d_{\mathbb T}(S_f,S_g)≤|b-b'|_\infty≤n-1<3n-2≤d`, contradiction.
- If `w\in \partial V_y\cap V_x` with `y\in Y_j(S_f)`, `1≤j≤m_0`, choose a chain `y=y_j\rightsquigarrow y_{j-1}\rightsquigarrow\cdots\rightsquigarrow y_1\in Y_1(S_f)`, with `|y_\ell-y_{\ell-1}|_\infty≤n` (torus distance; each step gives a cube displacement at most `n` in each coordinate because the two cubes have intersecting link sets at distance at most `1`). Choose a link of `S_f` in `V_{y_1}` with base point `b`, a link of `S_g` in `V_x` with base point `b'`, and use the base point `c` of `w`. Then
  \[
  |b-b'|_\infty\le (n-1)+n(j-1)+n+(n-1)\le n(m_0+3)-3
  \le n\Big\lfloor\frac{d+2}{n}\Big\rfloor-3\le d-1<d,
  \]
  contradiction to `d=d_{\mathbb T}(S_f,S_g)`.
  (If `m_0=0`, then `Y=\emptyset` and only the first case occurs.)
Thus `K_Y^tf` is independent of the links of `V_x` for every `x\in Z_g`. Since `g-P_xg` is annihilated by `P_x` and has mean zero, `\langle K_Y^tf,g-P_xg\rangle=0`; hence
\[
\langle K^tf,(I-K)g\rangle
=\langle (K^t-K_Y^t)f,(I-K)g\rangle_2 .
\]
By Lemma 2.1 with `m_0`, `\tau_t=t n^4/|X|`, and `|g-P_xg|≤2\|g\|_\infty`,
\[
\big|\langle K^tf,(I-K)g\rangle\big|
\le \frac{2|S_f|}{q_n}\|f\|_\infty\sum_{m\ge\kappa}\frac{(q_n\tau_t)^m}{m!}\cdot\frac{2|Z_g|}{|X|}\|g\|_\infty.
\tag{2.4}
\]

(v) Summing over `t<T`. The right side is nondecreasing in `t`; replace `\tau_t` by `\tau_T=T n^4/|X|` and sum the `T` copies:
\[
\Big|\sum_{t=0}^{T-1}\langle K^tf,(I-K)g\rangle\Big|
\le \frac{4|S_f||S_g|\,\tau_T}{q_n}\|f\|_\infty\|g\|_\infty
\sum_{m\ge\kappa}\frac{(q_n\tau_T)^m}{m!}.
\tag{2.5}
\]
Choose
\[
T=\Big\lfloor\frac{\kappa|X|}{e^2q_n n^4}\Big\rfloor,\qquad z:=q_n\tau_T=\frac{q_nn^4T}{|X|}\le\frac{\kappa}{e^2}.
\]
Then
\[
\varepsilon T=\varpi\tau_T\ge\frac{\varpi\kappa}{e^2q_n}-\frac{\varpi n^4}{|X|}
\ge\frac{\varpi\kappa}{e^2q_n}-1
\]
because `|X|=L^4≥(2n+4)^4≥4n^4` and `\varpi≤4`. Hence the spectral term is at most
\[
e\,e^{-\varpi\kappa/(e^2q_n)}\|f\|_\infty\|g\|_\infty.
\]
For the series, use `\kappa!\ge(\kappa/e)^\kappa` and `z≤\kappa/e^2`:
\[
\sum_{m\ge\kappa}\frac{z^m}{m!}
\le \frac{z^\kappa}{\kappa!}e^z
\le \Big(\frac{ez}{\kappa}\Big)^\kappa e^z
\le e^{-\kappa(1-e^{-2})}.
\]
Also `\tau_T/q_n=z/q_n^2\le\kappa/(e^2q_n^2)\le\kappa/(256e^2)` because `q_n>16`. Thus the second term is at most
\[
\frac{\kappa|S_f||S_g|}{64e^2}\|f\|_\infty\|g\|_\infty\,e^{-\kappa(1-e^{-2})}.
\]
Finally `1-e^{-2}>0.86>4/(16e^2)>\varpi/(e^2q_n)`, so `e^{-\kappa(1-e^{-2})}≤e^{-\varpi\kappa/(e^2q_n)}`. Combining the two bounds gives (2.3). Complex `f,g` follow by writing `f=f_1+if_2`, `g=g_1+ig_2` and summing the four real covariance bounds; the extra factor is `4`. `\square`

**Remark 2.3.** `\varpi≤4` is forced in the plaquette-product class (checked via one plaquette). In the general hypothesis (L64) we treat `\varpi>0` as fixed and do not need this bound; all constants below only need `\varpi` finite.

### 2.2 Step 1: uniform pair bound for the reflected local fields

Fix `j,l` and put `S_0=\max_j|\operatorname{supp}\Phi^{(j)}|`, `R_0` a common stencil radius. For `x\in\Lambda_k` let `x^*` be the time-reflected center of `x`: `x^*_0=-x_0+O(1)` (the `O(1)` depends only on the reflection plane convention), `x^*_i=x_i` for `i=1,2,3`. Then `\vartheta(\overline{\Phi^{(j)}_x})` is bounded by `M`, gauge invariant, supported on a fixed stencil of at most `S_0` links within distance `R_0` of `x^*`, and `\tau_t\Phi^{(l)}_y` is bounded by `M`, gauge invariant, supported within `R_0` of `y+t e_0`.

For `t≥0` define
\[
\Delta'_\vartheta:=a_k(x^*-y-t e_0).
\tag{2.6}
\]
If `X=a_kx`, `Y=a_ky`, the time component of `\Delta'_\vartheta` is `-X_0-Y_0-\tau+O(a_k)`, where `\tau=a_k t`; hence in the supports of `f,g` (with `X_0,Y_0` in a fixed compact subset of `(0,\infty)`), for large `k` and all `\tau≥0`,
\[
\tau-O(a_k)\le |\Delta'_\vartheta|_\infty\le \tau+C_{f,g}+O(a_k),
\tag{2.7}
\]
where `C_{f,g}=2\max(\operatorname{proj}_0\operatorname{supp}f\cup\operatorname{proj}_0\operatorname{supp}g)` is fixed.

Call a pair `(x,y)` (with `t`) non-wrapping if `|x^*_0-y_0-t|\le L_k/2` and the spatial coordinate differences are `≤L_k/2`; then the nearest torus image is the zero image, and with `d=d_{\mathbb T}` the torus distance between the two link supports,
\[
\frac{|\Delta'_\vartheta|_\infty}{a_k}-2R_0\le d\le \frac{|\Delta'_\vartheta|_\infty}{a_k}+2R_0.
\tag{2.8}
\]
In the supports of `f,g` with fixed `τ` and large `k`, all contributing pairs are non-wrapping and satisfy `x_0+y_0+t≤L_k/2-O(R_0)` (since `X_0+Y_0+\tau≤C_{f,g}+\tau` and `L_k a_k→∞`); in particular `t≤L_k/2-O(R_0)`.

**Claim 2.4 (pair bound).** *There is `C_5=C_5(M,S_0,R_0,\ell,\varpi)<∞` such that, for all large `k`, all `j,l`, all non-wrapping `(x,y,t)` as above,*
\[
\left|\operatorname{Cov}_{\mu_k}\!\left(\vartheta(\overline{\Phi^{(j)}_x}),\tau_t\Phi^{(l)}_y\right)\right|
\le C_5(1+|\Delta'_\vartheta|_\infty)e^{-m_*|\Delta'_\vartheta|_\infty},
\qquad m_*=\frac{16\varpi}{625e^2\ell}.
\tag{2.9}
\]
*(More generally, `m_*` may be replaced by any fixed `m` with `m<\varpi/(e^2q_{n_k}\ell)` eventually, which is used in Step 5.)*

*Proof.* Put `n=n_k`, `a=a_k`, `\Delta'=\Delta'_\vartheta`, and `m_*` as above. By (2.8), the supports have torus distance `d` satisfying (2.8).

**Case `d<3n-2`.** Boundedness and complex covariance give `|\operatorname{Cov}|≤4M^2` (for real fields `≤M^2` by Cauchy-Schwarz). By (2.8), `|\Delta'|_\infty/a≤d+2R_0<3n-2+2R_0`, so `|\Delta'|_\infty<3\ell+2R_0a_0=:L_0`. Let
\[
C_4:=\frac{4M^2}{\min_{0\le r\le L_0}(1+r)e^{-m_*r}}<\infty
\]
(the denominator is positive and continuous on the compact interval). Then `4M^2≤C_4(1+|\Delta'|)e^{-m_*|\Delta'|}`, which is (2.9) with `C_5≥C_4`.

**Case `d≥3n-2`.** Apply Prop. 2.2 (or (L64) in the general case) to `f=\vartheta(\overline{\Phi^{(j)}_x})`, `g=\tau_t\Phi^{(l)}_y`; both have norms `≤M` and support sizes `≤S_0`, and are complex. With `\kappa=\lfloor(d+2)/n\rfloor-2`, we have `\kappa≥1` and
\[
\frac d n-3<\kappa\le \frac d n.
\tag{2.10}
\]
(Indeed `\lfloor(d+2)/n\rfloor> (d+2)/n-1` and `\le(d+2)/n`; subtract 2.) From the upper bound and (2.8),
\[
\kappa\le\frac dn\le\frac{|\Delta'|_\infty}{na}+\frac{2R_0}{n}
\le\frac{|\Delta'|_\infty}{\ell}+R_0
\]
because `na≤\ell` and `n≥2`. Hence
\[
e+\frac{\kappa S_0^2}{64e^2}\le C_3(1+|\Delta'|_\infty)
\]
for an explicit `C_3=C_3(S_0,\ell,R_0)` (take `C_3=e+S_0^2/(64e^2)(1/\ell+R_0+1)` with room). From the lower bound in (2.10) and (2.8),
\[
\frac{\varpi\kappa}{e^2q_n}
\ge\frac{\varpi}{e^2q_n}\left(\frac{|\Delta'|_\infty}{na}-\frac{2R_0}{n}-3\right)
\ge\frac{\varpi|\Delta'|_\infty}{e^2q_n\ell}-C_6,
\]
where
\[
C_6:=\frac{\varpi(2R_0/n+3)}{e^2q_n}\le\frac{\varpi(R_0+3)}{16e^2}<\infty
\]
(using `n≥2`, `q_n>16`). Also `q_n≤625/16`, so `\varpi/(e^2q_n\ell)≥16\varpi/(625e^2\ell)=m_*`. Therefore
\[
e^{-\varpi\kappa/(e^2q_n)}\le e^{C_6}e^{-m_*|\Delta'|_\infty}.
\]
Inserting the factor `4` from the complex version of (2.3), we obtain (2.9) with `C_5=\max(C_4,\ 4M^2C_3e^{C_6})`. `\square`

### 2.3 Step 2: pairwise covariance expansion and Jacobian cancellation

Fix `f,g\in T` and `\tau\in\mathcal D`. For all sufficiently large `k`, put `t=\tau/a_k\in\mathbb Z`. Define
\[
C_k^{f,g}(\tau):=\operatorname{Cov}_{\mu_k}\!\left(\vartheta(\overline{O_k(f)}),\tau_t O_k(g)\right).
\]
Expanding `O_k(f)=\sum_j O_{k,j}(f)` (finite sum) and using bilinearity of covariance,
\[
C_k^{f,g}(\tau)
=\sum_{j,l=1}^m \overline{Z_{k,j}}\,Z_{k,l}
\sum_{x,y\in\Lambda_k} a_k^8\,
\overline{f(a_kx)}\,g(a_ky)\,
\operatorname{Cov}_{\mu_k}\!\left(\vartheta(\overline{\Phi^{(j)}_x}),\tau_t\Phi^{(l)}_y\right).
\tag{2.11}
\]
(With the conjugate inner-product convention the prefactor is `Z_{k,j}Z_{k,l}`; every estimate below uses `|Z_{k,j}|\,|Z_{k,l}|`, so conventions are immaterial.)

Only pairs with `a_kx\in\operatorname{supp}f`, `a_ky\in\operatorname{supp}g` contribute. For fixed `f,g,\tau` and large `k` these pairs are non-wrapping and satisfy the hypotheses of Claim 2.4, with `|\Delta'_\vartheta|_\infty` related to `X=a_kx`, `Y=a_ky` by (2.7).

**Lemma 2.5 (counting lemma; rigorous Jacobian cancellation).** *Let `K:\mathbb R^4\to[0,\infty)` satisfy*
\[
K(z)\le C_K(1+|z|_\infty)e^{-m|z|_\infty}
\qquad (z\in\mathbb R^4)
\]
*for some `C_K,m>0`. Let `f,g\in C_c(\mathbb R^4)` be bounded with compact supports contained in `\{X_0>0\}`. Let `x^*` be the time reflection of `x` (`x^*_0=-x_0+O(1)`, spatial coordinates unchanged), put `X^\#=a_kx^*`, and for `t=\tau/a_k` put `z_{xy}=a_k(x^*-y-te_0)`. Then there is `C(f,g)<∞`, independent of `k` and `\tau`, such that for all sufficiently large `k` and all `\tau≥0`,*
\[
a_k^8\sum_{x,y\in\Lambda_k}|f(a_kx)|\,|g(a_ky)|\,K(z_{xy})
\le C(f,g)(1+\tau)e^{-m\tau}.
\tag{2.12}
\]

*Proof.* Choose bounded boxes `\mathcal B_f,\mathcal B_g` containing `\operatorname{supp}f`, `\operatorname{supp}g`, and let
\[
D:=\sup\{|X^\#-Y|_\infty:X\in\mathcal B_f,\ Y\in\mathcal B_g\}<\infty
\]
after enlarging `D` to absorb the `O(a_k)` shift (for `a_k≤1`). Since `X_0,Y_0` are bounded and `X_0,Y_0>0` on the supports, for large `k` the time component of `X^\#-Y-\tau e_0` has absolute value `\ge\tau-1` and `|X^\#-Y-\tau e_0|_\infty≤\tau+D`. Hence:
- if `0≤\tau≤1+D`, then `|z|\le\tau+D≤1+2D`, so
  \[
  K(z)\le C_K(1+\tau+D)
  =C_K(1+\tau)\frac{1+\tau+D}{1+\tau}
  \le C_K(1+D)e^{m(1+D)}(1+\tau)e^{-m\tau},
  \]
  using `\frac{1+\tau+D}{1+\tau}=1+\frac D{1+\tau}≤1+D≤(1+D)e^{m(1+D-\tau)}`;
- if `\tau≥1+D`, then `|z|\ge\tau-1` and
  \[
  K(z)\le C_K(1+\tau+D)e^{-m(\tau-1)}
  \le C_Ke^m(1+D)(1+\tau)e^{-m\tau}.
  \]
Thus in all cases (since `e^m≤e^{m(1+D)}` for `D≥0`) `K(z)\le C_K e^{m(1+D)}(1+D)(1+\tau)e^{-m\tau}`. The number of lattice points `x` with `f(a_kx)\ne0` is at most `C_f a_k^{-4}` (a fixed compact box in physical space splits into `O(a_k^{-4})` lattice cells), and similarly `y`: at most `C_g a_k^{-4}`. Therefore the left side of (2.12) is at most
\[
a_k^8\cdot C_fa_k^{-4}\cdot C_ga_k^{-4}\,
\|f\|_\infty\|g\|_\infty\,C_K e^{m(1+D)}(1+D)(1+\tau)e^{-m\tau},
\]
which proves (2.12) with `C(f,g)=C_KC_fC_g\|f\|_\infty\|g\|_\infty e^{m(1+D)}(1+D)`. The factor `a_k^8a_k^{-4}a_k^{-4}=1` is the Jacobian cancellation. `\square`

Applying Claim 2.4 and Lemma 2.5 (with `K(z)=C_5(1+|z|_\infty)e^{-m_*|z|_\infty}`) to (2.11), we obtain, for every fixed `f,g\in T` and `\tau\in\mathcal D`, a constant `C_6(f,g)<∞` such that for all sufficiently large `k` (depending on `f,g,\tau`),
\[
|C_k^{f,g}(\tau)|
\le C_6(f,g)\left(\sum_{j=1}^m|Z_{k,j}|\right)^2(1+\tau)e^{-m_*\tau}.
\tag{2.13}
\]
Here we used the common bounds `S_0,R_0,M`; the constant `C_6(f,g)` depends on `f,g` through their supports, sup-norms and `C_{f,g}` only.

### 2.4 Step 3: remove the renormalization and identify the connected limit

Let `Z_{\max}:=\sup_k\max_j|Z_{k,j}|<∞`. Then (2.13) gives, for every fixed `f,g\in T`,
\[
|C_k^{f,g}(\tau)|\le C_7(f,g)(1+\tau)e^{-m_*\tau}
\qquad\text{for all }\tau\in\mathcal D\text{ and all large }k,
\tag{2.14}
\]
with `C_7(f,g)=C_6(f,g)(mZ_{\max})^2` (or `(\sum_j...)` absorbed).

Because `\mu_k` is time-translation invariant, `\langle\tau_t O_k(g)\rangle_k=\langle O_k(g)\rangle_k`. Because `\mu_k` is time-reflection invariant and complex conjugation commutes with reflection, `\langle\vartheta(\overline{O_k(f)})\rangle_k=\overline{\langle O_k(f)\rangle_k}`. Therefore, along the admissible (cofinite) sequence and using (1.1),
\[
C_k^{f,g}(\tau)
\longrightarrow
\langle\psi(f),e^{-\tau H}\psi(g)\rangle
-\overline{\langle\Omega,\psi(f)\rangle}\,\langle\Omega,\psi(g)\rangle
=\langle\varphi(f),e^{-\tau H}\varphi(g)\rangle,
\tag{2.15}
\]
where
\[
\varphi(f):=\psi(f)-\langle\Omega,\psi(f)\rangle\Omega\in\Omega^\perp .
\]
(Indeed `e^{-\tau H}\Omega=\Omega` because `H\Omega=0`.) Combining (2.14) and (2.15),
\[
\left|\langle\varphi(f),e^{-\tau H}\varphi(g)\rangle\right|
\le C_7(f,g)(1+\tau)e^{-m_*\tau},
\qquad \tau\in\mathcal D.
\tag{2.16}
\]
For `g=f` the left side is real and nonnegative because `e^{-\tau H}` is a positive self-adjoint contraction (`H≥0`).

**Why invariance is supplied.** For the plaquette-product measure in (H_lat)(i), time translation permutes links and plaquettes preserving the density. A torus time reflection maps a plaquette holonomy to a conjugate of its inverse, and a spatial plaquette to itself or another spatial plaquette; since `\varphi_k` is a real class function with `\varphi_k(g^{-1})=\varphi_k(g)`, the density is unchanged. Thus (H_lat)(i) implies the invariance used here, as well as the one-point identifications. In (H_lat)(ii) the invariance is an explicit hypothesis. (Reflection positivity of `\mu_k` is not used anywhere in this covariance-to-gap proof.)

### 2.5 Step 4: cyclic-subspace spectral step

Fix `\eta\in(0,m_*)`. Since `\sup_{\tau\ge0}(1+\tau)e^{-\eta\tau}<\infty` (equal to `1` if `\eta≥1` and to `e^{\eta-1}/\eta` if `0<\eta<1`), (2.16) with `g=f` implies
\[
\langle\varphi(f),e^{-\tau H}\varphi(f)\rangle
\le C_\eta(f)\,e^{-(m_*-\eta)\tau},
\qquad \tau\in\mathcal D,
\tag{2.17}
\]
where `C_\eta(f):=C_7(f,f)\sup_{\tau\ge0}(1+\tau)e^{-\eta\tau}<∞`.

Let `\nu_f` be the spectral measure of `H` at `\varphi(f)\in\Omega^\perp`. By the spectral theorem,
\[
\langle\varphi(f),e^{-\tau H}\varphi(f)\rangle
=\int_{[0,\infty)}e^{-\tau E}\,d\nu_f(E),
\qquad
\nu_f([0,\infty))=\|\varphi(f)\|^2<\infty.
\tag{2.18}
\]
The right side of (2.17) is continuous in `\tau`; by dominated convergence on the finite measure `\nu_f` (`0≤e^{-\tau E}≤1` for `\tau≥0, E≥0`), the left side is also continuous in `\tau`. Since `\mathcal D` is dense in `[0,\infty)` (dyadic rationals times `a_0`), (2.17) holds for all `\tau≥0`.

Suppose that `\nu_f([0,m_*-2\eta])>0` (where `0<2\eta<m_*`). Then for every `\tau≥0`,
\[
\int_{[0,\infty)}e^{-\tau E}\,d\nu_f(E)
\ge \int_{[0,m_*-2\eta]}e^{-\tau E}\,d\nu_f(E)
\ge \nu_f([0,m_*-2\eta])\,e^{-(m_*-2\eta)\tau},
\]
which for large `\tau` exceeds `C_\eta(f)e^{-(m_*-\eta)\tau}` because the ratio is `(\nu_f([0,m_*-2\eta])/C_\eta(f))e^{\eta\tau}\to\infty`. This contradicts (2.17). Hence
\[
\nu_f([0,m_*-2\eta])=0,\qquad
E_H([0,m_*-2\eta])\varphi(f)=0
\quad\text{for every }f\in T,\ 0<\eta<m_*/2.
\tag{2.19}
\]
(The interval is closed at `0`: this is essential to exclude a second zero-energy vector orthogonal to `\Omega`.)

Take a sequence `\eta_j\downarrow0` with `0<\eta_j<m_*/2`. Since the intervals `[0,m_*-2\eta_j]` increase to `[0,m_*)` and spectral projections are continuous from below,
\[
E_H([0,m_*))\varphi(f)=\lim_j E_H([0,m_*-2\eta_j])\varphi(f)=0
\qquad(f\in T).
\tag{2.20}
\]
The map `f\mapsto\varphi(f)` is linear; `\varphi(T)` has dense linear span in `\Omega^\perp` because `\psi(T)` is dense in `\mathcal H` and `\Omega^\perp=\operatorname{ran}(I-P_{\mathbb C\Omega})` is the range of a bounded surjection. Since `E_H([0,m_*))` is bounded, its kernel is closed and contains `\varphi(T)`, hence contains `\Omega^\perp`:
\[
E_H([0,m_*))\Omega^\perp=0.
\tag{2.21}
\]
On the other hand, `H\Omega=0` and `m_*>0`, so `\Omega\in\operatorname{ran}E_H([0,m_*))`. Since `E_H([0,m_*))` is an orthogonal projection with range containing `\Omega` and kernel containing `\Omega^\perp`,
\[
E_H([0,m_*))=P_{\mathbb C\Omega}.
\tag{2.22}
\]
Equivalently, `\sigma(H)\cap[0,m_*)=\{0\}` and the eigenspace at `0` is exactly `\mathbb C\Omega`; hence `\sigma(H)\subset\{0\}\cup[m_*,\infty)` and `0` is a simple eigenvalue.

If `\mathcal H\ne\mathbb C\Omega`, then `\Omega^\perp\ne\{0\}`. The restriction of the nonnegative self-adjoint operator `H` to the reducing subspace `\Omega^\perp` is self-adjoint on a nonzero Hilbert space, so its spectrum is nonempty and, by (2.21)-(2.22), contained in `[m_*,\infty)`. Hence `\inf(\sigma(H)\setminus\{0\})≥m_*`, which is the mass-gap statement. `\square`

### 2.6 Step 5: improved rate and liminf

Let
\[
L:=\liminf_{k\to\infty}\frac{\varpi}{e^2q_{n_k}\ell}\in\Big[\frac{16\varpi}{625e^2\ell},\frac{\varpi}{16e^2\ell}\Big].
\]
Fix `r` with `0<r<L`. Then there is `\delta>0` such that for all sufficiently large `k`,
\[
\frac{\varpi}{e^2q_{n_k}\ell}\ge r+\delta>r.
\]
Redo Step 1 (Claim 2.4) with `m_*` replaced by `r`. The only place where the rate enters is the exponential estimate:
\[
\frac{\varpi\kappa}{e^2q_n}
\ge\frac{\varpi|\Delta'|_\infty}{e^2q_n\ell}-C_6
\ge r|\Delta'|_\infty-C_6
\]
for all large `k`, with the same `k`-independent `C_6\le\varpi(R_0+3)/(16e^2)`. The small-`d` case uses the compact-range constant with `r>0`; the prefactor estimate is unchanged. Thus there is `C_5(r)<∞` with
\[
|\operatorname{Cov}_{\mu_k}(\vartheta(\overline{\Phi^{(j)}_x}),\tau_t\Phi^{(l)}_y)|
\le C_5(r)(1+|\Delta'_\vartheta|_\infty)e^{-r|\Delta'_\vartheta|_\infty}
\]
for all large `k` and all relevant pairs. Steps 2-4 then give, for every fixed `f,g\in T`,
\[
\big|\langle\varphi(f),e^{-\tau H}\varphi(g)\rangle\big|
\le C_{7,r}(f,g)(1+\tau)e^{-r\tau},
\qquad \tau\in\mathcal D,
\]
and the spectral argument of Step 4 with `r` in place of `m_*` gives
\[
\sigma(H)\subset\{0\}\cup[r,\infty),\qquad 0\ \text{simple}.
\tag{2.23}
\]
Letting `r\uparrow L` (and using `E_H([0,L))=\lim_{r\uparrow L}E_H([0,r))`) yields `\sigma(H)\subset\{0\}\cup[L,\infty)` with `0` simple; if `\mathcal H\ne\mathbb C\Omega`, the gap is at least `L`. If `n_k\to\infty`, then `q_{n_k}\to16` (since `q_n\downarrow16`), so `L=\varpi/(16e^2\ell)=m_*^{\mathrm{imp}}`. This proves (1.3) and the liminf clause. `\square`

**Remark 2.6 (time set).** For `\mathcal D=a_0\mathbb Z[1/2]_{\ge0}`, every `\tau\in\mathcal D` is admissible for all sufficiently large `k` and `\mathcal D` is dense in `[0,\infty)`; this is what is used in Step 4's continuity extension. As noted in erratum E2, the spectral-gap contradiction itself would already follow from any unbounded set of admissible times; density is not needed for the contradiction, only for extending the inequality to real `\tau` and for the usual semigroup interpretation of Def. 44. If "dyadic" were read as powers of two, the Step-4 contradiction would still work; the definition `\mathcal D=a_0\mathbb Z[1/2]_{\ge0}` is nevertheless the correct formal reading of Def. 44.

---

## 3. Constants audit

Let `e` denote Euler's number. The following were re-derived analytically and checked numerically with `referee_checks.py` (all checks printed OK; output in `referee_checks_output.txt`):

| Quantity / claim | Exact verification | Numerical / status |
|---|---|---|
| `q_n=(2+1/n)^4` | `q_2=(5/2)^4=625/16=39.0625`; `q_n` strictly decreases for `n≥2`; `q_n>16`, `q_n\downarrow16` | `q(2)=39.0625`, `q(100)=16.322408010`, `q(20000)=16.001600060`; `16<q_n≤625/16` for `n=2..20000`; OK |
| `\kappa=\lfloor(d+2)/n\rfloor-2` for `d≥3n-2` | `\kappa≥1`; `d/n-3<\kappa≤d/n` | checked `n≤500`, `3n-2≤d≤20n+50`; OK |
| `\varpi≤4` in Thm 64 | one plaquette, `E_n≤4 Var`, `BP` | exact |
| `\varpi/(e²q_n)≤4/(16e²)=1/(4e²)<1-e^{-2}` | `1-e^{-2}=0.864665`, `4/(16e²)=0.033834` | OK |
| Poisson tail | `z≤\kappa/e²`; `Σ_{m≥κ}z^m/m!≤e^{-κ(1-e^{-2})}` | checked `n≤30`, `κ≤200`; OK |
| prefactor `\tau/q_n=z/q_n²≤\kappa/(256e²)` | `q_n>16`; `4·(1/256)=1/64` | exact |
| choice of `T` | `T=\lfloor\kappa\|X\|/(e²q_nn^4)\rfloor`; `z≤\kappa/e²`; `\varepsilon T≥\varpi\kappa/(e²q_n)-1` | checked worst torus `L=2n+4` and `\varpi∈(0,4]`; OK |
| official constant | `m_*=16\varpi/(625e²\ell)`; `q_n≤625/16` | exact |
| improved constant | if `n_k→∞`, `\liminf \varpi/(e²q_{n_k}\ell)=\varpi/(16e²\ell)` | exact; ratio to official `=625/256=2.44140625` |
| exact/official rate ratio | `625/(16q_n)`: equals `1` at `n=2`, increases to `625/256` | checked `n=2..20000`; OK |
| `C_6` in Step 1 | `C_6=\varpi(2R_0/n+3)/(e²q_n)≤\varpi(R_0+3)/(16e²)` | worst `R_0=0,n=2,\varpi=4`: `C_6=0.041575`, `e^{C_6}=1.0424<2`; OK. Separately `e^{3\varpi/(e²q_n)}≤e^{3/(4e²)}=1.106832<2` for `\varpi≤4` |
| kernel bound constant | `C_Ke^{m(1+D)}(1+D)(1+\tau)e^{-m\tau}` valid; direct proof `(1+\tau+D)/(1+\tau)=1+D/(1+\tau)≤1+D≤(1+D)e^{m(1+D-\tau)}` for `\tau≤1+D` | checked; OK |
| polynomial absorption | `\sup_{\tau≥0}(1+\tau)e^{-\eta\tau}=1` if `\eta≥1`, `=e^{\eta-1}/\eta` if `0<\eta<1` | checked; OK |
| Jacobian | `a_k^8·(a_k^{-4})·(a_k^{-4})=1`; prefactor `a_k^8`; number of pairs `O(a_k^{-8})` | exact; 1D Riemann sanity in report matches |
| `k_d` floor proof (Thm 64) | `\kappa!\ge(\kappa/e)^\kappa` and `z≤\kappa/e²`; `q_n^2>256` | exact |

**Numerical caveats.** The checks are numerical sanity checks only; every inequality used in the proof has an analytic derivation above. The only non-sharp constants are `C_5,C_6,C_7` and `C_4`, which are existence constants; their exact values do not enter the final `m_*`.

---

## 4. Hostile-referee checklist on the requested points

| Requested point | Status | Findings |
|---|---|---|
| **Thm 64 core assumptions** | `PROVED` as an input; `GAP` in literal original generality | Prop. 2.2 re-proves Thm 64 under the exact finite-volume torus plaquette-product hypotheses (`G` compact, `\varphi` positive continuous class, `L` even `≥2n+4`, `BP(n,\varpi)` on gauge-invariant real functions). The constant is `64e²`, not `64e` with a factor `2\kappa` in the numerator; `\varpi≤4`; complex factor `4`. For arbitrary reflection-positive measures with `BP`, finite speed is not justified - that is D1 and is correctly repaired by our (H_lat). |
| **Plaquette-product / finite-speed** | `PROVED` | Conditional law of `V_x` given outside depends only on `\partial V_x` because every plaquette hitting `V_x` has all its outside links in `\partial V_x`. `P_x` preserves gauge invariance because gauge transformations map each link to itself and preserve `V_x`. Lemma 2.1 re-derived with the exact `2\|S\|/q_n` prefactor and `q_n=(2n+1)^4/n^4`. No hidden compactness/positivity assumption beyond v7 §X.F. |
| **Riemann sum / Jacobian cancellation** | `PROVED` | Pairwise decomposition replaces the divergent `\kappa\|S_{O_k}\|²\sim a_k^{-8}` of a direct Thm-64 application by fixed `S_0²` per pair, with `a_k^8` weight and `O(a_k^{-8})` pairs. Lemma 2.5 proves the reflected-kernel sum is `≤ C(f,g)(1+\tau)e^{-m\tau}`, uniformly in `k` for fixed `f,g`; `(1+\tau)` is enough (no `(1+\tau)^3` needed). The time-reflection shift is absorbed in `C_{f,g}`. |
| **Connected-limit identification** | `PROVED` conditional on time-translation/reflection invariance | Step 3: `\langle\vartheta(\bar O_f)\rangle_k=\overline{\langle O_f\rangle_k}` and `\langle\tau_t O_g\rangle_k=\langle O_g\rangle_k`; product converges to the vacuum product; covariance limit is `\langle\varphi(f),e^{-\tau H}\varphi(g)\rangle`. Reflection positivity alone is insufficient; D2 repair is needed and is supplied by (H_lat)(i) or assumed in (H_lat)(ii). |
| **Cyclic-subspace spectral step** | `PROVED` | Step 4: spectral measure `\nu_f` at `\varphi(f)\in\Omega^\perp`; `(1+\tau)e^{-\eta\tau}` absorbed; `[0,m_*-2\eta]` including `0` yields `E_H([0,m_*))=P_{\mathbb C\Omega}`. No operator-level gap used; density of `\varphi(T)` upgraded to `\Omega^\perp` via closed kernel. Nontriviality gives nonempty spectrum in `[m_*,\infty)`. |
| **Dyadic set** | `PROVED`; D4 rationale corrected | `\mathcal D=a_0\mathbb Z[1/2]_{\ge0}` is dense in `[0,\infty)`, includes `0`, and makes `\tau/a_k∈\mathbb Z` for all large `k`. E2: powers of two would not break the spectral contradiction; density is used for the continuous-`\tau` extension, not for the contradiction. |
| **Rate liminf** | `PROVED` | Step 5: for every `r<\liminf`, uniform constants with `r`; spectral step gives gap `≥r`; `r\uparrow\liminf`. If `n_k→∞`, `q_{n_k}\to16`, giving `\varpi/(16e²\ell)`. Without `n_k→∞`, the liminf statement is the correct one (D3 repair). |
| **Constants** | `PROVED` | All constants checked analytically and numerically (§3); report's `verify_constants` outputs reproduced; also checked extra inequalities `T`, Poisson tail, `C_6`, kernel constant. |
| **Uniform `Z_k`** | `PROVED` sufficient; necessity/open caveat | `\sup_k\max_j\|Z_{k,j}\|<∞` is used to pass (2.13) to a uniform-in-`k` bound. It is not a consequence of Def. 44; if `Z_k→∞`, the argument only gives a `k`-dependent prefactor. The weakening via `\log Z_k=o(L_k a_k)` remains `PROOF SKETCH WITH GAPS` and is not needed. |
| **Literal report theorem** | `GAP` (hypothesis mismatch) | D1 and D2 are real gaps in the literal statement. Repaired theorem is `PROVED`; no counterexample to the literal generalization constructed. |
| **`(M3-op)` operator-level gap** | open; `COUNTEREXAMPLE` to the inference | The finite-dimensional toy in `M3_PROBE` §4.1 shows fixed-family local two-point decay does not imply operator-level gap. It does not refute Theorem 1, which only controls cyclic subspaces of canonical fields. No counterexample to Theorem 1 found. |

---

## 5. Publishability as a new lemma conditional on diagonal `BP`

**Assessment: publishable only as a modest conditional lemma, not as a standalone theorem or breakthrough.**

Arguments in favor:
- The repaired statement is rigorous and self-contained once the finite-speed/Theorem 64 lattice input is included (as in §2.1).
- It genuinely removes v7's `all-L` requirement in the `BP` input: v7 Cor. 65/Thm. 66 pass to an infinite-volume torus limit at each scale; Theorem 1 instead uses only `BP(n_k,\varpi)` on the single diagonal torus `\Lambda_{L_k}`, which is what the diagonal bootstrap produces. It also handles arbitrary `L_k a_k\to\infty` and the exact `\liminf` rate.
- It separates cleanly what is conditional: diagonal `BP`, existence of the Def.-44 limit, bounded field renormalization, nontriviality. It is a useful reusable lemma for any paper pursuing the diagonal/block-spin route and matches the already-formalized abstract spectral leaf `YM.report.spectral_gap_of_dyadic_bound`.

Arguments against a strong publishability claim:
- The mechanism is essentially the pairwise application of v7 Theorem 64 + Appendix H spectral splitting; the new content is the finite-torus/diagonal quantifier and the explicit Jacobian cancellation, not a new analytic idea. It is a proposition/appendix lemma, not a main theorem.
- Its hypothesis `BP(n_k,\varpi)` on the diagonal tori is open; the theorem is conditional and gives no new bound on `BP` or `(H2)`.
- The literal report statement is not proved without D1-D2; a referee would insist on the (H_lat) formulation.
- Bounded `Z_k` is an extra condition not automatic in continuum field renormalization; without it the lemma does not directly cover growing-renormalization limits.

**Recommendation.** Include it as a clearly labelled "diagonal finite-torus covariance-to-gap lemma (conditional on diagonal BP)" in a specialized paper or technical report; do not present it as a new Yang-Mills mass-gap theorem or as an unconditional improvement of v7.

---

## 6. Does it apply to the Wilson and Smith chains?

### 6.1 Wilson / One Cube diagonal chain: **yes, conditionally** (`PROVED` conditional)

Take `G\subset U(N)` compact simple, `\beta_k\ge0`, `\varphi_k(U)=e^{N\beta_k\operatorname{Re}\operatorname{Tr}U}` (positive continuous real class function, `\varphi_k(g^{-1})=\varphi_k(g)`). Let `a_k=2^{-k}a_0`, `n_k=2^kn_0` (`n_0\ge2`), `\ell=n_0a_0`, and any even `L_k` with `L_k a_k\to\infty` (for the diagonal bootstrap, `L_k=2^kL_{0,k}` with `L_{0,k}` even and `L_{0,k}\to\infty`). Then:

1. If `BP(n_k,\varpi)` holds for the Wilson measure on `\Lambda_{L_k}` for all large `k` (e.g. via Corollary 166 at the coarse scale plus the block bootstrap `(H2)` of Cor. 102/Theorem 101, as in `M3_PROBE` Cor. D), then (H_lat)(i) holds.
2. If the diagonal Def.-44 limit (1.1) exists for the canonical smeared bounded gauge-invariant fields and `\sup_k|Z_{k,j}|<∞`, then Theorem 1 applies with `m_*=16\varpi/(625e^2\ell)`, and since `n_k\to\infty` the improved rate `m_*^{\mathrm{imp}}=\varpi/(16e^2\ell)` holds.
3. If only `BP_{\rm loc}(n_k,\varpi)` is known, Remark 1.1 applies (both fields in Thm 84(ii) are local fixed stencils), including the `BP^0` version for `SU(N)`.

What this closes: the finite-torus diagonal gap step `(M3-2pt-canon)` for canonical smeared fields, without requiring `(H1)` on an infinite set of tori at fixed `k`. What it does **not** close: diagonal `BP` itself (the analytical wall `(H2)`/`BP_loc`), existence/nontriviality of the Def.-44 limit `(E)`, or growing-`Z` limits. In particular it is not a proof of the Yang-Mills mass gap.

### 6.2 Smith chain: **no direct application** (`GAP` as an interface; independent routes)

Smith's mass-gap chain (`report` audit, `SMITH_ROUTES.md`) uses:
- a fixed-box free-energy defect `E`: `D_N(h;\ell_0)=16\log Z_N(\ell_0)-\log Z_N(2\ell_0)≤2/137` for all `N≥K` at one admissible side `\ell_0`, with dyadic family sides `\ell_N=2^{j_N}\ell_0`, `N2^{-j_N}\to0`; or alternative hypotheses (`Hypothesis 10.16`, `(T)+(CL)`, `(EF)`, uniform gap + thermal trace);
- lattice spacings `a_N=L^{-N}` with fixed odd block factor `L≥13`, and 4D periodic tori of side `\ell_N`;
- Smith's own spectral implication `E⇒` Theorem 10.18 / `Hypothesis 10.16 ⇒` spectral gap on his OS Hilbert space.

There is **no known implication** either way between Smith's `E` (or his uniform finite-torus gap + thermal condition) and the One Cube `BP(n_k,\varpi)` needed by Theorem 1. Smith does not prove `BP` on any tori; `E` is a free-energy/purity defect and `BP` is a cube-resampling Poincaré inequality. Conversely, Theorem 1 does not give Smith's `E` or his thermal trace bound.

Moreover, even if one separately proved diagonal `BP` on Smith's tori, the present theorem would need formal adaptation:
- `a_k=2^{-k}a_0` and `\mathcal D=a_0\mathbb Z[1/2]` do not match `a_N=L^{-N}` (`L` odd); one would generalize to `a_k↓0` and the dense set `a_0\mathbb Z[1/L]_{\ge0}` (the proof is unchanged), or pass to a compatible subsequence;
- Smith's finite-`N` objects include periodic-time thermal effects (`\vartheta_N(\lfloor M_N/2\rfloor)` and Lemma 10.70), whereas Theorem 1 concerns a diagonal Def.-44 limit of finite-torus expectations; and
- Theorem 1 would at most give the gap for the cyclic subspace generated by canonical smeared fields, not Smith's full operator-level `Theorem 1.2` or the seed `E`.

**Bottom line:** Theorem 1 is a valid conditional lemma for the Wilson/One Cube diagonal route; it does **not** plug into Smith's chain, does not remove Smith's `E`, and does not change any status.

---

## 7. Final bottom line

- **Repaired Theorem A (Theorem 1):** `PROVED` for canonical smeared bounded local fields in the torus plaquette-product/Wilson class with diagonal `BP(n_k,\varpi)`, time-translation and time-reflection invariance, uniformly bounded `Z_{k,j}`, and an existing Def.-44 diagonal limit; constants verified; minor errata E1-E6 above are non-fatal.
- **Literal report theorem:** `GAP` (D1-D2); no counterexample constructed.
- **New result content:** small but real diagonalization/normalization lemma; publishable as a conditional proposition/technical lemma, not as a standalone breakthrough.
- **Wilson chain:** applies conditionally, closing `(M3-2pt-canon)`; leaves `BP`/`(H2)`/`(E)` open.
- **Smith chain:** no direct application; independent unproved input `E`.
- **Files:** `THEOREM_A_REFEREE.md` (this note); `referee_checks.py`; `referee_checks_output.txt` (all checks OK; pure Python stdlib).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
