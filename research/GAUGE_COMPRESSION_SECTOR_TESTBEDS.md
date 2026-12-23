# Gauge compression, full vs gauge-invariant H2, toron weights, and 1D-3D testbeds

**Role:** Scout/Literature (S1), Campaign C15 · **Wave:** the current campaign · **Date:** 2026-12-23
**Checks:** `python3 checks.py` → `checks.log` (ALL CHECKS COMPLETED)
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope:** finite-lattice/model-class theorems and certified finite checks only; no actual 4D SU(2) Wilson or breakthrough claim.

---

## 0. Verdict at a glance

1. **Full-space H2 is NOT equal to gauge-invariant H2 in general - corrected compression theorem (`PROVED` + exact `COUNTEREXAMPLE`).** All H2/BL operators commute with the gauge group and reduce on isotypic sectors. Let `F_π` be the H2 feasible set on sector `π`. Then `F_full = ∩_π F_π ⊆ F_triv = F_gi`; equality holds iff the trivial (gauge-invariant) sector is extremal for every Schur datum. On the 1D Z2 gauge ring (`M=2L`, `b=2`, `n'=2n`, product Haar) the trivial mean-zero sector has `C_A^min=0`, while the full mean-zero space has `C_A^min=1`, attained by a single-link gauge-charge character; `C_B^sep=1`, `S11 min=0` on both. Thus the inherited sentence “optimal H2 constants on all `L²(μ')` equal those on gauge-invariant functions” (H2_GAUGEPROJ Lemma 1 / GAUGE_SLICE Thm. 1 proof / PURE_GAUGE_MODES Thm. 2.1(2) if read as an equivalence) is false as stated: only the implication full ⇒ gauge-invariant is valid. The compressed `A'` operator identities and all invariant-sector values remain valid. (§1.)
2. **Exact 1D toron-weight theorem (`PROVED`).** For arbitrary positive toron/holonomy weight `w_h` (`h=⊕_e U_e ∈ Z2`) on the fine ring, the gauge-invariant mean-zero sector is one-dimensional and has exact eigenvalues `P=0`, `L'=T_c=M/n'`; hence
   `C_A^{min,gi}=0`, `C_B^{sep,gi}=1`, `min eig_gi(L'-P-T_c)=0`
   for every `M=2L`, `n'=2n`, and every `(w0,w1)>0` - flux/toron bias does not change the invariant frontier. Full-space `C_A^min` is a gauge-variant artifact and can depend on the weight (M=4: full `C_A^min=1` for tested ratios; M=6, w=(10,1): full `C_A^min≈0.88278196`, `C_B^sep=1`, `S11 min≈0`). (§2, `checks.log` A-B.)
3. **Criterion separating gauge artifacts from physical obstructions (`PROVED` structural).** For a candidate invariant-sector vector `f∈A'=L²(μ)^K` with `E[f|c]=0`, the physical fibre ratio is `R(f)=Var(f)/E'_{n'}(f)`. (i) Non-invariant modes (`H_π, π≠triv`) can inflate full-space constants but are gauge artifacts; discard them by exact compression to `A'`. (ii) Modes measurable from the coarse holonomy/toron label (`Qf=f`, `P f=0`) are c-visible and harmless; toron/flux weights are weight-independent for flat-support labels. (iii) Only `f∈A'` with nonvanishing physical fibre form (`E'_{n'}(f)>0`, growing `R(f)`, or Schur leakage `C_B^min(C_A)>1` / `P L' U≠0`) is a physical obstruction. In the free-Maxwell benchmark, gauge projection removes the corner longitudinal pure-gauge null vector `w=-s_c(K_*)/4` (`B_c^*C_cB_c=(2/(8+m²))I_3`), but retains `12` physical torons, a `135L^4`-dimensional physical block-map kernel, and the low-momentum transverse covariance `λ_min(B_c^*C_cB_c)/L²→1/(4π²)`; these are physical (though non-Wilson) modes, not gauge artifacts. (§4-§5.)
4. **Certified exact tables.** `checks.py` verifies all 1D ring claims with exact Fractions for M=4,6,8,10,12 and `n'=2,4`, the toron-weight invariance for ratios up to 1000, the exact free-Maxwell corner projector algebra (`1/4, 2/9, 1/9` at `m²=0,1,10`), the kernel dimensions (`180L^4=45L^4+135L^4`), and inherited constants (`2^17=131072` orbits; `W_actual` overlaps `47,1535,7439,20831`; low-K `λ_min/L²` scan). Inherited 2D/3D/SU(2) testbed frontiers are summarized with their exact labels in §3.
5. **Actual 4D SU(2) Wilson status: `OPEN`; Clay unsolved; no breakthrough result.** the prior campaign synthesis (a prior report) remains unchanged: mass-gap route (existence/principal-box/zero-free/truncation/L10) and block-averaging route (`H2`, `BL`, `X_avg`, `SDPI`/fibre margin) all open. Product-Gaussian coherence is sharp `C=1` (`R_coh≤n'^3`, prior reports); a prior report `C=2` and a prior report `10/9` are refuted. (§6.)

---

## 1. Isotypic compression theorem and full-vs-invariant gap

### 1.1 Theorem 1 (sector decomposition; `PROVED`)

Let `K=G^V` be a compact (or finite) gauge group acting measurably on fine link space `(X',μ')` preserving `μ'`, with equivariant coarse map `c:X'→X_c` and coarse pushforward `μ^c`. Define `R'=∫_K U_k dλ` (orthogonal projection onto `A'=L²(μ')^K`) and similarly `R` on coarse functions. Let
`P_x=E_{μ'}[·| links outside V_x]`, `Q=UU^*=E[·|c]`, `P=I-Q`, `T_c=U L_c U^*`, `L'=n'^{-d}Σ_x(I-P_x)`.

1. Every operator `P_x`, `Q`, `P`, `T_c`, `L'`, and for BL/X_avg also `P_T`, `M_x=U^*P_x U`, `D_x=M_x−P_T`, `S=ΣD_x`, `A=Σ(I−P_T)`, commutes with `K` (equivalently with every `U_k`).
2. Hence `L²(μ')=⊕_π H_π` (for finite/abelian `K`, character sectors; for compact `K`, Peter-Weyl isotypic decomposition) is an orthogonal sum of common reducing subspaces. Let `H_π,0=H_π∩{mean zero}` and
   `F_π={(C_A,C_B): C_A^{-1}P+C_B^{-1}T_c ⪯ L' on H_π,0}`.
   Then the full-space feasible set is `F_full=∩_π F_π`, while the v7 gauge-invariant H2 feasible set is `F_gi=F_triv`.
3. Consequently `F_full⊆F_gi`; in particular
   `C_A^{min,full} ≥ C_A^{min,gi}` and `C_B^{sep,full} ≥ C_B^{sep,gi}`,
   with equality of all H2 Schur data iff the trivial isotypic component attains the corresponding extrema (is extremal).

**Proof.** A site-gauge transformation acts on link coordinates by left/right multiplication without moving the base edge, so it preserves the exterior coordinate σ-field of every cube; Haar invariance gives commutation with `P_x`. Coarse equivariance `c(g·U)=ρ(g)·c(U)` gives commutation of `Q=UU^*` and `T_c` with `K`; `P_T` is conditional expectation on a coarse coordinate subset preserved by the coarse action; hence all listed operators commute with every `U_k`, hence with `R'` and with each central idempotent of the isotypic decomposition. Therefore every quadratic-form inequality splits orthogonally across `H_π`. The full inequality holds iff it holds on every `H_π,0`; restricting to `H_triv,0=A'_0` gives only the trivial component. ∎

**Correction to inherited wording.** The proof steps in H2_GAUGEPROJ Lemma 1 (“restricting the quadratic inequality to `A'` is therefore equivalent to the full inequality”), GAUGE_SLICE Thm. 1 proof, and PURE_GAUGE_MODES Thm. 2.1(2) misstate the reducing-subspace consequence: a sum of two blocks is PSD iff BOTH blocks are PSD, not iff the invariant block is PSD. If H2 is defined on `A'` (as in v7 Def. 99), that is the correct gauge-invariant object; solving the inequality on all `L²` is stronger unless the trivial sector is proved extremal. The operator commutant identities, orbit-weighted section unitary equivalence, and gauge-invariant computations in those reports are unaffected.

### 1.2 Exact counterexample: 1D Z2 gauge ring (`PROVED`)

Take the periodic 1D Z2 gauge ring with `M=2L` fine links `U_e∈Z2`, coarse ring `L=M/2` links `V_y=U_{2y}⊕U_{2y+1}` (`b=2`), cube side `n'=2n`, coarse cube side `n`. Let product Haar `μ(U)=2^{-M}` (also covered by general toron weight below). Characters `χ_q(U)=(-1)^{Σ q_e U_e}`, `q∈F2^M`, diagonalize every operator (the measure is translation invariant). Exact eigenvalues (`checks.py` A):

- `L'(q) = (1/n') · # {x∈Z_M : cube {x,…,x+n'−1} meets supp(q)}`;
- `P(q)=0` iff `q` is constant on every coarse pair `{2y,2y+1}` (i.e. `q∈im c^*`), else `P(q)=1`;
- `T_c(q)=0` unless `q=c^*w`; then `T_c(q)=L_c(w)=(1/n)·#{y∈Z_L: coarse n-cube meets supp(w)}`.

Gauge-invariant characters are `q∈(coboundaries)^⊥={0, all-ones}`. The trivial mean-zero space is the single line `q=all-ones`, which is `c^*` of the all-ones coarse character, so `P=0`, `L'=T_c=M/n'`; hence
\[
(C_A^{min,gi},C_B^{sep,gi},S_{11}^{min,gi})=(0,1,0).
\]
In the full mean-zero space, `q=e_0` (single-link character) has `L'=1`, `P=1`, `T_c=0`, so `P/L'=1`; every `q` has `P≤L'` and `T_c≤L'`, and `S11=L'−P−T_c≥0` with equality at `q=e_0` and at pair-constant full-support `q`; hence
\[
(C_A^{min,full},C_B^{sep,full},S_{11}^{min,full})=(1,1,0).
\]
Thus `C_A^{min,full}=1 > 0=C_A^{min,gi}`: a gauge-variant single-link character dominates the full-space constant while the gauge-invariant sector has zero fibre penalty. This is an exact finite counterexample to universal full=gauge-invariant compression, and our criterion identifies its excess as a gauge artifact (non-invariant sector), not a physical obstruction.

Exact checks (`checks.py` section A) verify these formulas for `(M,n')=(4,2),(4,4),(6,2),(8,2),(8,4),(10,2),(12,2),(12,4)`; all give `FULL=(1,1,0)`, `GI=(0,1,0)`.

For comparison, the S3 conjugation toy of GAUGE_SLICE has `FULL=GI` at uniform raw (`(1,1,0)`), equal-orbit (`C_A=5/4, C_B=7/6`, `S11min≈−0.56433`, invariant and full equal), and comm2 (`C_A≈1.1858447, C_B≈1.0848444`, `S11min≈−0.38180`, full equal to invariant, matching a prior report's invariant value). Equality is testbed-dependent, exactly as Theorem 1 predicts.

---

## 2. Toron/flux weights on the 1D ring (`PROVED`)

Let the fine gauge-invariant measure be `μ_w(U)=w_{h(U)}/Z` with `w_0,w_1>0`, `h(U)=⊕_e U_e`, `Z=2^{M-1}(w0+w1)`; `h` is the toron/holonomy label. The pushforward coarse law has the same `(w0,w1)` holonomy weights (since `⊕_y V_y=⊕_e U_e`). Put `t=(w0−w1)/(w0+w1)` and `g=χ_all−t·1`.

For every cube `V_x`, condition on its exterior links: `E[χ_all | exterior]=t·1` (the product of `χ_ext` with the conditional expectation of the interior parity cancels to `t`). Therefore `P_x g=0` for every `x`, `L'g=(M/n')g`, and on the coarse side `U^*g=χ_coarse−t·1`, `T_c g=(L/n)g=(M/n')g`. Since `A'` mean-zero is spanned by `g`, the invariant eigenvalues are exactly `L'=T_c=M/n'`, `P=0`, giving
\[
(C_A^{min,gi},C_B^{sep,gi},S_{11}^{min,gi})=(0,1,0)\quad\text{for all }M=2L,\ n'=2n,\ (w_0,w_1)>0.
\]
Thus arbitrary toron/flux bias (ratios `1,10,100,1000` tested) does not alter the gauge-invariant frontier; flux weights are harmless on this flat-support label. Full-space exact matrices for `M=4` give `(C_A^min,C_B^sep,S11min)=(1,1,0)` for weights `(1,1),(10,1),(1,10),(100,1)`, while `M=6, w=(10,1)` gives full `C_A^min≈0.88278196`, `C_B^sep=1`, `S11min≈0` (`NUMERICAL` exact-matrix eigensolve). The full-space `C_A^min` weight dependence is gauge-variant; the GI constants are weight-free.

This is the 1D sharp instance of the flat-sector lemma of H2_FLUX_KILL §4: when the toron/sector label is measurable from `c` and exterior-visible, `Q`/`P`/`T_c` block-diagonalize and sector weights do not relax H2. In higher dimensions flat holonomy is preserved by the straight-path `b=2` map (`A_μ→A_μ²`, winding holonomy `A_μ^{2L}` unchanged; PURE_GAUGE_MODES §3.4), so flat toron weights are likewise harmless; the open issue is non-flat fluctuations/cross-sector posterior mixing, not the toron weight itself.

---

## 3. Gauge-invariant 1D/2D/3D testbed state map (inherited constants checked)

| testbed | geometry / block | exact/status | gauge-invariant H2 frontier (mean-zero) | source / label |
|---|---|---|---|---|
| 1D Z2 ring (this report) | `M=2L`, `b=2`, `n'=2n`; product or toron weight `w_h` | exact Fractions + float matrix for biased full | GI `(C_A^min,C_B^sep,S11min)=(0,1,0)`; full product `(1,1,0)`; strict gap `ΔC_A=1` | `PROVED`; checks A-B |
| 2D Z2 4×4 → 2×2 (`n'=2,n=1`, TOY) | 131072 orbits; `m=tanhβ` | exact orbit weights + Lanczos | `m=0:(0.5,1,0)`; `m=0.2:(0.500581,1.011751,−0.04761)`; `m=0.5:(0.524384,1.114911,−0.41731)`; `m=0.8:(0.607978,1.744327,−1.22921)`; worst `S11` in center sector `(1,1)`, `C_A` in `(0,1)/(1,0)`, `C_B` in `(1,1)` | EXACT_GAUGE_H2/EXACT_GAUGE_SPECTRA; `NUMERICAL`/TOY |
| 2D Z2 4×2 tube (degenerate coarse y) | 512 orbits; product-like | exact orbits + Lanczos | `C_A^min=1` (topological fibre), `C_B^sep−1=2m⁴+O(m⁶)`, `S11min=−m²+O(m⁴)`; 8×2 reproduces constants | `NUMERICAL`/TOY |
| 2D Z2 8×2 `n=2` | sub-legal wrapping | exact orbits + Lanczos | geometric floor `C_A^min=2` at β=0; `C_B−1` shrinks with block size (`0.12427→0.04761` at m=.5, m=.8 `0.69116→0.33911`) | `NUMERICAL`/TOY |
| 3D Z2 2×2×2 → 1×1×1 (`n'=1,n=1`, TOY) | 131072 orbits; only 4/8 cubes active | exact orbit weights | whole-torus `S(1,1)` exact `C_A=C_B=1` all β; weak-coupling slopes `C_A=½+(2+√2)m²+…`, `C_B=½+(4/3)m²+…`; `C_A,C_B` exceed 1 at β=.5 (n'=1 toy) | GAUGE_TESTBED; `NUMERICAL`/TOY |
| 2D SU(2) 1+1D transfer | ring `Lx`, all half-integer spins | exact character formula | `λ_j=[(I_{2j}−I_{2j+2})/(2j+1)]^{Lx}`; center-odd `j=1/2` `e_{1/2}=(I_1−I_3)/2` (audit correction to a prior report integer-spin-only table) | EXACT_GAUGE_SPECTRA (`PROVED` formula) |
| 2D/3D/4D SU(2) trials | single plaquette / coarse plaquette | exact counts + O(β²) truncation | `R_A=n/(n+1)+O(β²/(n+1)²)`, `R_B=1−3/((2n+1)(2n+3))+O(β²/n²)`; all `<1` for β≤1; trial BL lower coefficients `C_∂`: d=4 n=1,2,8 `0.2578,0.0977,0.0186` | `NUMERICAL`/truncated/TOY |
| Q8 (SU2 surrogate) 2×2 | Haar orbit weights (corrected) | exact orbits | weak `‖S‖=3/16 β²`, `ε_X=1/16 β²`, `C_A−½=0.08096β²`, `C_B−½=1/24β²`; β=0 baseline `(0.5,0.5), S=0` | GAUGE_TESTBED; `NUMERICAL` |

**Inherited exact checks:** `2^{4·4+1}=131072` orbits; `W_actual(n')=64n'^3−216n'^2+248n'−97` gives `47,1535,7439,20831` at `n'=2,4,6,8`; `W_actual(16)=210719`; all verified in `checks.log` D. The 2D/3D testbed geometries are sub-legal (`TOY`); no legal asymptotic tower or 4D SU(2) Wilson constant is claimed.

---

## 4. Free-Maxwell physical kernels and low-momentum covariance (inherited, exact-checked)

1. **Kernel split (`PROVED` exact dimensions/GF(2) ranks; PURE_GAUGE_MODES §3.2).** On a 4D fine torus `M=2L`, linearized block-map differential `B` has dimensions (all three colours)
   `dim ker B = 12(M^4−L^4)=180L^4 = 45L^4 (pure gauge) ⊕ 135L^4 (physical fibre mode)`.
   The curl kernel splits as `im d0` (dim `3(V−1)`) plus `12` physical torons; `B` is surjective and maps torons injectively to `2×` coarse torons. Gauge projection removes the `45L^4` pure-gauge part and the corner pure-gauge vector, not the `135L^4` physical kernel.
2. **Corner algebra (`PROVED` exact rational; checks E).** At `K_*=(π,π,π,π)`, every alias has `MPM^*=2P_0`, `P_0=I−J/4` (`P_0²=P_0`, `tr P_0=3`, `P_0 1=0`), giving
   `C_c(K_*)=(2/(8+m²))P_0`; its null vector `w=½·1=−s_c(K_*)/4` is exactly coarse longitudinal pure gauge, and on co-closed functions `B_c^*C_cB_c=(2/(8+m²))I_3`, i.e. `(1/4,2/9,1/9)I_3` at `m²=0,1,10`.
3. **Low-momentum transverse mode (`NUMERICAL` + `PROVED` leading algebra).** At `K=(2π/L,0,0,0)` the projected physical covariance satisfies `λ_min(B_c^*C_cB_c)/L² → 1/(4π²)=0.0253303` (values `0.030359,0.027569,0.026590,0.025891,0.025646,0.025470,0.025409` at `L=8,12,16,24,32,48,64`). Gauge projection cannot lift this physical photon/alias zero mode; it is a property of the massless free-Maxwell benchmark and is not a counterexample to actual gapped SU(2) Wilson. A separate Gaussian massless `L²` obstruction is prevented in v7 by diagonal tuning `L=2n+4`; no actual Wilson proof follows.

---

## 5. Criterion separating gauge artifacts from physical obstructions

For any finite-torus gauge-invariant `μ` and any candidate `f∈L²(μ)`, decompose `f=f_triv⊕f_perp` under `K` (for abelian finite `K`, Fourier over characters; for SU(2), Peter-Weyl projection onto the trivial isotypic component `A'`). Then every H2 quadratic form splits:
\[
\langle f,L'f\rangle=\langle f_{\rm triv},L'f_{\rm triv}\rangle+\langle f_\perp,L'f_\perp\rangle,\quad
\|f\|^2_{P}=\|f_{\rm triv}\|^2_P+\|f_\perp\|^2_P,
\]
and similarly for `T_c`. Therefore:

- **Gauge artifact:** any H2 violation/constant inflation supported in a nontrivial `K`-sector (`f_perp≠0`), or a “counterexample” using non-gauge-invariant test functions. It is removed exactly by compression to `A'` and is not an obstruction to the gauge-invariant H2. Exact diagnostic: `C_A^{min,full}>C_A^{min,gi}` (here 1 vs 0 on the 1D Z2 ring).
- **c-visible toron/flux label:** if `f∈A'` is measurable from the coarse holonomy/flat-sector label (`Qf=f`, equivalently `Pf=0`), it contributes `Q_A=0` and flat-sector weights leave the frontier unchanged (1D exact Theorem 2; flat-sector lemma H2_FLUX_KILL §4). It is not a fibre obstruction; near-flat non-flat mixing remains open.
- **Physical obstruction:** a family `f_m∈A'` (or a gauge-invariant Schur direction) with `E[f|c]=0`, `Var(f)` bounded below, and `E'_{n'}(f)/Var(f)→0` (growing fibre ratio `R(f)`), or uniform failure of the Schur complement `C_B^{min}(C_A)>1` / `P L' U` leakage. Equivalently `λ_⊥=inf σ(P L' P|_{PH'})=0` or non-summable `λ_{B,j}(C_A)−1`. Diagnostics: 2D Z2 4×4 invariant `C_A^min` rising from `.5→.608` and `C_B^sep` from `1→1.744` with `S(1,1)` negative in center sector `(1,1)`; 1D ring trivial sector has none; free-Maxwell physical `λ_min~L²/(4π²)` and `135L^4` kernel are physical mode diagnostics in a non-Wilson Gaussian model.

Any proposed weak-coupling or finite-torus H2 obstruction must survive this compression test; any claimed proof must provide the trivial-sector Schur data uniformly (this is exactly the v7 `(F),(X),(D)` / NC1-NC6 list, H2_GAUGEPROJ §5, H2_FLUX_KILL §7). No such uniform estimates exist for actual 4D SU(2) Wilson (`OPEN`).

---

## 6. Literature/state map and credits (Scout role)

**Internal state (the prior campaign/the current campaign).** A prior report final synthesis: 0 breakthrough actual-Wilson results; Clay `OPEN`. Key the prior campaign corrections relevant here: product-Gaussian coherence sharp `C=1` (`R_coh≤n'^3`; prior reports; a prior report `C=2` and a prior report `10/9` refuted); R9 `/4` sharp closure; exact β¹⁶ `−3427667/11415217766400`; Borel cumulative `−8372560/π` cost≤16; 2D SU(2) torus normalization `Z_n=Σ_m(a_m/(m+1))^{n²}`; seam `W_actual=64n'^3−216n'^2+248n'−97`; Opening 6 entropy-corrected `B°` iff two-state `−N log(λ1/λ0)≥a_*` (`a_*=9.0108523`) and `+log(d−1)` multi-state; R11 Wilson rigidity L¹/positive-density vs unrestricted centre mixtures; existence-side Theorem T needs `(SI+)`, `(O4c)` conditional, channel power `σ=7−min(w,d)`, `d_C≤5` subtraction; wall bridges literal FT-W false/FT-W* repaired, finite-group separators `15log(3/2)>2/137`. prior reports C15 threads are active; this report supplies the compression/counterexample theorem and exact 1D/3D bookkeeping.

**External relevant items (from a prior report handoff; credit/licence as recorded there).** None supplies a 4D pure-YM weak-coupling H2/BL input. Most relevant to C15 flux/toron/testbed themes:
- Misumi, SU(2) Wilson on `R²×T²` with 't Hooft flux, fixed compact N, weak coupling: vacuum/clustering/area law/gap→ω0 (Hexagon/arXiv `2612.00849`, Dec 1 2026; unrefereed, not R⁴).
- Piazza-Shen, volume-uniform LSI for 2D SU(N) Wilson all couplings (`arXiv:2610.35286`); Shen anisotropic lattice YM (`arXiv:2611.39042`); Nissim large-N U(N) (`arXiv:2510.22788`).
- Francescato, 3D SU(2) Wilson at all couplings, Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0; AI-generated, unrefereed, 3D); Aronow-Lopatto 3D SU(2) continuum (`2610.00512v1`, CC-BY-4.0). Note `arXiv:2612.00919` is a different robotics paper - do not confuse with Hexagon.
- Goldstein-Guevara 3D abelian Higgs/scalar QED3 mass gap: `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, reuses `scottnarmstrong/balaban-lean` Apache-2.0) and Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0; 3D, not pure YM).
- `marikgoldstein/qed3-mass-gap`, `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, Wilson area-law Lean), `ColinBundschu/mass-gap` (Apache-2.0), `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0), `hairer/humanise-yang-mills` (CC-BY-4.0), `scottnarmstrong/yang-mills-informalization` (Apache-2.0), Cohen one-phase (CC-BY-4.0), the external public package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence, no unique limit/gap), Alpöge-Sussman (no licence, cite only; 12,591 Lean files, SU(2) subsequential, no gap), rStation 20 AI preprints (cite only, unrefereed, fixed-spacing strong-coupling), arhancanli (no licence, cite only; "mass gap NOT proved"), Yi Yu Zenodo 25530047 (no licence, cite only; certified SU(3) plaquette at β=6), Shoal `shoal/yang-mills-mass-gap` issues #8/#11 closed (no gap), Clay/KITP statements unchanged.
No external unlicensed material is copied; all internal computations are pure stdlib in `checks.py`.

---

## 7. Top three concrete attacks (for C15 / next wave)

1. **Exact gauge-charge-sector H2 on 2D/3D Z2 Wilson testbeds (compress or certify extremality).** Extend the 1D character analysis to 2D Z2 4×4 (and 3D Z2 4×2×2) using twisted gauge-character sectors (`K=Z2^V`, `2^{V-1}` sectors, each of orbit dimension `2^{E-V+1}=131072` for 4×4). Compute sector-wise `C_A^min,C_B^sep,S(1,1)`; test whether any nontrivial gauge-charge sector dominates the trivial (existing orbit table gives GI values `0.5→0.608`, `1→1.744`). The theorem says full=GI iff no sector exceeds; a strict excess is a gauge artifact, while a GI sector failure is a genuine finite-torus obstruction. (This is a well-defined finite computation; no 4D claim.)
2. **Physical kernel/Schur mode on the legal/invariant tower.** Combine the exact `135L^4` physical `ker B` and low-K transverse covariance with actual finite-β/invariant Schur complements: compute gauge-invariant Wilson loop-basis (or truncated spin) approximations to `λ_⊥` and `S(α)` on small legal tori (`n'=2n`, `L=2n+4`; e.g. 2D Z2 6×6 / 8×8 with transfer-size reductions, SU(2) character basis) and separate toron/flat-label modes (weight-independent) from physical transverse/fibre modes. The open target is a uniform lower bound on `λ_⊥` and summable `C_B−1` for actual Wilson, not a proof from Gaussian/gauge identities.
3. **Non-flat flux/toron mixing audit.** Prove or refute sector factorization for non-flat Wilson: in flat-support sectors the label is `c`-measurable and exterior-visible (1D exact here; 4D flat torons preserved by `c`); for non-flat configurations cube resampling mixes sectors and weights can matter. Construct a finite 2D/3D non-flat biased-flux toy (e.g. 2D Z2 4×4 with holonomy/center weights `κ` as in H2_FLUX_KILL §4) and compute whether the invariant frontier changes with `κ` in non-flat directions. This directly tests the “toron weight harmless” claim beyond flat support and connects to the Misumi `R²×T²` twisted-sector framework (3D/flux context, not a 4D proof).

---

## 8. Files and reproduction

All in `the working archive`:
- `checks.py` → `checks.log` - pure stdlib; Sections A (product-Haar exact character frontiers M=4..12, n'=2,4), B (toron-weight invariance exact `C_A=0,C_B=1,S11=0` ratios up to 1000; M=4 full matrices), D (orbit count, `W_actual` overlaps, inherited frontier sanity), E (free-Maxwell corner `P0`/`C_c` exact rational, kernel dimensions `180L^4=45L^4+135L^4`, low-K scan). Ends `ALL CHECKS COMPLETED`.
- `z2_1d_full_vs_gi.py`, `z2_1d_out.log`, `z2_1d_sectors.py`, `z2_1d_sectors.log` - exploratory exact 1D matrix/sector runs (M=4,6; biased weights; full vs invariant).
- `s3_full_vs_gi.py`, `s3_weighted_compare.py`, `s3_weighted.log` - S3 conjugation toy full vs invariant weighted checks (uniform/equal-orbit/comm2).
- `REPORT.md` - this report.

**Final labels:** Theorem 1 and toron-weight Theorem 2: `PROVED`; 1D full-vs-invariant gap: `PROVED` + `COUNTEREXAMPLE` (to universal equality); S3/2D/3D inherited frontiers: `NUMERICAL`/`TOY`/truncated as marked; actual 4D SU(2) Wilson H2/BL/H1/mass gap: `OPEN`; no breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
