# Low-dimensional gauge scaling for (BL), (X_avg), and (H2) with codimension-two coherence

**Labels:** `NUMERICAL` (exact enumeration/weights, floating small eigensolves; not interval-certified), `TOY` (sub-legal finite-torus geometry or finite-size/topological floor), `QUOTE` (read-only data from the docs above). No breakthrough claim is made.

---

## 0. Verdict at a glance

1. **Exact geometry (`NUMERICAL`, integer-arithmetic verified in `src/codim_geometry.py`).** Under the site-cube convention (`V'_x` = sites `x+[0,n'-1]^d`, link hidden iff **both** endpoints inside), a fixed fine link is cut by `2 n'^{d-1}` cube anchors, a fixed fine plaquette is corner-cut in both plane directions by `4 n'^{d-2}` cubes, and a unit `k`-cell corner-cut in all `k` axes by `2^k n'^{d-k}`. The coherence target exponent is `n'^{d-2}` in dimension `d` (4D: `n'^2`; 2D: `n'^0`; 3D: `n'^1`). Thus codim-1 (`2 n'^{d-1}`) is **always one power too large** (`2n'` times target) in every `d=2,3,4`; codim-2 matches the target with multiplicity `4 n'^{d-2}` (ratio exactly 4), and codim-3 costs `8/n'`. The mechanism is dimension-universal, not special to 4D. What grows with `d` is the pure-fibre fraction `1-2^{1-d}` (`1/2, 3/4, 7/8`), the number of planes through a fine edge `2(d-1)` (`2,4,6`), and the candidate/active unit plaquettes sharing a coarse-plaquette edge (`12/4, 28/20, 44/36`).

2. **Exact leading-order (`O(tanh β)`) single-coarse-plaquette coherence `R_coh^(1)(n')` in `d=2,3,4` (`NUMERICAL`, exact Fractions; `src/z2_coh_order1.py`, `src/z2_coh_basein.py`).** For Z2 Wilson with the straight-path `b=2` map and `g` one coarse plaquette (8-edge boundary):
   - **Site-cube convention:** `R_coh^(1)=2` (`d=2`), `2(n'^2+1)/(n'+2)` (`d=3`), `2n'(n'^2+2)/(n'+4)` (`d=4`); in all three `R_coh^(1) ~ 2 n'^{d-2}` (`2, 2, 2` leading coefficient), below the codim-2 patch bound `4 n'^{d-2}`.
   - **Base-link-cube convention** (`V'_x` = links with base point in the site cube; v7/AUDIT, report, report, report geometry): `R_coh^(1)=7/5` (`d=2`), `(7n'^2+4)/(5n'+4)` (`d=3`), `(7n'^4+8n'^2)/(5n'^2+8n')` (`d=4`); in all three `R_coh^(1) ~ (7/5) n'^{d-2}`. The 4D `7/5` coefficient of M2_COHERENCE/report (SU(2)) is therefore **reproduced by abelian Z2 in the same convention**: it is codim-2 incidence combinatorics, not non-Abelian structure.

3. **Exact finite-torus 2D Z2 gauge `(BL)/(X_avg)/R_coh` (`NUMERICAL`/`TOY`; `src/z2_2d_metrics*.c`, exact 131072-orbit enumeration, dense 31×31 coarse eigensolve).**
   - On the toy `4×4`, `n'=2` (`n=1`) torus at small `m=tanh β`: site-cube `||S||≈16 m^2`, `ε_X≈m^2`, `R_coh→2`; base-link cube `||S||≈6 m^2`, `ε_X≈(3/7)m^2`, `R_coh→5/3`. At `m=0.8`: site `(||S||,ε_X,R)=(8.88,0.627,3.554)`, base `(6.46,0.445,4.414)`.
   - On the `8×2` tube (coarse `4×1`, `D=31`), comparing the **same fine torus** at `n'=2` and `n'=4`: `n' ε_X` is **identical** to `<2×10^{-4}` relative for `m≤0.1` (e.g. `m=0.1`: `0.0002000` both; `m=0.2`: `0.003195` vs `0.003200`), so `ε_X ~ 1/n'` (`p=1`), while `||S||` decreases (`0.02556→0.01278` at `m=0.2`) because the coarse torus is held fixed (so `||S||~n'` is not a fixed-coarse-torus statement). `R_coh=4.000` at all tested `β`, both `n'`, both conventions (`n'^{d-2}=const`).
   - Same `4×2` toy tube agrees with `8×2` at `n'=2` and `R_coh=4`.

4. **Localized-plaquette trial scaling is misleading for `p=1` (`NUMERICAL`, exact integers) in every `d=2,3,4`.** For a single localized coarse-plaquette trial `g` in site-cube convention, exact counts give
   `Pairs(n') = 8` (`d=2`), `8(n'+2)` (`d=3`), `8n'(n'+4)` (`d=4`), and `N_T(n') = n'^{d-1}(n'+4)` cubes touching the loop, hence
   `ε_X(trial) ≥ tanh^2(β) × 8/n'^2 (1+o(1))`, `n' ε_X(trial) ~ 8 tanh^2(β)/n' → 0`, in **all three dimensions**. A localized trial therefore looks like `p=2` (`n'^2` numerator with `n'^d` denominator). The exact 2D tube shows the full operator still achieves `p=1` through delocalized coarse modes. Truncated `O(β_W^2)` SU(2) trial data (`QUOTE` report, `tables/su2_trial_scaled.csv`) show the same: `ε_trial n'^2 → ~0.25` while `n'ε_trial→0`, and `||S||_trial/(β^2 n'^{d-2})` approaches `0.2656` (`d=2`) / `0.28125` (`d=3,4`).

5. **`(H2)` in 2D exact and 3D/4D truncated (`NUMERICAL`/`TOY` + `QUOTE`).** Base-link report (`QUOTE`, `tables/h2_spot.csv`): on `4×4 nf=2` (`n=1` toy) `C_A^min: 0.500→0.608`, `C_B^sep: 1.000→1.744` for `m=0→0.8`, and `S(1,1)` min eig is `-0.0476` at `m=0.2`, `-0.4173` at `m=0.5`; `8×2 nf=4` at `m=0.5` has `C_A^min=1.9719, C_B^sep=1.0477, S11=-0.4925` (topological floor). Own site-cube spot: `4×4 n'=2,m=0.2`: `C_A^min=0.800`, `C_B^sep=0` (because `n=1` coarse cube contains no internal link under site-cube, `Q_B≡0`), `S11=+0.250`; `8×2 n'=4,m=0.2`: `C_A^min≈1.9985, C_B^sep≈1.00098, S11≈-0.4998`. The two cube conventions therefore **change H2 constants and even sign of `S11` at `n=1`**. Truncated SU(2) H2 trial coefficients scale `c_A, c_{B2} = O(1/n'^2)` in `d=2,3,4` (`c_A n'^2→0, 0.0988, 0.1975` at `n'=16`; `c_{B2} n'^2→0.209, 0.221, 0.233`), i.e. no lower-dimensional blow-up; these are trial lower bounds, not all-`f` operator bounds.

6. **4D verdict - what fails, what helps.** Helpful in 4D: gauge invariance kills flat-face (codim-1) channels; codim-2 corner patches have multiplicity `4n'^2`, exactly the target; `p=1` from `(BL)+(BP_f)` and exact 2D `n'ε_X` behaviour; `7/5` sharp coefficient comes from codim-2 geometry. Failing/insufficient in 4D: codim-1 link/face bounds (`2n'^3`, one power too weak), v7 shell kernel (`n'^4`), localized-plaquette trials (miss `||S||` by `1/n'`), positivity/RP or non-gauge locality alone (RP Gaussian `κ=675/3619`; local 2D scalar `R_coh` grows with torus - `QUOTE` M2_COHERENCE), and the all-`g`/all-order cancellation of flat-face clusters plus linked-cluster tail remains **OPEN**. Nothing in the 2D/3D data shows a new 4D mechanism or a lower-dimensional escape from the codim-2 requirement; 4D only makes the transverse volume (`n'^2`) and off-path fibre fraction (`7/8`) largest, sharpening the cost of non-codim-2 routes. **No breakthrough claim is made.**

---

## 1. Conventions: two cube definitions and the straight-path coverage

The docs use two inequivalent fine-cube definitions; both are tested here.

- **Site-cube (`S`)**: `V'_x = {sites x+[0,n'-1]^d}`; a fine link is **hidden/inside** iff **both endpoints** lie in `V'_x`; every other link is exterior. This is used in `XAVG_RP.md` §2.3, `boundary_counts.py`, and `M2_COHERENCE.md` §2 (link cut = exactly one endpoint inside; fixed coarse path `T`-membership `n'^d`, cuts `2 n'^{d-1}`).
- **Base-link cube (`B`)**: `V'_x = {links (site,μ): site ∈ x+[0,n'-1]^d}`; a link is hidden iff its **base/tail** lies in the site cube (its head may be outside). This is v7's definition per the working archive line 162 ("`V_x` = links with base point in `x+[0,n)^4`, each link lies in `n^4` sets `V_x`"), and is the convention of an earlier working report's C code, an earlier working report's `su2_trials.py`, and an earlier working report's loop counts.

For a straight-path `b=2` coarse link, the two fine path links lie on coarse-grid lines at even transverse coordinates. The fraction of all fine links that belong to any coarse path is `2^{1-d}`: `1/2` (`d=2`), `1/4` (`d=3`), `1/8` (`d=4`). The remaining `1-2^{1-d}` fine links are pure fibre variables of the block map. This off-path fraction is a genuine dimensional difference (largest in 4D).

`src/codim_geometry.py` verifies by brute force for `n'=2,3,4` and `d=2,3,4`:

| object fixed in fine lattice | cube anchors (site-cube `S`) | `d=2` | `d=3` | `d=4` | relative to coherence target `n'^{d-2}` |
|---|---:|---:|---:|---:|---:|
| unit link, cut (`|A△B|`) | `2 n'^{d-1}` | `2n'` | `2n'^2` | `2n'^3` | `2n'` (one power too large) |
| unit plaquette, corner-cut in both plane dirs | `4 n'^{d-2}` | `4` | `4n'` | `4n'^2` | `4` (matches target) |
| unit `k`-cell, corner-cut in all `k` axes | `2^k n'^{d-k}` | `4` (k=2) | `4n', 8` (k=2,3) | `4n'^2, 8n'` (k=2,3) | `2^k n'^{2-k}` |

Coarse path counts in `S` (verified for `n'=2,3,4`): `T`-membership `n'^d`, path cut `2 n'^{d-1}`, both path links inside `n'^{d-1}(n'-2)`. In `B` the same two-link path has `T`-membership `n'^d+n'^{d-1}` (cubes containing at least one of the two bases), so even the `T` count differs by an `O(n'^{d-1})` boundary term; the codim-2 corner exponent is the same. Code/log: `src/codim_geometry.py`, `logs/codim_geometry.log`, `tables/codim_geometry.csv`, `tables/dimension_mechanism_summary.csv`.

---

## 2. Exact leading-order coherence `R_coh^(1)` in `d=2,3,4` (Z2 Wilson)

At small `t=tanh β`, the first-order leakage for a coarse function `g` is
`w_x^(1)(g) = (I-Q) P'_x|_1 Jg`. For Z2 with `g` the single coarse-plaquette loop (8 fine boundary edges) and product Haar at `t=0`, every contributing unit plaquette `p` must contain **all** hidden edges `H` of `g` and have no other hidden edge; the resulting fine monomial is `χ_{g Δ p}`. Distinct monomials are orthonormal, and `Q T_x = 0` for Z2 (no `g Δ p` of a unit plaquette is a complete coarse cycle), so `w_x^(1)=T_x` exactly. Hence

\[
R_{\rm coh}^{(1)}(n') = \frac{\|\sum_x T_x\|^2}{\sum_x\|T_x\|^2}
= \frac{\sum_p c_p(n')^2}{\sum_p c_p(n')},\qquad
c_p(n') = \#\{x : \mathrm{hidden}(g\cup p)\text{ is a nonempty subset of }g\cap p\}.
\]

Exact interval counting gives the closed forms (`src/z2_coh_order1.py`, `src/z2_coh_basein.py`; Fractions, validated by brute force for small `n',d`):

| `d` | `R_coh^(1)` site-cube `S` | leading `S` | `R_coh^(1)` base-link `B` | leading `B` |
|---:|---|---:|---|---:|
| 2 | `2` | `2 n'^0` | `7/5` | `(7/5) n'^0` |
| 3 | `2(n'^2+1)/(n'+2)` | `2 n'` | `(7n'^2+4)/(5n'+4)` | `(7/5) n'` |
| 4 | `2n'(n'^2+2)/(n'+4)` | `2 n'^2` | `(7n'^4+8n'^2)/(5n'^2+8n')` | `(7/5) n'^2` |

Selected values (`tables/z2_coh_order1.csv`, `tables/z2_coh_order1_basein.csv`):

| `d` | `n'` | `R_S` | `R_S/n'^{d-2}` | `R_B` | `R_B/n'^{d-2}` |
|---:|---:|---:|---:|---:|---:|
| 2 | 2,8,32 | 2 | 2.0000 | 1.4 | 1.4000 |
| 3 | 8 | 13 | 1.6250 | 113/11=10.2727 | 1.2841 |
| 3 | 16 | 257/9=28.5556 | 1.7847 | 449/21=21.3810 | 1.3363 |
| 3 | 32 | 1025/17=60.2941 | 1.8842 | 1793/41=43.7317 | 1.3666 |
| 4 | 8 | 88 | 1.3750 | 76 | 1.1875 |
| 4 | 16 | 2064/5=412.8 | 1.6125 | 3600/11=327.2727 | 1.2784 |
| 4 | 32 | 1824 | 1.78125 | 9568/7=1366.857 | 1.3348 |

Both conventions give exponent `n'^{d-2}` with coefficient `<4` (the codim-2 patch bound). The base-link 4D coefficient `7/5` equals the SU(2) report leading single-plaquette coefficient quoted in M2_COHERENCE §3/§5.4; the Z2 computation shows this number is **not** non-Abelian: it is the codim-2 combinatorial ratio in the base-link cube convention. Under the site-cube convention the same Z2 computation gives `2` instead; thus the exact constant in `(C2-diag)` is convention-dependent, while the exponent is robust.

*Not claimed:* these are single-coarse-plaquette trials, not the full `sup_g R_coh^(1)` in 3D/4D. In 2D the exact finite-torus full sup is computed below: site-cube `4×4` tends to `2` (equal to the single-plaquette coefficient) while base-link `4×4` tends to `5/3 > 7/5`; on the `8×2` tube the full sup is `4` in both conventions. So the single-plaquette values are faithful in 2D square `S` and are lower bounds in general.

---

## 3. Exact finite-torus 2D Z2 gauge: `(BL)`, `(X_avg)`, `R_coh`

`src/z2_2d_metrics.c` (site-cube) and `src/z2_2d_metrics_basein.c` (base-link cube) enumerate all gauge orbits (`N_f=2^{V_f+1}=131072` for `4×4` and `8×2`), exact Z2 Boltzmann weights `p_a ∝ ∏_p(1+m U_p)` with `m=tanh β`, exact exterior orbit classes `P'_x`, exact `T(x)`, and form the coarse `D_x=M_x-P_T(x)`, `S=ΣD_x`, `A=Σ(I-P_T)`, plus the coherence operators `W_x=I-Q P'_x J`. All operator eigenvalues are float 31×31 dense solves (`NUMERICAL`); geometries below the v7 legality `L≥2n+4` are `TOY`.

**Small-`m` exact coefficients on `4×4, n'=2` (n=1 toy).** Writing `m=tanh β`:

| convention | `||S||/m^2` | `ε_X/m^2` | `R_coh(0^+)` | `A_min` | `C_∂=||S||/n'` at `m=0.01` |
|---|---:|---:|---:|---:|---:|
| site-cube `S` | `16` | `1` | `2` | `8` | `0.0008` |
| base-link `B` | `6` | `3/7` | `5/3` | `8` | `0.0003` |

**Selected `β` scan (`m=tanh β`; full tables in `tables/z2_2d_exact_metrics_sitecube.csv`, `..._basein.csv`):**

| geometry (fine) | `n'` | `m` | `||S||` | `C_∂=||S||/n'` | `ε_X` | `n'ε_X` | `R_coh` |
|---|---:|---:|---:|---:|---:|---:|---:|
| `4×4` S | 2 | 0.2 | 0.6400 | 0.3200 | 0.04000 | 0.0800 | 2.004 |
| `4×4` S | 2 | 0.8 | 8.880 | 4.440 | 0.6271 | 1.254 | 3.554 |
| `4×4` B | 2 | 0.2 | 0.2465 | 0.1233 | 0.01761 | 0.0352 | 1.793 |
| `4×4` B | 2 | 0.8 | 6.459 | 3.229 | 0.4453 | 0.8907 | 4.414 |
| `8×2` S/B | 2 | 0.1 | 0.001600 | 0.000800 | `9.999e-5` | `1.9998e-4` | 4.000 |
| `8×2` S/B | 4 | 0.1 | 0.000800 | 0.000200 | `5.000e-5` | `2.0000e-4` | 4.000 |
| `8×2` S/B | 2 | 0.2 | 0.02556 | 0.01278 | 0.001597 | 0.003195 | 4.000 |
| `8×2` S/B | 4 | 0.2 | 0.01278 | 0.003195 | 0.000800 | 0.003200 | 4.000 |
| `8×2` S/B | 2 | 0.8 | 4.155 | 2.077 | 0.2597 | 0.5193 | 4.000 |
| `8×2` S/B | 4 | 0.8 | 2.286 | 0.5714 | 0.1930 | 0.7718 | 4.000 |

Readings (`NUMERICAL`/`TOY`):
- `4×4` at small `m` has `||S||∝m^2` (not linear), consistent with `D_x=O(β^2)` and evenness; coefficients differ by cube convention.
- On the `8×2` tube, `n'ε_X` is **independent of `n'`** (`2e-8, 1.25e-5, 2e-4, 0.0032, ...` for `m=0.01,0.05,0.1,0.2`; both conventions), demonstrating `ε_X∝1/n'` (`p=1`) on this toy family. `R_coh=4` exactly (to `10^{-8}`) for all tested `m`, independent of `n'` (`n'^{d-2}=1`), saturating `4 n'^0`.
- `||S||` decreases from `n'=2` to `4` on the fixed coarse torus; this is a held-fixed-coarse-space effect, not evidence against `||S||~n'^{d-1}` on growing tori. The `4×4` and `8×2` values at `n'=2` do not form a clean `n'`-scaling sequence either (different aspect/topology); legal `d=2` scaling would need `L≥2n+4`, e.g. `8×8` (`2^{65}` orbits), outside bounded enumeration.

---

## 4. Truncated `d=2,3,4` `(BL)/(X_avg)` trial scaling

For the localized single-coarse-plaquette trial at leading order `t^2` in the site-cube convention, `src/z2_trial_order2.py` gives exact integer counts:

| `d` | `Pairs(n')` | `N_T(n')` | `ε_X(trial)/t^2 = Pairs/N_T` | leading | `C_∂(trial)/t^2 = Pairs/n'^{d-1}` |
|---:|---:|---:|---|---:|---:|
| 2 | `8` | `n'(n'+4)` | `8/[n'(n'+4)]` | `8/n'^2` | `8/n'` |
| 3 | `8(n'+2)` | `n'^2(n'+4)` | `8(n'+2)/[n'^2(n'+4)]` | `8/n'^2` | `8(n'+2)/n'^2` |
| 4 | `8n'(n'+4)` | `n'^3(n'+4)` | **`8/n'^2` exactly** | `8/n'^2` | `8(n'+4)/n'^2`→`8/n'` |

Here `Pairs = Σ_x||T_x(g)||^2 = Σ_p c_p` and `N_T = Σ_x||(I-P_T^0)g||^2`. Thus in every `d=2,3,4` the localized trial produces
\[
\|S\|_{\rm trial} \sim 8t^2 n'^{d-2},\qquad C_{\partial,\rm trial}\sim 8t^2/n'\to0,\qquad
\varepsilon_{X,\rm trial}\sim 8t^2/n'^2,\qquad n'\varepsilon_{X,\rm trial}\sim 8t^2/n'\to0.
\]
The trial is one power below the target `||S||~n'^{d-1}` and looks `p=2`; this does **not** contradict `p=1`: the exact 2D full operator has `p=1`, and the top mode is delocalized (localized trial captures a fraction `O(1/n')` of `||S||`). Any 3D/4D test of `(BL)` using only localized plaquettes is therefore inconclusive.

**Truncated SU(2) trial table (`QUOTE` report, base-link cube; rescaled in `tables/su2_trial_scaled.csv`).** report's exact combinatorial counts (order `β_W^2`) for `d=2,3,4` and `n'=2,4,8,16` show the same pattern:
- `ε_trial·n'^2` approaches `~0.25` in all three `d` while `n'ε_trial→0` (`p=2`-like localized trial);
- `G_trial/n'^{d-2} = C_∂,trial·n'` approaches `0.265625` (`d=2`) and `0.28125` (`d=3,4`);
- H2 trial coefficients `c_A n'^2` (d=4: `0.0625,0.1111,0.16,0.1975` for `n'=2,4,8,16`) and `c_{B2} n'^2` (`0.110,0.163,0.206,0.233`, all `d`) are `O(1)` as `n'→∞`, i.e. the truncated coefficients decay as `1/n'^2` in every dimension. These are trial lower bounds, not all-`f` H2 constants.

---

## 5. `(H2)` exact/truncated in 2D and the convention split

**Quote report exact 2D Z2 H2 constants (base-link cube, `TOY`/`NUMERICAL`; `tables/h2_spot.csv`):**

| geometry | `n'` | `m` | `S(1,1)` min eig | `C_A^min` | `C_B^sep` | `C_B^min(C_A=1)` |
|---|---:|---:|---:|---:|---:|---:|
| `4×4` | 2 | 0.0 | `≈0` | 0.5000 | 1.0000 | 1.0000 |
| `4×4` | 2 | 0.2 | `-0.04761` | 0.50058 | 1.01175 | 1.01207 |
| `4×4` | 2 | 0.5 | `-0.41731` | 0.52438 | 1.11491 | 1.12080 |
| `4×4` | 2 | 0.8 | `-1.22921` | 0.60798 | 1.74433 | 2.02158 |
| `8×2` | 4 | 0.0 | `-0.50000` | 2.00000 | 1.00000 | `-1` (∞) |
| `8×2` | 4 | 0.5 | `-0.49247` | 1.97193 | 1.04770 | `-1` (∞) |

The `4×4` `n=1` base-link data show the pure finite-`β` `(H2)` loss mechanism (`S(1,1)` negative immediately, `C_B^sep>1`, `C_A^min>1/2`), matching `EXACT_GAUGE_H2.md`; the `8×2 n'=4` row is dominated by the tube's topological/degenerate-coarse floor.

**Own site-cube spot values (`src/z2_h2_sitecube.c`, Lanczos `NUMERICAL`, `logs/z2_h2_sitecube.log`):**
- `4×4 n'=2, m=0.2`: `C_A^min=0.8000`, `C_B^sep≈4.8e-7`, `C_B^min(C_A=1)≈4.8e-7`, `S11_min=+0.2500`.
- `8×2 n'=4, m=0.2`: `C_A^min≈1.9985`, `C_B^sep≈1.00098`, `C_B^min(C_A=1)=-1` (infeasible), `S11_min≈-0.49978`.

The site-cube `n=1` coarse cube contains no link with both endpoints inside, so `Q_B≡0`, `C_B^sep=0`, and `S(1,1)` is **positive** (`+0.25`) instead of negative (`-0.0476` base-link). The two conventions therefore cannot be mixed when quoting H2 constants for `n'=2` (`n=1`). The mechanism statement (finite `β` creates exterior information; `(H2)` fails at strong/toy coupling or on degenerate tori) is robust, but exact constants and the `n=1` `S(1,1)` sign are convention-dependent.

---

## 6. What fails / helps in 4D

**Helps (present in 4D, already visible in 2D/3D):**
1. **Gauge invariance + codim-2 corner geometry.** Flat-face (codim-1) channels are killed by gauge invariance/fibre integration; surviving channels are carried by 2D corner patches with multiplicity `4 n'^{d-2}`. In 4D this is exactly `4 n'^2`, matching the target exponent of `(C2-diag)`/M2; the exact leading Z2/SU(2) coefficients (`2` site-cube or `7/5` base-link) are below `4`.
2. **`p=1` boundary mechanism.** `(BL)` at strength `C_∂ n'^{d-1}` (4D: `n'^3`) plus `(BP_f)` gives `ε_X≤B/n'`. Exact 2D tube data show `n'ε_X` constant while `n'` doubles; exact leading-order `R_coh^(1)` scales as `n'^{d-2}` in `d=2,3,4`.
3. **No dimension-specific failure in the leading local mechanism.** H2 trial coefficients and coherence ratios behave the same way in `d=2,3,4`; 3D is intermediate (`n'` coherence support, one transverse plane pair) and 4D adds a second transverse direction (`n'^2` support) without changing the codim-2 principle.

**Fails / insufficient in 4D:**
1. **Codim-1/link-indexed counting:** fixed-link cut incidence `2 n'^3` is `2n'` times the target `n'^2`; any link/face-indexed patch estimate is capped at `O(n'^3)` (`QUOTE` M2_COHERENCE §5.3). Flat faces must cancel, not be bounded.
2. **Shell/nearest-partner bounds:** v7 shell kernel gives `Θ(n'^4)` (disjoint near-shell pairs `(n'-2)^4`), hence only `R_coh=O(n'^4)` and `κ=O(β_W²)` independent of `n'`; insufficient for `n'^2`.
3. **Localized-plaquette trials:** exact `d=2,3,4` counts give `||S||_trial~8t^2 n'^{d-2}` and `ε_trial~8t^2/n'^2`, one power short of `||S||~n'^{d-1}` and misleadingly `p=2`; true `p=1` lives in delocalized coarse modes (seen in exact 2D tube).
4. **Positivity/RP/locality alone:** RP Gaussian block/fibre law violates `R_coh≤C n'^2` with `κ=675/3619` independent of `n'`; non-gauge local massive 2D scalar has `R_coh=41.4→117.9` growing with torus (`QUOTE` M2_COHERENCE §5.1-5.2). Gauge invariance/absence of a linear coarse constant mode is essential.
5. **Convention sensitivity and open all-order gap:** the `7/5` vs `2` leading coherence coefficient and the `n=1` H2 sign show that exact constants depend on the cube convention (base-link vs site-cube); the v7/AUDIT base-link convention is the one matching report's `7/5`. For actual 4D SU(2) Wilson the all-`g`, all-order codim-2 patch/orthogonality `(P2-orth)`, flat-face/linked-cluster cancellation, all-order tail, intermediate non-Wilson tower laws, and `(BL)` itself at any `β_W>0` remain **OPEN**. No a breakthrough claim.

---

## 7. Files, reproducibility, labels

All files are in the working archive; reproduce with the commands in `logs/` or:

- `src/z2_coh_order1.py` → `logs/z2_coh_order1.log`, `tables/z2_coh_order1.csv` - exact site-cube Z2 order-`t` single-plaquette coherence `d=2,3,4` (`NUMERICAL`, exact Fractions; formulas `2, 2(n²+1)/(n+2), 2n(n²+2)/(n+4)`).
- `src/z2_coh_basein.py` → `logs/z2_coh_basein.log`, `tables/z2_coh_order1_basein.csv` - same in base-link cube convention (`7/5, (7n²+4)/(5n+4), (7n⁴+8n²)/(5n²+8n)`), reproducing the `7/5` coefficient.
- `src/z2_trial_order2.py` → `logs/z2_trial_order2.log`, `tables/z2_trial_order2.csv` - exact localized trial `Pairs`, `N_T`, `ε_trial`, `C_∂` counts `d=2,3,4`.
- `src/codim_geometry.py` → `logs/codim_geometry.log`, `tables/codim_geometry.csv` - brute-force codim-1/2/3 and coarse-path counts.
- `src/z2_2d_metrics.c` (site-cube) and `src/z2_2d_metrics_basein.c` → compiled binaries, logs `logs/z2_2d_4x4_n2_scan.log`, `logs/z2_2d_8x2_scan.log`, `logs/z2_2d_4x2_n2_scan.log`, `logs/z2_2d_basein_scan.log`; parsed tables `tables/z2_2d_exact_metrics_sitecube.csv`, `tables/z2_2d_exact_metrics_basein.csv`. Exact orbit enumeration/weights, float eigen-solves.
- `src/z2_gauge_h2_sitecube.c`, `src/z2_h2_sitecube.c` → `logs/z2_h2_sitecube.log`, `tables/h2_spot.csv` - site-cube 2D Z2 H2 spot values (Lanczos) plus quoted report base-link values.
- `src/make_tables.py` → `tables/su2_trial_scaled.csv` - read-only rescaling of report's `su2_h2_trials.csv`, `su2_bl_trials.csv` (base-link convention, `QUOTE`).
- `src/verify_identities.py` → `logs/verify_identities.log` - all formula/assertion checks pass.
- `tables/dimension_mechanism_summary.csv` - compact dimension comparison (`d=2,3,4`: codim ratios, path fraction, plane/plaquette counts, leading coefficients).

**Labels summary:** exact integer/rational counts are `NUMERICAL`; finite tori below v7 legality (`4×4 n'=2`, `8×2 n'=2/4`, `4×2`) are `TOY`; earlier working reports/report/M2_COHERENCE numerical values are `QUOTE`; no analytic proof or top-tier/a breakthrough claim is made.

---

## 8. Bottom line

Across `d=2,3,4` the exact boundary combinatorics and exact Z2 leading-order computations give the same mechanism: **only codim-2 corner patches have the target multiplicity `4 n'^{d-2}`** (codim-1 is one power too large); a single coarse-plaquette coherence trial gives `R_coh^(1) ~ c_d n'^{d-2}` with `c_d=2` (site-cube) or `7/5` (base-link cube, matching SU(2)/report); the localized-plaquette `(BL)/(X_avg)` trial scales as `n'^{d-2}`/`n'^2` and cannot test `p=1`, whereas exact 2D Z2 on the `8×2` tube has `n'ε_X` independent of `n'` (`p=1`) and `R_coh=4` constant; exact 2D H2 constants show the finite-`β` loss mechanism but depend on the cube convention (`7/5` vs `2`; `n=1` `Q_B≡0` in site-cube). 4D helps through the same codim-2 gauge-invariant corner channel and `(BL)+(BP_f)` `p=1` route; it fails through codim-1/shell counting, localized trials, RP/non-gauge locality, and the still-open all-order patch/flat-face/linked-cluster cancellation.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
