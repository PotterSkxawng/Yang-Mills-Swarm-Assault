# H2_EXTREMIZER - finite-basis MC extremizers for actual SU(2) Wilson block-average on small 2D tori

**Work dir (all writes):** `[internal archive]`
**Labels:** `NUMERICAL` for every computed finite-basis value (Monte Carlo Gram + deterministic linear algebra; not interval-certified); `CONJECTURE` only where explicitly marked. `QUOTE` for input formulas.

---

## 0. Verdict at a glance

1. **What was actually computed (`NUMERICAL`, finite basis).** We put the **actual SU(2) Wilson measure** on small 2D tori (`4×2`, `4×4`, `4×6`), with the v7 **straight-path block map** `b=2` (coarse link = ordered product of two fine links), cube side `n'=2`, coarse cube side `n=1` (so `n'=bn`), and computed the Schur constants `C_A^{min}`, `C_B^{min}(C_A)` on a finite, gauge-invariant **loop-function subspace** (all translations retained). This is not a Gaussian/alias model and not a finite-group substitute; however the tori are sub-legal (`L_c≥2n+4=6` fails for `L_x=4`) and the function space is truncated, so **none of these numbers is a bound on 4D SU(2) `(H2)`**.
2. **Extremizers are structured and non-generic (`NUMERICAL`).** On `4×4→2×2` at `β_W=0.5` (L2 basis: fundamental trace `w=½Tr U` and adjoint `χ_1=4w²−1` on plaquettes, Polyakov loops, and pulled-back coarse loops):
   - the `C_A^{min}` extremizer is a **staggered (checkerboard) superposition of fine-plaquette modes**, mixing `w` (`|c|≈0.61`) and `χ_1` (`|c|≈0.49`), with zero coarse component;
   - the `C_B(∞)` extremizer is **coarse-measurable**: coarse Polyakov loops in both directions plus their `χ_1` components.
   At `β_W=2.0` the `C_A` extremizer becomes `χ_1(fine plaquette)`-dominated (`|c|≈0.998`, staggered), while `C_B` remains coarse Polyakov/`χ_1` plus a small fine-Polyakov admixture. Adding products of coarse loops (L3) leaves the `C_A` extremizer unchanged and puts **two-loop coarse products** into the `C_B` extremizer.
3. **`C_A^{min}` on these tiny tori (`NUMERICAL`).** At fixed `L=4×4`, L2: `C_A^{min}=2.0051, 2.2790, 2.6473, 4.0182, 13.8886` at `β_W=0, 0.25, 0.5, 1.0, 2.0`. The `β=0` value is a **finite-torus geometric floor** (a fine plaquette is disjoint from a large fraction of shifted side-2 cubes); the subsequent growth is consistent with the cube `n'=2` becoming short compared with the Wilson correlation length. This finite-torus growth is opposite to what a uniform `(H2)` tower needs and agrees qualitatively with the weak-coupling fibre obstruction (cf. `FIBRE_VARIANCE`), but is **not** a 4D counterexample.
4. **`C_B^{min}` frontier is flat and close to 1 (`NUMERICAL`).** For `4×4` L2, raw `C_B(∞)=1.0015-1.0022` for `β=0.25…2.0`; the matched `β=0` Haar baseline has raw MC bias `≈1.0010` at `M=300k_T`. After subtracting that baseline, the `L2` excess is `≈+0.0012` at `β=0.5`; `L1` excess is `<10^{-5}`, while `L3` (products) gives `≈+0.0058` at `β=0.5`. Near the `C_A` threshold the frontier rises by only `≤5×10^{-4}` above `C_B(∞)` (excluding noisy `β=0` leakage): e.g. `C_A=2.700→C_B=1.00226` and `C_A=∞→1.00220` at `β=0.5`. No blow-up or `O(1)` excess is seen.
5. **All-chaos / basis test (`NUMERICAL`).** Enlarging the invariant loop basis at `β=0.5`:
   `L1` (28 funcs, `w` only) `C_A^{min}=2.0056`, `C_B` excess `≈3×10^{-6}`;
   `L2` (56 funcs, `+χ_1`) `2.6473`, excess `≈1.2×10^{-3}`;
   `L3` (104 funcs, `+` overlapping-loop products) `2.6674`, excess `≈5.8×10^{-3}` (using matched `β=0` runs at the same `M`).
   `L2+2×2 rectangles` at `β=2` shifts `C_A^{min}` `13.889→14.043` and raw `C_B(∞)` `1.0021→1.0056` (no matched `β=0` L2+rect baseline; treat the `C_B` shift as basis+noise diagnostics). Thus higher loop/character chaos matters at the `10^{-3}` level for `C_B`, while the `C_A` extremizer is already captured by `L2`.
6. **Volume/aspect test (`NUMERICAL`).** `L1` at `β=0`: `C_A^{min}=2.0037, 2.0030, 3.0182` on `4×2, 4×4, 4×6` (`β=0.5`: `2.0020, 2.0056, 3.0265`); `C_B(∞)=1−O(10^{-4})` throughout. The floor is **not monotone in volume** on these tiny wrapped tori; it is geometry-dependent. No thermodynamic scaling can be inferred from `L≤6`; the large-`n`/4D behavior is `CONJECTURE`/open.
7. **Bottom line.** Within the tested actual-Wilson small-torus loop spaces, the worst `C_A` mode is a short-wavelength staggered **fine-plaquette** mode, the worst `C_B` mode is a **coarse Polyakov/higher-loop** mode, and the joint frontier is nearly flat near `C_B≈1`. These are finite-size `NUMERICAL` facts and an extremizer characterization; they do **not** prove or refute 4D SU(2) `(H2)`.

---

## 1. Exact objects and finite-dimensional reduction

Let `µ'` be the SU(2) Wilson measure on a 2D torus `Λ_{L_x×L_t}` with link variables `U_e∈SU(2)`, weight
\[
d\mu'\propto \prod_e dU_e\,\exp\!\Big(\beta_W\sum_p \tfrac12\operatorname{Tr}U_p\Big),
\]
and straight-path block map `c` of side `b=2` to `Λ_{(L_x/2)\times(L_t/2)}` (`c_{y,\mu}=U_{2y,\mu}U_{2y+e_\mu,\mu}`). For `n'=2n`, `n'=2,n=1`, write
\[
Q_f(f)=E'_{n'}(f)=\frac1{|X|}\sum_x E'[\operatorname{Var}(f\mid \text{links outside }V_x)],
\]
\[
Q_A(f)=E'[\operatorname{Var}(f\mid c)],\qquad Q_B(f)=E_n^c(E'[f\mid c]).
\]
Then `S(n',n;C_A,C_B)` is exactly `Q_f − Q_A/C_A − Q_B/C_B ⪰ 0` on mean-zero gauge-invariant functions (`QUOTE` `H2_SECOND_MOMENT` (1.1)-(1.6)). In a finite basis `{φ_i}` with centered Gram matrix `G_{ij}=E[φ_iφ_j]`:
- If `C_X` is a subset of basis functions measurable w.r.t. a σ-algebra, the orthogonal projection quadratic form is `Π=G_{:,C}G_{CC}^{+}G_{C,:}`.
- Exterior projection for cube `x` uses basis functions whose link support avoids `V_x`: `Π_x=G_{:,C_x}G_{C_xC_x}^{+}G_{C_x,:}`; then `Q_f=G−|X|^{-1}∑_x Π_x`.
- Coarse projection uses the coarse-measurable basis columns: `Q_A=G−Π_c`.
- On coarse columns `C`, the coarse cube form is `M_c=G_{CC}−|X_c|^{-1}∑_y Π^c_y`; with `L=G_{CC}^{-1}G_{C,:}`, `Q_B=L^T M_c L`.
- `C_A^{min}=λ_max(Q_A,Q_f)`, `R_B=C_B^{min}(∞)=λ_max(Q_B,Q_f)`, and
  `C_B^{min}(C_A)=λ_max(Q_B,Q_f−Q_A/C_A)` for `C_A≥C_A^{min}`.

For product Haar (`β=0`), disjoint-link loop functions are exactly orthogonal; the `L1` no-rectangle run reproduces `R_B=1.000005` and the known finite-torus `C_A` floor, providing a strong sanity check of the masks/projections (`checks.log`).

---

## 2. Numerical protocol

- **Basis.** On `4×4→2×2` there are 28 elementary loop descriptors: fine plaquettes, fine Polyakov `x`/`t` loops, pulled-back coarse plaquettes, and coarse Polyakov loops (duplicates removed).
  - `L1`: `w(L)=½Tr` on each loop (28 functions).
  - `L2`: adds `χ_1(L)=4w(L)^2−1` (56 functions).
  - `L3`: adds products `w(L_i)w(L_j)` for overlapping local loops of length ≤8, capped at 48 products (104 functions).
  - `L2+rect`: adds all `2×2` fine rectangular loops and their `χ_1` (88 functions).
  Note `χ_1=4cos²θ−1` is the spin-1 character; since `w=cosθ`, `L2` includes the first two nontrivial SU(2) representations. `L3` includes multi-loop products (nonlinear loop chaos).
- **Monte Carlo (`su2_h2_mc.c`).** Metropolis on `H,V` links with 2-plaquette local action, occasional full Haar refresh, armed after thermalization. For `β=0` measurements use exact independent Haar link configurations. For `β>0`, measurements are separated by `gap=1` sweeps (the Metropolis proposals are local; autocorrelation is reduced by translation averaging).
- **Translation averaging.** Every measured configuration is averaged over all `L_xL_t` lattice translations before accumulating `G`; this enforces exact translation invariance of the learned Gram matrix and reduces MC noise by roughly the number of independent translates. `M_trans=300k_T` means 300k base configurations each with 16 translations (`4×4`); `20k_T` has effective 320k translated evaluations.
- **Linear algebra (`analyze_mc.py`).** Cholesky with adaptive diagonal jitter for PSD Gram submatrices, cyclic Jacobi symmetric eigensolve, Cholesky whitening for generalized eigenvalues. All values are double precision, not interval-certified.
- **MC noise floor.** At `β=0` (exact Haar) the same estimator gives raw `R_B` biases `≈1.0×10^{-3}` (`L2`, `M=300k_T`), `≈6×10^{-3}` (`L3`, `M=20k_T`), `≈5×10^{-3}` (`L2`, `M=200k_T` for `4×2`). We quote raw values and, where possible, matched-`β=0` excesses; `C_A^{min}` is stable at the few-percent level for the shown `M`, while near-threshold `C_B` is noisier because of the Schur denominator.
- **Torii are sub-legal.** For `n=1`, v7 legality `L_c≥2n+4=6` holds only for coarse `L_t=3` (`4×6` has `L_x^c=2` still sub-legal). Thus these are small-torus/cube experiments, not physical tower rungs.

---

## 3. Results

### 3.1 `β` scan, `4×4→2×2`, L2 (no rectangles)

| `β_W` | `M` | `C_A^{min}` | `C_B^{min}(∞)` raw | matched `β=0` excess |
|---:|---:|---:|---:|---:|
| 0.00 | 300k_T | 2.00509 | 1.00102 | 0 |
| 0.25 | 200k_T | 2.27899 | 1.00204 | `≈+0.0010` (noise-limited) |
| 0.50 | 300k_T | 2.64729 | 1.00220 | `+0.00118` |
| 1.00 | 200k_T | 4.01817 | 1.00149 | `≈+0.0005` (noise-limited) |
| 2.00 | 200k_T | 13.8886 | 1.00208 | basis/noise-limited |

Full table: `table_beta_scan.csv`. At `β=0` the `C_A` extremizer is a translated Polyakov/adjoint combination; by `β=0.5` it has switched to the staggered fine-plaquette mode and remains so (with `χ_1` dominance at `β=2`). `C_A^{min}` is a **finite-torus fibre/geometry cost**: it starts at the geometric floor `≈2` and grows rapidly once `β` makes neighbouring links coherent over the side-2 cube. This is a `NUMERICAL` finite-size warning, not a claim about `n_j→∞`.

### 3.2 Pareto frontier `C_B^{min}(C_A)` (`4×4`, L2)

Selected points from `table_frontier_4x4_L2.csv` (raw; MC noise floor `∼10^{-3}` in `C_B`):

| `β_W` | `C_A` | `C_B^{min}(C_A)` |
|---:|---:|---:|
| 0.25 | 2.3246 | 1.00223 |
| 0.25 | 3.0 | 1.00207 |
| 0.25 | ∞ | 1.00204 |
| 0.50 | 2.7002 | 1.00226 |
| 0.50 | 2.9120 | 1.00224 |
| 0.50 | 5.0 | 1.00221 |
| 0.50 | ∞ | 1.00220 |
| 1.00 | 4.0985 | 1.00151 |
| 1.00 | 5.0 | 1.00150 |
| 1.00 | ∞ | 1.00149 |
| 2.00 | 14.166 | 1.00252 |
| 2.00 | ∞ | 1.00208 |

The frontier is **flat**: moving `C_A` from just above `C_A^{min}` to `∞` changes `C_B^{min}` by `≲5×10^{-4}` at `β≥0.25` (the larger apparent near-threshold bump at `β=0` is leakage/noise, e.g. `C_A=2.045` gives `1.007` at `M=200k_T` and drops to `1.0012` by `C_A=2.21`). The divergence as `C_A↓C_A^{min}` is absent here because the threshold extremizer is essentially a pure fibre mode with negligible coupling to the coarse B block (`B'⊥∥` small in this loop basis). A sharper finite-`M` Schur test would require more statistics or exact quadrature.

### 3.3 Basis / all-chaos convergence

`table_basis_convergence.csv` (`4×4`, β=0.5 unless noted; matched β=0 baseline in parentheses):

| basis | `N` | `M` | `C_A^{min}` | `C_B(∞)` raw | excess vs matched β=0 |
|---|---:|---:|---:|---:|---:|
| L1 (`w` only) | 28 | 300k_T | 2.00561 | 1.000008 | `≈3×10^{-6}` |
| L2 (`+χ_1`) | 56 | 300k_T | 2.64729 | 1.002202 | `+0.00118` |
| L3 (`+` overlap products) | 104 | 20k_T | 2.66742 | 1.011691 | `+0.00577` |
| L2 at β=2 (no rect) | 56 | 200k_T | 13.8886 | 1.00208 | - |
| L2 at β=2 (`+2×2` rects) | 88 | 200k_T | 14.0428 | 1.00558 | - |

Reading: `L1` is blind to `χ_1`/higher-chaos coarse modes and misses the `C_B` excess entirely; `L2` adds the adjoint representation and produces the staggered plaquette `C_A` extremizer; `L3` adds products and raises the `C_B` excess by a few `10^{-3}` (the `C_B` extremizer acquires two-loop coarse products), while `C_A^{min}` changes only `≈0.02`. Thus the `C_B` frontier has a genuine all-chaos tail, but it remains at the `10^{-3}`-`10^{-2}` level in this regime. The `L2+rect` row shows further fine-rectangle chaos can shift `C_A` by `O(0.1)` at strong coupling; no matched β=0 baseline was run for that basis, so we do not overinterpret its raw `C_B`.

### 3.4 Extremizer anatomy (`NUMERICAL`)

From `extremizer.py` (top generalized-eigenvector coefficients; full log in `checks.log`):

- **`C_A^{min}`, `4×4` L2 `β=0.5`:** 8 fine plaquettes at alternating spacetime layers with coefficients `+0.6128…+0.61235` and `−0.6089…−0.60834`; same plaquettes' `χ_1` with `−0.487…`; no coarse coefficient above `10^{-4}`. It is a **staggered short-wavelength fine-plaquette mode** (a lattice-momentum `(π,π)`-type standing wave after projection).
- **`C_B^{min}(∞)`, `4×4` L2 `β=0.5`:** coarse Polyakov loops in both directions (`c=1.317`), their `χ_1` (`c=0.709`), and spatial Polyakov components (`c=0.519`); all columns have `coarse=1`, so `Q_A=0` identically. At `β=2`, coarse Polyakov `w/χ_1` still dominate, with a small fine-Polyakov admixture (`c≈0.063`).
- **`C_B^{min}(∞)`, `4×4` L3 `β=0.5`:** coarse Polyakov `w/χ_1` (`|c|≈1.33`, `0.74`) **plus products of two coarse loops** (`|c|≈0.27-0.29`). This is the first basis level where the B worst vector uses nonlinear multi-loop chaos.
- **`C_A^{min}`, `4×4` L2 `β=2.0`:** `χ_1` on fine plaquettes dominates (`|c|≈0.998`, with signs alternating between layers), plus small `w`; the mode remains short-wavelength/fine-local, not coarse.

### 3.5 Volume/aspect test (`L1`, `w` only)

`table_volume_L1.csv`:

| torus | `β_W` | `C_A^{min}` | `C_B(∞)` raw |
|---|---:|---:|---:|
| 4×2 | 0 | 2.00374 | 1.000413 |
| 4×2 | 0.5 | 2.00203 | 1.000507 |
| 4×4 | 0 | 2.00296 | 1.000005 |
| 4×4 | 0.5 | 2.00561 | 1.000008 |
| 4×6 | 0 | 3.01816 | 1.000230 |
| 4×6 | 0.5 | 3.02650 | 1.000141 |

The `L1` floor is aspect/topology dependent (roughly `2` for `L_t=2,4` and `3` for `L_t=6` at `L_x=4`), with `C_B` indistinguishable from `1` within `10^{-4}` (except baseline noise on `4×2`). This is a **finite-volume geometry toy**; no `L→∞` or `n→∞` scaling law follows. A physical scaling statement would require legal large tori and more complete function spaces; it remains `CONJECTURE`/open.

---

## 4. Status, caveats, and relation to 4D `(H2)`

- **Actual Wilson vs toy separation.** The Boltzmann weight and block map above are the actual SU(2) Wilson measure and v7 straight-path map on 2D tori. No Gaussian, Ising, finite-subgroup, or `U(1)` replacement is used. However the calculation is **not** the full 4D gauge-invariant `L²` space: (i) spacetime dimension is 2; (ii) tori are tiny/sub-legal; (iii) only finitely many loop functions are retained (the Gram projection onto exterior/coarse subspaces is an inner approximation to the true conditional expectations); (iv) Gram entries are Monte Carlo estimates with a positive finite-`M` bias of order `10^{-3}` in `C_B(∞)` for the larger bases. Therefore all numbers are `NUMERICAL`, not rigorous certified constants.
- **What is robust.** The `C_A` extremizer type (staggered fine plaquettes with `χ_1` mixing), the coarse Polyakov/nonlinear-loop `C_B` extremizer type, the flatness of the frontier in the explored range, and the qualitative `β` growth of `C_A^{min}` are stable across seeds/bases and agree with simple product-Haar geometry checks.
- **What is not claimed.** No 4D SU(2) `(H2)` theorem or counterexample; no assertion that the tiny-torus `C_A^{min}>1` values are physical thermodynamic constants; no proof that `C_B^{min}−1≤K/n` or that all-chaos constants stay bounded. Those remain `OPEN`/`CONJECTURE` as stated in `H2_SECOND_MOMENT`, `H2_COND_NORMS`, `CHAR_RG_PROOF`, and `BREAKTHROUGHS`.

---

## 5. Files

- `su2_h2_mc.c` - C11 SU(2) Metropolis + loop-basis Gram accumulation with full translation averaging (`4×2`, `4×2→2×1`, `4×4→2×2`, `4×6→2×3`; masks support `E≤64`).
- `analyze_mc.py` - pure-stdlib Cholesky/Jacobi analyzer: creates `Q_f,Q_A,Q_B`, `C_A^{min}`, `R_B`, and the Pareto frontier from a run file.
- `extremizer.py` - extracts generalized eigenvectors and labels loop extremizers.
- `make_tables.py` - writes the five CSV tables from saved analyzer outputs.
- `checks.log` - frozen log of selected analyzer outputs.
- Tables: `table_beta_scan.csv`, `table_frontier_4x4_L2.csv`, `table_basis_convergence.csv`, `table_volume_L1.csv`, `table_extremizers.csv`.
- Raw run outputs: `run_4x4_b0_L1_M300k_T_exactHaar.out`, `run_4x4_b0.5_L1_M300k_T.out`, `run_4x4_b0_L2_M300k_T_exactHaar.out`, `run_4x4_b0.25_L2_M200k_T.out`, `run_4x4_b0.5_L2_M300k_T.out`, `run_4x4_b1.0_L2_M200k_T.out`, `run_4x4_b2.0_L2_M200k_T.out`, `run_4x4_b0_L3_M20k_T_exactHaar.out`, `run_4x4_b0.5_L3_M20k_T.out`, `run_4x4_b2.0_L2r2_M100k.out`, `run_4x2_*`, `run_4x6_*`.
- Reproduce a key check: `cc -O3 -std=c11 -o su2_h2_mc su2_h2_mc.c -lm`, then e.g. `./su2_h2_mc 4 4 0.5 800 300000 102 2 0 1 > run.out && python3 analyze_mc.py run.out`; `python3 make_tables.py` rewrites the summary CSVs. (Runtime is dominated by `16×` translation averaging and Python eigensolves; the saved outputs above are the exact files used for the reported values.)

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
