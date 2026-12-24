# Integrator card - Centre-flux obstruction and a bounded compact-quotient toron lift

- **Exact claims / labels.**
  1. `PROVED` (exact algebra) / `COUNTEREXAMPLE` (to a sectorwise reading of the flat-chart Ritz certificates): the flat-chart toron potential `W(V)=Σ_{i<j}|v_i×v_j|²` is neither centre-invariant nor continuous at the compact-quotient boundary `|v_i|=π` on `SU(2)^3/SO(3)_Ad`; Gaussian polynomial trial functions have nonzero projection on all eight centre characters. The flat-chart `K≤238` Ritz numbers are not sector-resolved bounds.
  2. `PROVED` (exact algebra): the canonical lowest-order centre-invariant compact lift `W_c(V)=Σ_{i<j} sin²r_i sin²r_j sin²γ_ij` is smooth, SO(3)- and centre-invariant, agrees with `W` through total degree 4 at the identity, and satisfies `0 ≤ W_c ≤ 3` with exact maximum 3 (attained at `r_i=π/2`, orthonormal directions).
  3. `PROVED` (certified exact rational computation): exact `SU(2)^3/Ad` Peter-Weyl free-rotor trace at `β=1`, `θ_free^exc=5.985686470234…` (all sectors) and sector-excited traces `w=0: 0.624306490…`, `w=1: 0.832232216…`, `w=2: 1.185053279…`, `w=3: 1.004598142…`, with exact rational lower and upper bounds.
  4. `PROVED` (compact constant-holonomy model, exact rational certificate): for `H=H_free+βW_c+U` on `SU(2)^3/Ad` at `β=1` with any bounded SO(3)-invariant `U` of oscillation `Ω`, `(B°)` fails whenever `Ω<log(θ_free^exc/δ)−3`; certified `Ω<7.79` (numerical `Ω_allow=7.800223`). This strictly improves the flat-chart certified `K=238` allowance `6.528` by `+1.26` and excludes every bounded added potential with `Ω<7.79`.
  5. `PROVED` (certified bounds) + `NUMERICAL` (order): per-sector compact allowances are `5.540, 5.827, 6.181, 6.015` for `w=0,1,2,3` - all below the flat-chart full-space `6.528`, with non-monotone ordering `w=2>w=3>w=1>w=0`.
  6. `PROVED` (inherited, flat chart only): anisotropic-shape map `β_eff=βV/(8T³)`; its compact-quotient extension and sector-resolved flat-chart Ritz bounds remain `OPEN`.
  7. `OPEN`: actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, noncommuting one-loop determinant, anisotropic compact transfer, mass gap.
- **Scope:** reduced constant-holonomy / SO(3)-invariant toron model on the compact quotient `SU(2)^3/SO(3)_Ad` at `β=1` (plus inherited flat-chart shape algebra). No actual 4D SU(2) Wilson theorem is claimed.
- **Constants:** `δ=e^{1/8192}−1∈(122077/10⁹,122078/10⁹)`; compact `Ω_allow^c>7.79` (numerical `7.800223`); flat-chart `K=238` `Ω_allow>6.528`; `osc(W_c)=3`; `θ_free^exc(1)=5.985686470234…`; `e^{-3}θ_free^exc/δ≥2440`.
- **Files:** `REPORT.md`, `checks.py` → `checks.log` (pure Python 3 stdlib, deterministic), `explore.py`, `explore2.py`.
- **One-line public summary:** The flat-chart toron potential breaks centre symmetry on the compact holonomy quotient; its canonical bounded centre-symmetric lift gives an unconditional compact-quotient `(B°)` failure at `β=1` with added-potential allowance `>7.79`, exceeding the flat-chart Ritz `6.528`, while zero-flux is the hardest individual sector.
- **Opening exploited:** chart-gluing facts (flat-chart Laplacian/potential not the compact-quotient operator) and the centre electric-flux/sectorwise-twist statements of the recent toron reports; the flat-chart `K=238` certified Ritz allowance.
- **Ledger item moved:** flux/twist-sector toron landscape and anisotropic-shape thresholds (with secondary input to the compact-quotient chart/gluing item).

---

## 1. Flat-chart toron model, centre action, and the sectorwise obstruction

The reduced constant-mode toron quantum mechanics in the flat exponential chart `V=(v_1,v_2,v_3)∈R^{3×3}` is
\[
\widehat H_{\rm cl}(\beta)=-\frac1{4\beta}\Delta_V+\beta W(V),\qquad W(V)=\sum_{i<j}|v_i\times v_j|^2=e_2(VV^T).
\]
It is `SO(3)`-invariant under simultaneous rotations of the three vectors. Its compact constant-holonomy counterpart lives on
\[
M=SU(2)^3/SO(3)_{\rm Ad},\qquad g_i=\exp(i\,v_i\cdot\sigma),\quad r_i=|v_i|\in[0,\pi],
\]
where the boundary sphere `r_i=π` collapses to `g_i=-I`.

**Exact centre action (`PROVED`).** On `M` the centre `Z_2^3` acts by `g_i↦-g_i`. In exponential coordinates, for `v_i=r_i n_i` (`v_i≠0`),
\[
T_i(v_i)=(r_i-\pi)\,n_i,\qquad |T_i(v_i)|=\pi-r_i,\quad n_i\mapsto -n_i,
\]
because `exp(i(r-\pi)n·σ)=−exp(i r n·σ)` (checked exactly via `cos(r−π)=−cos r`, `sin(r−π)=−sin r`, and numerically at five radii in `checks.py`). `T_i` is an involution pairing `r=0` with the antipodal point `r=π`.

**Flat-chart `W` is not centre-invariant (`PROVED`, explicit witness).** Take `V0=(v_1,v_2,v_3)=((1/2,0,0),(0,1,0),0)`. Then
\[
W(V_0)=\tfrac14,\qquad W(T_1V_0)=(\pi-\tfrac12)^2\approx6.978012\neq\tfrac14 .
\]
Hence `[\widehat H_cl, Z_2^3]≠0`, and the flat-chart Hamiltonian does not decompose into centre-flux sectors.

**Flat-chart `W` is not a function on the compact quotient (`PROVED`, boundary witness).** Let `VA=((π,0,0),(1,0,0),0)` and `VB=((0,π,0),(1,0,0),0)`. Both represent the same compact holonomies `(g_1,g_2,g_3)=(-I,\exp(iσ_1),I)`, but
\[
W(V_A)=0,\qquad W(V_B)=\pi^2\approx9.869604 .
\]
Thus `W` is direction-dependent on the collapsed boundary `|v_1|=π`; the flat-chart Ritz operator is not the compact-quotient operator, as already flagged topologically in the seed chart-gluing note.

**Gaussian trial functions project onto every centre sector (`PROVED`).** Let `f(V)=e^{-a\,\mathrm{Tr}(VV^T)}` with `a=1`, and let `\hat f_\epsilon(V)=\frac18\sum_{z\in Z_2^3}(-1)^{\epsilon\cdot z}f(T_zV)` be its character projection. Since `f(T_zV)=\prod_i e^{-a(r_i-\pi z_i)^2}` factorizes, at `r_1=r_2=r_3=1/2` all eight values `\hat f_\epsilon` are products of positive numbers `(w_i(0)±w_i(1))`, with `w_i(0)=e^{-1/4}>e^{-(π-1/2)^2}=w_i(1)>0`; numerically all eight lie in `[5.883×10^{-2},5.926×10^{-2}]`. Hence the polynomial-Gaussian trial family used in the `K=84,…,238` flat-chart certificates is not a centre-sector trial family; its Rayleigh quotient bounds only a centre-mixed problem and cannot imply sectorwise Ritz bounds. This is a `COUNTEREXAMPLE` to the unqualified statement that the flat-chart Ritz bound "is twist-independent and holds sectorwise"; the correct sectorwise statement requires centre-projected trial functions or the compact lift below.

## 2. Canonical compact lift `W_c`

On the compact quotient define
\[
W_c(V)=\sum_{i<j}\sin^2r_i\,\sin^2r_j\,\sin^2\gamma_{ij},
\qquad \cos\gamma_{ij}=\frac{v_i\cdot v_j}{r_ir_j},
\]
with the continuous convention `W_c=0` whenever some `r_i∈{0,π}`. Equivalently
\[
W_c(V)=\sum_{i<j}\left[\sin^2r_i\sin^2r_j-\left(\sin r_i\sin r_j\,\frac{v_i\cdot v_j}{r_ir_j}\right)^2\right].
\]
**Properties (`PROVED` algebra).**
1. `W_c` depends only on the Gram matrix `(r_i², v_i·v_j)`, hence is `SO(3)`-invariant; it is continuous at `r_i=0`, and at `r_i=π` it vanishes so its value is independent of the collapsed direction `n_i`; thus it descends to a continuous function on `M`.
2. `T_i` sends `r_i→π-r_i`, `n_i→-n_i`, hence keeps `sin²r_i` and `sin²γ_{ij}` unchanged: `W_c∘T_i=W_c`, so `W_c` is centre-invariant and the compact Hamiltonian `H_free+βW_c` decomposes into the eight flux sectors.
3. Near the identity `sin²r_i\sin²r_j/(r_i²r_j²)=1+O(r²)`, so `W_c(V)=W(V)+O(|V|^6)`: it agrees with `W` through total degree 4. At the `V_nz` corner `v_i=(π/2)e_i` (orthonormal), `W=3π⁴/16≈18.2642` while `W_c=3`.
4. Exact range: every term lies in `[0,1]`, so `0≤W_c≤3`; the value 3 is attained at `r_i=π/2` and orthonormal directions, and 0 at `V=0` (also for collinear vectors or any `r_i=π`).

`W_c` is a canonical lowest-order compact lift, not claimed unique: adding any centre- and SO(3)-invariant function vanishing through degree 4 at the identity gives another lift.

## 3. Exact compact free-rotor spectrum and centre-flux traces

On `S^3≅SU(2)` of unit radius (the radius fixed by the exponential chart: Haar density `(sin r/r)^2` per factor), the Laplace-Beltrami eigenvalue on the spin-`j` representation is `4j(j+1)`. Hence on `M=SU(2)^3/Ad` the free Hamiltonian `H_free=−(1/4β)Δ` has eigenvalues
\[
E_{j_1j_2j_3}(\beta)=\frac{j_1(j_1+1)+j_2(j_2+1)+j_3(j_3+1)}{\beta},
\]
with multiplicity `dim End_{SU(2)}(V_{j_1}\otimes V_{j_2}\otimes V_{j_3})=\sum_\lambda m_\lambda^2`, where `m_\lambda` is the multiplicity of spin `λ` in the triple tensor product. The centre character is `(2j_1\bmod2,\,2j_2\bmod2,\,2j_3\bmod2)`; writing `n_i=2j_i`, the sector is `a_i=n_i\bmod2` and at `β=1`
\[
E(n)=\tfrac14\sum_i n_i(n_i+2).
\]
The global ground state is `n=(0,0,0)`, `E=0`, multiplicity 1; the lowest state in sector `a` with Hamming weight `w` is `n=a`, energy `3w/4`, degeneracy `d_0(w)=(1,1,2,5)`.

Evaluating the exact Peter-Weyl sums with `n_i≤14` and exact rational fixed-point bounds on `e^{-E}` (`checks.py`, scale `10^30`) gives certified intervals:

| quantity at `β=1` | certified value (lower = upper to displayed digits) |
|---|---:|
| all-sector `θ_free^exc` | `5.985686470234 … 5.985686470235` |
| sector `w=0` excited trace (relative to its own ground) | `0.624306490…` |
| sector `w=1` excited trace (relative to its own ground) | `0.832232216…` |
| sector `w=2` excited trace (relative to its own ground) | `1.185053279…` |
| sector `w=3` excited trace (relative to its own ground) | `1.004598142…` |

The neglected tail is bounded by `10^{-12}` in the check (the true truncation at `n_i≤14` is `<10^{-25}`, since the first omitted energy is `E=16·18/4=72`). Sector weights relative to the global ground are `Z_0=1.624306`, `Z_1=0.472367+0.393118=0.865485` (×3), `Z_2=0.710681` (×3), `Z_3=0.632880`; their sum is `5.985686+1`.

## 4. Compact-quotient Weyl theorem and certified added-potential allowance

**Theorem (`PROVED`, compact constant-holonomy model).** Let `H=H_free+βW_c+U` on `L²(M)` at `β=1`, with `U` bounded and `SO(3)`-invariant, `Ω=osc(U)=sup U−inf U`. Then
\[
\theta(H):=\sum_{j\ge1}e^{-(E_j-E_0)}
\ge e^{-(3+\Omega)}\,\theta_{\rm free}^{\rm exc}(1),
\qquad \mathrm{osc}(\beta W_c+U)\le 3\beta+\Omega .
\]
**Proof.** `B:=βW_c+U` is bounded on `M` with `osc(B)≤β\,\mathrm{osc}(W_c)+Ω≤3β+Ω` by §2. Weyl's inequalities give `E_j(A+B)≤E_j(A)+sup B` and `E_0(A+B)≥E_0(A)+inf B` for `A=H_free`; subtracting yields `E_j(A+B)−E_0(A+B)≤E_j(A)+osc(B)`. Exponentiating and summing over `j≥1` gives the claim. `∎`

At `β=1`, `(B°)` (`θ≤δ`) therefore fails whenever
\[
e^{-(3+\Omega)}\theta_{\rm free}^{\rm exc}(1)>\delta
\quad\Longleftrightarrow\quad
\Omega<\log\frac{\theta_{\rm free}^{\rm exc}(1)}{\delta}-3.
\]
Using the certified lower bound `θ_free^exc>5.98` and the exact upper bound `δ<122078/10^9`, `checks.py` verifies the exact rational inequality `θ_lb>δ_ub·exp(10.79)`. Thus:

- **Certified:** `Ω_allow^c>7.79`; the numerical value from the certified trace is `7.800223`.
- At `U=0`, `θ(H)/δ ≥ e^{-3}·5.98568/δ > 2440`: `(B°)` fails at `β=1` in the compact constant-holonomy model with a factor-`>2400` margin.
- **Comparison with flat-chart Ritz:** the certified flat-chart `K=238` bound gives `Ω_allow>6.528` (`B_238_lb/δ_ub=684.827802`). The compact quotient bound improves the certified allowance by `>1.26` (`7.79−6.528`), without any finite-dimensional Ritz truncation or flat-chart compact cutoff.
- **Consequence:** on the compact quotient with the canonical lift `W_c`, every bounded `SO(3)`-invariant added potential with oscillation `<7.79` - including `V_nz` (`3.374904`), `√3π=5.441398`, and all bounded one-loop/extension potentials of the seed reports - cannot restore `(B°)` at `β=1`. Lifting `(B°)` in this compact model requires a genuine added potential of oscillation `>7.79` (not just `>6.528`).

**Flux-sector comparison (`PROVED` bounds, exact rational certificate).** If `U` is centre-invariant, the same Weyl argument applies inside each centre sector `a` with its own ground state, giving sector allowances `Ω_a=log(θ_a^{exc,rel}/δ)−3`:

| sector weight `w` | `θ_a^{exc,rel}` | certified `Ω_a` lower | numerical `Ω_a` | `<6.528` certified |
|---:|---:|---:|---:|:---:|
| 0 | `0.624306490` | `>5.50` | `5.5397` | yes |
| 1 | `0.832232216` | `>5.75` | `5.8272` | yes |
| 2 | `1.185053279` | `>6.10` | `6.1806` | yes |
| 3 | `1.004598142` | `>5.95` | `6.0154` | yes |

All three nonzero-flux orbits have larger per-sector excited traces than the zero-flux sector, with the order `w=2>w=3>w=1>w=0` (certified by the exact upper/lower bounds; `w=3` is lower than `w=2` because its sector ground has degeneracy 5). Thus zero electric flux is the hardest individual sector, and no single sector's allowance exceeds the flat-chart full-space `6.528`. The *global* allowance `7.80` is larger because the global trace already includes the free flux-sector ground energies `3w/4` as excited states (free flux gaps), which increase the trace non-trivially; the global Weyl theorem does not assume `U` centre-invariant and requires no gap input.

## 5. Anisotropic-shape map and ledger consequences

**Flat chart (`PROVED`, inherited seed shape reduction).** For a rectangular spatial box `L_1×L_2×L_3`, time extent `T`, `a_i=L_i/(2T)`, `p=a_1a_2a_3=V/(8T^3)`, the constant-link Hamiltonian satisfies
\[
\widehat H_{\rm cl}(\beta;L,T)=\sum_i-\frac{a_i^2}{4\beta p}\Delta_{v_i}+\beta\sum_{i<j}\frac{a_k}{a_ia_j}|v_i\times v_j|^2
\;\stackrel{v_i=a_i u_i}{=}\;\widehat H_{\rm cl}(\beta p;\mathrm{cube}).
\]
`checks.py` verifies the rational identity `a_1a_2a_3=V/(8T^3)` and cube rescaling on 24 rational boxes. Thus flat-chart thresholds obey `β_c(shape)=β_c(1,1,1)/p=8T^3β_c/V`; at `T=1/2` the four fundamental-Voronoi-cell tori have `p∈{1,2,4,8}`. This is a local-chart statement: the rescaling `v_i=a_i u_i` does not preserve the compact domains `r_i≤π` or the centre action, so an anisotropic compact-quotient toron theorem is `OPEN`.

**Flux/twist-sector verdict.** (i) In the flat-chart model, the local Ritz certificates do not yield sector-resolved bounds (§1), so the unqualified sectorwise claim is `COUNTEREXAMPLE`; a centre-projected Ritz computation is required. (ii) On the compact quotient with `W_c`, the centre sectors are exactly resolved by `2j_i\bmod2`, the free-rotor traces are certified in §3, and the global `(B°)` failure plus `Ω_allow^c>7.79` holds for all flux sectors together; sectorwise allowances are `5.54-6.18` and are strictly below the flat-chart full-space `6.528`. (iii) No actual 4D SU(2) Wilson flux gap, twisted ratio, or `(B°)` statement is proved: `(P_hol)`/`(P)` and nonconstant modes remain `OPEN`, and the zero-flux/free-rotor thresholds `9.84-12.09` remain above the compact allowance `7.80`, so no existing flux-budget conclusion changes. The missing lemma on the Wilson side is still a genuine nonperturbative flux-gap and nonconstant-mode control.

## 6. What is new, what is reused, and OPEN list

**New (`PROVED`/certified).** Exact centre action `T_i(v)=(r_i−π)n_i`; two explicit counterexamples showing flat-chart `W` breaks centre invariance and boundary continuity; factorization proof that Gaussian trial functions project onto all eight centre characters; canonical compact lift `W_c` with `0≤W_c≤3` and degree-4 agreement; exact Peter-Weyl multiplicity formula and certified sector-resolved free-rotor traces; compact-quotient Weyl theorem with certified allowance `Ω_allow^c>7.79` (numerical `7.800223`) exceeding flat-chart `K=238` `6.528`; sector-excited trace ordering `w=2>w=3>w=1>w=0` with all per-sector allowances below `6.528`. **Reused/verified:** `δ` bracket, flat-chart `K=238` value, the seed anisotropic shape map, `V_nz` oscillation `3.374904`, `√3π=5.441398`. **Credits:** internal seed reports on certified toron Ritz, exact shape reduction, the flat-chart `K=210/238` certificates, anisotropic one-loop extrema, and the restricted-flat phase boundary; no external result imported.

**`OPEN`.** Actual 4D SU(2) Wilson `(B°)/(B_tun)/E` and mass gap; derivation of `(P_hol)`/`(P)`; noncommuting one-loop determinant and its oscillation; uniqueness of the compact lift `W_c` (not claimed) and the true nonperturbative compact effective potential; centre-projected flat-chart Ritz bounds; anisotropic compact-quotient transfer; sector-resolved Wilson flux gaps.

## 7. Reproducibility

```sh
python3 checks.py > checks.log     # pure Python 3 stdlib, deterministic, ~4 s
```
`checks.py` prints the exact-rational certificates for §1-§4 and ends with `ALL CHECKS PASSED`; `explore.py`/`explore2.py` are the exploratory multiplicity/eigenvalue scans retained for provenance.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
