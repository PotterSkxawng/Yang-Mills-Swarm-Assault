# Independent reproducibility kernel: fibre margin, exact Gaussian spectra, hidden-mode counterexamples, and consumer constants

**Date:** 2026-12-23 · Pure-stdlib reproducible package.
**Scope:** exact rational algebra/computation and model-class counterexamples, plus an independent rerun manifest. **Nothing here is an actual 4D SU(2) Wilson proof; actual Wilson uniform fibre margin remains `OPEN`.**

## 0. Verdict

1. **Independent exact rerun passes 236/236 rational assertions** (`certify_exact.py`, pure Python 3.9 stdlib, no floats in any PASS assertion): two-`α` bridge + equality cases, fibre-factor sandwich, S1/S2/T_x/RP Gaussian sectors, product-Gaussian Wick counts and exact local-pair chaos spectra `m=1..8`, incidence counts, and exact massive first-chaos PSD/eigenvector certificates (`117/110` and `839/770`).
2. **Independent exact hidden-line Ising rerun passes 7/7** (`hidden_ising.py`, exact integer floor/ceil brackets): `E'/Var` brackets decrease from `[2.28455704e-1, 2.28455708e-1]` (`t=2`) to `[5.00300209e-9, 5.00300209e-9]` (`t=100`), with Var from `0.491209` to `0.999999962`. This certifies the class-level counterexample quantitatively and we give a rigorous `O(t^{-4})` asymptotic proof.
3. **New formalized statements:** exact two-`α` equality characterization; exact fibre-factor sandwich with conditional `(W)⇔M2` constants and sharp counterexamples; exact all-`m` local-pair Gaussian spectrum formula with rational charpoly certificates; rigorous hidden-line decay theorem; exact latent-global-mode `λ_min(D_block)=0` counterexample in legal tower geometry.
4. **Artifact/errata flags:** `report/hidden_run.py` has a hard-coded absolute import of `report/transverse2d.py` (not self-contained); `report/z2_2d.py` `Lat.ends` decodes vertical edge index as `k//Ly` instead of `k//Lx` for the rectangular `4×2` torus (source bug; cannot be used as a literal 4x2 torus rerun without correction); report/124 use edge-interior exterior masks while report/128 state a base-site cube convention, and an earlier working report itself flags this as `OPEN` in §1.3. Our independent 4x2 Z2 Lanczos pilot did not match the reference table and is **not** claimed; the Z2 finite spectrum below is quoted from report/124/128 only.

## 1. Exact fibre-margin / two-`α` backbone (`PROVED`)

Let `T=n'^{-d}Σ_x(I-P'_x)=[[A,C],[C*,D]]>0` on `H_c⊕H_v`, `κ=||A^{-1/2}C D^{-1}C^*A^{-1/2}||`, `α_D=||D^{-1}||`, `α_SDPI=||(T^{-1})_{vv}||=1/λ_min(D−C^*A^{-1}C)`, `τ=||D||`, `W=n'^2 Λ`, `Λ=||C^*A^{-1/2}||^2`.

**Theorem 1 (two-`α` bridge, with equality cases).** Put `Y=D^{-1/2}C^*A^{-1}C D^{-1/2}` (`0≤Y`, `||Y||=κ`). Then `S:=D−C^*A^{-1}C=D^{1/2}(I−Y)D^{1/2}` and
\[
\alpha_D\le \alpha_{\rm SDPI}\le \frac{\alpha_D}{1-\kappa}.
\]
Moreover: (i) `α_SDPI=α_D` iff some `λ_min(D)`-eigenvector `f` satisfies `Cf=0`; (ii) `α_SDPI=α_D/(1-\kappa)` iff some `λ_min(D)`-eigenvector `f` has `D^{1/2}f` a `κ`-eigenvector of `Y` (equivalently `Y D^{1/2}f=κ D^{1/2}f`). Scalar blocks attain both; `A=1,D=diag(2,1),C=(1/2,0)` gives `κ=1/8, α_D=α_SDPI=1<8/7` (lower equality with `κ>0`).

*Proof.* `S≤D` gives the left inequality and equality (i) because both are PSD. `Y≤κI` gives `S≥(1−κ)D`, hence the right inequality; equality of the lower bounds for `S` and `(1−κ)D` holds exactly when a minimiser `f` of `D` lies in `ker D^{1/2}(κI−Y)D^{1/2}`. ∎

**Theorem 2 (fibre-factor equivalence).** For every positive block,
\[
\tau^{-1}W\ \le\ n'^2\kappa\ \le\ \alpha_D W\ \le\ \alpha W,\qquad \alpha=||T^{-1/2}PT^{-1/2}||.
\]
Consequently, on a class with uniform `α_D≤a_0` and `τ≤c_0`: `(W)_K` (`W≤K`) is equivalent to `M2`: `κ≤K_M/n'^2` with `K_M=a_0K`, and `M2` implies `W≤c_0K_M`; i.e. `(W)` and `M2` are quantitatively equivalent **only** with the fibre/upper bounds. S1 (`A=1,C=1/n',D=1/n'^2`: `W=1,κ=1,τ→0,α_D→∞`) kills `(W)⇒M2` without `α_D`; S2 (`A=1,C=1,D=n'^2`: `κ=1/n'^2,W=n'^2,τ→∞,α_D→0`) kills `M2⇒(W)` without `τ`; RP Gaussian `ρ=1/16` gives exact `A=47/1472,D=77/1472,C²=675/1472²,κ=675/3619,Λ=675/69184,α_D=1472/77,τ=77/1472` and `W=n'^2Λ→∞` while `α_D,τ` stay bounded; fixed `V=1,ρ=1/N→0` gives `D~5ρ/6→0, α_D~6/(5ρ)→∞, Λ~ρ/6→0, κ→1/5` (exact rational checks `N=16,100,1000,100000`, `|κ−1/5|<10/N`).

**Separation (exact, report §2.1 re-certified).** `a=1/2,c=3/10,d=1` gives `κ=9/50, α_D=1, α_SDPI=50/41`; with `C_A^0=11/10, δ=1/11`, `(1−δ)C_A^0=α_D=1` yet `C_A^0>α_SDPI` fails and `ρ=α_D/C_A^0=10/11`, `η=κ/(1−ρ)=99/50>1`. Thus a fibre margin alone never implies the exact SDPI margin; `η<1` is the extra condition.

## 2. Product-Gaussian / product-Haar exact results (`PROVED` + exact certificates)

**All-chaos theorem.** In product Gaussian (any `d`, legal torus, straight `b=2` pairs), in the Wick occupation basis `T` is diagonal with eigenvalue `N_hit(S)/n'^d≥1` on nonempty support `S`; `f=He_m(φ_0)−He_m(φ_1)∈H_v` attains `1`. Hence `λ_min(D_block)=α_D^{-1}=1` for all `m`, all `d`, all legal tori. Exhaustive hit-count checks: 1D `M∈{6,8,10}`, `n'∈{2,4}` over all nonempty supports; 2D `M=4,n'=2` over all `65535` nonempty supports; minimum is exactly `n'^d` and only single-site supports attain it.

**Local-pair exact chaos-`m` spectrum (`PROVED`, exact rational charpolys `m=1..8`, `n'=2,4,8,16,32`).** On one twin pair in chaos `m`,
\[
\sigma(D_{\rm block},m)=\{1\}\ (m=1),\qquad
\{1,\ 1+2^{1-m}/n'\}\cup\{1+1/n'\}^{m-2}\ (m\ge2).
\]
Proof: orthonormal `e_{a,b}` pair basis, `T=(1+1/n')I−(1/n')(Π_++Π_-)`, `W=span(v_+,v_-)`, `||P_W q||²=2^{1-m}`, compression of rank-2 `W` to `V=q^\perp` has eigenvalues `{1,1−2^{1-m},0^{×(m-2)}}`. Our rational charpoly of `G_V^{-1}B_V` matches the predicted factored polynomial for every tested `(m,n')` (40 exact checks). Chaos-2 corollary: full fine spectrum `{1,1,1+1/n'}`, `A=1+1/(2n')`, `D_block` eigen `{1,1+1/(2n')}`, `κ=1/(2n'+1)^2` (reproduces report correction to report).

**Product Haar gauge-invariant floor (`PROVED`, scope-sensitive).** Legal torus: every nonconstant gauge-invariant function has closed-walk support with cube-hit `N_hit≥(n'+1)^2n'^2`, so `λ_min(D_block^gi)≥(1+1/n')²`, equality by all-fibre unit plaquette. Direct 2D incidence count `N_hit=(n'+1)^2` for `n'=2,4,6` verified. **Sub-legal `4×2,n'=2` caveat:** the short y-wrap loop has `N_hit=4` giving `T`-eigenvalue `1`, and even the unit-plaquette ratio is `6/4=3/2<9/4`; hence the legal-torus floor does not apply to the 4×2 toy. This reconciles report §1.3/§2.4 with the `m=0` row `λ_min=1` in report/124/125.

## 3. Massive 1D Gaussian exact first-chaos certificates (`PROVED` finite-dimensional)

Using exact rational periodic precision/covariance and exact `C`-orthogonal projections, `certify_exact.py §E` certifies by rational congruence PSD elimination plus an explicit rational kernel/Rayleigh witness:
- `M=8,L=4,n'=4,m²=1`: `λ_min(T_0|fibre)=117/220`; `a=M/n'=2` ⇒ `λ_min(D_block)=117/110`.
- `M=6,L=3,n'=4,m²=1`: `λ_min(T_0|fibre)=839/1155`; `a=3/2` ⇒ `λ_min(D_block)=839/770`.
Both `D_block>1`; the `m≥2` massive rows remain NUMERICAL from report/124 (`1.04877,1.03482,1.02772` at `M=8`) and are not independently re-certified here.

## 4. Hidden-mode counterexamples (`COUNTEREXAMPLE` class-level; decay `PROVED`)

**(A) Exact latent-global-mode zero fibre gap (`PROVED`, nonlocal Gaussian, legal geometry).** On a legal fine torus with block pairs `(e,0),(e,1)`, let `x_{e,0}=φ_e+σ`, `x_{e,1}=φ_e−σ` with iid `N(0,1)` `φ_e,σ`. The law is centered, full-support Gaussian, with product-Gaussian coarse field `c_e=√2φ_e` independent of `σ`. Every cube exterior contains a complete coarse pair: the complement interval along a coordinate has length `M−n'=2n+8≥3`, hence contains an aligned adjacent pair, and `σ=(x_{e,0}−x_{e,1})/2` is measurable from it. Thus `P'_xσ=σ` for all `x`, `Tσ=0`, `σ∈H_v`, so `D_block σ=0` and `λ_min(D_block)=0, α_D=∞`. Positivity/full support/Gaussian coarse law alone cannot give a uniform fibre gap.

**(B) Full-support gauge-invariant hidden-line Ising family (`3D toy`, `PROVED` decay + exact brackets).** Fine torus `(Z_8)^3`, straight-path `b=2`, 16 hidden x-winding lines at `(y odd,z even)`, zero-field nearest-neighbour Ising weight `t^{#agree}` (`t=e^{2J}>1`) on the 4×4 transverse torus; all other links Haar. `μ_t` is gauge-invariant, full-support, product-Haar coarse, locally Haar off complete hidden lines. On the 64 cube footprints (16 distinct blocks, all size 4, multiplicity 4), the trial `f=(1/16)Σσ` is gauge-invariant and vertical with `E[f|c]=0`, `Var(f|c)=Var(f)`, so `λ_min(D_block)≤E'/Var`.
Exact integer enumeration (16 spins, 32 edges, 4096 exterior classes per block) gives exact rational brackets:
| t | J=½ln t | `E'/Var` bracket | Var(f) |
|---:|---:|---|---:|
| 2 | 0.3466 | `[86188926253/377267560576, 86188927741/377267560576]` = `[0.228455704,0.228455708]` | 0.491209088 |
| 3 | 0.5493 | `[283468408454969/17705337240305664, 283468408455341/17705337240305664]` ≈ `0.0160103366` | 0.921331092 |
| 10 | 1.1513 | ≈ `[5.32228262e-5, 5.32228262e-5]` | 0.999610377 |
| 100 | 2.3026 | ≈ `[5.00300209e-9, 5.00300209e-9]` | 0.999999962 |
All brackets are exact rationals; `t=100` upper `<10^{-6}` certified. **Asymptotic theorem (`PROVED`):** as `t→∞`, non-ground configurations cost at least 4 disagreeing edges (any nonempty spin set in the 4×4 torus has edge boundary ≥4), so `P(non-ground)=O(t^{-4})`, `Var(f)→1−O(t^{-4})`, and for each block `bv(T)=O(t^{-4})` (outside non-ground contributes `O(t^{-4})·16²`; outside ground has conditional disagreement `O(t^{-4})`); hence `E'/Var=O(t^{-4})→0` and `inf_t λ_min(D_block)=0` along `t→∞`. Thus no uniform positive fibre margin follows from gauge invariance + full support + locally-Haar/product-Haar structure; this is a non-Wilson/3D-toy obstruction, not an actual Wilson counterexample.

## 5. Consumer bridge to mass-gap routeI SDPI (`PROVED` conditional constants)

If on every tower rung `λ_min(D_block)≥λ_0` (i.e. `α_D≤a_0=1/λ_0`) and either
- weighted coherence `(W)_{K_W}` holds, then `κ≤a_0 K_W/n'^2=a_0K_W/(4n_{j-1}²)`;
- or `R_coh≤C n'^3` holds, then `κ≤α_D C/n'=a_0 C/(2n_{j-1})`, i.e. report N3 with `K_2=a_0 C/2`.

Then the published consumer chain applies with explicit constants: cross leakage `δ²≤α_D β_0 κ/(1−κ)²` (N5), fixed-margin Gram closure `C_B≤1+(K_0+2K_1+4C_A^0K_1/m)/n` for `n≥max(4,K_0+2K_1)` (N6; threshold corrected), Schur-capacity closure `C_B≤(1+K_1/n)/(1−K_2/(δn))` with sharp `n≥KK_2/δ` and repair `K=2(K_1+K_2/δ)` for `n≥2K_2/δ` (N7), and `(H2)_diag` tower product `exp((2+√2)K/√n_1)`/Theorem A′ gap `m*=16ϖ/(625e²ℓ)` only after those inputs (N10-N11). A uniform fibre margin is thus a genuine sufficient input factor, but Theorem 1/Separation shows it alone does not replace the exact `α_SDPI` margin or `η<1`; actual Wilson `(W)`, `R_coh≤Cn'^3`, uniform `α_D`, `(H2)`, `BP_loc` and the mass gap remain `OPEN`.

## 6. Reproducibility manifest and audit

See `MANIFEST.md` and `manifest.json` (generated): Python 3.9.6, standard library only (`fractions`, `math`, `collections`, `sys`), deterministic, no network, no writes outside the package.
- `py certify_exact.py` → `certify_exact.log`: **PASS=236 FAIL=0** (~49 s).
- `py hidden_ising.py` → `hidden_ising.log`: **PASS=7 FAIL=0** (~5 s).
- Inputs read-only: report/360/376 ledgers, report/124/125/128/129 opening-14 reports+scripts, earlier working reports, report/transverse2d.py, report, report/207.
- Artifact flags: `report/hidden_run.py` non-self-contained hard-coded import; `report/z2_2d.py` vertical-index bug (`k//Ly` vs `k//Lx`); cube-convention mismatch (edge-interior vs base-site) across report/124 vs report/128, already flagged `OPEN` by report §1.3; report `run_gauss_extra.py` m=4 ~190 s pure stdlib runtime note; our independent 4×2 Z2 Lanczos pilot (`z2_toy.py`, `z2_toy.log`) did not match reference and is **flagged failed/unclaimed**, not used in any proof or constant.

## 7. Exact labels

- `PROVED`: Theorems 1-2 and equality cases; Sharpness families S1/S2/T_x/RP arithmetic; product-Gaussian all-chaos theorem and local-pair spectrum formula; legal-torus product-Haar floor `(1+1/n')²`; massive first-chaos exact pencils `117/110`, `839/770`; latent-global-mode `λ_min(D_block)=0`; hidden-line Ising `O(t^{-4})` decay theorem and exact rational brackets.
- `NUMERICAL`: massive Gaussian chaos `m≥2` spectra (from report/124, not re-certified); 2D Z2 finite `4×2` table (from report/124/128, independent rerun not matched and flagged).
- `COUNTEREXAMPLE` (class-level, non-Wilson): latent-global-mode Gaussian; hidden-line Ising family; S1/S2/RP blocks.
- `OPEN`: actual 4D SU(2) Wilson uniform `λ_min(D_block)≥λ_0>0`, `(W)`/M2/`R_coh≤Cn'^3`, exact SDPI bridge constants for Wilson, `(H2)` and mass gap; 4×2 Z2 base-site vs edge-interior convention adjudication.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
