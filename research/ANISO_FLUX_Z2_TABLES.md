# report -- Anisotropic flux/twist sectors in 4D Z2 gauge: exact rational transfer reduction, short-direction factorization, and certified small-torus tables

**Code:** `aniso_flux.py` (exact rational anisotropic Z2 transfer and centre blocks), `lanczos_exact.py` (exact rational Lanczos + Sturm root certification), `test_blocks.py` (float symmetric-Jacobi cross-check), `run_tables.py` (reproduction driver), `tables.log` (captured run). Pure Python 3.9 stdlib, deterministic.

---

## 0. Result summary

1. **Exact anisotropic transfer reduction (`PROVED`, finite lattice).** On the spatial 3-torus `Lx x Ly x Lz`, in the gauge-fixed link basis of dimension `2^{E-(V-1)}` (`E=3V`), the 4D Z2 Wilson transfer matrix with temporal coupling `beta_t=log s_t` and spatial coupling `beta_s=log s_s` has rational entries
   \[
   T[a,b]=K(a\oplus b)\,s_s^{-2\,p_{\rm neg}(b)},\qquad
   K(\delta)=\sum_{W\in\{0,1\}^V}s_t^{\,E-2\,n_t(\delta,W)},
   \]
   where `W` are temporal links, `p_neg` counts negative spatial plaquettes, and `n_t` counts negative time-space plaquettes. For rational `s_t,s_s>0`, every `T[a,b]` is in `Q`. The commuting centre cocycles `U_1,U_2,U_3` generate a free `(Z2)^3` action on the gauge-fixed representatives for all five shapes audited here (`1^3, 2x1x1, 3x1x1, 4x1x1, 2x2x1`). In the orthonormal flux-sector basis the block for `e in (Z2)^3` is
   \[
   M_e[i,j]=\sum_{g\in(\mathbb Z_2)^3}\chi_e(g)\,T[x_i,gx_j],
   \]
   so `Z_e(n)=Tr M_e^n in Q` for every integer time extent `n`, and all twist ratios `r_k(n)=sum_e chi_e(k) Z_e(n)/sum_e Z_e(n)` are exact rationals. Exact Walsh identities, trace decomposition `sum_e Tr M_e = Tr T`, and sector purity identities hold identically; the code asserts them.

2. **Short-direction tensor-factorization theorem (`PROVED`).**
   - If `L_z=1`, the `z`-links are self-loops: their spatial plaquettes cancel pairwise, their time-space plaquettes have `W_p xor W_p=0`, and `p_neg=p_neg,xy(x,y)+p_neg,z(z)`. Hence `T = T_xy \otimes T_z` exactly, the centre group splits, and the sector-top eigenvalues satisfy
     \[
     \rho_{(e_x,e_y,1)}=\rho_{(e_x,e_y,0)}\,\rho_{(0,0,1)}/\rho_{(0,0,0)}
     \]
     for every `(e_x,e_y)`. The numerical tables confirm this identity to displayed precision (e.g. `2x2x1`: `r_z=0.894745371`, and `e=(1,0,1)` ratio `0.192096497 = 0.214694038 * 0.894745371`; `e=(1,1,1)` ratio `0.068985382 = 0.077100575 * 0.894745371`).
   - If `L_y=L_z=1` (shapes `Lx x 1 x 1`), all `y,z`-links are self-loops and decouple from the temporal-link sum, while `x`-links do not enter the spatial plaquette potential. Thus `T=T_x \otimes T_y \otimes T_z`, and the `x`-flux sector ratio is exactly
     \[
     \rho_{e_x=1}/\rho_0=(\tanh\beta_t)^{L_x}
     \]
     independently of `beta_s`. Checks: `2x1x1`, `beta_t=log(3/2)`: `0.147928994=(5/13)^2`; `3x1x1`: `0.056895767=(5/13)^3`; `4x1x1`: `0.021882987=(5/13)^4`; at `s_t=2, s_s=3/2`: `2x1x1` ratio `0.360000000=(3/5)^2`, `3x1x1` ratio `0.216000000=(3/5)^3`. All other ratios multiply the corresponding 1D-chain factors (`2x1x1`, `s_t=s_s=3/2`: `r_y=r_z=0.599264865`, `r_yz=0.359118378=r_y^2`, `r_xy=0.088648649=r_x r_y`, etc.).
   - The two transverse directions in `L x 1 x 1` are themselves coupled only through their own 1D chains; this explains the exact rational/product pattern observed in the tables and gives a strict subfamily where every sector top eigenvalue is a product of explicit 1D transfer eigenvalues.

3. **Certified spectra for small shapes.** Exact rational Lanczos in the `D`-inner product (`M_e` is self-adjoint w.r.t. `D=diag(D_j)`) followed by exact Sturm bisection gives certified rational enclosures of all distinct eigenvalues of `M_e` to width `<=1e-9` for `1^3, 2x1x1, 3x1x1` (blocks of size `1,4,16`). Example (`2x1x1`, `s_t=s_s=3/2`, `beta=log(3/2)=0.405465`): top eigenvalue of `e=0` lies in `[85.231136618, 85.231136619]`; sector gaps (certified) are `0.512051600` (`e=(0,1,0),(0,0,1)`), `1.024103200` (`(0,1,1)`), `1.911022890` (`(1,0,0)`), `2.423074490` (`(1,0,1),(1,1,0)`), `2.935126090` (`(1,1,1)`). At `s_t=2,s_s=3/2`: `rho_0 in [249.512006365,249.512006366]`, `rho_(0,0,1) in [209.426675399,209.426675400]`, `rho_(1,1,1) in [63.281250000,63.281250000]`. For `3x1x1`, `s_t=s_s=3/2`: `rho_0 in [429.419003558,429.419003559]`, `rho_(1,0,0) in [24.432123552,24.432123553]`, `rho_(1,1,1) in [11.990689093,11.990689094]`.

4. **Flux-gap hierarchy and anisotropy ("flux-vacuum" ordering) (`NUMERICAL` finite matrices; `PROVED` product identities as in 2).** On anisotropic spatial tori the lightest nonzero-flux sector is the one wrapping the shortest/weakest spatial direction:
   - `2x2x1`, `s_t=s_s=3/2`: `e=(0,0,1)` (short `z`) has top ratio `0.894745371`, gap `0.111216103`; `e=(1,0,0),(0,1,0)` ratio `0.214694038`, gap `1.538541343`; `e=(1,1,0)` ratio `0.077100575`, gap `2.562644543`; `e=(1,1,1)` ratio `0.068985382`, gap `2.673860646`. At `s_t=2,s_s=3/2`, the `z` gap collapses to `0.01176749` while the `(1,1,0)` gap is `0.90450079`; temporal coupling moves all gaps down but preserves the short-direction hierarchy.
   - `4x1x1`, `s_t=s_s=3/2`: ratios relative to vacuum `e_z=0.75296798` (gap `0.283732575`), `e_x=0.021882987` (gap `3.82204578`), `e=(1,1,1)` ratio `0.012406796` (gap `4.38951093`). This is an explicit 4D Z2 gauge flux-spectrum table across anisotropic shapes (`1x1x1`, `2x1x1`, `3x1x1`, `4x1x1`, `2x2x1`).
   - At strong coupling (`2x1x1`, `s_t=s_s=6/5`, `beta=0.182322`), all gaps are large (`1.417469988` for one `y/z` flux, `6.26089716` for triple flux) and all twist ratios at `n=1,2` remain positive; at `n=1`, `r_(1,0,0)=0.937011973`, `r_(0,1,0)=0.482253086`, `r_(1,1,1)=0.217919037`; at `n=2` they move toward `1` (`0.997887375`, `0.865113284`, `0.746839861`). The unnormalized trace test `X_n=log(Tr T^n/rho_0^n)` is still `0.687019051` (`n=1`) and `0.142310922` (`n=2`), both far above `c=1/8192=1.220703e-4`, illustrating again that short-time finite-volume tests fail; the sector trace budgets are far from `(B°)` at these tiny boxes.

5. **Exact rational twist-ratio samples (`PROVED` finite lattice, rational arithmetic).** For `2x1x1`, `s_t=s_s=3/2`, `n=1` total trace `312.987997` with sector traces (exact rationals rounded for display): `Z_0=97.752100271`, `Z_(0,0,1)=Z_(0,1,0)=65.503984718`, `Z_(0,1,1)=43.894422749`, `Z_(1,0,0)=14.460369863`, `Z_(1,0,1)=Z_(1,1,0)=9.689938568`, `Z_(1,1,1)=6.493257803`. Twist ratios at `n=1`: `r_(1,0,0)=0.742268041`, `r_(0,1,0)=r_(0,0,1)=0.197530864`, `r_(1,1,1)=0.028962143`; at `n=2`: `r_(1,0,0)=0.957171246`, `r_(0,1,0)=r_(0,0,1)=0.458510050`, `r_(1,1,1)=0.201227514`. All are exact ratios of integer matrix powers of rational blocks (`aniso_flux.py` + `run_tables.py`); no floating-point input enters these rationals.

6. **Comparison with principal-box constants.** With `c=1/8192` and `delta=e^c-1=1.2207776338e-4`, our exact `X_n` intervals (`1.30` at `2x1x1,beta=0.405,n=1`; `0.663` at `n=2`; `1.76 -> 0.914` at `3x1x1`; `0.687 -> 0.142` at `2x1x1,beta=0.182`) are all **far above** `c` at these small `(V,n)`. This is expected: the principal box has spacetime volume growing like `N^4` and requires the large-volume/thermodynamic window. The exact identities and certification code are directly reusable there, but these finite Z2 matrices are **not** actual 4D SU(2) Wilson boxes and provide no breakthrough claim is made.

7. **Consumer bridge (C02/C03/C04).**
   - For C04/C02: gives an exact, reproducible anisotropic transfer engine with rational sector traces, exact Walsh-Fourier checks, and certified top-gap intervals; outputs can populate sector-budget tables across shapes once larger spatial volumes/symmetry-reduced blocks are supplied.
   - For C03: the short-direction factorization theorem (`L_z=1` and `Lx x 1 x 1`) is a clean shape-dependent structural test for any proposed sector-limit or flux-gap uniformity lemma: a uniform-in-shape gap/ratio claim is false in the Z2 transfer class unless the factorized 1D factors are controlled; in particular the `x`-flux ratio `(tanh beta_t)^{Lx}` is independent of `beta_s` and decays as `beta_t -> 0`, while the `y,z` factors are explicit 1D-chain transfer eigenvalues.
   - For C02 red-team: the anisotropic `2x2x1`/`4x1x1` tables show that `r_k` and `rho_e/rho_0` depend strongly on which spatial direction carries flux; any argument that treats the three twists symmetrically on an anisotropic torus loses the short-direction hierarchy (gaps differ by factors `~14` at `s_t=s_s=3/2`, `~77` at `s_t=2`).

---

## 1. Details of exact construction and certification

**Gauge-fixed basis.** For shape `(Lx,Ly,Lz)`, vertices `V=Lx Ly Lz`, edges `E=3V`. A BFS spanning tree fixes gauge; `free` edges have `E-(V-1)` bits, representatives are masks with tree bits zero. Plaquette masks are XOR boundaries (length-1 wrapping cancels repeated edge bits). Cocycles `U_d` toggle all `d`-links crossing coordinate `0`; `classify(rep xor cocycle_d)` gives commuting involutions. The code asserts involution, commutation, free orbits of size 8, and exact trace decomposition.

**Transfer weights.** With `s_t=Fraction(...)`, `s_s=Fraction(...)`, `D[b]=s_s^(-2 pneg(rep_b))`; `K[delta]` is computed exactly by summing `2^V` temporal-link configurations with `s_t^(E-2 nt)`. Then `T[i][j]=K[i xor j] D[j]` is exact rational (the scalar spatial/temporal constants cancel in all sector ratios and can be dropped consistently). Block matrices use
\[
(M_e)_{ij}=\sum_{g\in G}\chi_e(g)T[x_i,g x_j]
\]
with `x_i=orbit_i(identity)`; this is the restriction of `T` to the `chi_e` character sector in an orthonormal symmetry basis. Code checks `sum_e Tr M_e = Tr T` exactly.

**Certified eigenvalues.** `M_e=A D` where `A` is rational symmetric and `D` is positive rational diagonal constant on each orbit. Thus `M_e` is self-adjoint for the rational diagonal inner product `<u,v>_D=u^T D v`, and `D^{1/2}(M_e)D^{-1/2}=D^{1/2} A D^{1/2}` is symmetric. `lanczos_exact.py` runs exact rational three-term Lanczos in `<,>_D`; degeneracies collapse the Krylov dimension (`m=3,4,6,9,13,30` observed), and exact Sturm sign counts of the resulting Jacobi matrix certify each distinct eigenvalue. All intervals shown for shapes `1^3,2x1x1,3x1x1` are certified rational brackets of width `1e-9` (printed to 12 digits; endpoint rounding in the log is decimal display only). For `4x1x1` and `2x2x1` the tables in `tables.log` are double-precision symmetric-Jacobi values (`NUMERICAL`); exact trace ratios for those shapes remain exact rational if `run_tables.py` is extended (block construction is the only cost).

**Errata/constant audit.** `c=1/8192` exact; `delta=e^c-1`; `r_nec=(1-delta)/(1+delta)` and twist thresholds from `PRINCIPAL_FLUX.md` are unchanged. No inherited constant was altered. Our `X_n` uses the unnormalized trace divided by the certified/certified-float top vacuum eigenvalue to the `n`; for small shapes the `X_n` interval accounts for the rational `rho_0` bracket. The `n=1,2` rational traces are exact regardless of the eigenvalue enclosure.

---

## 2. Status labels

- **PROVED (finite lattice algebra/theorem):** exact rational transfer entries and block reduction; Walsh-Fourier/trace decomposition; short-direction tensor factorization `L_z=1` and `Lx x 1 x 1`; formula `rho_{e_x=1}/rho_0=(tanh beta_t)^{Lx}`.
- **Certified computation (`EXACT` rationals + certified intervals):** exact `Z_e(n)` and twist ratios for `1^3,2x1x1,3x1x1` at rational `(s_t,s_s)`; certified top-eigenvalue/gap intervals for those shapes (width `1e-9`).
- **NUMERICAL:** symmetric-Jacobi top spectra for `4x1x1,2x2x1`; displayed decimal traces/ratios for larger rationals are rounded from exact fractions.
- **COUNTEREXAMPLE/obstruction to uniformity (finite Z2 gauge class only):** short-direction ratio formula and anisotropic hierarchy show no shape-uniform gap/twist comparison is valid in the 4D Z2 transfer class (not actual 4D SU(2) Wilson).
- **OPEN (actual Wilson):** principal-box actual 4D SU(2) sector spectra, `(P_sec)` limits, and `(B°)`; nothing here claims a SU(2) proof or top-tier/a breakthrough.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
