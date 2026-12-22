# KS_4D - minimal Kogut-Susskind truncation for 4D SU(2) on tiny periodic spatial slices

**Labels:** `NUMERICAL/TOY` throughout. `EXACT` only where a finite-dimensional identity or a single-plaquette/strong-coupling check is explicitly stated. **No continuum, Wilson-measure, principal-tuning, or Clay/mass-gap claim is made.**

---

## 0. Verdict at a glance

1. We built a genuine 3+1D SU(2) Kogut-Susskind Hamiltonian on the two smallest periodic **principal-like** spatial tori: the cubic one-site torus `1×1×1` (3 wrapping links, 3 commutator plaquettes, all 8 `Z_2^3` electric-flux sectors) and the sliver `1×1×2` (6 links, 2 sites, 6 plaquettes, only 4 flux sectors because Gauss law forces `e_z=0`). Electric truncation is `j ≤ j_max = A/2` on every link; Hilbert-space dimensions are `15, 99, 421` for `1^3` at `A=1,2,3` and `125, 4803` for `1×1×2` at `A=1,2`.
2. **Low-lying spectrum and flux splitting are computed** in every `Z_2^3` sector. The zero-flux sector has a clear neutral gap (e.g. `1^3`, `A=2,3`: `Δ_0 = 0.8643, 0.9024, 1.0871, 1.7876, 3.5324` in units of `g²` at `t=0.1,0.3,0.5,1,2`). On `1^3` the three weight-1 and three weight-2 sectors are degenerate by the `S_3` link-permutation symmetry, and the weight-3 sector splits from them.
3. **Flux splitting is small near `t≈0.5` on `1^3` and can change sign with coupling and cutoff.** At `A=3`, all eight sector ground-state energies are nearly degenerate at `t=0.5` (splittings `+0.0013, +0.0251, +0.0760` for weights 1,2,3), and just above `t≈0.5` the nonzero-flux sectors become **lower** than the zero-flux sector (`t=1`: `−0.1374, −0.2477, −0.3274`). At `A=2` the sign never flips, so this ordering is **not cutoff-converged**.
4. **Flux splittings are controlled only at strong coupling and are not converged at moderate/weak coupling.** For `1^3`, `A=2→3` shifts the weight-1 splitting by `−11%` at `t=0.1`, by `~−99%` at `t=0.5`, and reverses its sign at `t=1`. For `1×1×2`, `A=1→2` shifts the neutral gap by `+0.8338` at `t=1` and the weight-1 splitting by `−78%` (`0.944→0.208`) at `t=2`. On `1×1×2` at `A=2` the zero-flux sector is always lowest and `Δ_{w2}≈2Δ_{w1}` (weakly interacting flux pairs, e.g. `t=1`: `0.0696, 0.1388`); this is a finite-volume observation, not a continuum string tension.
5. **Honest truncation summary:** `1^3` at `A=2,3` gives an exact plateau for zero-flux observables only because the zero-flux sector contains only even spins `0,2` up to `A=3`; the next cutoff `A=4` (which adds `j=2`) was **not completed**. Thus the quoted zero-flux neutral gap has **no A=4 error bar**. `1×1×2` has only `A=1,2`; `A=2` has `4803` states and is far from cutoff-converged at `t≳0.3`. All numbers are finite-lattice bare-coupling `H/g²` eigenvalues in the toy model.

---

## 1. Hamiltonian, slices, and conventions

We use the standard SU(2) Kogut-Susskind Hamiltonian on a 3D spatial lattice with periodic boundary conditions:
\[
H=\frac{g^2}{2}\sum_{\ell} E_\ell^2-\frac{2}{g^2}\sum_p \chi_{1/2}(U_p),\qquad
\frac{H}{g^2}=\frac12\sum_\ell j_\ell(j_\ell+1)-2t\sum_p\chi_{1/2}(U_p),\quad t=\frac1{g^4},
\]
where `χ_{1/2}(U_p)=Tr_fund(U_p)` and `E_ℓ²` has eigenvalues `j_ℓ(j_ℓ+1)`. We keep link spins `j_ℓ ∈ {0,1/2,…,A/2}` (`A=2j_max`). This is the same dimensionless convention as `research/KS_ED_REPORT.md`; our code's plaquette matrix elements may differ from the standard character basis by a diagonal basis sign, which cancels from every spectrum.

**Spatial slices.** `1×1×1` has one vertex, three links `U_x,U_y,U_z` (all non-contractible loops) and three plaquettes whose holonomies are group commutators `[U_x,U_y]`, `[U_y,U_z]`, `[U_z,U_x]`. It is the smallest equal-aspect periodic cube (a one-cell principal-like spatial torus). `1×1×2` has two vertices, six links and six plaquettes; `e_x=(n_{X_0}+n_{X_1}) mod 2`, `e_y=(n_{Y_0}+n_{Y_1}) mod 2`, and Gauss law on the two vertices forces `e_z=(n_{Z_0}+n_{Z_1}) mod 2 = 0`, so only `(0,0,0),(1,0,0),(0,1,0),(1,1,0)` occur. This missing `e_z=1` sector is a finite-size lattice artifact of the two-site sliver, not a property of 4D SU(2).

**Basis and operator.** Physical states are SU(2) spin networks: link spins plus orthonormal CG singlet intertwiners at each vertex (valence 6 on both slices). We computed exact `χ_{1/2}(U_p)` matrix elements in this normalized spin-network basis by (i) converting each link wavefunction to `K^j(U)=D^j(U)J_j`, (ii) using exact CG/3j link integrals for one or two fundamental insertions per link (the commutator wrap links carry two insertions), and (iii) contracting vertex tensors. The full matrices are block diagonal in the `Z_2^3` electric-flux sectors and symmetric/Hermitian to floating-point precision.

---

## 2. Validation (before trusting any spectrum)

- **Single open plaquette:** for `A=1,2,3`, the general spin-network code gives `M_{ij}=χ_{1/2}` tridiagonal with zero diagonal and unit off-diagonals (overall basis sign), exactly the expected `j→j±1/2` character matrix; `H/g²` diagonal is `2j(j+1)` and off-diagonal magnitude `2t`.
- **Independent direct spin-network check:** the fast config-pair builder (`ks4d_fast.py`) matches the direct factor-contraction builder (`proto.py`) on all tested `1^3, A=2` sector-compatible random pairs: `67` nonzero pairs tested, `max |Δ| = 1.8×10^{-15}` (`logs/validation.log`).
- **Hermiticity / flux conservation:** on `1^3, A=2`, all `183` nonzero pairs of one plaquette operator preserve `(n_x mod 2,n_y mod 2,n_z mod 2)` (`0` violations) and raw asymmetry is `≤2.2×10^{-16}`.
- **Haar Monte Carlo spot checks:** a two-vertex theta-graph transition with spectator spin `j_R=1/2` gives `0.5` in our normalized basis and `0.4995` in direct SU(2) Haar Monte Carlo (`2×10^5` samples); a `1^3, A=1` commutator-plaquette off-diagonal gives `−0.52381` vs MC `−0.52397`, and diagonal entries agree within MC noise. These check the two-insertion commutator signs and normalizations.
- **Side note on `KS_ED_REPORT` strip normalization:** the normalized theta-graph matrix element above differs from `[internal archive]::theta_me` by a factor `(2j_R+1)^2` when the spectator loop spin `j_R≠0`; our MC check supports the normalized value. We did not use the report strip numbers as an input; the single-plaquette limit (`j_R=0`) agrees.
- **Eigensolvers:** dense Jacobi for small sectors; C Lanczos with full reorthogonalization and true Ritz residuals for `1×1×2, A=2` (`max residual ≤7.3×10^{-14}`); C Lanczos reproduces the Python Jacobi spectrum on `1^3, A=2` to `<10^{-12}`.

---

## 3. Spectrum and flux splitting tables

All entries are dimensionless `H/g²` eigenvalues of the truncated toy Hamiltonian. `E0 (zero-flux)` is the lowest eigenvalue in sector `(0,0,0)`; `neutral gap` is the first excited eigenvalue in `(0,0,0)` minus its ground state; `split w_r` is the lowest energy in the lowest weight-`r` nonzero flux sector minus `E0 (zero-flux)`. Full data: `tables/spectrum_summary.csv`, `tables/flux_sector_grounds.csv`, `tables/truncation_shifts.csv`.

### 1×1×1 (dim `15, 99, 421` for `A=1,2,3`; all 8 flux sectors)

| A | dim | t | E0 (zero-flux) | neutral gap | split w1 | split w2 | split w3 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 15 | 0.1 | -0.300000 | - | 0.175000 | 0.383333 | 0.625000 |
| 1 | 15 | 0.3 | -0.900000 | - | -0.225000 | -0.350000 | -0.375000 |
| 1 | 15 | 0.5 | -1.500000 | - | -0.625000 | -1.083333 | -1.375000 |
| 1 | 15 | 1.0 | -3.000000 | - | -1.625000 | -2.916667 | -3.875000 |
| 1 | 15 | 2.0 | -6.000000 | - | -3.625000 | -6.583333 | -8.875000 |
| 2 | 99 | 0.1 | -0.442853 | 0.864336 | 0.251105 | 0.506138 | 0.767853 |
| 2 | 99 | 0.3 | -1.861405 | 0.902442 | 0.217837 | 0.411405 | 0.586405 |
| 2 | 99 | 0.5 | -3.569543 | 1.087057 | 0.241912 | 0.465692 | 0.694543 |
| 2 | 99 | 1.0 | -8.274327 | 1.787564 | 0.389641 | 0.847284 | 1.399327 |
| 2 | 99 | 2.0 | -18.177465 | 3.532424 | 0.870648 | 1.966956 | 3.302465 |
| 3 | 421 | 0.1 | -0.442853 | 0.864336 | 0.223746 | 0.466422 | 0.730402 |
| 3 | 421 | 0.3 | -1.861405 | 0.902442 | 0.081969 | 0.186063 | 0.317072 |
| 3 | 421 | 0.5 | -3.569543 | 1.087057 | 0.001329 | 0.025148 | 0.076028 |
| 3 | 421 | 1.0 | -8.274327 | 1.787564 | -0.137441 | -0.247718 | -0.327428 |
| 3 | 421 | 2.0 | -18.177465 | 3.532424 | -0.417114 | -0.764052 | -1.046626 |

At `A=3`, the full low-lying sector pattern at `t=0.5` (near-degenerate flux tower, zero-flux ground):
`E_g(000)=-3.569543`, `E_g(w1)=-3.568214`, `E_g(w2)=-3.544396`, `E_g(w3)=-3.493516`; and at `t=1.0` (flux sectors lower): `-8.274327, -8.411768, -8.522044, -8.601755` (all in `H/g²`). The `S_3` degeneracies are exact at the displayed precision (`tables/flux_sector_grounds.csv`).

### 1×1×2 (dim `125` at `A=1`, `4803` at `A=2`; 4 flux sectors, `e_z=0`)

| A | dim | t | E0 (zero-flux) | neutral gap | split w1 | split w2 |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 125 | 0.1 | -0.329497 | 0.672124 | 0.142512 | 0.295816 |
| 1 | 125 | 0.3 | -1.624785 | 0.470442 | 0.011902 | 0.023743 |
| 1 | 125 | 0.5 | -3.169997 | 0.310546 | 0.002463 | 0.001595 |
| 1 | 125 | 1.0 | -7.247627 | 0.065221 | 0.112448 | 0.160823 |
| 1 | 125 | 2.0 | -16.104802 | 0.805159 | 0.944177 | 1.181193 |
| 2 | 4803 | 0.1 | -0.488710 | 0.584045 | 0.131305 | 0.269620 |
| 2 | 4803 | 0.3 | -2.802979 | 0.753060 | 0.020228 | 0.040114 |
| 2 | 4803 | 0.5 | -5.576029 | 0.787320 | 0.020615 | 0.040988 |
| 2 | 4803 | 1.0 | -12.790597 | 0.898976 | 0.069642 | 0.138787 |
| 2 | 4803 | 2.0 | -27.448821 | 1.180954 | 0.208466 | 0.414783 |

At `A=2` the zero-flux sector is lowest at every sampled `t`, and the weight-2 splitting is very approximately twice the weight-1 splitting (e.g. `0.0206, 0.0410` at `t=0.5`; `0.2085, 0.4148` at `t=2`).

---

## 4. Strong-coupling and truncation diagnostics

- **First-order vacuum check (`EXACT` character identity + `NUMERICAL`):** on `1^3` each wrapping plaquette has `⟨0|χ_{1/2}([U,V])|0⟩=1/2`, so `E0(t)=−3t+O(t²)`. At `A=2,3`, `E0(0.001)=-0.0030155` (`E0/t=-3.0155`) and `E0(0.01)=-0.0315456` (`-3.1546`), consistent with `−3t` plus a negative `O(t²)` remainder. The `A=1` truncation gives exactly `E0=-3t` (no fluctuations), explaining its large deviation at `t≥0.1`.
- **Cutoff shifts (`tables/truncation_shifts.csv`):**
  - `1^3, A=2→3`: `ΔE0=0`, `Δ(neutral gap)=0` (even-spin plateau), while `Δ(w1,w2,w3)=(-0.0274,-0.0397,-0.0375)` at `t=0.1`, `(-0.2406,-0.4405,-0.6185)` at `t=0.5`, `(-0.5271,-1.0950,-1.7268)` at `t=1.0` (energies are lower at `A=3`; the sign change of the splittings at `t≳0.5` is a truncation effect).
  - `1×1×2, A=1→2`: at `t=0.1` the shifts are `ΔE0=-0.1592`, `Δ(neutral)=-0.0881`, `Δw1=-0.0112`, `Δw2=-0.0262`; at `t=0.5` `Δw1=+0.0182`, `Δw2=+0.0394` (A=1 had anomalously small splittings); at `t=1` `Δ(neutral)=+0.8338`; at `t=2` `Δw1=-0.7357`, `Δw2=-0.7664`.
- **What is not controlled:** `1^3` zero-flux gap is a `A=2/3` plateau, not a converged value; `A=4` (`j=2`) zero-sector build was started but not completed within the compute budget. Flux splittings on both slices vary by factors/orders of magnitude with cutoff away from very strong coupling. No continuum extrapolation, no running-coupling tuning to the principal box, and no `β_eff(s)` matching is attempted here.

---

## 5. Relation to the principal-box program and scope disclaimer

`research/PRINCIPAL_BOX_ATTACK.md` reduces the principal-box question to the finite-volume renormalized spectrum of 3+1D SU(2) on spatial tori `(2s)^3`, split into `Z_2^3` electric-flux sectors, with the exact one-box trace `X(s)=log(1+z(s)+φ(s))`. The present computation is only a **tiny-lattice KS toy analogue** of that spatial torus and center decomposition: it explicitly resolves the eight (or four) flux sectors, exhibits flux-sector splitting and near-crossings, and demonstrates how strongly the smallest periodic slices depend on the electric cutoff. It does **not** construct the renormalized continuum Hamiltonian `H^{(s)}`, does **not** reach a principal scaling trajectory, does **not** compute the Wilson measure or `z(s),φ(s)`, and gives **no** evidence for or against `(B°)`, `(B_tun)`, the mass gap, or any Clay statement.

**Files**
- `src/proto.py` - direct spin-network builder, CG/link integrals, sparse factor contraction, Jacobi, driver.
- `src/ks4d_fast.py` - config-pair kernel builder (validated against `proto.py`).
- `src/driver.py`, `src/analyze.py`, `src/validate_checks.py`, `src/eig_lanczos.c`, `src/dump_bin.py` - matrix builds, C Lanczos, table generation, checks.
- `tables/out_111_A{1,2,3}.json`, `tables/out_112_A1.json` - raw spectra; `tables/spectrum_summary.{md,csv}`, `tables/flux_sector_grounds.csv`, `tables/truncation_shifts.csv`.
- `logs/validation.log`, `logs/run_111_A3.log`, `logs/run_112_A1.log`, `logs/fast_112_A2_fixed.log`, `logs/eig_112_A2.log`, `logs/eig_111_A2.log`.

**Reproduce (from `src/`)**
```bash
python3 validate_checks.py
python3 driver.py --L 1,1,1 --A 2 --out ../tables/out_111_A2.json   # direct builder
# fast builder + C Lanczos for 1x1x2 A=2: see logs/fast_112_A2_fixed.log, dump_bin.py, eig_lanczos.c
python3 analyze.py
```

*End of KS_4D.md. NUMERICAL/TOY only.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
