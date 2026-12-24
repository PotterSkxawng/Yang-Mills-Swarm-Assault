# report (X3 Red-Team 3) - Campaign C21: UV-wing `(GC*)/(CD-poly-W)` fine/fibre witness or barrier

**Slot:** report (X3) · **Campaign C21** · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; citations from prior reports are quoted as data (`QUOTE`).

---

## 0. Verdict

1. **Audit of report: valid, no fatal erratum, but finite-N constant is not sharp.** The bounded-spectrum all-chaos Gaussian theorem `E_n(f) ≥ (m/M) Var(f)` of report is correct; all its isolated two-site values replicate exactly (including `H_2(X_0)H_2(X_1) → 78/53` at `ρ=1/2`). However `m/M` is **not** the exact finite-dimensional constant: for two sites `λ_1 = 1-|ρ| = m` (Theorem 2 below), strictly bigger than `m/M=(1-|ρ|)/(1+|ρ|)` for `ρ≠0`. Sharpness of `m/M` is only asymptotic `N→∞`; Proposition 3 shows it remains sharp even for mesoscopic cubes whose coordinate fraction `m/N→0`.

2. **New Theorem 1 (`PROVED`): bounded-density transfer of the all-chaos barrier, beyond Gaussianity.** If `0<a≤dμ/dμ_0≤b<∞` and `μ_0` has resampling constant `λ_n(μ_0)≥λ_0`, then `λ_n(μ) ≥ (a/b)λ_0` for every `f∈L²`, cubical or arbitrary coordinate-resampling family. Consequences: every bounded log-density perturbation of a bounded-spectrum Gaussian has `λ_n ≥ (a/b)(m/M)`; every bounded-density perturbation of a product law has `λ_n ≥ a/b`. Thus report's Gaussianity assumption can be replaced by bounded density ratio; Gaussianity itself is not needed.

3. **New Theorem 2 (`PROVED`): exact finite-site all-chaos optimum.** For centered bivariate Gaussian `(X_0,X_1)` with `Var=1`, correlation `ρ` (`|ρ|<1`), and singleton cubes `n=1`,
   \[
   \inf_{0\ne f\in L^2(\mu)} \frac{E_1(f)}{\operatorname{Var}(f)} = 1-|\rho| = m,
   \]
   attained by `X_0+\operatorname{sgn}(\rho)X_1`. Proof via principal angles between `L²(X_0)` and `L²(X_1)` and Gebelein's maximal correlation `|ρ|` (elementary Hermite proof). This confirms report's `m/M` is a dimension-uniform, not finite-N, sharp constant.

4. **New Proposition 3 (`PROVED`): sharpness of `m/M` survives vanishing-fraction cubes.** For `C=I_N+εuu^T`, `u_i=1/√N`, and any anchored cube family of `m` coordinates, the linear statistic `X_u` has exact Rayleigh quotient
   \[
   \frac{E_n(X_u)}{\operatorname{Var}(X_u)}
   =\frac{1}{(1+\varepsilon)(1-\frac{\varepsilon}{1+\varepsilon}\frac{m}{N})},
   \]
   which equals `m/M=1/(1+ε)` in the limit `N→∞`, `m/N→0`, and equals `1` when `m=N`. Hence report's constant cannot be improved by restricting to mesoscopic but non-microscopic cubes.

5. **New Theorem 4 (`PROVED` boundary counterexample, not Wilson): smooth full-support non-Gaussian law with exact covariance `I` and `λ_1→0`.** For `N≥2`, let `μ_{N,ε}(dx)∝exp(-(|x|²-N)²/(2ε²))dx` on `R^N`. It is `C^∞` and strictly positive, rotationally invariant with `Cov=σ_ε² I_N`, `σ_ε→1`; after rescaling `Y=X/σ_ε`, `Cov(Y)=I_N`. Yet `f(Y)=Y_1²` has `Var→2(N-1)/(N+2)>0` and `E_1(f)/Var(f) ≤ O_N(ε)→0`. Thus report's conclusion fails for smooth positive densities, all symmetries, and bounded second moments; the law is non-log-concave and evades Theorem 1 only through `inf dμ/dγ=0` (density ratio to standard Gaussian `→0`).

6. **Actual 4D SU(2) Wilson status is unchanged: `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`.** No Wilson theorem or Wilson counterexample is obtained here. The full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on the quoted v7 Cor. 166/102 and `(GC*)`/`(CD−)` (report caveats unchanged). The report E4 ratio-witness loophole remains logically `OPEN` for Wilson averaged loops, but Theorem 2.1/report now closes it for every bounded-spectrum Gaussian surrogate (no tiny-variance function can have small ratio there).

---

## 1. Audit of report (no fatal error; exact finite-N clarification)

Read-only inputs: `working archive/report/REPORT.md`, `checks.py`; report/311/313/314/316/317/318; `GC_STAR_PROOF.md`, `CD_POLY_PROOF.md`. The proof of report Theorem 2.1 is sound: on first chaos `Q_n=n^{-4}Σ_x(I-P_x)` has `P_x` orthogonal projection with `K_x=(A_{V_xV_x})^{-1}⪰mI`, giving `⟨h,Q_nh⟩≥(m/M)||h||²`; the symmetric tensor bound `P^{⊗d}≤P⊗I^{⊗(d-1)}` and reduced-density-matrix averaging give the same lower bound on every `d`-th Wiener chaos; conditional expectation preserves chaos and orthogonal chaos components give the sum. The constant is sharp as a dimension-uniform constant via report's rank-one family (`N→∞`).

Exact `Fraction` replication at `ρ=1/2` (`checks.log` §0-§1, §5):
`X_0=3/4`, `X_0+X_1=1/2`, `X_0-X_1=3/2`, `:X_0X_1:=6/5`, `H_2(X_0)=15/16`, `H_2(X_0)H_2(X_1)=78/53`, `(X_0+X_1)^4=511/512`; all `≥1-|ρ|=1/2`, with equality only at the linear sign-matched combination `X_0+X_1`. Rank-one overlap-`3/5` Sym² check `17/25≤4/5` passes. Parity and degenerate-Gaussian boundary examples replicate.

**Clarification (not an erratum):** report §2.3(iii) reports `X_0+X_1` ratio `1/2` and bound `m/M=1/3`; the exact all-chaos optimum at `N=2` is `1-|ρ|=1/2=m`, so the theorem is strict at finite `N` unless `ρ=0`.

---

## 2. Theorem 1 - bounded-density comparison (`PROVED`)

Let `μ_0,μ` be probability measures on the same finite product config space with `w=dμ/dμ_0` satisfying `0<a≤w≤b<∞`. For cube side `n` (or any finite coordinate-resampling family normalized as in report), define `λ_n(ν):=inf_{Var_ν(f)>0} E_n^ν(f)/Var_ν(f)`.

**Theorem 1.** `λ_n(μ) ≥ (a/b) λ_n(μ_0)` for all real `f∈L²(μ)`.

*Proof.* For each anchor `x` let `F_{V_x^c}` be the outside sigma-field. By conditional-expectation minimality in `L²(μ)`,
\[
E_\mu[(f-g)^2]\ge a E_{\mu_0}[(f-g)^2]\qquad(g\in L^2(F_{V_x^c},μ))
\]
and taking the infimum over `g` gives `E_μ Var_μ(f|F_{V_x^c}) ≥ a E_{μ_0} Var_{μ_0}(f|F_{V_x^c}) =a E_{\mu_0} Var_{\mu_0}(f|F_{V_x^c})` (the infimum is attained by the `μ_0`-conditional expectation, which is `F`-measurable and independent of the reference measure). Averaging over `x`: `E_n^μ(f) ≥ a E_n^{μ_0}(f) ≥ aλ_n(μ_0)Var_{μ_0}(f)`. Also
\[
\operatorname{Var}_\mu(f)\le E_\mu[(f-E_{\mu_0}f)^2]\le b\,\operatorname{Var}_{\mu_0}(f).
\]
Divide. If `Var_μ(f)>0`, then `f` is nonconstant and `Var_μ0(f)>0` (since `w≥a>0`). ∎

**Corollaries.** (i) If `μ_0` is centered Gaussian with `mI⪯C⪯MI`, report gives `λ_n(μ_0)≥m/M`, hence `λ_n(μ)≥(a/b)(m/M)` for every μ with bounded density ratio to `μ_0` - no Gaussianity of μ. (ii) If `μ_0` is any product measure, `λ_n(μ_0)=1` (report Theorem A1), hence `λ_n(μ)≥a/b` for every bounded-density perturbation of a product law. (iii) The bound is effective for **all** real `L²` functions (hence gauge-invariant bounded observables); the proof does not use linearity, chaos degree, locality or translation invariance. (iv) `a>0` cannot be dropped: Theorem 4 has `a=0` and `λ_1=0`.

Exact finite checks (`checks.log` §3): on the 3-bit cube with `w=1+½(-1)^{x_1+x_2+x_3}∈{½,3/2}`, the exact quadratic inequalities `E_μ(f)≥aE_{μ0}(f)` and `Var_μ(f)≤bVar_{μ0}(f)` hold on all 7 Walsh characters; on a 2-bit parity-biased model exact ratios obey the `(a/b)` bound on rational tests.

---

## 3. Theorem 2 - exact two-site all-chaos constant (`PROVED`)

Let `(X_0,X_1)` be centered jointly Gaussian, `Var X_i=1`, `Corr=ρ` with `|ρ|<1`, and let `n=1` singleton cubes on two coordinates, so `E_1(f)=E Var(f|X_1)+E Var(f|X_0)` (sum over two anchors; report normalization).

**Theorem 2.** `inf_{0≠f∈L²(μ)} E_1(f)/Var(f)=1-|ρ|=m`.

*Proof.* For centered `f`, put `P_0 f=E[f|X_1]` (orthogonal projection onto `H_1=L²_0(X_1)`), `P_1 f=E[f|X_0]` (onto `H_0=L²_0(X_0)`). Then
\[
E_1(f)=\|(I-P_0)f\|^2+\|(I-P_1)f\|^2
     =2\|f\|^2-\langle f,(P_0+P_1)f\rangle .
\]
Since `P_0,P_1` are orthogonal projections, `P_0+P_1` on `H_0+H_1` has norm `1+cos θ_max` where `θ_max` is the smallest principal angle between `H_0` and `H_1`; on `(H_0+H_1)^\perp` it is `0`. The cosine of `θ_max` is the maximal correlation `sup_{f∈H_0,g∈H_1}|E fg|/(\|f\|\|g\|)`. For jointly Gaussian `(X_0,X_1)`, expanding in Hermite polynomials gives `E[He_k(X_0)He_l(X_1)]=δ_{kl}k!ρ^k`, so `|E fg|≤|ρ|\|f\|\|g\|` (since `|ρ|^k≤|ρ|` for `k≥1`), with equality for linear `f=X_0,g=sign(ρ)X_1`. Hence `‖P_0+P_1‖≤1+|ρ|` and `E_1(f)≥(1-|ρ|)\|f\|²`. Equality is achieved by `f=X_0+sign(ρ)X_1` (verified exactly at `ρ=0,±1/2,4/5,-3/5` in `checks.log` §1). ∎

**Audit consequence.** Since `m=1-|ρ|` and `M=1+|ρ|`, the exact finite-N constant `m` exceeds report's `m/M` by factor `M`. Only as `N→∞` does `m/M` become sharp.

---

## 4. Proposition 3 - sharpness of `m/M` for mesoscopic cubes (`PROVED`)

Let `N≥1`, `C=I_N+εuu^T` with `ε>0`, `u_i=1/√N` (`m=1`, `M=1+ε`, `m/M=1/(1+ε)`). Let `V_x` be any `N`-anchor family of cubes each containing `m` coordinates (uniform torus translates; `1≤m≤N`), and let `X_u=Σ_i u_iX_i`.

**Proposition 3.** With `c=ε/(1+ε)` and `A=C^{-1}=I_N-cuu^T`, each principal block `A_{VV}=I_m-c u_Vu_V^T` has inverse `K_V=I_m+[c/(1-cm/N)]u_Vu_V^T`; hence
\[
\frac{E_n(X_u)}{\operatorname{Var}(X_u)}
 =\frac{1}{(1+\varepsilon)(1-c\,m/N)}.
\]
In particular (i) `=1` at `m=N`; (ii) for any sequence `N→∞`, `m/N→0`, the ratio tends to `1/(1+ε)=m/M`; (iii) for `0<m<N` it is strictly larger than `m/M`.

*Proof.* Each anchor cube has `u_V^Tu_V=m/N`; `a_V^TK_Va_V=(m/N)/(1-cm/N)`; there are `N` anchors and `E_n=(1/m)Σ_x`, giving `N(m/N)/(m(1-cm/N))=1/(1-cm/N)`; divide by `Var(X_u)=u^TCu=1+ε`. ∎

Exact rational `4×4` covariance inversions at `N=4`, `m=1,2,4`, `ε=1,1/2` match the formula (`4/7,2/3,1` and `8/11,4/5,1`); tables at `N=16,64,256` verify convergence to `1/2` (`checks.log` §2). Thus report's `m/M` is not an artifact of singleton cubes: it remains dimension-uniformly sharp even when `n^d/N→0` slowly.

---

## 5. Theorem 4 - smooth full-support non-Gaussian boundary (`PROVED`, not Wilson)

For `N≥2` and `ε∈(0,1]`, define on `R^N`
\[
d\mu_{N,\varepsilon}(x)=\frac1{Z_{N,\varepsilon}}\exp\!\Big(-\frac{(|x|^2-N)^2}{2\varepsilon^2}\Big)\,dx ,
\qquad
\sigma_\varepsilon^2:=E_{\mu_{N,\varepsilon}}[X_1^2],\quad Y=X/\sigma_\varepsilon .
\]
Rotational symmetry gives `E X_i=0`, `E X_iX_j=0` (`i≠j`), `E X_i²=σ_ε²`, so `Cov(Y)=I_N` exactly. By a 1D Laplace/radial integral in `s=|x|²`, `σ_ε²→1` and `E_\mu[X_1^4]=3E[s²]/[N(N+2)]→3N/(N+2)` as `ε→0`.

**Lemma 5.1.** Let `X_1` have density `∝exp(-(x²-c)²/(2ε²))` on `R` (`c∈R`). Then `Var(X_1²)≤Cε` for an absolute constant `C` (uniform in `c`). *Sketch:* in `v=|x|≥0` the density is `∝exp(-(v²-c)²/(2ε²))`; for `c≥√ε` the peak at `v=√c` has width `O(ε/√c)`, giving `Var(v²)=O(ε²)`; for `c≤-√ε` the boundary peak at `v=0` has width `O(ε/√|c|)`, giving `Var(v²)=O(ε²/|c|)≤O(ε)`; for `|c|≤√ε`, `v=O(√ε)` and `Var(v²)=O(ε²)`. Splitting at `|c|=√ε` and Gaussian-tail bounds gives a uniform constant. Exact deterministic quadrature at `ε=0.1,0.02` gives `max_c Var(X_1²|c)/ε≤0.11`.

**Theorem 4.** For fixed `N≥2`, with `f(Y)=Y_1²` (or centered `Y_1²-EY_1²`),
\[
\operatorname{Var}_{\mu}(f)\longrightarrow \frac{2(N-1)}{N+2}>0,
\qquad
\frac{E_1^\mu(f)}{\operatorname{Var}_\mu(f)}
\le \frac{\sigma_\varepsilon^{-4} E_\mu[\operatorname{Var}(X_1^2\mid X_{-1})]}{\operatorname{Var}_\mu(f/\sigma_\varepsilon^2)}
\longrightarrow 0\quad(\varepsilon\to0).
\]
Conditioning on `X_{-1}=y`, `X_1²` has the density of Lemma 5.1 with `c=N-Σ_{j≥2}y_j²`; by Lemma 5.1 the numerator is `≤Cε`; at all singleton cubes `x≠1`, `f(Y)=Y_1²` is measurable w.r.t. the outside coordinates (conditional variance `0`). Hence `λ_1(μ)→0` while `Cov(Y)=I_N`.

**Properties.** `μ` has `C∞` strictly positive density on all `R^N`; it is exchangeable and rotationally invariant; `Cov(Y)=I_N`; nevertheless no all-chaos resampling-Poincaré lower bound holds. It is **not log-concave**: for `r=|x|<√N`, the tangential Hessian of `V(x)=(|x|²-N)²/(2ε²)` is `V'(r)/r=2(r²-N)/ε²<0`. It escapes Theorem 1 because the density ratio to standard Gaussian `w(x)=Z^{-1}exp(-(|x|²-N)²/(2ε²)+|x|²/2)` has minimum/maximum ratio `≈exp(-N²/(2ε²)-N/2+O(ε²))→0`, i.e. `a=0`. Numerical checks (`checks.log` §4): `σ_ε²→1` and `Var(Y_1²)→2(N-1)/(N+2)` at `N=3,4`, `ε=0.5,0.1,0.03`; conditional variance quadrature; non-log-concavity Hessian negative.

This strictly strengthens report §2.3(iv) (which used finite-support parity): failure is not an artifact of zero density or atomic support. It also shows that a Wilson barrier proof cannot rely on covariance/positivity/smoothness alone; log-concavity/curvature/holonomy structure or a positive density-ratio lower bound is essential.

---

## 6. Red-team consequences and consumer bridge

1. **For `(SVG-W)` / Gaussian comparison routes.** A uniform comparison of Wilson to a bounded-spectrum Gaussian with bounded density ratio `a/b>0` would yield `λ_{n_k}≥(a/b)(m/M)>0`, which proves BP along the sequence and **prevents** `(GC*_1)`, not proves it. Any Gaussian step toward `(GC*_1)` must either have `m_k/M_k→0` (free-Maxwell scaling `L_k^{-2}`) or density ratio degenerating `a/b→0`. This sharpens report §5.2.

2. **For E4 ratio-witness loophole.** report Theorem 2.1 holds for every `f∈L²`, including tiny-variance observables; it gives a ratio lower bound, not merely a variance upper bound. Therefore in any bounded-spectrum Gaussian surrogate of the averaged loops, a small-variance averaged loop still has `E'_n/Var ≥m/M>0`: E4 cannot be realized there. For actual Wilson the E4 question remains `OPEN`; a Wilson realization would require genuine non-Gaussianity beyond both the Gaussian and bounded-density classes (Theorem 4 shows the qualitative possibility, not a Wilson measure).

3. **For fine/fibre witness searches.** Theorem 4 shows bounded spectrum is insufficient without Gaussianity or bounded-density control; it does not produce a gauge-invariant Wilson witness (the thin-shell law is non-gauge and has no SU(2) structure). Conversely, Theorem 1 shows that bounded log-density perturbations of bounded-spectrum Gaussians/product laws are rigorously dead at all chaos. Combined with earlier working reports barriers, any actual-Wilson `(GC*)` witness must be non-Gaussian with unbounded relative density or divergent covariance condition number (or exploit a non-Gaussian holonomy mechanism not covered by these classes).

4. **For `(CD-poly-W)`.** Nothing here proves or refutes a Wilson covariance lower bound. The free-Maxwell `r^{-8}` benchmark and report Theorem-64 comparison remain the only quantitative route; near-vacuum RP spectral weight `ν_k([1-δ_k,1])≥c_k/2`, `δ_k=O(k/d_k)`, is still missing for Wilson.

---

## 7. Status table

| Statement | Label / status | Basis / scope |
|---|---|---|
| report all-chaos Gaussian barrier proof and isolated two-site values (`78/53`, etc.) | `PROVED` / exact `Fraction` audit | §1; `checks.log` §0-§1, §5; no fatal erratum |
| Bounded-density transfer `λ_n(μ)≥(a/b)λ_n(μ_0)`; Gaussian/product corollaries | **`PROVED`** (new) | §2; exact finite checks `checks.log` §3 |
| Exact two-site all-chaos optimum `λ_1=1-|ρ|=m`, attained by `X_0+sgn(ρ)X_1`; `m/M` non-sharp at finite `N` | **`PROVED`** (new) | §3; `checks.log` §1 |
| Rank-one sharpness formula for mesoscopic cubes `m/N→0` | **`PROVED`** (new) | §4; exact `4×4` inversions `checks.log` §2 |
| Smooth full-support thin-shell `C∞` law with `Cov(Y)=I`, `λ_1→0`; non-log-concave | **`PROVED`** boundary `COUNTEREXAMPLE` (not Wilson) | §5; deterministic quadrature `checks.log` §4 |
| report "sharpness as dimension-uniform constant" | confirmed, extended to vanishing-fraction cubes | §4 |
| E4 ratio-witness loophole | closed in bounded-spectrum Gaussian class; `OPEN` for actual Wilson | §6.2 |
| Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` | **`OPEN`** | no Wilson theorem/counterexample here |
| Full-range `(H2)_diag` false for actual Wilson | `PROVED-CONDITIONAL` on quoted v7 Cor. 166/102 and `(GC*)`/`(CD−)` | unchanged; no a breakthrough claim |
| Clay problem | `OPEN` | unchanged |

---

## 8. Files and reproducibility

- `working archive/report/REPORT.md` - this report (`--theme principal` public candidate via `release-process/submit_public.py --wave report --slot report`; `public repository` untouched).
- `working archive/report/checks.py` - pure Python 3 stdlib deterministic checks: exact two-site Gaussian polynomial moments and ratios (`Fraction`); two-site all-chaos theorem values; exact rank-one `4×4` rational inversions/formula and `N=16,64,256` sharpness; exact bounded-density finite tests; radial/conditional deterministic Simpson quadrature for thin shell; report boundary replications.
- `working archive/report/checks.log` - captured output, **88 PASS / 0 FAIL**, exit `0`.

Reproduce: `cd working archive/report && python3 checks.py > checks.log 2>&1; echo $?` (expected `0`). All writes confined to `working archive/report/`; no extra workers, no home-directory scans, no shared-file edits, no `public repository` edits; prior reports treated as read-only data.

**Exact labels.** Theorems 1, 2, Proposition 3, Lemma 5.1/Theorem 4, the report proof audit, and all exact `Fraction`/finite checks: `PROVED` (Theorem 4 is a finite-dimensional non-Gaussian boundary counterexample, not a 4D SU(2) Wilson statement). Numerical quadrature/tables: `NUMERICAL` supporting the proved asymptotics. Actual 4D SU(2) Wilson UV-wing targets `(GC*_1)/(CD-poly-W)/(SVG-W)`: `OPEN`. Full-range `(H2)_diag` refutation: `PROVED-CONDITIONAL`. Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
