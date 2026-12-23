# report - R2 Referee/Replication, Opening 35: UV-wing `(GC*)`/`(CD-poly-W)`

**Slot:** report (R2 Referee/Replication) · **Opening 35:** UV-wing `(GC*)`/`(CD-poly-W)`
**Date:** 2026-12-23 · **Work dir (all writes):** `[redacted]/yang-mills/the working archive`
**Deliverables:** this `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic); `checks.log` (`99 PASS / 0 FAIL`); helper `extract_notes.py`, `run_checks.py`, `runner2.py`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. `QUOTE`/`FACT`/`CLAIMED` are used only to attribute external or prior-report statements.

---

## 0. Verdict card

**Overall verdict: `OPEN` for actual 4D SU(2) Wilson.** No unconditional proof and no Wilson counterexample of `(GC*_1)`, `(CD−_poly-W)`, or `(CD−_subexp-subseq-W)` exists in the audited corpus or is produced here. The strongest proved statement on this opening remains the **conditional impossibility of the averaged straight winding-loop witness** (given quoted v7 Cor. 166): `Var(μ_k)(bar W_{0,k}) ≤ 32·2^{-k}` and `Var(μ_k)(bar W_{1,k}) ≤ 16·2^{-k/2}`. I independently replicated this result, the four-state reflection-positive counterexample, the free-Maxwell linear-Gaussian benchmark, and the external-comparator arithmetic; all pass. **No a candidate result upgrade.** Full-range `(H2)_diag` refutation stays `PROVED-CONDITIONAL` on `(GC*_1)`/`(CD−_subexp)`.

| # | Claim | Label | Referee verdict |
|---:|---|---|---|
| 1 | UV-wing sequence `β_k=k+2`, `L_{0,k}=2^{k/2}`, `L_k=2^{3k/2}`, `n_k=2^k n_0`, `d_k=⌊√(n_kL_k)⌋` satisfies `3n_k−2≤d_k≤L_k/4` (from `K_0(n_0)`), `2n_0+4≤L_0≤e^{2^k/(17k)}`, `d_k/n_k→∞`, `d_k/L_k→0`, `δ_k/k→0.613732289750…` | `PROVED` / `QUOTE` v7 Cor. 166 | **VERIFIED**; `K_0(2)=K_0(3)=12`, `K_0(5)=14`, `K_0(10)=16` (even `k`); legal for all tested even `k≤60` |
| 2 | Coarse deterministic cube bounds `E^c_n(F_0)≤4n²/L²`, `E^c_n(F_1)≤4n/L`; at `n=2`: `Var(F_0)≤32/L²`, `Var(F_1)≤16/L` | `PROVED` (counting + Popoviciu) | **VERIFIED** by independent enumeration (`L=4,6,8,n=2`; `L=6,n=3`): `n³` affected loops per cube for `F_0`; `nL³` cubes hit time-0 slice and `n²` planes per hit for `F_1`; oscillation constants exact and attained by centre signs |
| 3 | Fine averaged winding loops `Var(bar W_{0,k})≤32·2^{-k}`, `Var(bar W_{1,k})≤16·2^{-k/2}` (n0=2 sharp; report general `8n0²·2^{-k}`, `8n0·2^{-k/2}` valid) | `PROVED-CONDITIONAL` (quoted Cor. 166) | **VERIFIED**: coset partitions `b^d L_0^d=L^d` exact; Cauchy-Schwarz variance inequality exact on rational PSD matrix; report improvement ratio `n0²/4`, `n0/2` for `n0>2` |
| 4 | report (3.5) averaged winding-loop variance hypothesis (`Var≥c_k`, `c_k/2^{-k/2}→∞`) | `COUNTEREXAMPLE` / **FALSE** (conditional on Cor. 166) | **VERIFIED**; threshold corrected: time-winding `E'≤4n0²2^{-k}` (not `2^{-k/2}`), so sufficient condition is `c_k/2^{-k}→∞`; sharp upper bounds make both impossible. Not a counterexample to `(GC*_1)`/`(CD−)` |
| 5 | Shift-origin / bounded-weight / Fourier / class-function loop-witness obstruction | `PROVED-CONDITIONAL` (Cor. 166) | **VERIFIED** at class level: any `Σ_s λ_s F_s∘c_s` with `Σ|λ_s|≤1`, `E^c_2(F_s)≤ε` has `Var≤2ε`; all averaged straight winding loops and bounded-`ℓ¹` combinations are excluded. Fine local plaquette and genuinely fibre observables are outside the class |
| 6 | Four-state reversible reflection-positive chain: `P` symmetric stochastic PSD, uniform `π`, entries as in Claim 7, gap `1/L_k`, `Var=1` after rescaling, covariance super-polynomially small | `PROVED` / `COUNTEREXAMPLE` (class) | **VERIFIED** with corrected normalisation: for `g=√w u+√(1−w)u₂`, `Var_π(g)=1/4`, `Cov_π(g)=¼[wλ_1^d+(1−w)2^{-d}]`; `f=2g` gives `Var=1` and stated Cov. At `k=20`: `log Cov≤−1249.7` vs polynomial target `log(k^{-2}d^{-8})=−147.4`; `spectrum {1,λ_1,1/2,1/2}>0`; exact entries verified |
| 7 | `β=0` actual SU(2) Wilson is product Haar; `E O_p=1`, `Var(O_p)=1/4`, disjoint plaquette covariance `0`; `(CD−poly)` fails at `β=0`; Cor. 166 coarse BP holds at `β=0` | `PROVED` / `COUNTEREXAMPLE` (outside UV-wing hypothesis) | **VERIFIED**; **new referee lemma (`PROVED`)**: for product Haar and any nonzero local `f` with base-site coordinate spans `s_μ`, `E_n(f)/Var(f) ≥ ∏_μ(n−s_μ+1)/n^4 ≥ ((n−S+1)/n)^4 → 1` (`n≥S=max s_μ`). Single plaquette exact ratio `5(1+2/n)` (`10` at `n=2`, `25/3` at `n=3`). No bounded-support local observable can be a `(GC*_1)` witness at `β=0` |
| 8 | Linear-Gaussian barrier: i.i.d. additive local modes have `E_n(f)=Var(f)`; 1D Gaussian quadratic smooth modes stay contact-dominated (`E_n/Var≈0.827` at `m²=1,n=2`); free 4D SU(2) Maxwell benchmark has `C_F^{01}(0)=0.499992371`, `C_F^{01}(1)=−0.068882573`, `ρ=0.01897981`, `r^8C_F(r)^2` positive plateau; one-step Jensen `ρ^{d_k}` inert | `NUMERICAL` (Gaussian/benchmark models only) / `PROVED` for exact identity and sign antisymmetry | **VERIFIED** independently: 1D `m²=1,n=2,L=64`: lin `0.50421`, quad `0.82795`; `m²=10,n=2,L=32`: lin `0.91124`, quad `0.99305`; new 2D finite-torus certificate: `L=4` lin `0.80000`/quad `0.91657`, `L=5` lin `0.68426`/quad `0.88523`; 4D `L=24` `r^8C_F^{01}(r)^2=(0.031851,0.033627,0.024161,0.018071,0.015323)` for `r=2..6`; does not transfer to Wilson (`(SVG-W)` OPEN) |
| 9 | Random-walk positive-term lower bounds: SU(2) centre-holonomy `−I` four-cycle has exact cancellation `(P^{2m})_{AB}=0`, `((I−tP)^{-1})_{AB}=0`; free `C_F^{01}(1)<0` | `PROVED` (exact Fractions) / `COUNTEREXAMPLE` to termwise positivity | **VERIFIED** independently (`m=1..5`, `t=1/3`) |
| 10 | rStation #2/#11/#10 strong-coupling claims as summarized by report | `CLAIMED` (AI-generated, unrefereed, no explicit licence; cite only) | **Statement fidelity: COMPATIBLE, SCOPE-LIMITED.** Exact arithmetic verified: #2 `β<1/(16(d−1))→β_W<1/12`; corner bound `4d` vs `8(d−1)` → `β<1/(8d)→β_W<1/8`, factor `3/2`; #11 `K_inv=9/7−32β>0→β_W<9/56=0.160714`, bracket `[5/32,0.188]`; ordering `1/9<1/8<9/56` (the `1/9` value is taken from report, not independently located in raw HTML here). All fixed-spacing strong-coupling; along the UV wing `β_k=k+2≥14` exceeds `9/56` by `≥87×`, so hypotheses fail; none supplies a weak-coupling two-point/covariance lower bound. `verify.py` not replayed |
| 11 | Yi Yu, Zenodo `25530047` (4D pure SU(3) Wilson, `β=6`): `0.262983≤P≤0.721948` all translation-invariant Gibbs states; conditional `0.428520≤P≤0.638572` | `CLAIMED` (AI agents, no human peer review, no Lean, no licence; cite only) | **Statement fidelity: VERIFIED against raw JSON, with minor wording precision.** Conditional hypothesis is translation+hyperoctahedral invariance, Wilson loop equations, both axial-site and diagonal-mirror reflection positivity, and (for application) uniqueness; the record explicitly does not establish nonemptiness of that class. Fixed lattice spacing, explicitly no continuum/gap claim; bounds are plaquette one-point expectations, not covariances or `BP`/Dirichlet bounds. `YY-2026-52-r10.tar.gz` (213,054,226 bytes) not downloaded or replayed |
| 12 | `(GC*_1)`, `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, `(SVG-W)` for actual 4D SU(2) Wilson along the UV wing | - | **OPEN** |

**a candidate result:** none.

---

## 1. Replication of the strongest current result

### 1.1 Sequence and quoted Cor. 166 (`PROVED`/`QUOTE`)

For even `k≥12`: `β_k=k+2`, `L_{0,k}=2^{k/2}`, `b_k=2^k`, `L_k=2^{3k/2}`, `n_k=2^k n_0` (`n_0≥2`), `d_k=⌊√(n_kL_k)⌋`. Checked in `checks.py` §1:
- `c_G=11/(3π²)=0.371511006689…`, slope `1−(3/2)c_G log 2=0.613732289750…>0`, `δ_k=β_k−c_G log L_k→∞` monotone on tested even `k`.
- Cor. 166 legality `2n_0+4≤L_{0,k}` and `log L_{0,k}≤2^k/(17k)` holds for all even `k=12..60` and `n_0∈{2,3,5,10}`.
- Sequence legality `3n_k−2≤d_k≤L_k/4` holds for `k≥K_0(n_0)`; minimal even `k`: `K_0(2)=K_0(3)=12`, `K_0(5)=14`, `K_0(10)=16`. (At `k=12, L_0=64`, `3√n_0≤2^{k/4}=8` and `√n_0≤2^{k/4−2}=2`, so `n_0≤4`; consistent with prior reports that quote `k≥12` at `n_0=2`.)
- At `k=100`: `d_k/n_k=2.373×10^7` (`≈√(L_0/n_0)`), `d_k/L_k=4.215×10^{-8}` (`≈√(n_0/L_0)`).
- Theorem 64 margin: for `c_k=k^{-2}d_k^{-8}` and `ϖ=0.5`, the comparison quantity `log(1/c_k)+log(1+d_k)−c_ϖ d_k/n_k` is `−40309` at `k=100` and `−1.379×10^{12}` at `k=200` (strongly negative), i.e. any polynomial/subexponential covariance lower bound contradicts the exponential upper bound by an enormous margin.

All of this is finite arithmetic; no Monte Carlo and no external data.

### 1.2 Coarse cube counting and sharp constants (`PROVED`)

Independent enumeration (`checks.py` §2) for `(L,n)=(4,2),(6,2),(8,2),(6,3)` confirms:
- `F_0` (time-winding average) changes by at most `R_0=4n^3/L^3` when a cube of side `n` changes (`n^3` affected loops each with trace in `[−2,2]`), Popoviciu conditional variance `≤R_0²/4=4n^6/L^6`, `L^4` cubes divided by `n^4` gives `E^c_n(F_0)≤4n²/L²`. Every cube affects exactly `n^3` loops; total incidences `n^3 L^4`.
- `F_1` (fixed-time spatial-winding average) hits the time-0 slice for exactly `n L^3` cubes; each such cube affects exactly `n^2` planes, `R_1=4n²/L²`, conditional variance `≤4n^4/L^4`; dividing by `n^4` gives `E^c_n(F_1)≤4n/L`. Total incidences `n^3 L^3`.
- At `n=2`: `E^c_2(F_0)≤16/L^2`, `E^c_2(F_1)≤8/L`; with `BP(2,1/2)` (`½Var≤E_2`) this gives `Var(F_0)≤32/L^2`, `Var(F_1)≤16/L`. At `L=L_{0,k}=2^{k/2}` these are `32·2^{-k}` and `16·2^{-k/2}`.
- Popoviciu constants are exact and attained for gauge-invariant loop observables: centre link signs can flip affected loop traces between `+2` and `−2` (oscillation `4`), so `R_0=4n^3/L^3` is exact and `(R_0/2)^2` is sharp as a deterministic Popoviciu bound.
- report's general-`n_0` bounds `8n_0^2·2^{-k}`, `8n_0·2^{-k/2}` are valid; report's `n=2` bounds improve them for `n_0>2` by factors `n_0^2/4`, `n_0/2` and coincide at `n_0=2`. (E.g. `n_0=5`: improvement `25/4`.)

### 1.3 Shift-origin/coset obstruction (`PROVED-CONDITIONAL` on Cor. 166)

- Residue decomposition `Z_L = ⊔_{r=0}^{b−1}(r+bZ_{L_0})` checked exactly for `(b,L_0)=(2,4),(4,4),(2,8),(4,8)`; counts `b^3L_0^3=L^3` (time winding) and `b^2L_0^2=L^2` (spatial winding).
- **Variance inequality:** for any real `X_s` with `Var(X_s)≤M` and weights with `Σ|λ_s|≤1`, `Var(Σλ_sX_s)=Σλ_sλ_t Cov(X_s,X_t)≤M(Σ|λ_s|)^2`. Verified in exact `Fraction` arithmetic on a PSD test matrix; equality in the independent uniform-weight case.
- Thus every translate `g_r` of `F_j∘c_s` has the same coarse-law variance `≤32/L_0²` (resp. `16/L_0`), and averaging over cosets cannot increase variance; weighted complex/oscillatory/Fourier and bounded-class-function versions fall in the same Cauchy-Schwarz class (an earlier working report, an earlier working report verified in an earlier working report; I rechecked the algebra and exact toy `Var=(1/4)≤5/16`).
- **Scope:** this rules out the entire class of weighted averages of shifted straight-path coarse pullbacks with uniformly bounded `E^c_2`; it does not rule out fine local plaquettes, nonlocal fine composites, or fibre fluctuations outside those algebras. Therefore `(GC*_1)` and `(CD−)` remain OPEN.

---

## 2. Barriers: independent replication and one new exact lemma

### 2.1 Reflection positivity + tiny gap + fixed variance is insufficient (`COUNTEREXAMPLE`, class)

Four-state chain of an earlier working report §3.1 at even `k=20` (`L_k=2^{30}`), independently recomputed in exact `Fraction`s (`checks.py` §4):
- `P = ½I + ⅛J + (λ_1−½)uu^T` with `u=(1,1,−1,−1)/2`, `λ_1=1−1/L_k`. Entries: diagonal `1/2+λ_1/4 = 3221225471/4294967296`; same-sign off-diagonal `λ_1/4 = 1073741823/4294967296`; cross-block `(1−λ_1)/4 = 1/(4L_k) = 1/4294967296 > 0`. Row sums `1`, symmetric, spectrum `{1,λ_1,½,½}>0`.
- Orthonormal basis `{½(1,1,1,1),u,u₂,u₃}` verified; `Pu=λ_1u`, `Pu₂=½u₂`.
- With `g=√w u+√(1−w)u₂`, `w=e^{−4(log d_k)²}`: `Var_π(g)=1/4`, `Cov_π(g)=¼[wλ_1^{d_k}+(1−w)2^{−d_k}]`. Rescaling `f=2g` gives `Var_π(f)=1` and `Cov_π(f)=wλ_1^{d_k}+(1−w)2^{−d_k}≤e^{−4(log d_k)²}+2^{−d_k}`.
- At `k=20`: `L_k=1.0737×10^9`, `d_k=4.745×10^7`, `d_k/L_k=0.0442`, gap `1/L_k=9.313×10^{-10}`, `log Cov≤−1249.7` while `log(k^{-2}d_k^{-8})=−147.4` (and `log10` values `−542.7` vs `−64.0`). Super-polynomial decay holds.
- **Class-level conclusion:** RP, a free-field-scale gap `1/L_k`, fixed variance, boundedness and positive-semidefinite symmetric transfer matrix do not imply any polynomial covariance lower bound `(CD−poly)`. Quantitative near-vacuum spectral weight is indispensable. This is not a Wilson measure and not a counterexample to `(CD−_poly)` for Wilson.

### 2.2 `β=0` product Haar and a new exact local-observable Dirichlet lower bound (`PROVED`/`COUNTEREXAMPLE`)

At `β=0` actual SU(2) Wilson is product Haar: `E O_p=1`, `Var(O_p)=1/4`, `E O_p²=5/4`, and disjoint plaquettes are independent (`Cov=0` at `d_k`). Exact counting (`checks.py` §5) shows:
- The number of 4D cubes of side `n` meeting at least one of the four support links of a fixed plaquette is `n²((n+1)²−1)=n^4+2n^3` (verified by enumeration `(L,n)=(8,2),(10,3)`).
- For a cube meeting the support, conditional expectation given the exterior kills `ReTr U_p` (`∫dU U=0`), so `O_p−P_xO_p=O_p` and `E[(O_p−P_xO_p)²]=5/4`; otherwise the residual is `0`. Hence
  `E_n(O_p)/Var(O_p) = 5·(n^4+2n^3)/n^4 = 5(1+2/n)` (`10` at `n=2`, `25/3` at `n=3`), which is `≥5` and never tends to `0`. This matches the `β=0` failure of `(GC*_1)` (no witness) and the `BP(2,1/2)` consistency check.
- **Referee lemma (`PROVED`, new in this slot):** let `f` be any nonzero real function of a finite link set under product Haar whose support base-sites span `s_μ` sites in coordinate `μ` (`S=max_μ s_μ`). Every 4D cube `Q_x` of side `n≥S` containing the whole support satisfies `P_x f = E f`, so `E[(f−P_x f)²]=Var(f)`. There are `∏_μ(n−s_μ+1)` such cubes (`n²(n−1)²` for a plaquette), hence
  `E_n(f)/Var(f) ≥ ∏_μ(n−s_μ+1)/n^4 ≥ ((n−S+1)/n)^4 → 1`.
  Thus **no fixed bounded-support local observable is a `(GC*_1)` witness under the product-Haar measure at `β=0`**; the contact term cannot be removed by local smoothing. (This makes the `β=0` obstruction quantitative beyond the single-plaquette computation; it does not apply at `β_k=k+2`.)
- For i.i.d. zero-mean local modes `f=Σ a_xO_x` (independent sites), `E_n(f)=Var(f)` identically on a torus (each site belongs to `n^4` cubes), rechecked numerically at `L=5,n=2`. This is the independent/short-range surrogate obstruction; it is separate from the overlapping-plaquette product-Haar computation above.

### 2.3 Linear-Gaussian barrier (`NUMERICAL` + exact identities)

All computed independently in `checks.py` §6; `E_n` uses the BP normalization `(1/n^d)Σ_{x∈Λ_L^d} μ((f−P_x f)²)` (sum over all `L^d` cubes divided by `n^d`).
- **1D massive Gaussian smooth `k=1` mode** `a_x=√(2/L)cos(2πx/L)`:
  - `m²=1,n=2,L=32/64/128`: linear `E/V = 0.51672 / 0.50421 / 0.50105`; quadratic `E/V = 0.83124 / 0.82795 / 0.82712`.
  - `m²=1,n=4,L=128`: linear `0.70105`, quadratic `0.91447`.
  - `m²=10,n=2,L=32/128`: linear `0.91124 / 0.90923`; quadratic `0.99305 / 0.99292`.
  Exact reproduction of an earlier working report values (`0.50421`, `0.82795`, `0.91124`, `0.99305`). The quadratic smooth-mode ratio stays bounded away from zero as `L→∞` (`≈0.827`); the analytic/contact term dominates.
- **2D finite-torus Gaussian certificate** (`m²=1,n=2`, smooth `cos(2πx_1/L)` mode; full `L²×L²` precision matrix inverted in double precision): `L=4` linear `0.80000`, quadratic `0.91657`; `L=5` linear `0.68426`, quadratic `0.88523`. Both stay `O(1)`; contact-dominated in finite volume as well.
- **Free 4D SU(2) lattice Maxwell** (`β=1`, momentum sum `C_F^{μν}(r e_0)=(βL^4)^{-1}Σ_{p≠0}cos(2πp_0r/L)(p̂_μ²+p̂_ν²)/λ(p)`, `λ(p)=Σ_α 4sin²(p_α/2)`):
  - `L=16`: `C_F^{01}(0)=0.499992371`, `C_F^{01}(1)=−0.068882573` (negative tensor component), `C_F^{12}(1)=+0.068867315`, `ρ=(C_F^{01}(1)/C_F^{01}(0))²=0.01897981`.
  - `L=24`: `C_F^{01}(r)` for `r=1..6` gives `r^8C_F^{01}(r)^2 = 0.004744, 0.031851, 0.033627, 0.024161, 0.018071, 0.015323` (positive plateau from `r=2`; the `r=1` point is lattice artefact). Wick's formula for the quadratic composite gives covariance `∝Σ_{a,b}(C_F^{ab})²∼c r^{-8}`, so free Maxwell satisfies `(CD−poly)` with `A=2,B=8` and, nonconstructively, `(GC*_1)` via Theorem 64.
  - One-step Jensen bound `Cov(d)≥C(0)ρ^d`: at `k=20`, `log(ρ^{d_k})=−1.88×10^8`, far below the polynomial target log `−147.4`; inert even in free Maxwell.
- **Barrier conclusion:** in linear-Gaussian/contact-dominated surrogates, smooth additive quadratic modes have `E_n/Var` bounded away from zero; the free-Maxwell `r^{-8}` lower bound is a property of the full interacting Gaussian curvature measure (two-point power law), not of a local additive smooth mode. No transfer to Wilson; `(SVG-W)` is OPEN.

### 2.4 Random-walk sign cancellation (`PROVED` exact Fractions)

Four-cycle vertices `A,B,p,q` with edge weights `A-p=+½I`, `p-B=+½I`, `A-q=+½I`, `q-B=−½I` (SU(2) centre holonomy `−I`). Exact `Fraction` matrix arithmetic (`checks.py` §7): `(P^2)_{AB}=0` (the two length-2 walks give `+1/4−1/4`), `(P^{2m})_{AB}=0` for `m=1..5`, and `((I−tP)^{-1})_{AB}=0` at `t=1/3`. Combined with `C_F^{01}(1)<0` in free Maxwell, this shows termwise-positive random-walk lower bounds are invalid for gauge-covariant kernels. Any recoverable lower bound must resolve SU(2) signs.

---

## 3. Statement fidelity and errata audit

Prior claims an earlier working report, an earlier working report, an earlier working report, `report..271`, an earlier working report verdict card and an earlier working report triage are **substantively faithful**; no fatal error, no actual-Wilson overclaim, labels proper. Confirmed errata (all non-fatal):

1. **RP normalisation factor 4 (an earlier working report §3.1, inherited in an earlier working report/an earlier working report).** With uniform `π` on 4 states and `g=√w u+√(1−w)u₂`, `Var_π(g)=1/4` and `Cov_π(g)=¼[wλ_1^d+(1−w)2^{-d}]`, not `1` and `wλ_1^d+(1−w)2^{-d}`. Rescaling `f=2g` restores `Var=1` and the displayed Cov formula. Decay conclusion unchanged. Verified & fixed as in an earlier working report.
2. **Time-winding Dirichlet bound (an earlier working report (3.0)/(0.3); repeated in summaries).** `4n_k²/L_k²=4n_0²2^{-k}`, not `4n_0²2^{-k/2}` (factor `2^{k/2}`); threshold is `c_k/2^{-k}→∞`. The variance upper bound already kills both loops; an earlier working report sharp constants `32·2^{-k}`, `16·2^{-k/2}` stand. (report's `O(2^{-k/2})` label for `8n_0²/L_0²` is a typo for `O(2^{-k})`; bound stronger.)
3. **Four-state matrix entries (an earlier working report §3.1).** "Entries are `3/4,1/4` blockwise" is approximate; exact entries are `1/2+λ_1/4` (diagonal), `λ_1/4` (same-block off-diagonal), `(1−λ_1)/4=1/(4L_k)` (cross-block). Verified at `k=20` with exact fractions; nonnegativity, stochasticity, spectrum and conclusions unchanged.
4. **Fixed-`c_0` covariance target (an earlier working report §4.1) superseded.** Free Maxwell calibrates `c_k∝(k+2)^{-2}d_k^{-8}`; `(CD−_poly)` with `c_0k^{-A}d_k^{-B}` is the right target, not fixed `c_0`.
5. **`K_0(n_0)` precision.** `k≥12` legality for all `n_0≥2` quoted loosely in some summaries; exact minimal even `k` is `K_0(2)=K_0(3)=12`, `K_0(5)=14`, `K_0(10)=16`. Not harmful (all use `k≥K(n_0)` or `n_0=2`), but state `K_0(n_0)` explicitly.
6. **Scope wording (not errors):** `(GC*_1)` and `(CD−)` are single-torus statements about actual Wilson; they do **not** assume `(H2)_diag`, dyadic towers, or mass gap. The shift-origin/loop class obstruction is not a counterexample to `(GC*_1)` or `(CD−)`; the RP chain and product Haar are class-level counterexamples only; full-range `(H2)_diag` refutation is strictly `PROVED-CONDITIONAL`.
7. **report summary precision (external).** (a) Yi Yu conditional interval hypothesis includes translation+hyperoctahedral invariance and axial-site + diagonal-mirror reflection positivity besides Wilson loop equations/uniqueness; nonemptiness is explicitly not established. (b) rStation #10 `β<1/9` number is report's summary; not independently re-located in the raw HTML in this slot (treat as `CLAIMED`). (c) rStation pages carry no explicit licence and are AI-generated/unrefereed: cite only, do not copy; `verify.py` not replayed here.

No new fatal erratum found in `GC_STAR_PROOF`, `CD_POLY_PROOF`, `UV_NOGO_PROOF`, an earlier working report or an earlier working report.

---

## 4. Integration of verified report external findings

report snapshot (2026-12-23 04:20Z) is accurate and complete for this opening. Relevance filter for `(GC*)`/`(CD-poly-W)`:

| External item (report locator) | Status / credit | Bearing on Opening 35 |
|---|---|---|
| Clay page "Unsolved" (fetched 2026-12-23) | `FACT`; cite CMI | Baseline only |
| KITP statements 3 (Nov 9) and 4 (Nov 25), 2026 | `QUOTE`; cite KITP committee (Douglas, Gross chair, Jaffe, Klebanov, Nekrasov) | Existence validation, not gap; no bearing |
| an external public claim Oct package, `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, 9,477 Lean files | `FACT` counts, `QUOTE` limits; Apache-2.0; cite pin + Shoal #8 | Wightman QFT from Wilson lattice, no unique infinite-volume limit, no mass gap; no two-point lower bound |
| Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5); 38/45 closed; map snapshot 02:33Z | `FACT`/`QUOTE`; cite Shoal, issue ids | Verification protocol and statement fidelity; no gap input |
| Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; 12,591 Lean files; SU(2), subsequential, one observable) | `FACT` metadata; cite only, do not copy | Existence comparison only; no gap |
| Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` + Hexagon `2611.00321v2`, `2611.00369v2`; Apache-2.0/CC-BY-4.0; `balaban-lean` Apache-2.0 | `CLAIMED` (unrefereed, 3D not 4D; Lean not replayed here) | Adjacent 3D gauge-Higgs mass-gap/Lean template; **not** 4D pure YM, no `(CD−)`/`(GC*)` |
| Francescato 3D SU(2) Hexagon `2612.00919v3`, `2612.03348v2` (AI-generated, CC-BY-4.0, conditional on certificate hypotheses) | `CLAIMED` | 3D not 4D; purity/seed architecture only |
| an external public claim Haldane gap (Sept 24), Grover arXiv:2611.07400, rStation #4 purity recursion | `CLAIMED`/method template | Finite-box purity bootstrap; no 4D weak-coupling input |
| rStation #2 (corner Hessian, `β_W<1/8`, purity certificates), #11 (`β_W<9/56`, forced Hessian), #10 (Dobrushin, `β<1/9`), #19/#3/#20; 20 papers, AI-generated, no licence | `CLAIMED`, unrefereed, cite only; arithmetic and scope checked here (§0 row 10) | Fixed-spacing strong coupling only; `β_k=k+2` violates hypotheses; no weak-coupling two-point lower bound |
| Yi Yu Zenodo `25530047` (created 2026-12-22T19:17:53Z; no licence; AI agents; 16 rational certificates, two checkers, corruption tests; 213 MB package) | `CLAIMED`; metadata/bounds verified against raw JSON; package not replayed | Fixed-spacing SU(3) β=6 one-point plaquette bounds; no continuum/gap; no covariance/BP/Dirichlet bound; certificate-packaging template only |
| arhancanli/yang-mills-mass-gap (no licence; WIP conditional reduction, threshold 0.058, internal AI referees only) | `CLAIMED`; cite only | Conditional one-box reduction and candidate obstructions; no `E/H1/H2/P` input |
| Smith Zenodo 24094979 (CC-BY-4.0), One Cube Hexagon `2610.00341v7` (CC-BY-4.0), v4 six-author Preprints `202611.1282.v4`, da Silva Jr Zenodo 25508176 (MIT), SYLforge, Rémondière 24287758 (CC-BY-4.0), Maloney 24628312 (CC-BY-4.0), George 23227070 (CC-BY-4.0), Agience/Sessford v0.4.3 | `CLAIMED` conditional reductions | All have open inputs; no direct estimate for `(GC*)`/`(CD−)` |
| Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Shen-Zhu-Zhu CMP 2023; Adhikari-Cao Ann. Probab. 2025 | `CLAIMED` (and peer-reviewed where noted by report) | 2D/3D/twisted/semi-strong/strong-coupling contexts; none gives 4D weak-coupling two-point lower bound; Piazza-Shen two-scale LSI is 2D only |
| Meurice arXiv:2612.06189; tensor networks `2612.04479`, `2612.16889`; tensor geometry `2612.34058`, `2612.21913` | `CLAIMED`/context | No rigorous YM inequality or gap input |
| `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, strong-coupling area law), `ColinBundschu/mass-gap` (Apache-2.0), `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0), `scottnarmstrong/yang-mills-informalization` (Apache-2.0), `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0), `math-commons/sym` (no licence), `PotterSkxawng` mirror (MITNC-1.0, not independent), full-claim repos (Eriksson AGPL, Wirkung, umpolungfish, etc.) | `CLAIMED`/`FACT` metadata; cite only where unlicensed | Statement fidelity / Lean templates / flood log; no proof input for this opening |
| v5 six-author DOI 404 (Crossref/DataCite/DOI handle), One Cube v8/v9 404, Jacobsen 2506.00284 withdrawn by arXiv admin | `FACT` from report | Do not cite v5/v8/v9 as existing; do not count mirrors/flood |

**Net external conclusion:** no external result in report supplies a 4D weak-coupling covariance/variance lower bound, a genuine fine/fibre witness, or a theorem transferring strong-coupling LSI/Gibbs bounds to `β_k=k+2` on the UV wing. All external candidates are either adjacent lower-dimensional, fixed-spacing strong-coupling, conditional on open inputs, or unrefereed AI-generated. This agrees with report's "not usable" list. All credit lines are retained here (Shoal, an external public claim pin `319ecd5`, Alpöge-Sussman cite-only, KITP, Goldstein-Guevara/Armstrong, Francescato, Grover/an external public claim Haldane, rStation URLs, Yi Yu Zenodo `25530047`, arhancanli, Smith, One Cube, v4/4Y-M, da Silva/SYLforge/Rémondière/Maloney/George/Agience, Misumi/Shen/Piazza-Shen/Nissim/SZZ/Adhikari-Cao, Meurice, bharathsrivats, ColinBundschu, AIdevsmartdata, scottnarmstrong/humanise). No unlicensed files were copied.

---

## 5. Remaining exact targets and OPEN items

1. **`(CD−_subexp-subseq-W)` (highest-leverage analytic target):** fixed bounded local real gauge-invariant `O`, infinite even `k_m→∞`, `3n_{k_m}−2≤r_m≤L_{k_m}/4`, `r_m/n_{k_m}→∞`, and `|Cov_{μ_{k_m}}(O_0,O_{r_m e_0})|≥c_m` with `log(1/c_m)+log(1+r_m)=o(r_m/n_{k_m})`; polynomial `c_m=c_0k_m^{-A}r_m^{-B}` suffices (free Maxwell calibration `A=2,B=8`). **OPEN** for actual Wilson. Proving it refutes full-range `(H2)_diag` (conditional on Cor. 166/102) and, in all-`k` form, gives `(GC*_1)`. Equivalent spectral form: near-vacuum weight `ν_k([1−δ_k,1])≥c_k/2` with `δ_k=O((log(1/c_k)+O(1))/r_k)`.
2. **Direct `(GC*_1)` genuine fine/fibre witness:** bounded real gauge-invariant `f_k` not in any shifted coarse-pullback algebra (nor an average of those), with `E'_{n_k}(f_k)/Var(f_k)→0`. **OPEN**. Excluded: averaged straight winding loops, bounded-weight/Fourier/class-function loop combinations, shifted coarse pullbacks with bounded `E^c_2`, local bounded-support observables at `β=0` (new lemma §2.2), additive i.i.d. local modes (`E_n/Var=1`), Gaussian quadratic smooth modes (contact-dominated). A candidate must be genuinely nonlocal/renormalized or exploit fine fibre fluctuations at `β_k=k+2`.
3. **`(SVG-W)` / `(GI-LM)`: uniform small-volume weak-coupling gauge-invariant Gaussian comparison / low-momentum two-point theorem.** **OPEN** (`PROOF SKETCH WITH GAPS`). Free-Maxwell `r^{-8}` and Theorem 64 show the route is non-singular at the Gaussian end; no transfer to interacting Wilson.

**Explicit OPEN / blockers for this slot:** (i) actual-Wilson `(GC*_1)`/`(CD−)` remain open - no proof and no actual-Wilson counterexample; (ii) no a candidate result; (iii) Yi Yu 213 MB certificate package not downloaded/replayed, so its exact rational certificates and checkers are `CLAIMED` only; (iv) rStation `verify.py` and Lean builds not replayed; (v) SPIN-positivity character-nonuniformity checks from report are cited via an earlier working report, not re-run here; (vi) `β<1/9` in rStation #10 not independently re-located in raw HTML; (vii) all Gaussian/Maxwell numbers are finite double-precision `NUMERICAL` checks, not Wilson theorems.

---

## 6. Files and reproducibility

- `REPORT.md` - this referee/replication verdict card.
- `checks.py` - pure Python 3 stdlib, deterministic; sections 1-8 as above.
- `checks.log` - captured output: **99 PASS / 0 FAIL**, `ALL CHECKS PASSED` (`python3 the working archive` or `python3 the working archive`; `runner2.py` is a subprocess wrapper that writes `checks.log`).
- `extract_notes.py` - text extractor for report raw HTML/JSON comparators (data only).
- `smoke.py` - trivial harness sanity check.

No shared file, other slot, or `the public repository` was edited. Any public release is routed through `the release process/submit_public.py --wave report --slot report` to the private inbox; the permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review, commit and push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
