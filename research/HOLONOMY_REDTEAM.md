# Opening 2 red-team: anisotropic holonomy extrema, thin-torus constant, and sector-budget corrections

**Slot:** report (R1 Red-Team, Opening 2) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `ERRATUM`, `QUOTE`, `OPEN`. Every statement below concerns the reduced continuum one-loop / free-rotor / scalar-sector model unless explicitly labelled; actual 4D SU(2) Wilson at the principal crossover remains `OPEN`; no breakthrough claim is made.

---

## 0. Verdict at a glance

1. **Core Opening-2 results survive hostile audit, with three substantive peer corrections.** The anisotropic one-loop holonomy formula, its exact global extrema for every rectangular torus (`d=(1/2,1/2,1/2)` maximum, `d=0` minimum), the exact thin-torus constant `C=Z_2(3/2)/(2π)=1.4377455449`, the prolate law `G r+π/(3r)`, the isotropic sector table, the joint sector budget, the `9.84-12.09` window and the periodic Weyl-cell adjudication (`sqrt3 pi=5.441398` vs chart `2 sqrt3 pi=10.882796`) all replicate independently (`PROVED` in the reduced model / `NUMERICAL`, `checks.log` 85 PASS / 0 FAIL).
2. **ERRATUM against report: its new "parity-restricted" thin-torus constant `0.50832...` is FALSE.** earlier working reports's `C=1.4377455449` is correct. report's `explore_w37021b.py::omega_exact` kept only `(m1+m2)` even pairs with `m3` odd (`Sodd`), dropping the complementary `(m1+m2)` odd pairs with `m3` even (`S_even`). The two parity classes contribute `0.50832` and `0.92943`, summing to `1.43774554`. My independent Ewald at `r=0.1`, `L=(1,1,r),T=1/2` gives `Ω=412.6712622569`, `π²/(24r³)=411.233516712`, residual `1.4377455449` (agreeing with `C_true` to `1.2e-12`, and violating `C_wrong` by `0.92943`). report's `omega_exact` residual `-0.0007` comes from that omitted parity class.
3. **ERRATUM against report: factor-2 error in its needle / short-direction asymptotics (2.6)/(2.7), and its corner Hessian value is wrong.**
   - True leading coefficient in both (2.6) and (2.7) is `π² λ2 λ3/(12 λ1³)` (or `π² λ1 λ2/(12 λ3³)` in the small-`λ3` form), not `/24`. report's own numerical short-axis value actually confirms `/12`: `Ω_W(0.25,2,2)=211.9893061`; `/12` leading is `210.5515606`, residual `+1.4377455` (the same thin constant) whereas `/24` leading is `105.2757803` (off by `106.7`). Needle `(2,16,16)`: `Ω_W=26.4986633`, `/12` lead `26.3189451` (diff `0.180` and falling), `/24` lead `13.1594725` (diff `13.34` and growing). Its `checks.py` assertion `om_eps/lead_eps > 1` merely passes because the ratio is `~2.01`; it mislabels a factor-2 bug as slow convergence.
   - report's reported corner Hessian `-21.405908494 I3` is not reproduced. Finite differences of the exact Ewald potential at `d=(1/2,1/2,1/2)` converge to `d²U/dd1² = -3.358878` (`h=.01: -3.358088`, `h=.005: -3.358878`; `y`-direction identical). If expressed in `α=πd` coordinates it is `-3.358878/π² = -0.34030`, also not `-21.4`. report row 1 repeats the wrong value; the likely source is the Hessian Ewald routine in report `checks.py` lines 160-191, not a coordinate convention.
4. **ERRATUM / quantifier limit against report (and earlier working reports isotropic lemma): "zero-flux vacuum is the strictly cheapest vacuum sector" is TRUE only for isotropic (cubic) free traces; it FAILS for anisotropic shapes.** For `L=(1,1,0.25), T=1/2, β=1` (`x=(1,1,0.0625)`), the exact anisotropic sector formula gives `τ_0=9.350667` while the weight-1 sector along the short direction has `τ_(001)=9.038010` (margin `0.312658`). Directional free gaps are `E_e=Σ_{j∈e} x_j`; cubic orbit collapse fails.
5. **Anisotropic "one-loop beats Ω_crit" is not a lift (`COUNTEREXAMPLE` only to an all-shape extrapolation of the oscillation obstruction).** For `L=(1,1,r),T=1/2,β=1`, `Ω_1l(r)=Ω_crit^shape(r)` at `r_*(1)=0.343995490` (`Ω=11.541657`); for `r<r_*` the earlier working reports min-max oscillation obstruction is inconclusive (e.g. `r=0.25`: `Ω_1l=27.756751 > Ω_crit=11.375375`). This does **not** prove `(B°)`: passing needs full trace/spectral control; aspect-dependent RG matching is OPEN; all-sector centre degeneracy and the cusp nature of the wells must be treated. Actual 4D SU(2) Wilson remains `OPEN`.
6. **No actual-Wilson theorem changed; no breakthrough.** Recommended peer corrections before public export: withdraw report's thin-constant erratum and its Hessian quote; patch report (2.6)/(2.7) `/24 -> /12` and remove/replace the Hessian numbers; qualify report's zero-flux-cheapest ordering and its joint budget to isotropic/cubic scalar-sector models (anisotropic sectors need the 8 directional traces `Z_e`).

---

## 1. Independently re-derived exact results (`PROVED` reduced model / `NUMERICAL`)

### 1.1 Anisotropic one-loop potential, extrema, cusp, Hessian

For spatial sides `L_j>0`, volume `V=L1L2L3`, Euclidean time `T`, holonomy coordinate `d_j=α_j/π ∈ R/Z` (adjoint potential is `π`-periodic in `α`), the four real charged-gluon polarizations give
\[
U_{1\ell}(d;L,T)=\frac{2TV}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}
\frac{1-\cos(2\pi m\cdot d)}{(m_1^2L_1^2+m_2^2L_2^2+m_3^2L_3^2)^2}.
\tag{1.1}
\]
`PROVED` (heat-kernel + Jacobi triple product; I reconstructed the proof and found it valid): writing `1/Q² = ∫_0^∞ t e^{-tQ} dt` and `K_t(d)=Π_j θ3(π d_j, e^{-L_j²t})`, positivity of all triple-product factors and strict monotonicity of `θ3(πd,q)` in `cos(2πd)` give `K_t(0) ≥ K_t(d) ≥ K_t(1/2,1/2,1/2)`; hence `U≥0` with unique min `0` at `d∈Z³`, and unique max at `d=(1/2,1/2,1/2) mod Z³`:
\[
\Omega_{1\ell}(L,T)=U_{1\ell}(\tfrac12,\tfrac12,\tfrac12)=\frac{4TV}{\pi^2}
\sum_{\substack{m\ne0\\ m_1+m_2+m_3\ {\rm odd}}}\frac{1}{(m_1^2L_1^2+m_2^2L_2^2+m_3^2L_3^2)^2}.
\tag{1.2}
\]
At the isotropic principal torus `L=(1,1,1),T=1/2` (equivalently `λ=(2,2,2)` in report's `λ=L/T` convention), `Ω_1l=2.066494150941562`; my Ewald reproduces all eight report high-symmetry values to `<1e-12` (`checks.log` §2). **Anisotropic cusp (`PROVED`):**
\[
U_{1\ell}(d;L,T)=4\pi T\sqrt{\sum_j d_j^2/L_j^2}+o(|d|)
=4\sqrt{\sum_j \alpha_j^2/\lambda_j^2}+o(|\alpha|),\qquad \lambda_j=L_j/T.
\tag{1.3}
\]
Numerically along `d=(ε,0,0)` and its permutations for Ewald aspect `λ_E=(1,2,3)` (i.e. `L/T=(2,4,6)`), `U/(2π ε/λ_E,j) = 1.000164, 0.999918, 0.999900` at `ε=1e-4`; for the isotropic principal box `λ=L/T=(2,2,2)` this is the known cusp `2|α|`.

**Hessian erratum (`NUMERICAL`, refutes earlier working reports).** At the corner for isotropic `λ=1`, finite-difference convergence of (1.1) gives
`d²U/dd_1² = -3.358878` at `h=5e-3` (values `-3.358088` at `h=.01`, `-3.358878` at `.005`; independent `y` direction identical); in `α` coordinates this is `-0.34030`. The quoted `-21.405908494 I3` is false. (This does not affect the `PROVED` extrema theorem.)

### 1.2 Anisotropic shape scaling laws (`PROVED` algebra; `NUMERICAL` checks)

- Uniform dilation: `U_{cT}(d;cL)=U_T(d;L)`; at fixed `T`, `U_T(d;cL)=U_T(d;L)/c` and, with `λ=L/T`, `U_{cλ}(d)=U_λ(d)/c`, hence `Ω_1l(cλ)=Ω_1l(λ)/c` (`checks.log` `c=.5,2` to `<1e-11`).
- Free-rotor kinetic coefficients: `x_j=T L_j²/(2βV)`, so `x_j(cL,T;β)=x_j(L,T;β)/c` and the product `x_1x_2x_3=T³/(8β³V)` is **shape-independent** at fixed `(V,T,β)`. Free trace `θ_free^{shape}=1/2(Π_jθ_3(x_j)-1)`; zero-flux `θ_free^{shape,0}(x_j)=θ_free^{shape}(4x_j)`.
- Exact factor-4 identity for **every** shape:
  `Ω_crit^0(β;L,T)=Ω_crit(β/4;L,T)` (`checks.log` anisotropic identity verified to `<1e-12`), so `β_0^*=4β_all^*` shape-wise.
- Uniform spatial dilation at fixed `T`: `β_all^*(cL,T)=β_all^*(L,T)/c` (not `c×`; check `L=(1,1,.5),T=.5`: `β*=0.013872162`, `2L` gives `0.006936081`; the inverse law keeps `x_j` invariant). Equivalently `β_all^*` is homogeneous of degree `-1` in `L` at fixed `T`, and invariant under `(L,T)->(cL,cT)`.
- Cube minimizes `θ_free` and `Ω_crit` at fixed `(V,T,β)` (strict convexity of `u↦log θ3(e^u)`; I verified `g''>0` on `u∈[-1,3]` with min second difference `1.68e-7`, and 400 fixed-product random shapes all satisfy `Πθ3(x_j)≥θ3(x̄)³`, min relative diff `-2.3e-16`). The peer's `PROVED` label is plausible via a variance/Poisson estimate; report states it without writing the estimate, so I record `PROVED (analytic outline + NUMERICAL)` here.
- Shape dependence of the window (`NUMERICAL`): `L=(1,1,r),T=.5,β=1` gives `Ω_crit^shape(r)`: `r=.25 -> 11.375375`; `r=.343995 -> 11.541657`; `r=.5 -> 11.735406`; `r=1 -> 12.091537`; `r=2 -> 12.444814`. Thus `9.84-12.09` is the **isotropic principal** window; anisotropic boxes move both endpoints.

### 1.3 Thin/prolate/needle asymptotics (`PROVED` leading + constants; `NUMERICAL`)

For `L=(1,1,r),T=1/2`:
\[
\Omega_{1\ell}(r)=\frac{\pi^2}{24r^3}+C+O(r^{-1}e^{-\pi/r})\quad(r\downarrow0),
\qquad C=\frac{Z_2(3/2)}{2\pi}=\frac{2\zeta(3/2)\beta_D(3/2)}{\pi}=1.437745544887643\ldots
\tag{1.4}
\]
My values (`checks.log`): `r=.5 U=4.744370998`; `r=.4 7.867566687`; `r=.3 16.669027565`; `r=.2 52.841938338`; `r=.1 412.671262257`, with residuals `U-π²/(24r³)-C_true = 1.68e-2, 4.30e-3, 4.11e-4, 3.20e-6, 1.2e-12`. The wrong `0.508320` residual would be `~0.92943` at every `r`. The parity explanation is in §0.2/§4.2: both `(m1+m2)` parity classes contribute (`~0.50832` and `~0.92943`).

For `r→∞`:
\[
\Omega_{1\ell}(r)=G\,r+\frac{\pi}{3r}+O(e^{-\pi r}),\qquad G=0.915965594177219\ldots
\tag{1.5}
\]
(`r=4 U=3.9256618303`, pred `3.9256617645`, diff `6.6e-8`; `r=8` diff `5.3e-15`). Correct.

Needle / short-direction (`λ=L/T` convention of report; `Ω_W(λ)=U_T(1/2;L,T)` with `L=λT`, `T=1/2`): isolating the surviving odd winding gives
\[
\Omega_W(\lambda)=\frac{\pi^2\lambda_2\lambda_3}{12\lambda_1^3}+O(\lambda_3/\lambda_2^3+\lambda_2/\lambda_3^3)
\quad(\lambda_2,\lambda_3\to\infty),\qquad
\Omega_W(\varepsilon,\lambda_2,\lambda_3)=\frac{\pi^2\lambda_2\lambda_3}{12\varepsilon^3}+O(1).
\tag{1.6}
\]
Check with independent Ewald: `ε=.25, λ2=λ3=2`: `Ω_W=211.9893061`; `/12` lead `210.5515606` (diff `+1.4377455`); `/24` lead `105.2757803` (off `106.7`). `ε=.125`: `Ω_W=1685.8502300`; `/12` lead `1684.4124845` (diff `+1.4377455`). Needle `(2,16,16)`: `Ω_W=26.4986633`; `/12` lead `26.3189451` (diff `0.180`), `/24` lead `13.1594725` (diff `13.34`). Thus report (2.6)/(2.7) and its `checks.py` lines 332-341 have a factor-2 error; its own `eps=.25` number confirms `/12` plus the thin constant.

**Shape threshold boundary (`NUMERICAL`):** solving `Ω_1l(L=(1,1,r),T=.5)=Ω_crit^shape(β=1)` gives `r_*(1)=0.3439954904`, `Ω=11.541657`, matching report/reproducing report. For `r=.25` one-loop exceeds threshold (`27.76>11.38`); for `r=.5` it is below (`4.74<11.74`). This is only an oscillation-obstruction evasion, not a lift (§0.5).

### 1.4 Flux/vacuum sector budgets (`PROVED` in scalar-sector model; `NUMERICAL`)

Isotropic `β=1` sector data reproduced exactly:
`θ_w^exc=(2.285028123, 2.575307114, 3.589835505, 4.892246258)`,
`τ_w=(9.837230643, 9.956821106, 10.288958693, 10.598503867)`; decomposition identity equals `θ_free=21.773311987` (`checks.log` §3). Sector min-max inequality `θ_e^act,exc≥e^{-Ω_e}θ_e^exc` follows from both `E_k(V)-E_0(V)≤E_k^free-E_0^free+Ω` and `≥...-Ω`; hence the joint budget (report (3.2) / report Thm 3.1) is valid in the scalar-sector model:
`e^{-Ω0}θ0^exc + Σ_{e≠0} e^{-Δ_e}(1+e^{-Ω_e}θ_e^exc) ≤ δ`.
Arithmetic verified: `C_nonvac=9.961557`; with `Ω0=10.0`, `Δ_req=13.2053`; at `Ω0=12.091537`, `Δ_req=11.4205`; individual nonvacuum `Ω_min(Δ=L+ln3)` values `0.252822, 0.584959, 0.894504` for `w=1,2,3`. All are sharpening statements conditional on uniform `Ω_e≤Ω_1l` or stated `Ω_e`; they are not actual-Wilson bounds.

**Anisotropic sectors (`PROVED` formulas; `COUNTEREXAMPLE` to zero-flux-cheapest extrapolation).** For anisotropic `x_j`, the 8 electric-flux sector traces are
\[
Z_e(x)=\tfrac12\Bigl(\prod_{j=1}^3 S_{e_j}(x_j)+\mathbf1_{e=0}\Bigr),\quad
S_0(x)=\theta_3(4x),\ S_1(x)=\theta_2(4x),
\tag{1.7}
\]
with sector ground energy `E_e=Σ_{j:e_j=1}x_j` (multiplicity `2^{|e|-1}` for `e≠0`) and `θ_e^exc=e^{E_e}Z_e-1`. For `L=(1,1,0.25), T=0.5, β=1`, `x=(1,1,0.0625)`:
`τ_0=9.350667`; `τ_(001)=9.038010`; `τ_(100)=τ_(010)=9.995174`; `τ_(011)=τ_(101)=10.080062`; `τ_(110)=10.818251`; `τ_(111)=10.890643`. Thus `τ_(001)<τ_0` by `0.312658`: a nonzero-flux vacuum is cheaper than zero-flux vacuum under anisotropy. The isotropic lemma `τ0<τ1<τ2<τ3` (report Lemma 3.1) is `PROVED`; its anisotropic extension is **false**. Free directional gaps `E_e` split as `x_j`, `x_j+x_k`, `x_1+x_2+x_3`; the cubic `3a+3b+c` collapse and `p≤(3/2)d1` inequality do not apply to anisotropic boxes. Twist/Walsh finite-`N` identities are algebraically unchanged, but twist ratios and gaps become anisotropic.

### 1.5 Threshold window and periodic Weyl cell (confirmed)

`δ=e^{1/8192}-1=1.2207776338377108e-4`, `L=log(1/δ)=9.010852311502157`; `Ω_crit(1)=12.091537310562`, `Ω_crit^0(1)=9.837230643343` (**9.84-12.09**). `12.12` occurs at `β=1.018728`; it is a transcription slip at `β=1`. Roots `x*=10.1095459776`, `β_all*=0.0247291026`, `β_0*=0.0989164105=4β_all*`; one-loop crossings `β=0.031080562` (all), `0.124322247` (zero), table values at `β=0.05..10` match earlier working reports.

Weyl-cell geometry: adjoint `U_1l` is `π`-periodic in `α`; Voronoi radius of `πZ³` is `√3π/2=2.720699046`; harmonic `2|α|` case oscillation is `2R=√3π=5.441398092703`, not the doubled-chart `2√3π=10.882796185405`. Corrected crossings `Ω_crit(β)=√3π` at `0.053345290`, `Ω_crit^0=√3π` at `0.213381159` (exact ratio 4); chart-error crossings `0.462289009/1.849156035`. earlier working reports/report upheld; report factor-2 error persists in private docs. Full one-loop `Ω_1l=2.066494` and harmonic benchmarks are all far below the `9.84-12.09` window.

### 1.6 Actual-Wilson status (`OPEN`)

All results above are reduced continuum one-loop / free-rotor / scalar-sector statements. The nonperturbative Wilson holonomy potential `V_eff^(s)` at `β_eff=O(1)`, actual flux gaps/twisted spectra, the principal holonomy reduction `(P_hol)`, `(B°)`, `(B_tun)`, `E`, `(P)`, and the Clay mass gap remain **OPEN**. Anisotropic `r<r_*` does not prove a lift: it makes the min-max obstruction inconclusive, while aspect-dependent RG matching (`β_eff(L1,L2,L3)`), nonperturbative remainders, and the actual trace remain uncontrolled. report's survey found no external theorem usable for Opening 2.

---

## 2. Peer red-team audit (specific claims, exact repairs)

| Slot / location | Claim audited | Verdict | Evidence |
|---|---|---|---|
| report §1 Thm 1.1; report §1; report Thm 2.1 | anisotropic exact extrema at `d=(1/2,1/2,1/2)` for all shapes/times | **VERIFIED `PROVED`** | Heat-kernel factorization + Jacobi triple-product monotonicity (reconstructed; no gap). Values reproduced `checks.log` §2. |
| report §2.1; report §1 | thin constant `C=Z_2(3/2)/(2π)=1.43774554` | **VERIFIED `PROVED`** | Independent Ewald residual `1.2e-12` at `r=.1`; parity-class decomposition confirms both classes. |
| report row 9 / `explore_w37021b.py` | "erratum: C must be `0.50832` with `m1+m2` even parity" | **ERRATUM IS FALSE** | `omega_exact` omits `(m1+m2)` odd / `m3` even class (`0.92943`); `0.50832+0.92943=1.4377455`. Refuted at `r=.1` by `0.92943` residual. |
| report §2.2 | prolate `G r+π/(3r)+O(e^{-πr})` | **VERIFIED** | `r=4` residual `6.6e-8`; `r=8` residual `5.3e-15`. |
| report §2.3 eqs (2.6),(2.7); `checks.py` 332-341 | needle/short leading `π²λ2λ3/(24λ1³)` | **ERRATUM (factor 2)** | True coefficient `/12`; `ε=.25` Ω=`211.9893` = `/12` lead `210.5516` + `1.4377` thin constant; `/24` lead `105.28` off by `106.7`. |
| report Cor 2.2; report row 1 | corner Hessian `-21.405908494 I3` | **ERRATUM** | True `d`-Hessian `-3.358878` (`h=.005`, `h=.01` convergence); `α`-Hessian `-0.34030`; report Hessian routine buggy. |
| report Lemma 3.1; report row 7 | zero-flux is strictly cheapest vacuum sector for all `x>0` | **PROVED isotropic only; false anisotropic** | `L=(1,1,.25),T=.5,β=1`: `τ_(001)=9.038010 < τ_0=9.350667`. Isotropic `τ_w` ordering and proof algebra (`R=e^xθ2/θ3>1`) verified; auxiliary `(R-1)θ3³>1` proof sketch incomplete but non-load-bearing. |
| report §3.2; report Thm 3.1 | joint sector budget `(0.8)/(3.2)` and `Δ_req` table | **PROVED scalar-sector model; anisotropic collapse fails** | Arithmetic `C_nonvac=9.961557`, `Δ_req(Ω0=10)=13.2053`, `(12.0915)=11.4205` verified. Anisotropic shape needs 8 directional sectors; cubic symmetry reduction only isotropic. |
| report row 4 | `f(u)=logθ3(e^u)` convexity `PROVED` | **VERIFIED NUMERICAL; proof outline incomplete in report** | Min second difference `1.68e-7` on `[-1,3]`; 400 fixed-product shapes cube-minimal. State analytic estimate or lower label. |
| report §2.3 / report §2.3 | `r_*(1)=0.343995490`, `Ω=11.541657`; FVC tori safe; `Ω_1l>Ω_crit` for `r<r_*` | **VERIFIED `NUMERICAL`; interpretation caveated** | `r_*` reproduced to `1e-9`; FVC values match; only reduced-model min-max inconclusiveness, not lift. |
| report, report | reports | **SKELETON at snapshot** | No substantive claims to audit. |
| report checks.log / report log / report log | local check statuses | `103/0`, `51/0`, `147/0` current; but report checks.py does not cover its false constant; report assertion `>1` too weak to detect ×2 error | independent 85/0 here. |

**report note:** its thin constant/proof are correct; report's erratum against it should be rejected. Its report "anisotropic non-adiabatic scaling rule" erratum was not independently audited here (`QUOTE` only); no Opening-2 core number depends on it.

---

## 3. Recommended public wording and integration

- **Adopt** the exact anisotropic extrema theorem, thin constant `1.4377455449`, prolate law, isotropic sector window `9.837230643343-12.091537310562`, Weyl-cell `√3π=5.441398`, and the joint sector budget labelled `PROVED` in the reduced scalar-sector model / `PROVED-CONDITIONAL` on the sector-block reduction.
- **Do not export** report's `0.50832` thin constant, its claim that earlier working reports missed parity, or the `-21.405908494` Hessian. Patch report `/24 -> /12` in (2.6)/(2.7), delete/replace the Hessian numbers, and fix its `checks.py` short-axis assertion.
- **Qualify** all "zero-flux is cheapest" and cubic joint-budget sentences as isotropic/cubic scalar-sector statements; add the anisotropic 8-sector formula (1.7) and the `L=(1,1,.25),T=.5,β=1` counterexample.
- **Keep actual Wilson `OPEN`.** The anisotropic `r<r_*` region is an evasion of one min-max bound, not a lift; aspect-dependent RG matching is an explicit open item.

---

## 4. External context and credits (no external theorem used)

From the verified survey `[internal archive]` (2026-12-23 04:20Z): Clay status Unsolved; KITP statements 3/4; OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit/mass gap); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence file; do not copy); Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues #8 (V-2) and #11 (V-5); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` and `balaban-lean` (Apache-2.0; 3D abelian Higgs, not 4D pure YM); Francescato Hexagon `2612.00919v3`, `2612.03348v2` (3D SU(2), CC-BY-4.0); Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Shen arXiv:2611.39042; rStation AI preprints (unrefereed, no explicit licence, cite only); arhancanli/yang-mills-mass-gap (no licence, AI-assisted, conditional only); Yi Yu Zenodo 25530047. No external result closes or directly bounds Opening 2's actual-Wilson questions.

---

## 5. Reproducibility and label summary

```sh
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log    # 85 PASS / 0 FAIL, exit 0, pure stdlib, deterministic, ~17 s
```

`checks.py` sections: 0 constants/threshold window/roots/Weyl cell/crossings; 1 anisotropic free-rotor scaling, fixed-product cube minimization, convexity scan, zero-flux identity, `β*_all(c L)/...`, shape windows; 2 adaptive anisotropic Ewald, isotropic values/cutoff independence, scaling, extrema/cusp, Hessian finite differences (refutes `-21.4059`), thin/prolate asymptotics, parity decomposition (refutes `0.50832`), `/12` short/needle check (refutes `/24`), `r_*(1)`; 3 isotropic sector table/decomposition/joint budget, anisotropic sector counterexample `τ_(001)<τ_0`.

**Label summary.** `PROVED`: anisotropic one-loop extrema theorem (reconstructed heat-kernel/triple-product proof); scaling laws; cusp law; isotropic sector ordering (R>1); sector min-max inequality/joint budget in scalar-sector model; twist dictionary (quoted exact algebra); Weyl-cell geometry. `PROVED-CONDITIONAL`: transfer to actual Wilson under `(P)`/`(P_hol)`/sector-block reduction (all OPEN). `NUMERICAL`: Ewald values, asymptotics residuals, threshold tables, shape boundary, Hessian, anisotropic sectors. `COUNTEREXAMPLE`: `τ_(001)<τ_0` for anisotropic `L=(1,1,.25)`; one-loop exceeds `Ω_crit` for `r<r_*` (inconclusive for `(B°)`). `ERRATUM`: report false thin constant (`0.50832`); report `/24 -> /12` and Hessian `-21.4 -> -3.359`; zero-flux-cheapest only isotropic; report factor-2 cell (re-upheld); `12.12 -> 12.09`. `OPEN`: actual 4D SU(2) Wilson `V_eff`, flux gaps, twisted spectra, `(P)/(P_hol)`, `(B°)/(B_tun)/E`, continuum mass gap; aspect-dependent RG matching for anisotropic thin tori.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
