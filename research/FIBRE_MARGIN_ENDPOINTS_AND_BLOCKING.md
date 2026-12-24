# Fibre margin endpoints and blocking non-inheritance for 4D SU(2) Wilson block averages

## Summary card

- **Scope:** Actual 4D SU(2) Wilson lattice gauge theory on even 4D tori with the straight-path `b=2` block map, together with exact abstract Hilbert-space/measure statements. No continuum, mass-gap, or Clay-problem claim is made.
- **Exact claims / labels:**
  1. **PROVED (zero coupling, full dyadic tower):** At `beta_W=0` the straight-path block map pushes product Haar to product Haar; hence every intermediate blocked law is product Haar. At every rung and legal torus `n'<M`, full-space `lambda_min(D_block)=1` and the gauge-invariant fibre minimum is `1+2/n'>1`. Thus uniform fibre margin `lambda_0=1` holds along the complete tower at `beta_W=0`, uniformly in volume, aspect ratio and rung.
  2. **PROVED (ordered/flat endpoint, top rung):** In the flat-connection limit `beta_W -> infinity`, the full-space minimum is `(1-1/n')^3`, attained by single-link matrix elements; it is `>=1/8` for all legal `n'>=2` and tends to `1`. The gauge-invariant flat fibre space is trivial (`H_v^{gi}=0`). This is a singular endpoint and does not by itself give a finite-coupling lower bound.
  3. **PROVED (finite-coupling continuity, fixed torus):** For each fixed legal torus, `beta_W |-> lambda_min(D_block(beta_W))` is continuous on `(0,infinity)` and tends to `1` as `beta_W -> 0+`; hence its infimum on every compact subset of `(0,infinity)` is strictly positive. Endpoint continuity at `beta_W -> infinity` is not proved here.
  4. **PROVED (audited strong-coupling top rung):** For `|beta_W|<=1/100` and `n'>=8`, actual Wilson satisfies `lambda_min(D_block) >= 2211937/3056000 = 0.723801374... > 100/139`, uniformly in torus size and aspect ratio.
  5. **PROVED abstract obstruction / model-class scope:** Product Haar has top-level fibre margin `>=1` for every coarse algebra (indeed `T>=I` on mean-zero), but an arbitrary measurable coarse-graining map can push it to any Borel law, including laws with zero or arbitrarily small fibre margin. For the physical straight-path map Haar is preserved, so this is not an actual-Wilson counterexample; it shows the intermediate-law margin cannot be inferred by a generic pushforward argument and needs straight-path/Wilson-specific coarse-marginal control.
- **Remaining open:** Uniform fibre margin along a general `beta_W>0` actual-Wilson tower (including all intermediate blocked laws) remains open; the decisive missing inputs are an all-coupling top-rung bound and a coarse-marginal/intermediate-law estimate.
- **Constants:** `c0=(M/n')^4=(L/n)^4`; flat values `(1-1/n')^3` (`1/8` at `n'=2`); gauge-invariant zero-coupling count `n'^3(n'+2)` giving `1+2/n'`; strong-coupling rational bound `2211937/3056000`; wrap boundary `n'=M` gives `lambda_min=1`.
- **Files:** `REPORT.md` (full proofs and audit), `checks.py` -> `checks.log` (89 exact checks, 0 failures; pure Python 3 standard library, exact rational/integer arithmetic).
- **One-line public summary:** Exact full-tower fibre margin at zero coupling, audited ordered-limit constant `1/8`, finite-torus coupling continuity, and a blocking non-inheritance obstruction isolating the remaining open input.

---

## 1. Definitions

Let `Lambda_M=(Z/M)^4`, `M=2L` even, coarse torus `Lambda_L`, compact link group `SU(2)` with Haar probability. The straight-path `b=2` block map is `c(U)_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}` for coarse base `y` and direction `mu`. For legal fine cube side `n'=2n<M` (base-in-cube convention), let `Q=E[.|c]`, `P=I-Q`, `H_c=Ran Q`, `H_v=ker Q`, and for cube anchors `x in Lambda_M` with base-site cube `V_x=x+[0,n')^4`,
\[
T=\frac1{n'^4}\sum_{x\in\Lambda_M}(I-P'_x),\qquad P'_x f=E[f\mid\sigma(\text{links outside }V_x)],\qquad D_{\rm block}=PTP|_{H_v},
\]
so `lambda_min(D_block)=inf_{0!=f in H_v} n'^{-4}\sum_x E[(f-P'_x f)^2]/E[f^2]`. With `c0=M^4/n'^4=(L/n)^4` and `K=M^{-4}\sum_x P'_x`, one has `T=c0(I-K)`, `D_block=c0(I-PKP)|_{H_v}`, and `lambda_min(D_block)=c0(1-\|PKP\|)`.

---

## 2. Exact full tower at zero coupling (PROVED)

**Theorem 1 (Haar pushforward).** For any compact group `G` with Haar probability `m_G`, the straight-path `b=2` block map `c` satisfies `c_* m_G^{E_fine} = m_G^{E_coarse}`.

*Proof.* Every coarse link is the product of two fine links, `U_{2y,mu}U_{2y+e_mu,mu}`. A fine link lies on a coarse block path only if all its transverse base coordinates are even; each such path link lies in a unique pair, and distinct coarse links use disjoint pairs. Products of two independent Haar variables are Haar, and disjoint pairs are independent. Integrating out the ignored non-path links gives product Haar on coarse links. QED

**Corollary 1 (full tower at `beta_W=0`).** At `beta_W=0` the Wilson measure is product Haar; induction gives that every intermediate blocked law is product Haar on its torus. At every rung and every legal `n'<M`: full-space `lambda_min(D_block)=1`, and gauge-invariant `lambda_min(D_block^{gi})=1+2/n'>1`. Hence uniform fibre margin with `lambda_0=1` holds along the entire dyadic tower at zero coupling, uniformly in volume, aspect ratio and rung.

*Proof of full-space value.* In the product-Haar Fourier basis, a nonconstant link character with nonempty link support `S` is an eigenfunction of `T` with eigenvalue `N_hit(S)/n'^4 >=1`, since each single link base is contained in exactly `n'^4` cube anchors; equality holds for single-link characters. Thus `T>=I` on mean-zero functions, so on `H_v` one has `<f,D_block f>=<f,Tf> >= ||f||^2`. A single-link character on a non-path link is independent of the coarse field, hence belongs to `H_v` and has eigenvalue `1`, proving equality. For the gauge-invariant sector, a unit plaquette has three distinct link base sites (an L-shape); the exact cube-anchor hit count is `n'^2((n'+1)^2-1)=n'^3(n'+2)`, giving eigenvalue `n'^3(n'+2)/n'^4=1+2/n'`. (The older `(1+1/n')^2` overcounts by `1/n'^2`.)

---

## 3. Ordered/flat endpoint (PROVED in the flat limit, top rung)

As `beta_W -> infinity`, the finite-torus Wilson measure concentrates on flat connections `U_e=g_x U^0_e(h)g_y^{-1}`. In this limit, on every legal torus, the full-space minimum is
\[
\lambda_{\min}(D_{\rm block}^{\rm flat})=\Bigl(1-\frac1{n'}\Bigr)^3,
\]
attained by every single-link matrix element; the value is `>=1/8` for all `n'>=2`, equals `1/8` at `n'=2`, is strictly increasing in `n'`, and tends to `1`. It depends only on `n'`, so is uniform in torus side and aspect ratio. Every flat-link gauge-invariant function is determined by the torus holonomies, which the block map preserves, so `H_v^{gi}=0` at the flat endpoint. The soft single-link mode is gauge-non-invariant.

*Anchor-box proof.* In the flat parametrization, `T` acts diagonally on vertex-support modes with eigenvalue `|\cup_{v in S} A(v)|/n'^4`, where `A(v)` is a cyclic box of side `s=n'-1`; for two distinct vertices the minimal union is `2s^4-(s-1)s^3=s^3(s+1)=(n'-1)^3 n'`, attained exactly by adjacent vertices (a single link). Dividing by `n'^4` gives `(1-1/n')^3`. Exhaustive small-torus checks confirm the dimension-general formula `s^{d-1}(s+1)` and the rational table (`1/8, 27/64, 343/512, 3375/4096`). This endpoint is singular: it does not by itself give a finite-coupling lower bound.

---

## 4. Finite coupling: audit and continuity

**Strong-coupling top rung (audited PROVED).** For actual 4D SU(2) Wilson on every legal torus, `|beta_W|<=1/100`, `n'>=8`, the split-inequality bound gives
\[
\lambda_{\min}(D_{\rm block})\ge \Bigl(1-\frac{272}{1000}\Bigr)\Bigl(1-\frac{141}{24448}\Bigr)=\frac{2211937}{3056000}=0.723801374\ldots>\frac{100}{139},
\]
uniform in torus size and aspect ratio, with `alpha_D<=alpha_{SDPI}<1.39`. Exact rational arithmetic re-verifies `xi=9/200`, `q=9/191`, `alpha_8=141/24448`, `R_8=34247687095156271/254194901951`, `eta_8^2=2774062654707657951/37764309024290713184<(272/1000)^2`, the certified rational bound, and monotonicity in `n'` and `beta_W`.

**Continuity lemma (PROVED, fixed legal torus).** On a compact fine-link group, write `mu_beta=Z_beta^{-1}e^{beta S}dU` with product Haar reference `mu_ref` and positive density `rho_beta`. Identifying `L^2(mu_beta)` with `L^2(mu_ref)` via `U_beta f=sqrt(rho_beta)f`, the normalized conditional expectations become bounded operators depending continuously in operator norm on `rho_beta`; since `rho_beta` converges uniformly on compact `beta` intervals inside `(0,infinity)` and stays bounded away from zero, `beta |-> P_beta K_beta P_beta` is norm-continuous, hence so is `lambda_min(D_block(beta))=c0(1-\|P_beta K_beta P_beta\|)`. As `beta -> 0+`, the measure tends to product Haar and the limit is `1`. Therefore the infimum over every compact interval `[beta_1,beta_2] subset (0,infinity)` is strictly positive. Endpoint continuity at `beta -> infinity` to the flat value is not proved here; fixed-torus all-coupling positivity would follow from it, but scale-uniform positivity and intermediate non-Wilson laws at `beta>0` remain open.

---

## 5. Blocking non-inheritance obstruction (abstract, scope-locked)

**Proposition.** Let `mu_0` be a product probability measure on a product space and let `T=n'^{-4}\sum_x(I-P'_x)` be any averaged cube conditional-variance operator built from coordinate exterior projections. In the product ANOVA/Fourier basis every nonconstant character has nonempty support `S` and eigenvalue `N_hit(S)/n'^4>=1`; hence `T>=I` on mean-zero functions. Consequently, for every coarse algebra `H_c` with fibre space `H_v subset` mean-zero, `lambda_min(D_block(mu_0))>=1` (equal to `1` for the straight-path block map, attained by a non-path single-link mode). Nevertheless, an arbitrary measurable coarse-graining map from a standard Borel product space can push `mu_0` to any Borel law `nu`, including the hidden-sign Gaussian law with `lambda_min(D_block(nu))=0`, or the local reflection-positive AR(1) Gaussian with `lambda_min=(1-r)(1+r)^2 -> 0` as `r -> 1-`, or the local product-group `SU(2)xZ2` Wilson-form hidden-layer law with `lambda_min -> 0`. For the physical straight-path block map, product Haar is preserved, so this is not an actual-Wilson counterexample; it proves that top-level fibre margin cannot be transferred to intermediate blocked laws by any generic pushforward argument. Proving uniformity along the actual-Wilson tower at `beta_W>0` therefore requires straight-path/Wilson-specific control of the coarse marginals in addition to top-level positivity.

---

## 6. Reproducibility, audit and remaining open items

The accompanying `checks.py` (pure Python 3 standard library, exact `Fraction`/integer arithmetic, deterministic) runs 89 checks with 0 failures: disjoint path pairs and exact Haar-pushforward enumeration; cube-hit counts; corrected gauge-invariant count; flat-value rational table, anchor-union identity and exhaustive small-torus pair minima; strong-coupling constants and monotonicities; `c0`/relative-gap rational block; wrap-boundary `n'=M` identity; corrected 2D Z2 expectation numbers; and abstract product-Haar/hidden-sign algebra.

**Remaining open for actual 4D SU(2) Wilson:** (1) top-rung fibre margin for `beta_W>0` at general coupling (known at `beta_W=0`, in the strong-coupling window `|beta_W|<=1/100, n'>=8`, and at the singular flat endpoint); (2) the intermediate-law/coarse-marginal estimate at `beta_W>0`, including the endpoint continuity at the flat limit and uniform volume/aspect control. No continuum mass-gap or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
