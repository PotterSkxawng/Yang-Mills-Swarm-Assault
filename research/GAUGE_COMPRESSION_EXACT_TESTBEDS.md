# E1 Exact Computation/Certification: gauge compression, physical kernels, and flux-sector testbeds

**Role:** Campaign C15, E1 Computation/Certification 1 · **Date:** 2026-12-23
**Labels:** `PROVED` = exact finite-lattice rational algebra at stated finite toy parameters; `NUMERICAL` = float/coarse scan only (not used for main constants); `OPEN` = actual 4D SU(2) Wilson targets. All finite toys are explicitly not 4D SU(2) Wilson.

---

## 0. Verdict at a glance

1. **Exact finite-`β` 1D compression theorem (`PROVED`, finite 1D Z2 toy).** For the 4-link Z2 cycle → 2-link coarse ring (`n'=2,n=1`) with any holonomy-biased gauge-invariant measure `μ_q` (mass `q` on holonomy `+1`, `1−q` on `−1`), the exact characteristic polynomial of `L'` on the gauge-variant block `A'^⊥` is
   \[
   \det(\lambda I-L'|_{A'^\perp})=(\lambda-1)^4(\lambda-2)^6(\lambda-(1+q))^2(\lambda-(2-q))^2 .
   \]
   Hence `λ_min^⊥ = 1` for every `q∈[0,1]`; on the gauge-invariant block `E'(h)=E^c(h)=8q(1−q)` so `C_B^{min,gi}=1`; the exact frontiers are **gauge-invariant** `(C_A=0,C_B=1)` and **full** `(C_A=1,C_B=1)`, independent of `q`, with exact rational LDL certificates that `S(1,1)` holds on full mean-zero. Bias changes the physical scale `8q(1−q)` but cancels from both compression constants.

2. **Exact 2D Z2 flux-sector H2 table (`PROVED` finite-lattice rational algebra; toy 2×2→1×1, `n'=n=1`, `m=tanhβ=1/2`).** Vacuum (`η` all `+`) and twisted (`∏η=−1`) flux classes are different Gibbs measures with different exact H2 frontiers:
   - `S(1,1)` fails in every sector.
   - Vacuum: `C_A^{sep}∈(12405/4096,6205/2048]=(3.028564,3.029785]`, `C_B^{sep}∈(1055/256,16885/4096]=(4.121094,4.122314]`; Pareto `C_B^min(4)∈(6.948242,6.949463]`, `C_B^min(5)∈(5.128174,5.129395]`, `C_B^min(10)∈(4.431152,4.432373]`.
   - Twisted (`p0`): `C_A^{sep}∈(10645/4096,5325/2048]=(2.598877,2.600098]` (contains `13/5`), `C_B^{sep}∈(5205/2048,10415/4096]=(2.541504,2.542725]`; Pareto `C_B^min(3)∈(2.586670,2.587891]`, `C_B^min(4)∈(2.570801,2.572021]`, `C_B^min(5)∈(2.563477,2.564697]`, `C_B^min(10)∈(2.551270,2.552490]`. Twisted `p012` gives the same `C_A^{sep}` bracket and explicitly agrees in the coarse probe.
   - Thus a frustrated flux sector can **lower** the finite intermediate-law H2 constants (vacuum `C_B^{sep}≈4.12` vs twisted `≈2.54`), so vacuum-sector data do not determine twisted sectors; the campaign quantifier must be `sup_w`.

3. **Exact 2D physical low-momentum covariance (`PROVED`").** At `m=1/2` on the 2×2 torus (`σ_p∈{±1}` plaquette signs):
   - vacuum: `⟨σ_p⟩=10/17` for all `p`, `Cov(σ_p,σ_p)=189/289`, `Cov(σ_p,σ_q)=36/289` (`p≠q`), exact eigenvalues `9/17` (×3), `297/289`; zero-momentum variance `Var(Σ_p σ_p)=1188/289`.
   - twisted `p0`: `⟨σ⟩=(-2/5,2/5,2/5,2/5)`, covariance `21/25` diagonal, `+4/25` at `(0,1),(0,2),(0,3)`, `−4/25` among `(1,2),(1,3),(2,3)`, exact eigenvalues `1` (×3), `9/25`; `Var(Σσ)=84/25`. The kernel changes with the flux class, not merely by a gauge artifact.

4. **Exact 3D Z2 2×2×2 flux-sector audit + new low-momentum susceptibility (`PROVED` exact integer/Fraction algebra; 131072 gauge orbits per sector).** All four a prior report sector partition polynomials and all `Z_w(1/2)` values are reproduced exactly (no erratum). New exact sector-dependent action-density observables (`S=Σ_p σ_p`, `T=Σ_p(−1)^{x+y+z}σ_p`, `m=1/2`):
   | `|w|` | `Z_w(1/2)` | `Z_w/Z_0` | `E[S]` | `Var(S)` | `Var(T)` |
   |---:|---:|---:|---:|---:|---:|
   | 0 | `36737377/128` | `1` | `656759280/36737377 ≈17.877` | `55688462864513496/1349634868840129 ≈41.262` | `218927448/36737377 ≈5.959` |
   | 1 | `22593825/128` | `0.6150092` | `6250536/502085 ≈12.449` | `7897394707896/252089347225 ≈31.328` | `26378424/2510425 ≈10.508` |
   | 2 | `15667425/128` | `0.4264710` | `106464/12895 ≈8.256` | `12518666056/498843075 ≈25.095` | `2954264/193425 ≈15.273` |
   | 3 | `11763873/128` | `0.3202154` | `8760/1793 ≈4.886` | `214981928/9644547 ≈22.291` | `3112/163 ≈19.092` |
   `E[T]=0`, `Cov(S,T)=0` in all sectors, while `Var(T)` grows by factor `3.20` from vacuum to maximal flux. Thus both the physical zero-momentum kernel and the staggered kernel are flux-sector dependent.

5. **Separating criterion (`PROVED` finite algebra / inherited T1).** On a gauge-invariant measure the H2/BL operators reduce as `X=X_{gi}⊕X_⊥`; `X_⊥` contributes **only** to the additive pure-gauge `C_A` floor `1/λ_min^⊥` and has `Q=0,T_c=0`. Gauge artifact = a violation confined to `A'^⊥` (removable at cost `C_A≥1/λ_min^⊥`, exact value `1` in the 1D finite-`β` toy); physical obstruction = a violation surviving on `A'` and/or changing with flux/twist sector or physical low-momentum kernel (the 2D/3D tables above). Actual 4D SU(2) Wilson constants, actual Wilson `λ_min^⊥`, and a Wilson flux-sector-uniform theorem remain **OPEN**.

---

## 1. Exact 1D finite-`β` compression theorem

Setup: `E=4` periodic Z2 chain, links `U_e∈{0,1}`, gauge group `Z2^4` with `(g·U)_e=U_e⊕g_e⊕g_{e+1}`; coarse map `c(U)=(U_0⊕U_1,U_2⊕U_3)` onto 2 coarse links; `n'=2`, `n=1`; canonical forms `L'=(1/n')Σ_x(I-P_x)` and `L_c=(1/n)Σ_y(I-P_y^c)`. Measure `μ_q` is uniform inside each holonomy orbit, total mass `q` on even parity `h=+1`, `1−q` on odd `h=−1` (so `μ_q` is gauge invariant and `h(U)=(-1)^{ΣU}` is the unique nonconstant gauge-invariant mode). All matrices are exact `Fraction`s (`exact_1d.py`).

**Theorem 1 (`PROVED` finite finite-`β` toy).** For every `q∈[0,1]`:
1. `Qh=h`, `Ph=0`, and `E'(h)=E^c(h)=8q(1−q)`, so on the gauge-invariant block `C_A^{min,gi}=0` (no fibre term) and `C_B^{min,gi}=1`.
2. The operator `L'` on `A'^⊥` (14-dimensional orbit-difference subspace) has exact characteristic polynomial
   \[
   (\lambda-1)^4(\lambda-2)^6(\lambda-(1+q))^2(\lambda-(2-q))^2,
   \]
   hence `λ_min^⊥=1` for all `q`.
3. The full-space Pareto frontier is exactly `C_A^{min,full}=1`, `C_B^{min,full}=1`; `S(1,1)` holds on full mean-zero (checked by exact rational LDL at `q=1/2,2/3,3/4,4/5,9/10`; equality on the `h` mode and at the `λ=1` eigenmodes).
4. The full-vs-gauge gap is purely the pure-gauge floor `1/λ_min^⊥=1` and is independent of the holonomy bias `q`; the physical `C_B` constant is `1` in both spaces.

Exact check output (`run_1d.log`): at `q=1/2`, roots `{1^4,2^6,(3/2)^4}`, `S(1,1)` PSD true; at `q=9/10`, roots `{1^4,2^6,(11/10)^2,(19/10)^2}`, `S(1,1)` PSD true; all five `q` values satisfy exact charpoly factorization and `a=b=8q(1−q)`. This realizes the prior report T1 finite-`β` floor in a closed exact example and confirms the prior report factor-2 normalization erratum (canonical 1D values are `(C_A=0,C_B=1)` gi and `(1,1)` full).

---

## 2. Exact 2D Z2 2×2 torus: vacuum vs twisted flux sectors

Model (`exact_2d.py`): fine 2×2 torus (8 links, 32 gauge orbits), coarse 1×1 torus (4 orbits), `n'=n=1`, straight block map `c`; plaquette weight `W(U)=∏_p(1+m η_p σ_p)`, `m=1/2`, `η` vacuum `++++` or twisted (`∏η=−1`). All orbit weights and conditional expectations are exact `Fraction`s; H2 feasibility `L'−(1/C_A)P−(1/C_B)T_c ⪰ 0` on mean-zero is certified by exact rational LDL. (This is a sub-legal toy geometry; it is a finite benchmark, not 4D SU(2).)

**Exact partition/means/covariance (`run_2d.log`, `run_2d_twisted.log`).**
- Vacuum: `Z_orbits=Σ_a W_a=272`; `⟨σ⟩=(10/17)^4`; `Cov` diagonal `189/289`, off `36/289`; eigenvalues `9/17` (×3), `297/289`; `Var(Σσ)=1188/289`.
- Twisted (`p0`): `Z_orbits=240`; `⟨σ⟩=(-2/5,2/5,2/5,2/5)`; `Cov` as printed in §0; eigenvalues `1` (×3), `9/25`; `Var(Σσ)=84/25`. Twisted `p012` has the reflected mean pattern and identical eigenvalues.

**Exact H2 brackets (bisection of exact rational LDL predicates; `[lo,hi]` means infeasible at `lo`, PSD at `hi`).**

| sector | `C_A^{sep}` | `C_B^{sep}(C_A=∞)` | `C_B^min(3)` | `C_B^min(4)` | `C_B^min(5)` | `C_B^min(10)` |
|---|---:|---:|---:|---:|---:|---:|
| vacuum | `(12405/4096,6205/2048]` | `(1055/256,16885/4096]` | infeasible | `(7115/1024,28465/4096]` | `(21005/4096,10505/2048]` | `(9075/2048,18155/4096]` |
| twisted `p0` | `(10645/4096,5325/2048]` | `(5205/2048,10415/4096]` | `(10595/4096,1325/512]` | `(5265/2048,10535/4096]` | `(2625/1024,10505/4096]` | `(5225/2048,10455/4096]` |

Exact decimal endpoints: vacuum `C_A^{sep}∈(3.028564,3.029785]`, `C_B^{sep}∈(4.121094,4.122314]`; twisted `C_A^{sep}∈(2.598877,2.600098]`, `C_B^{sep}∈(2.541504,2.542725]`. `S(1,1)` PSD is **False** in both sectors (`C_A^{sep}>1`), reflecting finite-volume/cube-boundary loss in this toy. The twisted sector lowers `C_A^{sep}` by ~14% and `C_B^{sep}` by ~38% relative to vacuum, and its Pareto curve is uniformly below vacuum at matching `C_A`. Twisted `p012` gives the same `C_A^{sep}` bracket and matches `p0` at the coarse probe. Consequently any flux-uniform estimate must take `max_w`, and the exact physical kernel (covariance/zero-momentum variance) also distinguishes sectors.

---

## 3. Exact 3D Z2 2×2×2 flux-sector audit and low-momentum kernels

Model (`exact_3d_flux.py`): 24 links, 8 sites, 24 plaquettes; spanning-tree gauge fix leaves 17 free bits = 131072 orbits; eight closed `Z2` 't Hooft cocycles `η^w`, `w∈Z2^3` (verified closed: even parity on every cube boundary). Exact integer accumulation of `(k,Σσ,T)` for each orbit gives exact partition polynomials and `m=1/2` weighted moments.

**Audit (`run_3d.log`, `run_audit.log`).** Our four Hamming-weight polynomials are bit-for-bit identical to `flux_polys.txt` for all coefficients `m^0..m^24`; `Z_w(1/2)` reproduces `(36737377,22593825,15667425,11763873)/128`; all `[m^0]=[m^24]=2^17`; all sectors of equal Hamming weight share a polynomial; every nontrivial sector first splits from vacuum at `m^4` with `[m^4](Z_w−Z_0)=−4|w|2^17`. The 2D 4×2 flat-toron audit reproduces `W_flat/W_tot=6561/32896` exactly with `W_tot^{orbits}=131584`, `W_flat^{orbits}=26244`; the raw-link value in a prior report `full_floor_2d.log` is `2^7×131584=16842752` (orbit-size convention, not an erratum). Corner covariance eigenvalues `1/4,2/9,1/9` at `m^2=0,1,10` are confirmed. No inherited constant audited here required correction.

**New exact low-momentum observables (`S=Σ_p σ_p`, staggered `T=Σ_p(−1)^{x+y+z}σ_p`, `m=1/2`).** Full values in §0 table and `run_3d.log`: `E[S]=656759280/36737377, 6250536/502085, 106464/12895, 8760/1793` for `|w|=0,1,2,3`; `Var(S)=55688462864513496/1349634868840129, 7897394707896/252089347225, 12518666056/498843075, 214981928/9644547`; `Var(T)=218927448/36737377, 26378424/2510425, 2954264/193425, 3112/163`. In every sector `E[T]=0` and `Cov(S,T)=0`. Thus twisting reduces the mean action density by factor ~3.66 while **increasing** the staggered low-momentum variance by factor ~3.20; the physical low-momentum kernel is strongly sector dependent even though first splitting of the partition function is only `m^4`.

---

## 4. Criterion separating gauge artifacts from physical obstructions

Inherited reduction (a prior report T1/T3; verified here on 1D exact matrices): `P_x,Q,T_c,L'` commute with gauge averaging, so `L²(μ')=A'⊕A'^⊥`, `X=X_{gi}⊕X_⊥`, and `S(C_A,C_B)` on full space is equivalent to the compressed inequality on `A'` plus the pure-gauge scalar condition `L'_{⊥}⪰C_A^{-1}I`. Therefore:

- **Gauge artifact:** any failure that disappears once `C_A≥1/λ_min^⊥` and lives entirely on `A'^⊥` (e.g. single-link pure-gauge modes with product Haar; exact 1D finite-`β` floor `1`). It cannot be repaired by changing `C_B`, and full-space `C_A` values overestimate the physical constant by at most this exact floor.
- **Physical obstruction/intermediate-law datum:** violation or sector dependence on `A'` itself - the 2D flux-sector H2 brackets, the exact plaquette covariance and zero-momentum variance, and the 3D `E[S],Var(S),Var(T)` variation. These are computed with gauge-invariant exterior-loop conditioning and are not removed by gauge projection.
- **Consumer rule:** state H2, `alpha_D`, `kappa`, low-momentum kernels, and flux/twist constants on `A'`; for twisted sectors use `sup_w` over cohomology classes, not the vacuum table; use exact finite-`β` 1D/2D/3D tables as calibration benchmarks, not as 4D SU(2) Wilson inputs.

---

## 5. Files, reproduction, labels

All files in `the working archive`:
- `exact_1d.py` → `run_1d.log` (exact `Fraction` 1D finite-`β` charpoly/roots/frontiers/LDL; pure stdlib).
- `exact_2d.py` → `run_2d.log`, `run_2d_twisted.log` (exact 2D 2×2 vacuum/twisted orbit weights, covariance eigenspectra, exact LDL H2 brackets).
- `exact_3d_flux.py` → `run_3d.log` (exact 3D 2×2×2 flux polynomials, `m=1/2` partition/moments; pure stdlib).
- `audit_constants.py` → `run_audit.log` (2D 4×2 flat fraction/orbit-size convention, corner covariance, a prior report audit).
- `REPORT.md` (this report).

**Reproduce from `the working archive`:** `python3 exact_1d.py`, `python3 exact_2d.py`, `python3 exact_2d.py twisted_p0`, `python3 exact_3d_flux.py`, `python3 audit_constants.py` (all deterministic pure Python 3 stdlib; no third-party modules; no writes outside slot).

**Label summary.** `PROVED` - exact finite-lattice rational algebra in the 1D finite-`β` theorem, 2D flux-sector tables, 3D exact moment/audit tables (toy finite Z2 lattices, explicitly not 4D SU(2) Wilson); inherited a prior report T1/T3 reduction used with credit. `OPEN` - actual 4D SU(2) Wilson H2/λ_min^⊥/flux-uniformity/mass-gap/Clay targets. No actual-4D-Wilson theorem or counterexample is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
