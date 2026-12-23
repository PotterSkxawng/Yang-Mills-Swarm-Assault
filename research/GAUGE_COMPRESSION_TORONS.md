# report - Opening 26 breach-direct: gauge compression, physical torons, and exact testbeds

**Slot:** report (B1 Breach-Direct, Opening 26: gauge compression/physical torons and testbeds)
**Date:** 2026-12-23 · **Work dir (all writes):** `[redacted]/yang-mills/the working archive`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN`. Toys and reduced models are never promoted to actual 4D SU(2) Wilson theorems.

---

## 0. Verdict at a glance

1. **No 4D SU(2) Wilson breakthrough; both walls unchanged (`OPEN`).** Actual 4D SU(2) Wilson gauge-invariant `(H2)` at `β_W>0` (all intermediate tower laws), relative `(X_avg)_gi`/`(BL_gi)`, `(H1)` beyond strong coupling, `E`/FVC/`(B°)`/principal-box trace, and the mass gap remain open. The external survey report (through 2026-12-23 04:20Z) supplies no new 4D estimate that closes `E`, `(H1)`, `(H2)` or `P`: the strongest new formalized gauge-theory theorem, Goldstein-Guevara's 3D abelian Higgs/QED3 mass gap (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2` CC-BY-4.0), and Francescato's 3D SU(2) transfer gap (`hexagon:2612.00919v3`, `2612.03348v2`, CC-BY-4.0, `β≤1.80`) and Misumi's `R²×T²` flux-sector result (`arXiv:2612.00849`) are lower-dimensional / fixed-compact-`N` and not 4D `R⁴` Wilson inputs.
2. **Sharp full-space vs invariant H2 theorem at the Wilson endpoint `β_W=0` (`PROVED` for actual 4D SU(2) Wilson product Haar).** On any legal 4D torus with base-link cubes, at `β_W=0`:
   - the gauge-invariant H2 frontier is `C_A^min = n'/(n'+2) < 1`, `C_B^min = 1` (report, `QUOTE`/`PROVED` there);
   - the **full-space** `L²(μ')` H2 frontier is exactly `C_A^min = 1`, `C_B^min = 1`.
   The proof is spectral: at product Haar, `L' = n'^{-d} Σ_x (I-P'_x)` is diagonal in the link-character tensor basis with eigenvalue `λ_S = |∪_{e∈S} A(e)| / n'^d`, where `A(e)` is the set of `n'^d` cube anchors containing link `e`; `λ_S ≥ 1` for every nonempty support `S`, with equality on single-link modes. Hence `L' ≥ I` on mean-zero full space, the full inequality holds at `(C_A,C_B)=(1,1)`, and a single-link character gives `C_A ≥ 1`. This sharpens report's strict-separation result to exact constants; full-space H2 is genuinely not equivalent to the gauge-invariant Def. 99 inequality.
3. **Two factor-2 normalization errata in report reports (`PROVED` exact fractions; non-load-bearing for the open status, load-bearing for quoted toy frontiers).**
   - **report** 1D Z2 `4→2, n'=2, n=1` (`exact_1d_compression.py`): its code scales `L'` by `1/4` instead of v7 `1/n'^d = 1/2`. Corrected invariant frontier `(C_A unconstrained, C_B^min=1)` (not `(0,2)`) and full-space frontier `(C_A^min=1, C_B^min=1)` (not `(2,2)`). The non-equivalence conclusion survives (invariant `P=0` vs full `C_A≥1`), with corrected constants.
   - **report / report** 2D Z2 `4×2→2×1, n'=2` toy: a single-link character is in `4` cubes and v7 has `E' = (1/n'^d) Σ_x = 4/4 = 1`, not `4/8 = 1/2`; `|Λ|=8` anchors is not the v7 denominator. Correct full-space floor is `C_A ≥ 1` (not 2), which coincides with the quoted invariant `C_A^min=1` in that particular 2D toy. The strict full-vs-invariant separation there is an artifact of the slip; the genuine exact separation is the 4D `β_W=0` theorem in item 2 and report `check_errata.log`.
4. **Gauge-invariant 1D testbed with nonabelian toron sectors (`PROVED` for compact `G`, finite-group exact checks).** In 1D pure gauge theory on `M=2L` links with any gauge-invariant class weight `w(h)` on the holonomy (a toron-sector weight), the gauge-invariant algebra is the class functions of the total holonomy `h=U_0⋯U_{M-1}`; the block map preserves `h` exactly (`c_0⋯c_{L-1}=h`), so `Q=I` on `A'`, `P=0`, `H_⊥=0`, and for every class function `F`, `E'_{n'}(F)=E^c_n(F)=L·Var_μ(F)` (`n'=2,n=1`). Thus H2 holds with `C_A` unconstrained and `C_B^min=1` whenever `Var>0`; nonabelian conjugacy-class (toron) weights only redistribute probabilities `p_C=|C|w_C/Σ|C'|w_{C'}`. Exact `S3` enumeration over all `6^4=1296` fine configs confirms `E'=E^c=L Var` for four class weights and all three classes (e.g. `w=(1,1,1)`: probabilities `(1/6,1/3,1/2)`, values `5/18,4/9,1/2`). Also `D_x=M_x-P_T(x)` in 1D, so `S=0` on coarse full space: pure holonomy/toron sectors alone cannot generate an H2/BL obstruction.
5. **Toron rotor low-K covariance and flux-sector selection (`PROVED` in the constant-holonomy rotor model; `PROOF SKETCH WITH GAPS` for actual Wilson).** On the spatial `T³` toron moduli with Weyl-even projection, the momentum-parity sectors are the `(Z_2)^3` centre/flux sectors, labelled by Hamming weight `w=|k mod 2|`. Exact shell decomposition (`m=|k|²≤12`, `r_3(m)` matching known sums): `m=1` lives solely in `w=1` sectors (3 sectors × 1 Weyl-even cos mode), `m=2` in `w=2`, `m=3` in `w=3`, while the zero-flux sector `w=0` starts at `m=4` (`k=(±2,0,0)`, 3 Weyl-even modes) - a factor-4 gap increase from `m=1` to `m=4`. The fundamental holonomy observable `χ_{1/2}(α_1)=cos α_1` has Weyl-even matrix element `1/√2` to the `m=1` cos mode and nonzero full-sector correlator decaying with the `m=1` gap, but `P_0 cos(α_1) P_0 = 0` identically in the free rotor (odd charge `k_1=±1` versus even zero-flux momenta). Thus toron flux sectors, not the zero-flux sector alone, carry the physical low-K covariance of fundamental holonomy; shrinking to zero flux kills it and raises the gap 4×. This is a model statement along the lines of report `TORON_ZERO_MODES`; no actual-Wilson toron EFT theorem is claimed (`OPEN`).
6. **Testbed map after Opening 23/24 (`QUOTE` + exact audits).** Exact gauge compression/reduction is dimension-free and parameter-free (report, report); `A'` is the correct target, full-space equivalence is false, and `‖S‖_{L²}=‖S_{A^c}‖` remains `OPEN` (commutation gives only `max`; report, report). At `β_W=0`, `S=ΣD_x=0` for any compact `G` and any dimension because the interior fine links of a cube average uniformly onto exactly the coarse links `T(x)` (report `S=0` at `β=0`; elementary product-Haar proof), so the strong-coupling BL blow-up is a `β>0` curvature effect. 2D Z2 toy exact frontiers (corrected), 3D `2×2×2` Z2 transfer (`QUOTE` report/213: `Z_direct` matched to `~10^-12`), and the 1D nonabelian theorem here exhaust the exact gauge-invariant testbeds; none yields actual 4D Wilson H2/BL or a mass gap.

---

## 1. Exact compression and full-space vs invariant H2

### 1.1 What is proved (`PROVED`; integrated)

For a finite torus, compact connected `G`, gauge-invariant fine law `μ'`, equivariant block map `c`, and `A'=L²(μ')^{G^{V'}}`, the gauge average commutes with `P'_x`, `Q=UU^*`, `L'`, `T_c`, `P_T`, `M_x`, `D_x`, `S`, `A`; `A'` is reducing and H2 (v7 Def. 99, posed on real `f∈A'`) is exactly the compressed operator inequality
\[
\frac1{C_A}P+\frac1{C_B}T_c\preceq L' \quad\text{on }A'_0, \qquad
P=I-Q,\quad Q=UU^*,\quad T_c=UL_cU^* .
\tag{1.1}
\]
(`QUOTE`/`PROVED` report, report, report/201/203/205/207/208.) On `A'^⊥`, `Q=0`, `P=I`, `T_c=0`, so the full-space inequality on all mean-zero `L²(μ')` is equivalent to (1.1) **plus**
\[
C_A\ge 1/\lambda_{\min}^{\perp},\qquad \lambda_{\min}^{\perp}=\lambda_{\min}(L'|_{A'^\perp}) .
\tag{1.2}
\]
This is the corrected form of the false "full-space equivalence" of report Thm. 2.1(2)/report Lemma 1(2) (`COUNTEREXAMPLE` report). The BL full-space norm identity `‖S‖_{L²}=‖S|_{A^c}‖` is not implied by commutation: only `max(‖S_{gi}‖,‖S_\perp‖)` follows; the conclusion is `OPEN` (2D Z2 tests find `S_\perp` nonzero but smaller; report/208).

### 1.2 Exact `β_W=0` full-space frontier (`PROVED` here)

At the Wilson endpoint `β_W=0` (product Haar on links, actual Wilson measure with `β_W=0`), the fine-link character tensor products form an orthogonal basis. Let `V'_x` be a base-link cube of side `n'`; each fine link `e` lies in exactly `n'^d` anchors `x`. For a basis mode with nonempty Fourier support `S` (`S⊆E'` links), conditional expectation `P'_x` over product Haar kills the mode iff `S∩V'_x≠∅`, and leaves it fixed otherwise; hence
\[
L'\ \text{is diagonal with}\quad \lambda_S=\frac{|\{x:V'_x\cap S\neq\varnothing\}|}{n'^d}
=\frac{\bigl|\bigcup_{e\in S}A(e)\bigr|}{n'^d}\ \ge\ \frac{|A(e_0)|}{n'^d}=1
\tag{1.3}
\]
for any `e_0∈S`. Equality `λ_S=1` holds for every single-link character (`S={e}`). Therefore:

- `L' ≥ I` on mean-zero full `L²(μ')`; with `T_c≥0` and `P≤I`, full-space H2 holds at `(C_A,C_B)=(1,1)`.
- Single-link character `h=χ_{1/2}(U_e)` is in `A'^⊥`, has `Qh=0`, `E'_{n'}(h)=‖h‖²` (equality `λ_S=1`), so full-space requires `C_A≥1`.
- `C_B≥1` already from gauge-invariant functions (report `C_B^min=1` at `β=0`).
- The gauge-invariant frontier is `(C_A^min,C_B^min)=(n'/(n'+2),1)` by report's exact product-Haar theorem (`QUOTE`/`PROVED` there; `n'` equal to the even fine cube side, legal `n'≥4`). Since `n'/(n'+2)<1` for all `n'≥2`, the full-space and invariant frontiers differ for every legal 4D torus.

`checks.py` §2 verifies the anchor count and the eigenvalue formula on 1D/2D discrete tori (every link in `n'^d` cubes; all support unions of 2-3 links have `λ_S≥1`; single-link `λ=1`), and lists `n'/(n'+2)<1` for `n'=4,6,8,16,32`. This is an exact `β_W=0` theorem about actual 4D Wilson; for `β_W>0` the full-space question is not the relevant one (Def. 99 is on `A'`), and the actual-Wilson `A'` H2 constants remain `OPEN`.

### 1.3 BL at `β_W=0` (`PROVED`)

For product Haar and `base-link` cubes, averaging the fine interior links in `V'_x` maps bijectively (with product-uniform fibres) onto uniform averaging over the coarse links `T(x)` whose length-2 path meets `V'_x` (each has at least one fine link in `V'_x`; distinct coarse links use disjoint fine links). Hence `M_x=U^*P'_xU=P_T(x)`, `D_x=M_x-P_T(x)=0`, `S=Σ_x D_x=0`, and BL/`(X_avg)` hold trivially at `β_W=0` for every compact `G`, dimension and torus. This proves the `β=0` line reported numerically in report item 5 and isolates the non-uniform BL constant as a `β_W>0` curvature effect. It does not bound the growth at `β_W>0`.

---

## 2. Errata and reconciliation

| Source | Printed | Correct | Effect |
|---|---|---|---|
| report §0 item1, code `exact_1d_compression.py` (`Lf = scale(..., 1/4)`) | 1D Z2 `4→2, n'=2`: invariant `(C_A^min,C_B^min)=(0,2)`, full `(2,2)`; `E'(g1)=1`, `E'(f_link)=1/2` | v7 `E'=1/n'^d Σ_x`, `n'^d=2`: `Lf = (1/2)Σ(I-P')`; invariant `(free,1)`, full `(1,1)`; `E'(g1)=2`, `E'(f_link)=1` | `PROVED` erratum (`checks.py` §1 exact Fractions): `L' g1=2`, `T_c g1=2`, full PSD at `(1,1)`. Non-equivalence survives (invariant `P=0` vs full `C_A≥1`), constants corrected. |
| report §0 item1/§5 item5 and report row table (copied) | 2D Z2 `4×2→2×1, n'=2`, `β=0`: single-link `E'=1/2` (`4/8` cubes), full-space requires `C_A≥2`, vs invariant `C_A^min=1` | `E'=(1/n'^d)Σ_x=4/4=1`; full-space `C_A≥1`; the `4/8` used `|Λ|=8` anchors instead of `n'^d=4` | `PROVED` erratum (`checks.py` §2); in this 2D toy the corrected full floor `1` coincides with the quoted invariant `1`, so the claimed strict separation there is spurious; the exact 4D `β=0` separation is §1.2 (and report `check_errata.log`, which is correct). |
| report main report §0 item2 | full-space 4D `β=0` `C_A≥1` vs invariant `n'/(n'+2)<1` | Correct (no erratum) | Our §1.2 makes the full-space constant sharp `=1`. |

**Other reconciliations.** `S_\perp≠0` in report/208 means the claimed `‖S‖` equality is not proved by commutation; their exact 2D Z2 numerical values (`||S||_full=||S||_inv`) stand as toy evidence only (`OPEN` in general). report/207 `S=0` at `β=0` is consistent with §1.3. No actual-Wilson `β>0` claim affected.

---

## 3. Gauge-invariant 1D nonabelian testbed and toron weights

Let `G` be compact (finite `S3`, `D4`, `Q8`, `A4`, or `SU(2)`), lattice a circle with `M=2L` links, `b=2`, `n'=2`, `n=1`. A gauge-invariant fine function is a function of the total holonomy `h=U_0U_1⋯U_{M-1}` modulo conjugacy (Peter-Weyl/Stone-Weierstrass; finite groups: invariant functions are constant on gauge orbits), and a gauge-invariant pure-link law with no plaquettes is a class weight `w(h)` (a toron-sector weight). The coarse holonomy is `c_0⋯c_{L-1}=U_0U_1⋯U_{M-1}=h` exactly, so `Q=I` on `A'`, `P=0`, `H_⊥=0`.

For any class function `F(h)`, conditioning on the exterior of a fine cube leaves the two interior links free; multiplication by fixed exterior group elements is a bijection of `G`, so the conditional law of `h` is `w(h)` independently of the exterior, and `P'_x F=E_μ F`. There are `M=2L` fine anchors and `1/n'^d=1/2`, so
\[
E'_{n'}(F)=\tfrac12\cdot M\,\mathrm{Var}_\mu(F)=L\,\mathrm{Var}_\mu(F).
\tag{3.1}
\]
For coarse cubes (one coarse link each, `n=1`), the same bijection gives `P_yF=E_μF` for all `L` cubes, so `E^c_n(F)=L\,\mathrm{Var}_\mu(F)`. Therefore `E'=E^c` on `A'`, H2 holds with `C_A` arbitrary and `C_B=1` (sharp if `F` nonconstant), and nonabelianness only changes the toron class probabilities `p_C=|C|\,w_C/\sum_{C'}|C'|\,w_{C'}`. In particular the holonomy/toron sector by itself cannot create an H2 loss in 1D; local plaquette curvature (2D+) or fine-cube information beyond the coarse map is needed.

`checks.py` §3 exhaustively enumerates `S3` (`6^4=1296` fine configs, `36` coarse), builds the cube conditional variances exactly, and verifies `E'=E^c=L Var` for every class indicator and weights `(1,1,1),(3,1,1),(1,2,4),(2,5,1)`; e.g. `w=(1,1,1)`: class probabilities `(1/6,1/3,1/2)`, variances `(5/18,4/9,1/2)`; `w=(3,1,1)`: probabilities `(3/8,1/4,3/8)`, values `(15/32,3/8,15/32)`; `w=(1,2,4)`: probabilities `(1/17,4/17,12/17)`, values `(32/289,104/289,120/289)`. It also verifies `D_x=0` (1D) on the identity fibre (`M_0δ=1/6=P_Tδ`). For `SU(2)` the same proof is a Haar-integration statement; no numerical quadrature is needed.

---

## 4. Toron rotor: Weyl projection, flux sectors, low-K covariance

Model (`QUOTE` report setting): constant spatial holonomies `α∈T³`, Weyl inversion `W:α→−α`, centre shifts `(Z_2)^3:α→α+π e_j`, Hamiltonian `H=-1/(2β)\sum_j ∂_{α_j}²`, zero-flux sector = `(Z_2)^3`-invariant (even momenta), Weyl-even = gauged-invariant `W`-even states. Plane waves `e^{ik·α}` (`k∈Z³`) have energy `E_k∝|k|²` and centre character `(-1)^{k\bmod 2}`; the 8 centre/flux sectors are labelled by parity vectors `e=k mod 2` (Hamming weight `w=|e|`), and under `W` (`k↔−k`) each pair `±k` gives one Weyl-even cos mode.

| shell `m=|k|²` | sector weight `w` present | `r_3(m)` | Weyl-even modes | sectors/modes |
|---:|---:|---:|---:|---|
| 1 | 1 | 6 | 3 | 3 sectors `w=1`, 1 each |
| 2 | 2 | 12 | 6 | 3 sectors `w=2`, 2 each |
| 3 | 3 | 8 | 4 | single `w=3` sector, 4 |
| 4 | 0 | 6 | 3 | zero-flux `w=0` first shell, 3 (`k=(±2,0,0)`) |
| 5 | 1 | 24 | 12 | `w=1` |
| 6 | 2 | 24 | 12 | `w=2` |
| 8 | 0 | 12 | 6 | zero-flux |
| 9 | 1 | 30 | 15 | `w=1` |
| 10 | 2 | 24 | 12 | `w=2` |
| 11 | 3 | 24 | 12 | `w=3` |
| 12 | 0 | 8 | 4 | zero-flux |

`checks.py` §4 verifies the shell table against standard `r_3(m)` values for `m≤12`, confirms the minimal `|k|²` by parity weight:
\[
m_{\min}(w=0)=4,\quad m_{\min}(1)=1,\quad m_{\min}(2)=2,\quad m_{\min}(3)=3,
\tag{4.1}
\]
so the zero-flux-only gap is `4×` the all-sector gap. For the fundamental holonomy `χ_{1/2}(α_1)=cos α_1`:
- full Weyl-even: `⟨0|cos α_1|k=(±1,0,0) cos⟩ = 1/√2` (verified to `10^-12` on a target grid), so the equal-time variance is `1/2` and the connected Euclidean correlator at large `β` decays with the `m=1` gap (present only in the `w=1` flux sectors);
- zero-flux sector `w=0`: all momenta are even, while `cos α_1` carries odd charge `k_1=±1`; hence `P_0 cos α_1 P_0=0` exactly, so the zero-flux-only free-rotor correlator vanishes identically (parity selection).

Interpretation (`PROVED` in the rotor model; `PROOF SKETCH WITH GAPS` for actual Wilson): gauge-invariant Weyl projection retains the physical low-K toron modes; the flux sectors are not a technicality - the fundamental-holonomy low-K correlator is carried by `w=1` (and higher) sectors and is invisible to the zero-flux sector alone. This matches report's exact heat-kernel formulas `Z_tor^{all}(τ)=½[∏θ_3(τ_j)+1]`, `Z_tor^{0}(τ)=½[∏θ_3(4τ_j)+1]` (zero-flux `τ→4τ`, leading weight `1/8`) and report..037's flux-sector thresholds. It does not assert the actual 4D Wilson toron effective Hamiltonian `V_eff,β_eff`; determining those and whether the weak-coupling EFT is in the rotor regime remains `OPEN`.

---

## 5. External context integrated (report survey, read-only)

- **No external 4D breakthrough.** report's survey (fetch through 2026-12-23 04:20Z) finds no external result closing 4D pure Yang-Mills existence+gap or supplying `E`/`H1`/`H2`/`P`; Clay still "Unsolved"; KITP statements 3-4 do not endorse uniqueness/gap; an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) and Alpöge-Sussman (unlicensed, cite only, no copying) prove existence-type statements only; Shoal issues #8/#11 are verification/statement-fidelity work.
- **Closest external analogues for this Opening (not 4D inputs):**
  - Francescato, 3D SU(2) Wilson transfer gap uniform in volume, `0<β≤1.80`, via computer-certificate-assisted transfer matrices (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0, AI-generated/unrefereed, conditionally certified). This is a 3D transfer/purity testbed; it supplies no 4D `R⁴` weak-coupling estimate and its certificates are not replayed here.
  - Misumi, 4D SU(2) Wilson on `R²×T²` with unit 't Hooft flux at fixed compact `N`, weak coupling: vacuum, clustering, area-law upper bound, flux gap (arXiv:2612.00849). This is flux-sector/twisted-tube context only, not `R⁴` and not a mass-gap proof.
  - Geometric/constructive adjacent: Aronow-Lopatto 3D SU(2) continuum limit (Hexagon `2610.00512v1`, CC-BY-4.0); Piazza-Shen 2D SU(N) LSI (`arXiv:2610.35286`); Shen anisotropic (`arXiv:2611.39042`); Nissim 't Hooft U(N) (`arXiv:2510.22788`); Goldstein-Guevara 3D abelian Higgs + Lean (Apache-2.0/CC-BY-4.0), none 4D pure Wilson.
  - rStation (#2/#4/#11/#20), One Cube v7, Smith Zenodo 24094979, da Silva Jr, arhancanli, Yi Yu and similar fixed-spacing/conditional/unrefereed sources remain `CLAIMED`; no new input to `E/H1/H2/P`. Credit constraints as listed in report §0/§7/§8 are respected here (no copying of unlicensed files).
- **What is reusable from external work for Opening 26:** Francescato's directional-purity/transfer certificate architecture and the Goldstein-Guevara `balaban-lean` (Apache-2.0) block-average template are methodology only; neither proves gauge-invariant 4D H2 or BL, and both concern lower-dimensional/testbed physics.

---

## 6. Logical status and exact obstructions

| Statement | Label | Location/note |
|---|---|---|
| Gauge average commutes; H2 Def. 99 = compressed inequality on `A'` | `PROVED` | §1.1, earlier working reports/report |
| Full-space H2 equivalent to invariant H2 | `COUNTEREXAMPLE` | 4D `β_W=0`: full `C_A^min=1` vs invariant `n'/(n'+2)<1` (§1.2) |
| Full-space `β_W=0` frontier `(C_A^min,C_B^min)=(1,1)` | `PROVED` | §1.2, `checks.py` §2 |
| Invariant `β_W=0` frontier `(n'/(n'+2),1)` | `PROVED` (quoted report) | §1.2 |
| `‖S‖_{L²}=‖S|_{A^c_0}‖` | `OPEN` (proof gap; toy support only) | §1.1, report/208; do not use |
| `S=0` at `β_W=0` for any compact `G`, dimension | `PROVED` | §1.3; report β=0 `S=0` |
| 1D Z2 report frontier `(0,2)`/`(2,2)` | `COUNTEREXAMPLE` (erratum) | correct `(free,1)`/`(1,1)`, §2, `checks.py` §1 |
| 2D Z2 report `E'=1/2`, full `C_A≥2` | `COUNTEREXAMPLE` (erratum) | correct `E'=1`, full `C_A≥1`, §2, `checks.py` §2 |
| 1D compact `G` class-weight testbed: `Q=I`, `P=0`, `E'=E^c=L Var`, `C_B=1` | `PROVED` | §3, `checks.py` §3 for `S3` |
| Toron rotor Weyl-even vs zero-flux spectrum/parity selection | `PROVED` model | §4, `checks.py` §4 |
| Actual toron `V_eff,β_eff` and validity of rotor EFT for 4D Wilson | `OPEN` | report caveat; no new proof |
| Actual 4D SU(2) Wilson `(H2)` off `β_W=0`, relative `(X_avg)_gi`/`(BL_gi)`, `H1`, `E`/FVC/`(B°)`, mass gap | `OPEN` | unchanged; no breakthrough claim is made |

---

## 7. Files and reproducibility

- `checks.py` - pure Python 3 stdlib, deterministic; run `python3 checks.py` in this directory → `checks.log` (`SUMMARY: 94 PASS, 0 FAIL`). Parts: exact Fraction 1D Z2 compression/normalization; anchor/Fourier `β=0` theorem checks; exhaustive `S3` 1D class-weight enumeration; toron rotor shell/parity checks.
- `checks.log` - full captured output.
- `REPORT.md` - this report.

**Limitations.** (i) The `β_W=0` full-space theorem is an endpoint statement; it does not bound `β_W>0`. (ii) The 1D nonabelian theorem holds for pure-link 1D class weights (no plaquettes); it is a testbed/obstruction-to-shortcut result, not actual Wilson dynamics. (iii) The toron rotor calculation is the constant-holonomy model; the transfer to actual 4D SU(2) Wilson requires controlling nonzero modes, `β_eff`, and `V_eff` (`OPEN`). (iv) `S3` enumeration is finite; `SU(2)` statements are by the general Haar-multiplication proof. (v) No Lean replay or external certificate verification was performed here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
