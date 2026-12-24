# report (P4 Proof/Synthesis) - Campaign C21: non-Gaussian bounded-density resampling-Poincaré barrier and shortest C21 chain

**Slot:** report (P4, fourth proof/synthesis thread) · **Campaign C21:** UV-wing `(GC*)/(CD-poly-W): fine/fibre witness or barrier` · **Date:** 2026-12-23
**Reproducibility:** `checks.py` → `checks.log` (pure Python 3 stdlib, exact `fractions.Fraction` plus `math` for the UV-wing display; deterministic; **102 PASS / 0 FAIL**, exit 0).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Prior/sibling results are cited as inherited; no actual 4D SU(2) Wilson closure or Clay claim is made.

---

## 0. Verdict

1. **New theorem (`PROVED`, complete proof §2): the bounded-density non-Gaussian all-observable resampling-Poincaré barrier.**
   Let `ν` be any product probability measure on a finite product space `Ω = ∏_{i∈I} Ω_i`, and let `{V_x}_{x∈X}` be any finite family of coordinate subsets with uniform multiplicity `M≥1` (each coordinate `i` lies in exactly `M` of the `V_x`; on the 4D torus with cube side `n`, `M=n^4` and `|X|=L^4`). Define
   \[
   E^\mu(f):=\frac1M\sum_{x\in X}\mathbb E_\mu\!\left[\operatorname{Var}_\mu\!\left(f\mid \mathcal F_{X\setminus V_x}\right)\right].
   \]
   If `μ` has density `w=dμ/dν` with `0<a≤w≤b<∞` `ν`-a.e. (normalize `E_ν w=1`, so `a≤1≤b`), then for **every** real `f∈L²(μ)` (no linearity, locality, smoothness, Gaussianity, chaos, or boundedness restriction)
   \[
   \boxed{\ E^\mu(f)\ \ge\ \frac{a}{b}\,\operatorname{Var}_\mu(f)\ }\qquad\Longleftrightarrow\qquad \lambda_n(\mu)\ge\frac{a}{b}.
   \tag{0.1}
   \]
   Equivalently `BP_μ(n,a/b)` holds uniformly in torus size and cube side. For unnormalized `ρ=dμ/dν∝w`, the constant is `ess inf ρ / ess sup ρ`.

2. **What it kills and what it sharpens.** This extends the product-measure theorem (`a=b=1`, report/314) to **all non-Gaussian measures whose non-productity has bounded density ratio**-including nonlinear, oscillatory, block/fibre, random-environment and tensor-network-surrogate laws with bounded Gibbs density ratio-without any covariance, log-concavity or Gaussian assumption. It complements the **Gaussian all-chaos theorem** `λ_n≥m/M` for `mI⪯C⪯MI` (earlier working reports): the two hypotheses are logically independent, and together they close the two main regular model classes. Neither covers actual 4D SU(2) Wilson asymptotically (see §3).

3. **Sharp boundary (`COUNTEREXAMPLE`, exact).** Any uniform bound in terms of density ratio must degrade as `b/a→∞`; the parity-tilt family on `{±1}^N` with density `w_ε=1+ε∏_i x_i` (`a=1-ε`, `b=1+ε`) gives `f=x_1`:
   \[
   \frac{E_1^\mu(x_1)}{\operatorname{Var}_\mu(x_1)}=1-\varepsilon^2,\qquad
   \frac{1-\varepsilon^2}{(a/b)}=(1+\varepsilon)^2\to4\quad(\varepsilon\uparrow1).
   \tag{0.2}
   \]
   So no universal constant `C>4` can replace `1` in (0.1) (our `C=1` is not optimized). At `ε=1` (`a=0`, uniform on the even-parity set) `E_1(x_1)=0<Var=1`: covariance/second-moment bounds alone fail (reproducing the earlier working reports parity boundary). The density hypothesis cannot be removed.

4. **Finite-volume Wilson corollary (`PROVED`; not asymptotic progress).** At finite `β`, SU(2) Wilson has `w=e^{-βS}/Z` relative to product Haar on all links, with `0≤S≤12L^4` in 4D (`6L^4` plaquettes, each term in `[0,2]`). Hence `a/b≥e^{-12βL^4}` and `λ_n(μ_{L,β})≥e^{-12βL^4}`. Along the UV wing `β_k=k+2`, `L_k=2^{3k/2}`, this is `≥exp(-12(k+2)2^{6k})`, positive at every finite `k` but decays super-exponentially in `k`; it gives no uniform BP bound and is **consistent** with `(GC*_1)` remaining `OPEN`. Quantitatively, any actual-Wilson fine/fibre witness must exploit density-ratio divergence `b_k/a_k→∞` (large-deviation/non-product correlations), not a bounded-density or bounded-spectrum mechanism.

5. **Campaign C21 chain (§4).** Combining quoted Cor. 166 + report master bound + report/314 product theorem + earlier working reports Gaussian theorem + the new bounded-density theorem + explicit boundary counters (parity, alternating-fibre Gaussian toy, 2D `Z2` finite witness) yields the shortest currently rigorous chain and isolates exactly the surviving actual-Wilson targets: `(CD−_subexp-subseq-W)`, a genuine non-product/non-Gaussian soft-mode `(GC*_1)` witness, or `(SVG-W)` with divergent condition number. All remain `OPEN`.

---

## 1. Setting and exact definitions

Let `(Ω,ν)=(∏_{i∈I}Ω_i, ⊗_iν_i)` be a finite product probability space. Let `{V_x}_{x∈X}` be coordinate subsets such that every `i∈I` belongs to exactly `M` sets `V_x` (`M=|X|` on the torus for cubes of side `n`, where `M=n^4`). For a probability measure `μ` on `Ω`, write `P_x f=E_μ[f | \mathcal F_{X\setminus V_x}]` and
\[
E^\mu(f)=\frac1M\sum_{x\in X}\mathbb E_\mu[(f-P_x f)^2]
=\frac1M\sum_{x\in X}\mathbb E_\mu[\operatorname{Var}_\mu(f\mid \mathcal F_{X\setminus V_x})].
\tag{1.1}
\]
For the 4D torus `Λ_L=(Z/LZ)^4`, `V_x=x+\{0,\dots,n-1\}^4` (or the induced link subset), `|X|=L^4`, `M=n^4`, and `E^\mu(f)=E^\mu_n(f)` of report/314. We write `λ_n(μ)=inf_{f nonconstant}E^\mu(f)/Var_μ(f)`. The quoted earlier working reports equivalence is `BP_μ(n,ϖ)⇔λ_n(μ)≥ϖ`, and `(GC*_1)⇔λ_{n_k}(μ_k)→0`.

### Lemma 1.1 (product-measure block Efron-Stein; inherited `PROVED`, report/314, multiplicity form)
If `μ=ν` is product, then for every `f∈L²(ν)`, `E^ν(f)≥Var_ν(f)`.
*Proof (2 lines).* Expand `f=Σ_S f_S` in the orthogonal ANOVA decomposition. Since coordinates in `V_x` are independent, `f_S-P_xf_S=0` if `S∩V_x=∅` and `=f_S` otherwise. Hence `E^ν(f)=Σ_{S≠∅}w(S)Var_ν(f_S)` with `w(S)=|{x:V_x∩S≠∅}|/M`. Choosing `i∈S` gives at least the `M` sets containing `i`, so `w(S)≥1`. Orthogonality gives `Σ_S Var_ν(f_S)=Var_ν(f)`. ∎

### Lemma 1.2 (weighted variance comparison; `PROVED`)
Let `μ=wν/Z` with `Z=E_ν w∈[a,b]`. Then for every real `g∈L²(μ)`,
\[
\frac{a}{Z}\operatorname{Var}_\nu(g)\ \le\ \operatorname{Var}_\mu(g)\ \le\ \frac{b}{Z}\operatorname{Var}_\nu(g).
\tag{1.2}
\]
*Proof.* Lower: let `c=E_μ g`; `Var_μ(g)=E_μ[(g-c)^2]=E_ν[w(g-c)^2]/Z ≥ (a/Z)E_ν[(g-c)^2] ≥ (a/Z)Var_ν(g)`. Upper: let `m=E_ν g`; `Var_μ(g) ≤ E_μ[(g-m)^2]=E_ν[w(g-m)^2]/Z ≤ (b/Z)Var_ν(g)`. ∎

---

## 2. Main theorem (`PROVED`)

**Theorem 2.1 (bounded-density resampling-Poincaré barrier).** Let `ν` be a product probability measure on a finite product space, let `{V_x}` have uniform multiplicity `M≥1`, and let `μ` have density `w=dμ/dν` satisfying `E_ν w=1` and `0<a≤w≤b<∞` a.e. Then for every real `f∈L²(μ)`,
\[
E^\mu(f)\ \ge\ a\,E^\nu(f)\ \ge\ \frac{a}{b}\,\operatorname{Var}_\mu(f).
\tag{2.1}
\]
In particular `λ_n(μ)≥a/b` on the full `L²(μ)`; for unnormalized `dμ/dν∝ρ` the constant is `ess inf ρ/ess sup ρ`.

*Proof.* Fix `x∈X`, put `V=V_x`, `O=X\setminus V`. Write `ν=ν_V⊗ν_O` (product). For `x_O∈Ω_O` let
\[
Z(x_O):=\int_{\Omega_V}w(x_V,x_O)\,d\nu_V(x_V)\in[a,b],
\]
so the marginal law of `X_O` under `μ` is `Z(x_O)ν_O(dx_O)` and, for `ν_O`-a.e. `x_O`, the conditional law of `X_V` given `X_O=x_O` has `ν_V`-density `r_{x_O}(x_V)=w(x_V,x_O)/Z(x_O) ≥ a/Z(x_O)`. Weighted variance lower bound: for any real `g∈L²(rν_V)`, with `c=E_{rν_V}g`,
\[
\operatorname{Var}_{rν_V}(g)=\int(g-c)^2r\,dν_V
\ge \frac{a}{Z(x_O)}\int(g-c)^2\,dν_V
\ge \frac{a}{Z(x_O)}\operatorname{Var}_{\nu_V}(g).
\]
Apply this to `g(x_V)=f(x_V,x_O)` for each fixed `x_O`:
\[
\operatorname{Var}_\mu(f\mid \mathcal F_O=x_O)\ \ge\ \frac{a}{Z(x_O)}\operatorname{Var}_\nu(f\mid \mathcal F_O=x_O).
\]
Multiply by `Z(x_O)` and integrate against `ν_O(dx_O)`:
\[
\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid\mathcal F_O)\right]
=\int Z(x_O)\operatorname{Var}_\mu(f\mid\mathcal F_O=x_O)\,d\nu_O(x_O)
\ge a\int\operatorname{Var}_\nu(f\mid\mathcal F_O=x_O)\,d\nu_O(x_O)
=a\,\mathbb E_\nu\!\left[\operatorname{Var}_\nu(f\mid\mathcal F_O)\right].
\]
Averaging over `x∈X` with weight `1/M` gives `E^μ(f)≥a E^ν(f)`; Lemma 1.1 gives `E^ν(f)≥Var_ν(f)`. Finally, with `m=E_ν f`,
\[
\operatorname{Var}_\mu(f)\le \mathbb E_\mu[(f-m)^2]=\int w(f-m)^2\,dν\le b\,\operatorname{Var}_\nu(f),
\]
so `Var_ν(f)≥(1/b)Var_μ(f)`. Combining yields (2.1). ∎

**Remark 2.2 (synthesis with the Gaussian theorem).** Theorem 2.1 and earlier working reports's `λ_n≥m/M` (`mI⪯C⪯MI`) are incomparable but parallel: Gaussian fields allow arbitrary density ratio relative to product (their score is quadratic, unbounded), while bounded-density tilts allow arbitrary covariance (even indefinite-looking correlations) but forbid unbounded likelihood ratios. A measure satisfying both has the maximum of the two lower bounds.

**Remark 2.3 (random-environment / mixture reading).** If `μ=∫μ_θ π(dθ)` is a mixture of product measures `μ_θ` and its marginal density relative to one reference product `ν` satisfies `0<a≤dμ/dν≤b`, Theorem 2.1 applies to every nonlinear/global function of the full configuration, including functions that estimate `θ`. If no common bounded-density reference exists (e.g. unbounded latent scale or hard constraints), the conclusion can fail (parity boundary / report alternating-fibre Gaussian toy); the correct replacement is an assumption controlling latent-environment sensitivity.

---

## 3. Boundary examples, sharpness, and Wilson corollary

### 3.1 Parity tilt (`COUNTEREXAMPLE` to dropping bounded density; exact Fractions)
On `Ω={±1}^N` with uniform `ν` (`2^N` states) take `w_ε(x)=1+ε∏_{i=1}^N x_i`, `0<ε<1`; normalize `μ=wεν/2^N` (indeed `E_ν w_ε=1`). Then `a=1-ε`, `b=1+ε`, `a/b=(1-ε)/(1+ε)`. For `f(x)=x_1`: `Var_μ(f)=1` (mean zero by spin-flip symmetry). Given `x_{-1}`, the conditional law of `x_1` has odds `(1±εP_{-1})`, so `E_μ[x_1|x_{-1}]=εP_{-1}` and `Var_μ(f|x_{-1})=1-ε^2`. Given `x_{-j}` for any `j≠1`, `x_1` is fixed, so its conditional variance is `0`. Under the normalization (1.1) for singleton cubes in dimension `d=1` (`|X|=L`, `M=n^d=1`), `E^\mu(f)=Σ_{x∈Λ_L}E_μ Var(f|X_{-x})`; only the cube at site `1` contributes, so
\[
E^\mu_1(x_1)=1-\varepsilon^2,\qquad
\frac{E^\mu_1(x_1)}{\operatorname{Var}_\mu(x_1)}=1-\varepsilon^2.
\tag{3.1}
\]
(No `1/N` factor: the denominator is `M=1`, and there are `N` singleton cubes, only one of which has nonzero conditional variance for `f=x_1`.) Therefore `λ_1(μ_ε)≤1-ε²`, and
\[
\frac{\lambda_1(\mu_\varepsilon)}{a/b}\le\frac{1-\varepsilon^2}{(1-\varepsilon)/(1+\varepsilon)}=(1+\varepsilon)^2\to4.
\]
So any universal constant `C` valid in `λ_n≥C a/b` must satisfy `C≤4` (our theorem gives `C=1`, factor-4 room at most in this family). As `ε↑1`, `λ_1(μ_ε)→0` while `a/b→0`: the bound is qualitatively tight. At `ε=1`, `μ_1` is uniform on the even-parity subset `{∏x_i=1}` (density `w=2·1_{even}`, `a=0`); every singleton exterior determines `x_1`, so `E^\mu_1(x_1)=0<Var=1` and `λ_1=0`. For `N≥3` this finite non-Gaussian measure has covariance `I_N` (`m=M=1`), showing neither covariance bounds nor bounded-density arguments with `a=0` can prove a barrier; for `N=2` the covariance is degenerate (`x_1=x_2`) but `λ_1=0` still holds. Exact checks for `N=2` (and `N=3`) are in `checks.log` §2-§5.

### 3.2 Finite-volume Wilson bound (`PROVED`, exact arithmetic)
On `Λ_L^4`, write `S(U)=Σ_p(1-½ReTr U_p)`. There are `6L^4` plaquettes (6 per site) and each term lies in `[0,2]` (`½ReTr U_p∈[-1,1]`), so `0≤S≤12L^4`. Relative to product Haar `ν` on all links, `μ_{L,β}` has density `w=e^{-βS}/Z`, hence `ess sup w/ess inf w≤e^{β·12L^4}` and `a/b≥e^{-12βL^4}` (after normalizing `w` by `Z`, the endpoints shift but the ratio is unchanged; normalize `Eνw=1`). Theorem 2.1 gives
\[
\lambda_n(\mu_{L,\beta})\ \ge\ e^{-12\beta L^4}\qquad(1\le n\le L,\ \beta\ge0).
\tag{3.2}
\]
Along the UV wing (even `k≥12`, `β_k=k+2`, `L_k=2^{3k/2}`, `V_k=L_k^4=2^{6k}`, `n_k=2^k n_0`), the bound is `exp(-12(k+2)2^{6k})`, positive but `→0` super-exponentially. Thus (3.2) supplies an explicit finite-volume lower bound and no uniform asymptotic information; it is fully consistent with `(GC*_1)`/`(CD−)` remaining `OPEN`. It also explains why the bounded-density mechanism cannot close the UV-wing no-go: along the wing the Wilson density ratio explodes like `exp(12β_k V_k)`.

---

## 4. Campaign C21 shortest rigorous chain and surviving target

**Inherited starting point (`QUOTE`/`PROVED-CONDITIONAL` on v7 Cor. 166):** along the UV-wing sequence `β_k=k+2, b_k=2^k, L_{0,k}=2^{k/2}, L_k=b_kL_{0,k}, n_k=b_kn_0`, the straight-path coarse block law `μ^c_k` satisfies `BP(n_0,1/2)` (Cor. 166; arithmetic rechecked in `checks.log` §1 and earlier working reports). Consequences:

1. **Coarse-visible observables (report `PROVED-CONDITIONAL` on Cor. 166):** master bound
   `Var_{μ^c}(f)≤(2n_0^4)^{-1}Σ_y osc_y(f)^2`; hence bounded local observables averaged over subtori/cosets, `ℓ¹`-bounded shifted-coarse pullback combinations, and bounded Lipschitz functions thereof have `Var→0`. Averaged winding loops obey `Var≤8n_0²2^{-k}` (temporal), `≤8n_02^{-k/2}` (spatial) (earlier working reports), killing that variance-witness route. Fine/fibre necessity dichotomy: any BP witness with nonvanishing variance must be fibre-dominated or carry nonvanishing non-averaged coarse oscillation budget.
2. **Product measure (report/314, Lemma 1.1 here):** `λ_n=1` for every product measure, in particular `β=0` product Haar; no witness of any kind at `β=0`.
3. **Gaussian fields (earlier working reports `PROVED`):** `λ_n(μ)≥m/M` for every centered Gaussian with `mI⪯C⪯MI`, all `L²` observables and all chaoses; any Gaussian `(GC*_1)` witness needs condition number `M_k/m_k→∞` (as in free Maxwell `~L_k²`). Gaussianity and `m>0` are essential (parity/degenerate boundary).
4. **Bounded-density non-Gaussian measures (this slot, Theorem 2.1 `PROVED`):** `λ_n(μ)≥essinf w/esssup w` for every bounded-density tilt of any product measure; all nonlinear/oscillatory/fibre/random-environment observables within bounded density ratio are excluded. Boundary `a→0`: parity-tilt family has `λ_1→0` exactly.
5. **Finite-model counterexample/testbed (report):** 2D `Z2` `L=3, n=2` at `q=1/8` (β≈1.040) exhibits a frozen bounded gauge-invariant orbit witness with `E_2/Var<1/2` certified in pure integer arithmetic (not 4D SU(2) Wilson).
6. **Actual-Wilson status:** `(GC*_1)`, `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, `(SVG-W)` remain `OPEN`; full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on v7 Cor. 166 + Cor. 102/Theorem 64 + `(GC*_1)`/`(CD−)`. The barrier chain above exhausts all regular product/Gaussian/bounded-density classes, so a future actual-Wilson proof must use genuine unbounded non-Gaussian lattice-gauge structure and one of:
   - prove `(CD−_subexp-subseq-W)` for one fixed bounded local real gauge-invariant `O` (equivalently near-vacuum RP spectral weight `ν_k([1-δ_k,1])≥c_k/2` with `δ_k=O((log(1/c_k)+1)/d_k)`),
   - exhibit a bounded real gauge-invariant `f_k` outside all classes above with `E^\mu_{n_k}(f_k)/Var(f_k)→0`, or
   - prove `(SVG-W)` with a tracked divergent covariance condition number / unbounded non-Gaussian correction.
   All are `OPEN`.

**External credit (external context only, no proof input):** none of the report verified external items closes any C21 input; rStation #2/#10/#11 strong-coupling windows `β_W<1/8, <1/9, <9/56` lie `≳87×` below `β_k≥14`; Yi Yu Zenodo 25530047 is fixed-spacing SU(3) `β=6` plaquette bounds; lower-dimensional (3D QED3/SU(2), 2D LSI) and existence/Lean packages are comparators only. Credit and URLs follow `the working archive` §6-§7; no unlicensed material copied.

---

## 5. Files and checks (`checks.py` → `checks.log`)

Pure Python 3 stdlib, exact `Fraction` arithmetic for all finite-model assertions; float/Decimal only for the analytic UV-wing/action display. Sections:
- **A:** UV-wing legality (`c_G=11/(3π²)`, slope `1-(3/2)c_G log2`, `δ_k=β_k-c_G log L_k`, `L_0=2^{k/2}≤e^{2^k/(17k)}`, `β_12=14`, `n_k`, `L_k=2^{3k/2}`, `V_k=2^{6k}`); Wilson action bound exponent `12β_kV_k` and `exp(-12β_kV_k)∈(0,1)`; Cor. 166 legality for `n0=2,3` at `k=12`.
- **B:** Exact product-measure theorem check on `{±1}^2` with uniform `ν`: all 16 functions (evaluated on 4 states) have `E^ν_1(f)≥Var_ν(f)`, equality for single-site/basis functions; exact ANOVA check.
- **C:** Exact weighted-variance comparison Lemma 1.2 on rational 2-state/3-state distributions and on the 2-bit parity-tilt model.
- **D:** Theorem 2.1 PSD certificate on the `N=2` parity-tilt model at `ε=3/5` and `ε=9/10`: build exact `4×4` covariance `C_μ` and resampling operator `Q_μ=Σ_x(I-P_x)` on all functions on `{±1}^2`; restrict to a complement of constants and verify all principal minors of `Q_μ-cC_μ` (`c=a/b`) are nonnegative; verify `E_1(x_1)/Var=1-ε²`, exact ratio `(1+ε)²` over `a/b`.
- **E:** Parity boundary `ε=1` (`w=2·1_even` on `{±1}^2` and `{±1}^3`): covariance `I_N` exact, `E_1(x_1)=0`, `Var=1`, `λ_1=0`; exact enumeration of even-parity states.
- **F:** Sharpness constant: two-point one-coordinate weighted variance ratios and formula `λ_1(μ_ε)/(a/b)=(1+ε)²→4`; `N=2` parity-tilt `λ_1(μ_ε)≤1-ε²` and theorem lower bound `1-ε²≥(1-ε)/(1+ε)` for rational `ε∈{1/3,3/5,9/10,99/100}`.
- **G:** Random rational tilted 3-bit measure exhaustive check of Lemma 1.2 and Theorem 2.1 on several exact `Fraction` functions (finite sample of `f`, plus PSD check on full mean-zero space for `N=2`).

**Exact labels.** Theorem 2.1 and its proof, Lemma 1.2, finite-volume corollary (3.2), exact finite arithmetic (`checks.py` / `checks.log`: **102 PASS / 0 FAIL**): `PROVED`. Wilson UV-wing implication chain: `PROVED-CONDITIONAL` on quoted v7 Cor. 166/Cor. 102/Theorem 64. Parity tilt/boundary, Sharpness `C≤4`, 2D Z2 witness: `COUNTEREXAMPLE` / finite-model certificates. Actual 4D SU(2) Wilson `(GC*_1)/(CD−_poly-W)/(CD−_subexp-subseq-W)/(SVG-W)`: `OPEN`; Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
