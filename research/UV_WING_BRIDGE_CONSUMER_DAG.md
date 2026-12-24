# earlier report - Bridge/Consumer 1 (C16): exact C16 → Wall-I/Wall-II/existence consumer DAG, constants, and missing hypotheses

## Integrator card

- **Exact claims / labels.**
  1. **Barrier map (accepted C16 seed theorems, restated with exact scope).** Gaussian all-chaos resampling-Poincaré barrier `E_n(f) ≥ (m/M) Var(f)` for `mI⪯C⪯MI` (**PROVED**, Gaussian class only); bounded-density barrier `E_n(f) ≥ (a/b) Var(f)` for `0<a≤dμ/dν≤b` (**PROVED**, bounded-density product class); composition `(m/M)(a/b)` (**PROVED**, bounded-density Gaussian-tilt class); sharpness and boundary counterexamples (parity, degenerate Gaussian, smooth isotropic full-support non-Gaussian family) (**PROVED** algebra / **COUNTEREXAMPLE** abstract models only); random-environment Wilson mixture witness `λ_{n_k}≤64n_0^4 Δ^{-2}2^{-2k}→0` (**PROVED** mixture class / **COUNTEREXAMPLE** to abstract RP + gauge-invariant + Wilson-fiber barrier; not a fixed-coupling Wilson witness).
  2. **Bridge B1 - Wall-II endpoint constant and conditional no-go** (**PROVED-CONDITIONAL** on quoted Cor. 166/102/Theorem 64 and full-range `(H2)_diag` with constants `(C_A,Γ)`): `λ_{n_k}(μ_k) ≥ ϖ := min(1/2,1/C_A)/Γ > 0` for all even `k≥12`; hence `(GC*_1)` and `(CD-subexp-subseq-W)` are incompatible with full-range `(H2)_diag`; sample consumer constants `K_1=1/4`, `logΓ≤7/12`, `Γ≤1.792002`, `ϖ≥0.279017`.
  3. **Bridge B2 - coarse-visibility master bound and fine/fibre necessity mapped to consumers** (**PROVED-CONDITIONAL** on quoted Cor. 166): `Var_{μ^c}(f) ≤ (2n_0^4)^{-1}Σ_x osc_x(f)^2`; averaged local `d'`-subtorus observables satisfy `Var≤2M^2(n_0/L_0)^{d'}`; winding-loop constants `8n_0^2 2^{-k}`, `8n_0 2^{-k/2}`; every BP-failing witness with nonvanishing variance is either asymptotically pure fine/fibre or has nonvanishing coarse oscillation budget.
  4. **Bridge B3 - comparison budget and `(SVG-W)` consumer threshold** (**PROVED** for model classes; actual-Wilson edge **OPEN**): any Gaussian/bounded-density comparison proving `λ_{n_k}→0` must send `(m_k/M_k)(a_k/b_k)→0` (equivalently `κ_k R_k→∞` with `κ=M/m`, `R=b/a`), and any covariance-only statement `λ_n(μ)≥Φ(Cov μ)` with `Φ(I)>0` is false (**COUNTEREXAMPLE** parity and smooth isotropic families).
  5. **Bridge B4 - Wall-I (`E`/FVC) and constructive existence edges** (**line-locked source verdict**): no C16→`E` arrow and no C16→existence arrow exists in the audited DAG; C16 constants do not enter `2/137`, FVC, L10, `(O4c)`, `(I1)/(I2)`, or OS inputs.
  6. **Ledger item moved:** **C16-L8** (Bridge to C05/C06/C08/E) from `OPEN` to **bridge map delivered, `PROVED-CONDITIONAL` on quoted inputs; actual-Wilson edges `OPEN`** (Chief owns ledger write). Cross-links C16-L1/L2/L3/L4/L5/L7.
- **Scope:** actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)_diag`, `E`, and Clay remain **OPEN**; only the explicit conditional no-go and model-class theorems are proved. No toy/finite/Gaussian result is presented as an actual-Wilson proof.
- **Constants:** `m/M`; `a/b`; `(m/M)(a/b)`; `ϖ=min(1/2,1/C_A)/Γ`; `K_1=a_0K_W/8`; sample `logΓ≤7/12`, `Γ≤1.792002`, `ϖ≥0.279017`; coarse master `(2n_0^4)^{-1}`; local averaged `2M^2(n_0/L_0)^{d'}`; winding `8n_0^2 2^{-k}`, `8n_0 2^{-k/2}`; smooth family `(3ε^2+ε^4)/(1+ε^2)`; Wilson mixture `64n_0^4Δ^{-2}2^{-2k}`; global Wilson-vs-product-Haar density ratio `e^{-12βL^4}`; `δ_k=2+(1-11\log2/(2π^2))k`, slope `0.613732289750...`.
- **Files:** `the working archive/earlier report/REPORT.md`, `the working archive/earlier report/checks.py` → `the working archive/earlier report/checks.log` (pure Python 3 stdlib, exact `Fraction`/70-digit `Decimal`; **91 PASS / 0 FAIL**, exit 0), `the working archive/earlier report/CLAIM.md`.
- **One-line public summary:** Exact bridge map from the UV-wing Gaussian/bounded-density resampling barriers to the Wall-I/Wall-II/existence consumers, with every propagated constant and missing Wilson hypothesis named.
- **Opening exploited:** earlier report §0-2; earlier report Thm 2.1, §§2.3, 3, 5; earlier report Thm 1.1, §1.4; earlier report Thm; earlier report Thm 1, §4; earlier report §2; `research/UV_H2_NOGO.md` §1; `research/CD_POLY_PROOF.md` §0-1; `research/MASTER_IMPLICATION_GRAPH.md` §§0-1; earlier report §2/§5; earlier report §0.
- **Ledger item moved:** `C16-L8` (bridge to C05/C06/C08/E), with named downstream transfers to C16-L1/L2/L3/L4/L5/L7.

---

## 0. Pinned objects and exact quantifiers

Work on the 4D torus `Λ_L=(Z/LZ)^4`, SU(2) Wilson measure `μ_L,β` with action `S(U)=Σ_p(1−½ReTr U_p)`, `β_W=4/g²`. For even `k≥12` and fixed `n_0≥2` (certified at `n_0=2`):

\[
\beta_k=k+2,\quad b_k=2^k,\quad L_{0,k}=2^{k/2},\quad L_k=b_kL_{0,k}=2^{3k/2},\quad n_k=b_kn_0,\quad d_k:=\lfloor\sqrt{n_kL_k}\rfloor .
\tag{0.1}
\]

With `c_G=11/(3π²)`, `log L_k=(3k/2)log2`, so exactly

\[
\delta_k:=\beta_k-c_G\log L_k
=2+k\Bigl(1-\frac{11\log2}{2π^2}\Bigr)
=2+0.613732289750\ldots\,k\to+\infty .
\tag{0.2}
\]

For a measure `μ` on `Λ_L`, cube side `n`, and `P_xf=E_μ[f|F_{V_x^c}]`, define the resampling Dirichlet form and bottom of spectrum (earlier report Lemma O / `research/UV_H2_NOGO.md` §1.2):

\[
E_n^\mu(f):=\frac1{n^4}\sum_{x\in\Lambda_L}\mathbb E_μ\bigl[\operatorname{Var}_μ(f\mid \mathcal F_{V_x^c})\bigr],
\qquad
λ_n(μ):=\inf_{f\ {\rm bounded\ gi},\,\operatorname{Var}_μ(f)>0}\frac{E_n^\mu(f)}{\operatorname{Var}_μ(f)} .
\tag{0.3}
\]

`BP_μ(n,ϖ)` is `E_n^μ(f) ≥ ϖ Var_μ(f)` for every real gauge-invariant `f`; equivalently `λ_n(μ)≥ϖ`. Quoted Lemma 1.1 gives `(GC*_1) ⇔ λ_{n_k}(μ_k)→0 ⇔ (BP-fail_1)`.

Quoted consumer targets:
- `(CD-poly-W)` / `(CD-subexp-subseq-W)`: a fixed bounded local real gauge-invariant `O`, an infinite even subsequence `k_m`, distances `r_m` with `3n_{k_m}-2≤r_m≤L_{k_m}/4`, `r_m/n_{k_m}→∞`, `|Cov_{μ_{k_m}}(O_0,O_{r_m e_0})|≥c_m>0`, and `log(1/c_m)+log(1+r_m)=o(r_m/n_{k_m})` (polynomial `c_m=c_0k^{-A}r^{-B}` is the stronger `(CD-poly-W)`).
- `(SVG-W)`: uniform small-volume weak-coupling Gaussian comparison / gauge-invariant low-momentum two-point theorem (currently `PROOF SKETCH WITH GAPS`, `OPEN` for Wilson).
- `(H2)_diag`: split inequalities `S(n_j,n_{j-1};C_{A,j},C_{B,j})` for all `j=1,…,k` with uniform `C_{A,j}≤C_A<∞` and `∏_{i=j}^k C_{B,i}≤Γ`.

All quoted v7 inputs (Cor. 166/102/Theorem 64) are used with their exact hypotheses; no re-proof is claimed.

---

## 1. Bridge B1 - Wall-II endpoint constant and conditional no-go

**Theorem B1 (`PROVED-CONDITIONAL` on quoted Cor. 166, Cor. 102 and full-range `(H2)_diag`).** Let `μ_k` be the SU(2) Wilson law on `Λ_{L_k}` at `β_k=k+2` and `n_k=2^kn_0`, even `k≥12`. Assume full-range `(H2)_diag` with constants `C_A<∞`, `Γ≥1` and quoted Cor. 166/102. Then for every even `k≥12`,

\[
\boxed{\ \lambda_{n_k}(\mu_k)\ \ge\ \varpi:=\frac{\min(1/2,\,1/C_A)}{\Gamma}>0\ }
\tag{1.1}
\]

(all real gauge-invariant `f`; equivalently `E_{n_k}^{\mu_k}(f)≥ϖ Var_{\mu_k}(f)`). Consequently:

1. **No `(GC*_1)` witness:** any family with `E_{n_k}(f_k)/Var(f_k)→0` contradicts (1.1); in particular any witness must eventually satisfy ratio `<ϖ` at every even `k≥K(ϖ)`.
2. **No `(CD-subexp-subseq-W)`:** by Theorem 64, `BP_μ(n,ϖ)` gives `|Cov_μ(f,g)|≤C(1+r)e^{-c_ϖ r/n}` for supports at distance `r≥3n-2`. Along the subsequence `k_m`, `log(1/c_m)+log(1+r_m)=o(r_m/n_{k_m})` beats this upper bound for every fixed `ϖ>0` whenever `c_ϖ>0`, so `BP_{μ_{k_m}}(n_{k_m},ϖ)` fails for all large `m`, contradicting (1.1). Thus `(CD-subexp-subseq-W)` (and hence `(CD-poly-W)`) implies the negation of full-range `(H2)_diag`.
3. **Exact constant chain:** at each rung `j`, Cor. 102 gives `C_{A,j}≤C_A`, `∏ C_{B,i}≤Γ`; initial `H1` is `ϖ_0=1/2` from Cor. 166; therefore `ϖ=min(1/2,1/C_A)/Γ` and no other constant appears. The repaired continuum gap constant, if Theorem A′/B2 is also used, is `m_*^{imp}=ϖ/(16e^2ℓ)` (`ℓ=n_0a_0`), with the same missing Def.-44 diagonal limit and regularity inputs.

*Proof.* Sequence legality (`2n_0+4≤L_{0,k}`, `L_{0,k}` even, `L_{0,k}≤e^{2^k/(17k)}`, `0≤β_k≤k+2`) is verified for all even `12≤k≤60` in `checks.py` §A (exact rational upper bound on `log2`). Hence quoted Cor. 166 supplies `BP_{μ^c}(n_0,1/2)` on the coarsest block law. Quoted Cor. 102 composes `(H1)` with the split inequalities of `(H2)_diag` to give `BP_{μ_k}(n_k,ϖ)` with `ϖ=min(1/2,1/C_A)/Γ>0`. By definition `BP_μ(n,ϖ) ⇔ λ_n(μ)≥ϖ`, proving (1.1). Item 1 is immediate from `ϖ>0`. Item 2 uses Theorem 64 with `r_m≥3n_{k_m}-2` and `n=n_{k_m}`: for fixed `ϖ>0`, the hypothesis `log(1/c_m)+log(1+r_m)=o(r_m/n_{k_m})` makes the lower bound `c_m` larger than the right-hand side eventually, contradiction. ∎

**Sample certified constants (earlier report sample, recomputed independently in `checks.py` §D).** Take `n_0=2`, `a:=α_{SDPI}≤u−m` with `u=2,m=1` (`r=2`), `K_0=0`, `a_0=α_D≤2`, `K_W=1`. Then `K_1=a_0K_W/8=1/4≤K_1^*=n_0(1-a)^2/[4(1+a)]=1/2`, `K_∞=K_0+rK_1=1/2`,

\[
\log\Gamma\le \frac{2K_\infty}{n_0}+\frac{8rK_1^2}{3n_0^2}=\frac{7}{12},\qquad
\Gamma\le e^{7/12}\le 1.792002,\qquad
\varpi\ge \tfrac12 e^{-7/12}=0.279017\ldots>0 .
\tag{1.2}
\]

These are the exact constants a C05/C06/C07 consumer must plug into Wall-II; the missing actual-Wilson hypotheses are `(F)` uniform `α_{D,j}≤a_0`, `(W)` uniform weighted coherence `W_j≤K_W`, `(S)` SDPI coarse margin `α_{SDPI,j}≤u−m`, `(B)` relative coarse excess `β_{0,j}≤1+K_0/n_{j-1}`, and the quoted Cor. 102/Theorem A′ inputs. None is proved for actual Wilson.

---

## 2. Bridge B2 - coarse-visibility barrier, exact constants, and fine/fibre necessity

Under quoted Cor. 166, `BP_{μ^c}(n_0,1/2)` on the coarsest block law gives, for every bounded coarse gauge-invariant `f` (earlier report Theorem A (2.1)):

\[
\operatorname{Var}_{μ^c}(f)\ \le\ \frac{1}{2n_0^4}\sum_{x\in\Lambda_{L_0}}\operatorname{osc}_x(f)^2,
\qquad \operatorname{osc}_x(f):=\sup\{|f(U)-f(U')|:U,U'\text{ agree outside coarse cube }V_x\}.
\tag{2.1}
\]

**Consumer corollaries (`PROVED-CONDITIONAL` on Cor. 166; exact constants checked in `checks.py` §F).**
- For any bounded coarse gauge-invariant `Φ` with `|Φ|≤M` and average `Φbar_{d'}` over a `d'`-dimensional coordinate subtorus (`d'=1,2,3,4`), or any bounded-density weight `0≤w_s≤C/L_0^{d'}` with `Σw_s=1`,
  \[
  \operatorname{Var}_{μ^c}(\bar\Phi_{d'})\le 2M^2\Bigl(\frac{n_0}{L_0}\Bigr)^{d'}=2M^2\Bigl(\frac{n_0}{2^{k/2}}\Bigr)^{d'}\to0 .
  \tag{2.2}
  \]
  This includes the temporal/spatial averaged winding loops: `Var(\bar W_{0,k})≤8n_0^2 2^{-k}`, `Var(\bar W_{1,k})≤8n_0 2^{-k/2}` (`d'=3` fixed-time spatial, `d'=4` temporal-volume average).
- Every bounded Lipschitz `Φ` of finitely many such averages has vanishing variance (oscillation budget bound).

**Fine/fibre necessity dichotomy (earlier report §2.3, restated as consumer interface).** Let `Qf:=E_μ[f|c_k]`, `f=Qf+h`, `Qh=0`. Then `Var(f)=Var(Qf)+Var(h)`.
1. If `Var(Qf_k)→0`, any witness with `Var(f_k)≥c>0` must satisfy `liminf Var(h_k)≥c` - asymptotically pure fine/fibre.
2. If `limsup Var(Qf_k)>0`, then by (2.1) `limsup (2n_0^4)^{-1}Σ_x osc_x(Qf_k)^2 ≥ limsup Var(Qf_k)>0`; in particular `Qf_k` cannot lie in the coarse-visible averaged-local classes of (2.2).

**Consumer mapping.** The C05 coherence/weighted functionals `R_coh` and `W` and the C06 `D_block`/`α_D` margin are second-moment/operator diagnostics on the coarse/fibre split. B2 isolates exactly what they must control to build a C16 witness: either a nonvanishing fine/fibre component `h_k` with `λ_{n_k}→0`, or a non-averaged coarse oscillation budget. Neither is supplied by C05/C06 model estimates; conversely C16 does not imply a bound on `R_coh`, `W`, or `α_D`. The missing actual-Wilson input is a fixed-coupling fibre/oscillation estimate (or its obstruction); `(H2)_diag` supplies such control only under its uniform split constants.

---

## 3. Bridge B3 - barrier budgets, `(SVG-W)` threshold, and covariance-only obstruction

Collect the accepted C16 model theorems in one interface notation.

**(G) Gaussian all-chaos barrier (`PROVED`, earlier report/351).** If `μ` is centered Gaussian on a finite torus with `mI⪯C⪯MI`, `0<m≤M`, then for every cube side `n`, every torus size, and every real `f∈L²(μ)`,

\[
E_n^\mu(f)\ \ge\ \frac{m}{M}\operatorname{Var}_μ(f),\qquad\text{equivalently }λ_n(μ)\ge \frac{m}{M}.
\tag{3.1}
\]

The constant `m/M` is sharp dimension-uniformly; for `C=mI+(M-m)vv^T`, `v=(1,…,1)/√N`, `n=1`, linear `L=ΣX_i` has exact ratio `m/M + m(M-m)/[M(MN-(M-m))]`; at `m=1,M=3` this is `N/(3N-2)` (`N=4,8,…,1024`, `checks.py` §B).

**(D) Bounded-density barrier and composition (`PROVED`, earlier report Thm 1.1).** If `ν` is a product measure on a finite product space and `μ≪ν` has density `ρ=dμ/dν` with `0<a≤ρ≤b<∞`, then for every cube family with equal per-site multiplicity `m=n^4`,

\[
E_n^\mu(f)\ \ge\ \frac{a}{b}\operatorname{Var}_μ(f),\qquad λ_n(μ)\ge \frac{a}{b}.
\tag{3.2}
\]

If `ν` is centered Gaussian with `mI⪯C⪯MI`, composition with (3.1) gives the **barrier budget**

\[
\boxed{\ λ_n(μ)\ \ge\ B_k:=\frac{m_k}{M_k}\cdot\frac{a_k}{b_k}\ }
\tag{3.3}
\]

on every finite torus and every `n`. `a>0` cannot be dropped: the even-parity law on `{±1}^N` has `a=0,b=2`, covariance `I_N`, yet `λ_1=0` (`f=x_1`, `N≥2`).

**(S) Sharp non-Gaussian escapes and mixture witness (`PROVED`/`COUNTEREXAMPLE`, abstract/model classes only).**
- *Smooth full-support isotropic family (earlier report):* `Y` uniform on `E={y∈{±1}^3:y_1y_2y_3=1}`, `Z~N(0,ε^2I_3)` independent, `X=Y+Z`. For every `ε>0`, `X` has a strictly positive `C^∞` density, `EX=0`, `Cov(X)=(1+ε^2)I_3` (condition number `1`), and for `f(x)=x_1` with singleton cubes,
  \[
  \frac{E_1(f)}{\operatorname{Var}(f)}\le \frac{3ε^2+ε^4}{1+ε^2}\to0\qquad(ε\to0).
  \tag{3.4}
  \]
  Exact rational values: `13/20` (`ε=1/2`), `301/10100` (`ε=1/10`), `30001/100010000` (`ε=1/100`), strictly decreasing (`checks.py` §C/G). Thus full-support smooth density and covariance condition number `1` do not imply any positive resampling lower bound; a non-Gaussian hypothesis (e.g. `a>0` density floor, log-concavity with quantitative constant) is indispensable.
- *Random-environment Wilson mixture (earlier report Thm 1):* `μ_L^mix=½μ_0+½μ_{β_*}` (`β_*>0`), `f_L=(6L^4)^{-1}Σ_p O_p`, `Δ=1-m(β_*)>0`; each component is an exact 4D SU(2) Wilson measure, the mixture is gauge-invariant, translation-invariant, reflection-positive, and
  \[
  \operatorname{Var}_{μ_L^{mix}}(f_L)\ge \frac{\Delta^2}{4},\qquad E_n'(f_L)\le \frac{16n^4}{L^4},\qquad
  \frac{E_{n_k}'(f_{L_k})}{\operatorname{Var}_{μ^{mix}}(f_{L_k})}\le \frac{64n_0^4}{\Delta^2}2^{-2k}\to0 .
  \tag{3.5}
  \]
  At `n_0=2, Δ=1/2, k=12`, the exact bound is `1/4096`; each `+2` in `k` drops it by a factor `16` (`checks.py` §C). This is a `PROVED` witness in the mixture class and a `COUNTEREXAMPLE` to any extension of the product/Gaussian barrier to convex mixtures; it is not a fixed-coupling Wilson witness.

**Bridge B3a - `(SVG-W)` consumer threshold (`PROVED` for the comparison class; actual Wilson edge `OPEN`).** Suppose a consumer proves, along the UV wing, that `μ_k` is absolutely continuous with respect to a centered Gaussian `ν_k` with `m_kI⪯C_k⪯M_kI` and density ratio `R_k:=b_k/a_k` (`a_k≤dμ_k/dν_k≤b_k`). Then by (3.3),

\[
λ_{n_k}(μ_k)\ \ge\ \frac{1}{κ_k R_k},\qquad κ_k:=\frac{M_k}{m_k}.
\tag{3.6}
\]

Therefore such a Gaussian/density comparison can prove `(GC*_1)` only if

\[
\boxed{\ \frac{1}{κ_kR_k}=\frac{m_k}{M_k}\frac{a_k}{b_k}\longrightarrow0\quad\Longleftrightarrow\quad κ_kR_k\to\infty\ }
\tag{3.7}
\]

at the prescribed cubes `n_k`. If `κ_kR_k` is bounded above along a subsequence, the comparison yields a uniform positive lower bound `λ_{n_k}≥c_0>0` and cannot witness `(GC*_1)`; equivalently it contributes a positive Wall-II barrier ceiling `c_0`. For free Maxwell `κ_k≍L_k^2` (`m_k/M_k≍L_k^{-2}=2^{-3k}`); with an `O(1)` density ratio the budget decays as `2^{-3k}→0`, so a Gaussian soft-mode comparison has the correct scaling-but proving this comparison with quantitative `R_k` and non-Gaussian correction for actual Wilson is exactly the open `(SVG-W)` theorem (Balaban `(B1)-(B4)`/L9 give no gauge-invariant two-point/Dirichlet lower bound and are phase-blind; fixed-torus Laplace is nonuniform because `V_k/β_k→∞`). Named missing hypotheses: existence of `ν_k` with `m_k>0`; quantitative spectral bounds `m_k,M_k`; quantitative relative-density ratio `R_k` or non-Gaussian error `δ_k` with `δ_k+(m_k/M_k)(a_k/b_k)→0`; and fixed-coupling Wilson-specific estimates proving them. All are `OPEN`.

**Bridge B3b - covariance-only consumer obstruction (`COUNTEREXAMPLE`, abstract models).** No statement of the form “`λ_n(μ)≥Φ(Cov μ)` for all measures `μ` with covariance `C`” can hold with `Φ(I_d)>0` in dimension `d≥2` (or `d=3` for the smooth family, `N≥2` for parity):
- parity has `Cov=I_N`, `λ_1=0`;
- the smooth family has `Cov=(1+ε²)I_3`, condition number `1`, and `λ_1≤(3ε²+ε⁴)/(1+ε²)→0`.

Hence any C05/C06/C08 consumer route whose only non-Gaussian input is a covariance/D-block/coherence estimate cannot by itself deduce a positive endpoint `λ_{n_k}` bound for Wilson; it must add a genuine non-Gaussian hypothesis (bounded density floor `a>0` or log-concavity with quantified constant, or a fixed-coupling spectral/correlation property). Conversely, a positive C16 barrier for actual Wilson would have to rule out every such covariance-degenerate non-Gaussian law using Wilson-specific structure; this is exactly the `OPEN` C16-L1/L2 target.

---

## 4. Bridge B4 - Wall-I (`E`/FVC) and constructive existence: exact missing-hypothesis verdict

**Wall-I (`E`).** `E` is: there exist admissible `ℓ_0,K` with `D_N(h;ℓ_0)≤2/137` for all `N≥K`; equivalently (up to dyadic dilation) the FVC package (zero-flux gap + neutral thermal trace + flux gap/multiplicity or twist ratio at one box), equivalently `(B°)` along tuning with trajectory/admissibility matching (`research/MASTER_IMPLICATION_GRAPH.md` §§0-1, A5-A13). The C16 barrier controls `E_n^μ(f)` for functions on a finite `Λ_{L_k}` at UV-wing couplings `β_k=k+2` and aspect ratio `n_k/L_k=n_02^{-k/2}`; it does not control transfer-trace purity `D_N(h;ℓ_0)`, twist moments, or finite-box gaps. In the audited graph no arrow exists in either direction:

- `(GC*_1)`/`(CD-subexp-subseq-W)` is not an input to `E`, FVC, `(B°)`, `(P)`, `(M°)`, or Smith's exact identity.
- `E` is not an input to `(GC*_1)`; `E` concerns a fixed physical scale/box at weak coupling and does not imply any lower bound on `λ_{n_k}` (nor does `(GC*_1)` contradict `E`).
- The constant `2/137=0.0145985…` and FVC constants (`C_opt=2054.50004`, `s_5=0.787912`, flux gap `log(m_f/q*)`, etc.) are untouched by C16 constants; no C16 budget enters them.

**Verdict (line-locked source verdict).** The C16→Wall-I edge is **absent**; `C16-L8` cannot move `E`. Any future bridge would need a new theorem relating the UV-wing resampling bottom `λ_{n_k}(μ_k)` (or a `(CD-)` covariance lower bound) to `D_N(h;ℓ_0)`/FVC data at a fixed dyadic box; none is proved or claimed here.

**Constructive existence/UV branch.** The branch inputs are Balaban `(B1)-(B3)`, Smith exact-shooting/one-loop chain, `(I1)`/`(I2)`, literal L10 `(E1)/(L10-NF)`, `(O4c)/LOC2`, `c_2^∞=B_L`, `(CB0)/(CB1)`, and OS/UV reconstruction (`MASTER_IMPLICATION_GRAPH` existence block). C16 does not supply or refute any of them. The only shared term is `(SVG-W)`: proving a quantitative `(SVG-W)` would (with the quoted Cor. 166/102/Theorem 64) turn the full-range `(H2)_diag` no-go conditional into a decisive no-go for that Wall-II quantifier, but it is not an existence or mass-gap input and would not prove `E`. **Verdict:** zero C16→existence edges; all existence inputs remain `OPEN` as before.

---

## 5. Consumer matrix (exact constants and every missing hypothesis)

| Consumer / ledger | What C16 gives | Exact constant / identity | Missing actual-Wilson hypothesis | Label / scope |
|---|---|---|---|---|
| **Wall-II C08/C07** `(H2)_diag`+Cor.102 | Endpoint lower bound; no `(GC*_1)`/`(CD-)` under full-range `(H2)_diag` | `λ_{n_k}≥ϖ=min(1/2,1/C_A)/Γ`; sample `ϖ≥0.279017`, `Γ≤1.792002`, `logΓ≤7/12`, `K_1=1/4` | uniform `C_A,Γ` and all split inequalities on every rung and intermediate law; quoted Cor.166/102/Theorem64 | B1 `PROVED-CONDITIONAL`; actual `OPEN` |
| **C07 SDPI Gram** | `C_B` propagation algebra via earlier report | `K_1=a_0K_W/8`; `C_{B,j}≤(1+K_0/n_{j-1})(1+rK_1/(n_{j-1}-K_1))`; `Γ_k≤exp(2K_∞/n_0+8rK_1^2/(3n_0^2))` | `α_{SDPI}≤u−m`, `α_D≤a_0`, `W≤K_W`, `β_0≤1+K_0/n`, `n_{j-1}>K_1`; actual Wilson `(F),(W),(S),(B)` OPEN | algebra `PROVED`; Wilson `OPEN` |
| **C05 coherence** | Gaussian barrier `m/M`; non-Gaussian counterexample; sandwich `W/(c_0n'^2)≤κ≤α_DW/n'^2` (`c_0=(L/n)^4`) | `m/M`; `(3ε^2+ε^4)/(1+ε^2)`; `R_coh(He_m(c_e))/n'^3=(2^m−2)/(2^m−1)↗1` | actual-Wilson all-`g`/all-order `R_coh≤Cn'^3` or weighted `W≤K_W`; non-Gaussianity measure; C16 does not imply coherence bound | model theorems `PROVED`; Wilson `OPEN` |
| **C06 fibre margin / D-block** | Product-Gaussian `D_block` spectrum `λ_min=1,α_D=1`; hidden-Z2 local counterexample `λ_min(D)≤96r n'^4e^{-2β_2}→0` with `W,κ` unchanged; covariance-only counterexample | exact Gaussian spectrum `{1,1+2^{1-m}/n',1+1/n'}`; hidden bound `96r n'^4e^{-2β_2}` | SU(2)-specific curvature coupling excluding forgotten topological/defect fibres; uniform `α_D≤a_0` on all rungs; actual Wilson `OPEN` | class `PROVED`/`COUNTEREXAMPLE`; Wilson `OPEN` |
| **C08 separators / gauge compression** | SU(2) first-chaos gauge-invariant linear functionals `={0}`; coarse master + fibre dichotomy; random-environment RP gauge-invariant Wilson mixture witness | `Var≤(2n_0^4)^{-1}Σosc_x^2`; `2M^2(n_0/L_0)^{d'}`; mixture `64n_0^4Δ^{-2}2^{-2k}` | fixed-coupling correlation/spectral property beyond gauge invariance+RP+Wilson fibers; non-averaged coarse oscillation/fibre witness | model `PROVED`; Wilson `OPEN` |
| **Wall-I / `E`** | None | no C16 constant enters `2/137`, FVC, `(B°)`, `(P)`, `(M°)` | a new bridge theorem linking UV-wing `λ_{n_k}` or `(CD-)` to `D_N(h;ℓ_0)`/FVC purity; absent | source verdict: no edge; `E` `OPEN` |
| **Existence/UV branch** | `(SVG-W)` comparison threshold only | budget `B_k=(m_k/M_k)(a_k/b_k)` or `1/(κ_kR_k)`; need `B_k→0` (`κ_kR_k→∞`) | quantitative `(SVG-W)` with spectral bounds, density ratio/non-Gaussian error; actual Wilson comparison OPEN; not an existence input | model `PROVED`; existence unchanged `OPEN` |
| **Covariance-only bridge** (C05/C06/C08) | Sharp obstruction: `Cov=I` (parity) and smooth isotropic `Cov=(1+ε²)I` both have `λ_1→0` | `13/20,301/10100,30001/100010000` for `ε=1/2,1/10,1/100` | any proof must use a non-Gaussian hypothesis (density floor, log-concavity, fixed-coupling spectral/correlation), not second moments alone | `COUNTEREXAMPLE` (abstract models only) |

---

## 6. Certified checks (`checks.py` → `checks.log`)

Pure Python 3 stdlib, deterministic, no file reads, `Fraction`/70-digit `Decimal`; run `python3 checks.py` from `the working archive/earlier report/`. Result: **91 PASS / 0 FAIL**, exit 0.

- **§A (60 checks):** even `k=12..60`: Cor. 166 legality `2n_0+4≤L_{0,k}≤e^{2^k/(17k)}` (exact rational upper bound on `log2` and base+ratio reduction), `3n_k−2≤d_k≤L_k/4` via exact integer `isqrt`, and `δ_k=2+slope·k` to `<1e-55` with `c_G≈0.371511006689`, slope `0.613732289750`.
- **§B (10 checks):** exact rank-one Gaussian sharpness `N/(3N−2)` for `N=4,8,16,32,64,256,1024`, strict decrease, general `(m,M,N)` formula `≥m/M`.
- **§C (17 checks):** parity moments/conditional determination; smooth-family enumeration, exact fractions and monotonicity; Wilson-mixture exact bounds `1/4096`, factor-16 decay, `E'_n` bound `2^{-16}` at `k=12`.
- **§D (6 checks):** sample Wall-II chain `K_1=1/4≤K_1^*=1/2`, `logΓ=7/12`, `Γ≤1.792002`, `ϖ≥0.279017`, generic Cor.102 `min(1/2,1/C_A)/Γ>0`.
- **§E (8 checks):** Wilson global density exponent `12βL^4` (at `k=12`, `168·2^{72}≈7.93e23`), composition `(1/2)(1/3)=1/6`, free-Maxwell-style `κ=2^{-3k}` budget decay, density threshold below `ϖ`.
- **§F (13 checks):** coarse master coefficient `(2n_0^4)^{-1}`, averaged local bounds `2(n_0/L_0)^{d'}` for `d'=1..4`, winding loop constants and ordering.
- **§G (4 checks):** smooth-family condition number `1` at `ε=1/2,1/10,1/100`, product-limit `m=M` bound `1`, covariance-only contradiction flag.

---

## 7. Exact labels and remaining OPEN items

- **`PROVED`:** Gaussian all-chaos resampling-Poincaré theorem and sharpness arithmetic; bounded-density product/Gaussian-tilt barrier; exact finite identities/counterexample moments; random-environment Wilson-mixture witness; consumer algebra and certified constants. **`PROVED-CONDITIONAL`:** Bridges B1/B2 on quoted Cor. 166/102/Theorem 64 and `(H2)_diag`; earlier report consumer chain; conditional full-range `(H2)_diag` no-go.
- **`COUNTEREXAMPLE` (abstract/model classes only, never actual Wilson):** parity `a=0`; degenerate Gaussian `m=0`; smooth isotropic full-support family with condition number `1`; convex random-environment Wilson mixture.
- **`OPEN` (actual 4D SU(2) Wilson):** `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)_diag`, all C05/C06/C07/C08 actual-Wilson margins and coherence inputs, `E`/FVC/`(B°)`, `(P)/(M°)`, `(I1)/(I2)`, literal L10, `(O4c)/LOC2`, `c_2^∞=B_L`, OS reconstruction, Clay mass gap.
- **C16-L8 status change:** bridge map delivered with exact constants and every missing hypothesis named; actual-Wilson outgoing edges remain `OPEN`. **Next decider:** for Wall-II, prove or refute actual-Wilson `(H2)_diag` with explicit `(C_A,Γ)` (then B1 immediately yields the no-go); for C16, prove fixed-coupling `(CD-subexp-subseq-W)`/`(GC*_1)` or a sharp non-Gaussian barrier for Wilson; for `(SVG-W)`, produce a quantitative comparison with `κ_kR_k→∞` and error `o(1/(κ_kR_k))`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
