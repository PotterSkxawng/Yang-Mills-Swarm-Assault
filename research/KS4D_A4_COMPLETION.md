# KS_4D A=4 completion on 1^3 and reversal of the flux-order truncation signal

**External inputs used:** `research/PRINCIPAL_BOX_ATTACK.md` (report), `research/PRINCIPAL_FLUX.md` (report), `research/ZERO_FLUX_TRACE.md` (report), `research/SMALLTORUS_GAPS.md` (report) and its `src/su2_transfer_opt4.c`/`tables4.h`, `research/SMALL_4D_SPECTRUM.md` (report), `research/2P1D_PRINCIPAL.md` (report), `research/TORON_QUANTUM.md` (report), `NEXTGEN_OPENINGS_V2.md`, `research/HOW_THEY_SOLVED_IT.md`.

**Labels:** `PROVED` / `EXACT` = finite-dimensional matrix identity or exact algebra (numerically verified to stated tolerance); `NUMERICAL` = finite-matrix eigenvalues/traces, not interval-certified; `TOY` = tiny truncated 4D Kogut-Susskind (KS) Hamiltonian, not Wilson transfer, not a continuum or Clay/mass-gap claim; `PROVED-CONDITIONAL` / `PROOF SKETCH WITH GAPS` for application to the principal-box programme; `OPEN` for unresolved actual-4D items. **No actual-Wilson, principal-tuning, continuum or mass-gap claim is made.**

---

## 0. Verdict at a glance

1. **Completed the missing A=4 truncation of report on 1³ for all eight `Z_2^3` flux sectors (`NUMERICAL/TOY`, validated).** report left the A=4 (`j≤2`) zero-flux sector unbuilt; we adapted the tensor-operator quadrature machinery of report (`SMALLTORUS_GAPS`) to the KS magnetic operator and built the full A=4 spectrum (`dim 1359`, sector dims `285,192,192,192,134,134,134,96`) at 17 couplings `t∈[0.001,10]`. The adapted code reproduces report's exact spin-network A=2 and A=3 spectra to `4.7e-11`/`4.8e-11`; quadrature grids `N=6,7,8` agree to `≤1e-11` on all logged levels (`N=5` is under-converged). The missing A=4 error bar is now known: the neutral gap and ground energy shift **substantially downward** from A=3 to A=4 (e.g. at `t=0.5`: `ΔE0=-0.1615`, `Δ(neutral gap)=-0.2167`; at `t=2`: `ΔE0=-1.3757`, `Δ(neutral)=-1.5673`, gap `3.532→1.965`).

2. **The A=3 flux-order sign flip of report is a truncation artifact (`NUMERICAL/TOY`, new A=4 data).** At A=3, `1³` showed nonzero-flux sectors below the zero-flux sector for `t≳0.5` (w1 splitting `-0.1374` at `t=1`, `-0.4171` at `t=2`). At A=4 **the zero-flux sector is the unique ground sector at every sampled `t` from 0.001 to 10**, and all flux splittings are positive: `w1=0.2252, 0.0780, 0.0622, 0.1033, 0.1740, 0.8879` at `t=0.1,0.5,1,2,3,10`. The A=3 negative splittings were caused by omitting `j=2` (n=4) states; the A=3 "flux sectors lower" and "near-degeneracy at t≈0.5" are intermediate-cutoff effects (`A=1` linear crossings at `t=0.1875-0.225`, `A=3` crossing near `0.5`, none at `A=4` up to `t=10`).

3. **Exact structural selection rules explain the observed invariance/plateaus (`PROVED`, finite matrix).** On `1³` every plaquette traverses each of two links twice, so each link label `n=2j` changes by `0,±2`; individual link parity and hence every `Z_2^3` sector is conserved. Consequences: (i) the A=4 zero-flux block (all `n∈{0,2,4}`) is **identical at A=5** (A=5 adds only odd `n=5`), next change at A=6; (ii) the weight-3 sector `(1,1,1)` (all `n∈{1,3}`) is identical at A=3 and A=4 (verified `max|ΔE|=1.6e-11` numerically), and hence `Δsplit_w3 = -ΔE0` exactly in the A=3→4 shifts; (iii) A=2 and A=3 share the 28-dimensional zero-flux block (`max|ΔE|=1.8e-15`).

4. **Exact strong-coupling spectrum at A=1, and a geometry extension to `1×1×3` (`EXACT` + `NUMERICAL/TOY`).** On `1³` at A=1 (`j≤1/2`) the sector ground energies are exactly linear in `t`:
   `E_g(000)=-3t`, `E_g(w1)=3/8-5t`, `E_g(w2)=3/4-(20/3)t`, `E_g(w3)=9/8-8t` (max residual `1.4e-14` over five `t`). Splittings are `3/8-2t`, `3/4-(11/3)t`, `9/8-5t`, with exact crossings `t=3/16, 9/44, 9/40`. Extending the fast builder to 3 vertices, we built all 8 flux sectors on `1×1×3` at A=1 (`dim 1125`, validated against direct factor contraction to `1.1e-16`). The long (z) direction costs 3× the short x/y flux energy at strong coupling (`w1_z=1.12499≈3·3/8`, `w1_x=0.37200≈3/8` at `t=0.001`) and flux energies are additive across independent windings (`w2_xz/(w1_x+w1_z)=1.00000` at `t=0.001`); the x/y flux splitting nearly crosses zero near `t≈0.4` while the z splitting stays positive (`0.420` at `t=2`). This restores the `e_z` sector missing on `1×1×2` and exhibits winding-length/anisotropy dependence.

5. **Exact twist/Fourier identities verified and a sharp flux-limited trace-threshold lemma isolated (`PROVED` algebra + `NUMERICAL/TOY`).** The report / report identities (`Σ_{k≠0}(1-r_k)=8(1-p0)=8q/(1+q)`, `Σ_j(1-r_{k_j})=2Σ_{e≠0}|e|p_e`, Parseval, two-time Walsh identity) hold to `≤1.8e-15` on all four full-spectrum KS datasets. For any finite spectrum with unique lowest state and lightest excited level of multiplicity `m` and gap `Δ`, the trace threshold time obeys the elementary lower bound `τ* ≥ log(m/δ)/Δ`, and the zero-flux-normalized `(B°)` twist budget saturates exactly at `τ*`: at A=3, `t=0.5`, `τ*=7605.80` (vs `log(3/δ)/w1=7605.80`) and `Σ_{k≠0}d_k=8δ/(1+δ)` to `1.0000000`. The near-degeneracy inflates `τ*` by **917.6×** over the neutral-gap-only estimate `log(1/δ)/Δ0=8.29`. At A=4 the penalty is reduced (≤`21.4×` over `t=0.1-2`) but remains flux-controlled (`w1=0.0622` vs neutral gap `1.1699` at `t=1`). At A=3, `t=1` the true ground sector is `(1,1,1)`; under zero-flux normalization `X=41.5≫c`, and the twist ratios approach `-1` (`p0≈0`), the diagnostic opposite of `(B°)`.

6. **Bottom line for the campaign.** The KS_4D data do not support any principal-box/existence claim and, after A=4 completion, no longer even show a flux-lowering instability. They supply (a) a concrete warning that A≤3 truncations produce fake flux-order crossings and fake neutral-gap plateaus (A=2=3 plateau was not converged; A=4 shifts it by up to 44%), (b) exact finite-matrix lemmas/benchmarks for twist-ratio diagnostics and the flux-limited trace threshold, and (c) a validated, reusable fast route to the full A=4 `1³` spectrum via report's tensor-operator basis. All actual-4D Wilson/principal-box/FVC/mass-gap inputs remain **OPEN**.

---

## 1. Automated checks and derived tables

`src/checks.py` is pure-stdlib, deterministic, and regenerates `logs/checks.log` plus the CSV tables below from the copied report inputs and the new logs:

```
cd the working archive && python3 checks.py > ../logs/checks.log
```

| Table | Contents |
|---|---|
| `tables/a4_spectrum_summary.csv` | A=4 (N8) 1³: `t, E0, neutral gap, split_w1,w2,w3, spread_w1, ground sector` for 17 `t` |
| `tables/truncation_shifts_A3_A4.csv` | A=3→A=4 shifts of `E0, neutral gap, splits w1,w2,w3` at `t=0.1,0.3,0.5,1,2` |
| `tables/twist_trace_table.csv` | `p0, X, q, Σd, min r_k, #negative axial r` at `τ=1` |
| `tables/tau_star_table.csv` | trace-threshold `τ*`, neutral-gap-only `τ_neu`, ratios, neutral/min-flux/global gaps, ground sector for JSON datasets |
| `tables/a4_tau_star.csv` | same flux-limited threshold diagnostics for A=4 (12-low spectra) |
| `tables/geometry_113_A1.csv` | 1×1×3 A=1 spectra and flux splittings for 13 `t` |

Principal exact/numerical residuals from `logs/checks.log`:

| Check | Result | Label |
|---|---:|---|
| A=1 linear formulas vs `out_111_A1.json` (5 t) | max abs `1.42e-14` | `EXACT` (`PROVED` finite matrix) |
| A=2 vs A=3 zero-flux 28-dim block | max abs `1.78e-15` | `EXACT` |
| Adapted quadrature N6 vs report A=2 exact (sectors dim≥14, lowest 6) | max abs `4.72e-11` | `NUMERICAL` validation |
| Adapted quadrature N6 vs report A=3 exact | max abs `4.80e-11` | `NUMERICAL` validation |
| A=4 grid N6 vs N7 vs N8 (all logged levels, all sectors) | max diff `1.0e-11` | `NUMERICAL` convergence |
| A=4 grid N5 vs N6 | max diff `5.4e-1` (N5 under-converged) | `NUMERICAL` |
| Twist/Fourier identities (`Σd=8(1-p0)`, axial, Parseval, `q=8/Σr-1`) | max residual `1.8e-15` (`q`: `1.4e-13`) | `EXACT` algebra |
| Two-time Walsh identity `(1/8)Σ_k T_k^2 − Σ_e Z_e(2τ)=Σ_e[Z_e(τ)^2−Z_e(2τ)]≥0` | diff `≤1.4e-14`; `D≥0` up to roundoff at `τ=50` (`4e-22`) | `EXACT` algebra |
| A=3, `t=0.5`, `τ*` twist-budget ratio `Σd / [8δ/(1+δ)]` | `1.0000000`; `min r_k/r_min=1.0000000` | `NUMERICAL` (finite spectrum) |
| 1×1×3 A=1 patched nv=3 builder vs direct contraction (20 pairs) | maxdiff `1.1e-16`; block asymmetry `0` | `NUMERICAL` validation |

---

## 2. Method: completing A=4 via the tensor-operator basis (validated)

report's `FastBuilder` on `1³` at A=4 is memory/time-prohibitive in the one-vertex `n=4` spin networks: `get_R` for half-edge spins `(4,4,2,2,2,2)` alone takes ~16 s and stores `2.7×10^5` entries, and `(4,4,4,4,4,4)` exceeded 60 s before completion (our aborted attempt is in `logs/build_zero_A4.log`). Instead, we reused the fact that `KS_4D`'s `1³` A=1..4 Hilbert space is **the same gauge-invariant tensor space** as report's `SMALLTORUS_GAPS` `nmax=1..4` Wilson-transfer basis (`dim 15,99,421,1359`, identical sector dimensions). report's `su2_transfer_opt4.c` evaluates multiplication by the class function `W_β=∏_p e^{β χ_{1/2}(U_p)}` in that basis by deterministic quadrature over `SU(2)` angles.

We copied `su2_transfer_opt4.c`/`tables4.h` into `src/su2_ks_mag.c` and replaced the weight by the KS magnetic operator
`M_KS = Σ_p χ_{1/2}(U_p)`.
In report's quaternion parametrisation `g.x0 = ½ Tr_fund g = ½ χ_{1/2}(g)`, so the output `K_ours = ½ M_KS`, and the KS Hamiltonian matrix is
`H_KS = diag(n_x(n_x+2)/8 + n_y(n_y+2)/8 + n_z(n_z+2)/8) − 4 t K_ours` (i.e. `½Σj(j+1) − 2t Σχ_{1/2}`).
`src/mag_to_blocks.py` converts the raw output to sector blocks; `src/eig_ks.c` is a copy of report's Lanczos solver with the `−2t` coefficient changed to `−4t` and `nlow=12`. At A=2 and A=3 this reproduces report's exact spin-network spectra to `≤4.8e-11` over all sectors and common `t` (validation in `logs/checks.log` §3). Grids `N6=(6,6,12,6)`, `N7=(7,7,14,7)`, `N8=(8,8,16,8)` agree to `1e-11`; N5 is not converged. `N8` is our canonical A=4 dataset; `N6,N7` are retained as convergence checks (`logs/eig_n4_N{5,6,7,8}.log`, `logs/eig_n4_N8_hi.log` for `t=3,4,5,10`).

**Limits of method.** The quadrature output is floating-point and not interval-certified; validation at A=2,3 and N6/7/8 convergence are numerical evidence. It applies to the *KS truncated* operator on the 1³ torus, not to the Wilson transfer operator of report (different operator; shared basis only).

---

## 3. The A=4 spectrum and truncation shifts

### 3.1 A=4 vs A=3 (the missing error bar)

`H/g²` eigenvalues, 1³, N8. `E0` = zero-flux ground; neutral gap = first excited in `(0,0,0)`; `split w_r` = lowest weight-`r` nonzero-flux ground minus `E0`.

| t | A=3 E0 | A=4 E0 | A=3 neutral | A=4 neutral | A=3 w1 | A=4 w1 | A=3 w2 | A=4 w2 | A=3 w3 | A=4 w3 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.1 | -0.442853 | -0.445130 | 0.864336 | 0.844860 | 0.223746 | 0.225215 | 0.466422 | 0.468525 | 0.730402 | 0.732679 |
| 0.3 | -1.861405 | -1.917719 | 0.902442 | 0.803509 | 0.081969 | 0.112481 | 0.186063 | 0.235028 | 0.317072 | 0.373386 |
| 0.5 | -3.569543 | -3.731081 | 1.087057 | 0.870374 | 0.001329 | 0.078035 | 0.025148 | 0.156653 | 0.076028 | 0.237566 |
| 1.0 | -8.274327 | -8.771560 | 1.787564 | 1.169909 | -0.137441 | 0.062243 | -0.247718 | 0.118492 | -0.327428 | 0.169806 |
| 2.0 | -18.177465 | -19.553159 | 3.532424 | 1.965155 | -0.417114 | 0.103264 | -0.764052 | 0.211792 | -1.046626 | 0.329068 |

A=3→A=4 shifts (`tables/truncation_shifts_A3_A4.csv`):

| t | ΔE0 | Δ(neutral gap) | Δw1 | Δw2 | Δw3 |
|---:|---:|---:|---:|---:|---:|
| 0.1 | -0.002277 | -0.019476 | +0.001470 | +0.002104 | +0.002277 |
| 0.3 | -0.056314 | -0.098934 | +0.030511 | +0.048965 | +0.056314 |
| 0.5 | -0.161538 | -0.216683 | +0.076706 | +0.131505 | +0.161538 |
| 1.0 | -0.497234 | -0.617655 | +0.199684 | +0.366210 | +0.497234 |
| 2.0 | -1.375694 | -1.567270 | +0.520378 | +0.975844 | +1.375694 |

Key readings (all `NUMERICAL/TOY`):
- **Neutral-gap shrinkage:** relative A3→A4 change `-2.25%` (t=0.1), `-10.96%` (0.3), `-19.93%` (0.5), `-34.55%` (1.0), `-44.37%` (2.0). The A=2=3 zero-flux "plateau" was not converged; A=4 is the first post-`j=2` value. By the parity lemma the zero-flux block is unchanged at A=5 (next change A=6), so A=4 gives a true A=4=5 zero-flux plateau, but A=6 remains `OPEN`.
- **Sign flip reversed:** A=3 `w1` is negative at `t=1,2`; A=4 is positive `+0.0622, +0.1033` and remains positive at `t=3,4,5,10` (`0.174, 0.258, 0.351, 0.888`; neutral gap `6.979` at t=10). Zero-flux ground sector at every sampled A=4 `t`.
- **Weight-3 invariance:** A=4 `w3` equals A=3 `w3` shifted exactly by `-ΔE0`; e.g. `E_g(111)` is identical at A=3 and A=4 (`max|diff|=1.6e-11`). This is predicted by parity selection (`(1,1,1)` permits only odd `n≤3` at A≤4).
- **Flux additivity/binding:** A=4 splittings are close to `w2≈2w1`, `w3≈3w1` at `t≤1` but with visible finite-volume binding; e.g. at `t=0.5`: `2w1=0.15607` vs `w2=0.15665`, `3w1=0.23411` vs `w3=0.23757`; at `t=2`: `2w1=0.20653` vs `w2=0.21179`, `3w1=0.30979` vs `w3=0.32907`. At A=1 the same ratios are much larger (`w2` and `w3` exceed `2w1,3w1`).

### 3.2 Exact A=1 linear spectrum and cutoff trend of the crossing

Verified to `1.4e-14` (`logs/checks.log` §1; rational coefficients finite-matrix identity):

```
E_g(000) = -3t,          E_g(w1) = 3/8 - 5t,     E_g(w2) = 3/4 - (20/3)t,    E_g(w3) = 9/8 - 8t
splittings: 3/8 - 2t,    3/4 - (11/3)t,           9/8 - 5t
crossings: t = 3/16 = 0.1875 (w1), 9/44 = 0.204545 (w2), 9/40 = 0.225 (w3)
```

The flux-order crossing moves monotonically outward with cutoff: `A=1` exact crossings `0.1875-0.225`; `A=2` none through `t=2` (splittings positive); `A=3` `w1` crosses near `t≈0.5`; `A=4` none through `t=10`. Thus both the A=1 and A=3 crossings are truncation artifacts, not a finite-volume deconfinement transition.

### 3.3 Strong-coupling window mapping to the Wilson-coupling literature

In KS conventions `t=1/g⁴` and the Wilson coupling `β_W=4/g²=4√t`, so `t=(β_W/4)²`. The controlled strong-coupling Wilson regime used by `SMALLTORUS_DATA`/`SMALL_4D_SPECTRUM`/`SMALLTORUS_GAPS` (`β_W≲0.36`, with FVC thresholds at `β_W~10^{-3}` on the `1³` Wilson slice) maps to `t≲0.0081`. The KS_4D interesting region `t=0.1-2` is `β_W=1.26-5.66`, far outside controlled strong-coupling character/polymer expansions. The small-`t` KS data (`logs/checks.log` §6): at `t=0.001` A2 `E0+3t=-1.55e-5`, `split_w1=0.3730088` vs A=1 linear `0.373` (difference `+8.77e-6=O(t²)`); at `t=0.01` difference `+8.7e-4`; at `t=0.05` `+2.08e-2` - consistent with the exact first-order A=1 coefficients plus positive `O(t²)` fluctuations. No strong-coupling series controls `t≳0.1`.

---

## 4. Twist/Fourier identities, flux-limited trace threshold, and `(B°)` saturation

### 4.1 Exact identities verified (`PROVED` algebra, finite weights)

For any positive sector trace weights `Z_e` (`p_e=Z_e/ΣZ`, `r_k=Σ_e(-1)^{k·e}p_e`):
`Σ_{k≠0}(1-r_k)=8(1-p0)`, `Σ_{j=1}^3(1-r_{k_j})=2Σ_{e≠0}|e|p_e`, `(1/8)Σ_k r_k²=Σ_e p_e²`, and `8/Σ_k r_k−1=φ/(1+z)=(Z−Z0)/Z0`. Verified on all A=1,2,3 1³ and A=1 1×1×2 full spectra at `τ=1,10` to `≤1.8e-15` (`q` to `1.4e-13` where `p0` is not cancellation-dominated). The two-time report identity
`(1/8)Σ_k T_k(τ)² − Σ_e Z_e(2τ) = Σ_e[Z_e(τ)² − Z_e(2τ)] = Σ_e Σ_{i<j}2e^{−τ(E_i+E_j−2E_min)} ≥ 0`
is verified to `1.4e-14`, with the cross-term sum matching `D` (equality iff every sector trace is rank-one, approached as `τ→∞`).

### 4.2 Flux-limited trace threshold (elementary lemma, sharp in the toy)

Let `E_min` be the global minimum of a finite spectrum and `Δ=E_1−E_min` the smallest excitation gap above a unique ground state (multiplicity `m` of the first excited level). Then for `c=1/8192`, `δ=e^c−1=1.22078×10^-4`, and `τ*=inf{τ: log Σ_j e^{−τ(E_j−E_min)}≤c}`:
`τ* ≥ log(m/δ)/Δ`, with equality in the two-level-dominated regime. When zero-flux is the ground sector, the relevant `Δ` is the **smallest centre-flux splitting**, not the neutral gap: the zero-flux sector only contributes `1+z`, and each light flux sector contributes `Z_e≥e^{−τΔ}`.

In the KS toy at A=3, `t=0.5`, three weight-1 flux sectors sit at `Δ=0.001329` while the neutral gap is `1.0871`:
- `τ*=7605.80`, matching `log(3/δ)/w1=7605.80`; neutral-only estimate `log(1/δ)/gap=8.29`; **inflation 917.6×**.
- At `τ*`: `p0=0.999877937`, `min r_k=0.999755874 = r_min`, `Σ_{k≠0}d_k=9.76502898e-4 = 8δ/(1+δ)`; twist budget ratio `1.0000000`.
- At A=4 (`tables/a4_tau_star.csv`): `t=0.1: τ*=44.89 (ratio 4.2×); t=0.3: 89.88 (8.0×); t=0.5: 129.55 (12.5×); t=1: 162.42 (21.1×); t=2: 97.90 (21.4×)`; all have zero-flux ground and saturate the same budget at `τ*`; flux splitting `w1` still controls the threshold (`w1=0.0622` vs gap `1.170` at t=1).
- On 1×1×2 A=1, `t=0.5` gives `τ*=5657.13` vs neutral-only `29.02` (195×), controlled by the small weight-2 splitting (`0.0016`).

### 4.3 Twist sign diagnostic of the vacuum sector

At `τ=1` (dimensionless `τ` in `H/g²` units), the A=3 spectra have `p0=0.136→0.060` and axial twist ratios crossing zero: `r_{100}=+0.0032` at `t=0.1`, `-0.0181` at `t=0.3`, `-0.0420` at `t=0.5`, `-0.1009` at `t=1`, `-0.2006` at `t=2`. At A=4 we did not recompute full `τ=1` traces (only 12 low levels/sector logged), but at `τ*` all `r_k≥r_min`.

At A=3, `t=1`, the global ground is the weight-3 flux sector `(1,1,1)`; at the global-min `τ*=126.83` one has `X=c`, `p0≈9.2e-19`, `r_{100}=r_{010}=r_{001}=-0.999919`, `r_{111}=-0.999756` - all four axial/triple twist ratios are near `−1`, the opposite of the `(B°)` consequence `r_k≥(1−δ)/(1+δ)=0.999756`. Under zero-flux normalization (`E_g(000)` subtracted) `X=41.5≫c`, so `(B°)` fails trivially; the twist ratios alone diagnose that zero-flux is not the vacuum. This also shows the logical caveat in reading a small `X` under global-min subtraction without sector control.

---

## 5. Geometry extension: `1×1×3` at A=1 (all eight flux sectors)

We patched our local `ks4d_fast.py` copy to support `nv=3` contraction (validated against direct `proto.plaquette_matrix_element` to `1.1e-16`, `logs/validate_113.log`) and built `1×1×3` A=1: dim `1125`, sector dims `(000):31, (001):220, (010):31, (011):248, (100):31, (101):248, (110):32, (111):284`; C Lanczos in `logs/eig_113_A1.log` (max Ritz residual `7.7e-14`; lowest 3 eigenvalues per sector). `tables/geometry_113_A1.csv` lists all splittings.

Selected rows (`H/g²`):

| t | E0 | neutral | w1_x=w1_y | w1_z | w2_xy | w2_xz | w3 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.001 | -0.003008 | 0.746008 | 0.372000 | 1.124992 | 0.744107 | 1.496995 | 1.869104 |
| 0.01 | -0.030845 | 0.710845 | 0.345024 | 1.124187 | 0.691119 | 1.469488 | 1.815861 |
| 0.1 | -0.441565 | 0.491565 | 0.110605 | 1.053678 | 0.228291 | 1.189915 | 1.335157 |
| 0.3 | -2.421325 | 1.071325 | 0.001759 | 0.949908 | 0.003548 | 0.995623 | 1.047117 |
| 0.5 | -4.752502 | 1.939365 | -0.000075 | 0.890755 | -0.000048 | 0.934202 | 0.983440 |
| 1.0 | -10.695487 | 3.722924 | -0.007913 | 0.736653 | -0.015697 | 0.776413 | 0.826224 |
| 2.0 | -22.638112 | 7.317840 | -0.043861 | 0.420423 | -0.086440 | 0.439595 | 0.479964 |

Readings (`NUMERICAL/TOY`; A=1 is severely truncated):
- **Winding-length energy law:** at `t=0.001`, `w1_z/w1_x=3.024≈3`; the z-winding loop has 3 links (Gauss law forces all three z-link spins equal), giving `3×(3/8)=1.125`, while x/y loops have length 1 (`3/8=0.375`). This is the strong-coupling analogue of `Δ_e∝|v_e|L` in `PRINCIPAL_BOX_ATTACK` eq. (2.4).
- **Flux additivity:** at `t=0.001`, `w2_xy=0.744107≈2w1_x=0.744000` (`+1.1e-4`), `w2_xz=1.496995≈w1_x+w1_z=1.496992` (`+2.7e-6`), `w3=1.869104≈2w1_x+w1_z=1.868992` (`+1.1e-4`); deviations bind negatively and grow with `t` (`w2_xz/(w1_x+w1_z)=1.0056` at `t=0.05`).
- **Anisotropy/restored `e_z`:** on `1×1×2` the `e_z=1` sectors are forced absent; `1×1×3` restores them and splits weight-1 into a near-zero (`x,y`) pair and a large (`z`) splitting. The `x,y` splitting crosses zero near `t≈0.4` (A=1 only) and becomes negative for `t≥0.4` (`-0.0079` at `t=1`, `-0.0439` at `t=2`), while the `z` splitting remains positive (`0.420` at `t=2`). This is a second illustration that flux splittings are not protected by the neutral gap and can be tiny/sign-changing with geometry/truncation.

---

## 6. Connections to openings and recent results

- **O4 (flux/twist splitting at a principal box) - directly advanced/tests input.** The A=4 completion replaces report's unconverged A=3 conclusion; the flux splitting is now positive and small (`w1/gap≈0.05-0.27` at A=4, `t≤2`) rather than negative. The exact A=1 and 1×1×3 winding-length/additivity checks give toy benchmarks for `Δ_e∝|v_e|L`. Twist-ratio diagnostics (`r_k<0`) and the exact twist-budget saturation at `τ*` give sharp consistency tests for any flux/twist data; negative `r_k` or `p0<1−δ` rules out `(B°)` in the zero-flux-vacuum convention.
- **O2 (fixed-box spectral trace `X_N(s)` at crossover) - toy data/method input.** We provide an all-sector finite-matrix `1³` KS spectrum at A=4 with N6/7/8 quadrature convergence and validated A=2/3 reproduction, plus the exact flux-limited trace-threshold diagnostic. These are finite toy values, not interval-certified bounds; they do not decide `X_N(s)` for Wilson.
- **O1 (nonperturbative holonomy/toron potential, report) - warning/benchmark.** The eight KS centre-sector energies are a lattice holonomy-sector potential; their ordering and magnitude change qualitatively A=3→A=4 (the A=3 sign crossing is UV-cutoff-induced). This supports the report caution that a nonperturbative holonomy potential must control UV/representation truncation and winding sectors; no claim on `Ω_crit` (9.84-12.09) or `β_eff` thresholds. `TORON_QUANTUM` (report) supplies the complementary constant-mode quantum mechanics; the KS flux splittings are a discrete lattice analogue of the centre-sector splitting from `V_eff`.
- **O6 (strong-to-crossover continuation) - calibration.** Exact A=1 linear spectrum + small-`t` checks; mapping `β_W=4√t` shows controlled Wilson strong-coupling (`β_W≲0.36`) corresponds to `t≲0.008`, so KS `t≳0.1` is already a crossover/weak-coupling toy and cannot be matched to strong-coupling polymer/character series (`SMALLTORUS_DATA`, `SMALL_4D_SPECTRUM`, report corrections).
- **O8 (low-dimensional principal testbeds) - 4D companion.** Complements `2P1D_PRINCIPAL` (report: exact 2+1D `Z_2` confined/critical/deconfined `log4` plateau; truncated 2+1D SU(2) strip has no centre-flux sectors) and `KS_ED_REPORT` with an actual 3+1D SU(2) Hamiltonian toy resolving all eight `Z_2^3` sectors. It exhibits two failure modes absent in the open strip (near-degenerate flux sectors; zero-flux ground-sector crossing) and the missing `e_z` artifact of `1×1×2`.
- **report `SMALLTORUS_GAPS` (and report).** Same `1³` gauge-invariant tensor-operator basis and dimensions `15,99,421,1359`; report already provides nmax=4 Wilson-transfer spectra, all twists, and certified truncation brackets for that *transfer* operator, with nmax=3→4 shifts small at small `β`. We reused its quadrature code; the KS Hamiltonian results here are a companion operator, not a check or contradiction of report's Wilson-transfer thresholds. The exact twist budget saturation `Σd=8δ/(1+δ)` at threshold matches the sharp per-torus FVC constant structure used there.
- **PRINCIPAL_BOX_ATTACK / PRINCIPAL_FLUX / ZERO_FLUX_TRACE.** Exact spectral identities and the flux-limited trace lemma are consistent with these; the toy gives explicit finite-spectrum realisations of `X=log(1+z+φ)`, `q=φ/(1+z)=8/Σr−1`, `r_k` sign diagnostics, and report's two-time variance identity. It does not construct `H^{(s)}`, `z(s),φ(s)`, or any actual-Wilson bound; `(B_tun)`/the principal continuum remain `OPEN`.
- **mass-gap routeI openings (O9-O22: H2, BL, SDPI, chaos, loop gas, Poincaré, gauge compression) and the other recent reports (`BL_SERIES`, `LOOP_MCMC`, `H2_EXTREMIZER`, `SDPIGRAM_LEAN`, `GRAPH_ENUM`, `LOOP_SOUP`, `P0_BYPASS`, `GREEN_ESTIMATES`, `BL_BCK`, `LOWDIM_SCALING`, `BOREL_SADDLES`, `INTERP_NUM`).** No direct advance: KS_4D is a finite-volume Hamiltonian toy and says nothing about 4D Wilson-coarse-graining constants, SDPI, loop representations, or Borel continuations. The only transferable piece is the exact twist/Fourier algebra (valid for any positive-sector weights) and the finite-matrix `1³` A=4 blocks/validation method, which could be reused as a small testbed if a mass-gap routeI quantity is defined on the same tensor space. `LOWDIM_SCALING` and `2P1D_PRINCIPAL` motivate the geometry/anisotropy checks of `1×1×3`, not any 4D conclusion.

### Exploitable lemmas / obstructions extracted

1. **`PROVED` (finite matrix):** A=1 `1³` linear spectrum and exact crossings `t=3/16, 9/44, 9/40`.
2. **`PROVED` (selection rules):** on `1³`, link parity and flux sector are conserved; zero-flux A=4≡A=5 block; weight-3 A=3≡A=4 block; `Δw3(A3→4)=−ΔE0`.
3. **`PROVED` (finite spectrum):** flux-limited trace-threshold bound `τ* ≥ log(m/δ)/Δ_min`, where `Δ_min` is the smallest gap over all centre sectors (not the neutral gap); sharp saturation of the twist budget `Σ_{k≠0}d_k=8δ/(1+δ)` at threshold when a single flux level dominates.
4. **`NUMERICAL/TOY` (new):** A=4 completion (dims 285/192/...; N6=N7=N8; validated A=2/3); A=3 flux-order sign flip and neutral-gap values are truncation artifacts (`t=1`: w1 `−0.137→+0.062`; `t=2`: neutral `3.53→1.97`).
5. **`NUMERICAL/TOY` (new):** `1×1×3` A=1 winding-length law (`w1_z/w1_x≈3`), flux additivity, and anisotropic crossing (x/y near zero, z positive).
6. **Obstructions:** no convergence beyond A=4 for nonzero-flux sectors (A=5 adds `n=5` odd states) or zero-flux beyond A=5 (A=6); quadrature not interval-certified; no actual-Wilson transfer/continuum/H2/SDPI relation. **OPEN** actual 4D SU(2) `(B_tun)`, principal Hamiltonian `H^{(s)}`, flux gaps, toron potential, mass gap.

---

## 7. Files and reproduction

- `src/checks.py` → `logs/checks.log` (pure stdlib, deterministic; all checks and derived CSVs).
- `src/proto.py`, `src/ks4d_fast.py` (patched `nv=3` for 1×1×3), `src/driver.py` - copies/adaptations of report code (attribution: report).
- `src/su2_ks_mag.c`, `src/tables4.h`, `src/mag_to_blocks.py`, `src/eig_ks.c` - earlier working reports code adapted to KS magnetic operator (`-4t` convention). Compile/run:
  `clang -O3 -o su2_ks_mag su2_ks_mag.c -lm; clang -O3 -o eig_ks eig_ks.c -lm; ./su2_ks_mag 1x1x1 4 8 8 16 8 1.0 > ../logs/mag_n4_N8.txt; python3 mag_to_blocks.py ../logs/mag_n4_N8.txt ../logs/blocks_n4_N8.bin 4; ./eig_ks ../logs/blocks_n4_N8.bin 200 0.001 0.01 0.05 0.1 0.2 0.3 0.4 0.5 0.6 0.8 1.0 1.5 2.0 > ../logs/eig_n4_N8.log`
  (N6/N7/N8 outputs and timing logs in `logs/`; `eig_ks ... 3 4 5 10` gives `logs/eig_n4_N8_hi.log`).
- `src/build_113_A1.py`, `src/validate_113.py`, `src/dump_113_A1.py`, `src/eig_lanczos` (and `eig_lanczos.c`) - 1×1×3 A=1 build/validation.
- `logs/`: `checks.log`, `build_zero_A4.log` (aborted report FastBuilder attempt; N=4 infeasible measured), `build_113_A1.log`, `validate_113.log`, `mag_n4_N{5,6,7,8}.time`, `eig_n2_N6.log`, `eig_n3_N{5,6}.log`, `eig_n4_N{5,6,7,8}.log`, `eig_n4_N8_hi.log`, `eig_113_A1.log`, raw quadrature outputs `mag_n{2,3,4}_*.txt`.
- `tables/`: copied report inputs in `ks4d_inputs/`; derived CSVs listed in §1.

*End of report report. Finite-matrix NUMERICAL/TOY results; no continuum, Wilson-measure, principal-tuning, H2/SDPI, or mass-gap claim.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
