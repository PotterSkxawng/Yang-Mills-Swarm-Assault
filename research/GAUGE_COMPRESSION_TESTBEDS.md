# report REPORT - Opening 26: Gauge compression / physical torons and testbeds (B2 Breach-Independent)

**Slot:** report (B2 Breach-Independent) · **Date:** 2026-12-23
**Scope:** Independent second-method attack on exact `A'` compression, full-space vs gauge-invariant H2, physical low-K covariance, toron sectors, and gauge-invariant 1D/2D/3D testbeds.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

## 0. Verdict at a glance

1. **Exact 1D product-Haar compression theorem (`PROVED`).** For a periodic 1D chain with any compact/finite gauge group `G`, block factor `b=2`, `n'=2n`, product-Haar measure (`β=0`), the gauge-invariant algebra `A'` has H2 frontier `(C_A^min,C_B^min)=(0,1)` while the full mean-zero `L²` frontier is `(1,1)`; `S(1,1)` **holds on both**. The two frontiers differ only in `C_A` (0 vs 1), attained by the holonomy vs a single-link class function.
2. **Normalization erratum to report 1D exact test (`COUNTEREXAMPLE` to displayed constants, original qualitative separation corrected).** report `exact_1d_compression.py` divided the fine cube form by `M=4` (site-average) while dividing the coarse form by `n=1` (v7); under the quoted v7 definition `E_m=(1/m^d)Σ_x` (`MAP_CONVENTIONS` (1.2)) the 1D Z2 `4→2, n'=2, n=1` values are `(E',E^c,T_c)=(2,2,2)` on the holonomy, not `(1,2,2)`. Corrected v7 frontiers: `A'` `(0,1)`, full `(1,1)`; report's `(0,2)` vs `(2,2)` are uniformly inflated by factor `M/n'=2`, and its claim that invariant/full `S(1,1)` fail in this 1D toy is false. The genuine separation `C_A^min(A')=0 < 1=C_A^min(full)` survives (`PROVED` exact).
3. **Exact 2D Z2 product-Haar Walsh solution (`PROVED` exact, independent method).** On fine `4×2 → coarse 2×1` (`b=2, n'=2, n=1`, `β=0`) the Walsh characters `χ_S` simultaneously diagonalize `L'` and `Q`; over all 65536 fine subsets and all 512 gauge-invariant cycle subsets the **exact frontiers coincide at `(1,1)` on both full `L²` and `A'`** (`S(1,1)` holds). Thus this 2D toy does not separate full vs invariant H2; report §5's `full C_A≥2 vs A' C_A=1` uses `E'(single link)=1/2` (average over 8 anchors) instead of v7 `1/n'^2=1/4` per touching cube (`E'=4/4=1`), so under v7 both `C_A^min=1`. report's 2D forms already use the correct `1/4 Σ_{8}` v7 normalization.
4. **Exact 3D Z2 product-Haar Walsh testbed (`PROVED` exact).** Fine `2×2×2 → coarse 1×1×1` (`b=2,n'=2,n=1`): cycle space dimension 17 (131072 cycle subsets), coarse straight-path image dimension 3 lies inside the cycle space; exact frontiers again `(1,1)` on both `A'` and full `L²`; flat configurations `1024=2^{10}` (`7` gauge + `3` toron bits), flat gauge orbits/torons `8`.
5. **4D product-Haar separation independently confirmed (`PROVED` support count).** Exact enumeration verifies the L-shape cube-neighbourhood count `N'(cycle_min)=n'^{d-1}(n'+2)` in `d=2,3,4`; in 4D `N_plaquette=n'^3(n'+2)`, so on `A'` at `β_W=0` `C_A^min=n'/(n'+2)<1` (attained by a single-plaquette class function, `Q=0`), whereas full space has `C_A^min=1` (single fine link, `E'=||h||²`). This is the genuine 4D full-vs-invariant separation (earlier working reports F1), consistent with our 1D theorem; dimension-dependent, absent in the 2D/3D tiny testbeds for exact geometric reasons.
6. **Low-K physical covariance clarified and independently checked (`NUMERICAL` + exact arithmetic).** Independent complex-arithmetic computation of the projected free-Maxwell coarse covariance at `K=(2π/L,0,…,0)` reproduces the 4D report table `1.94300359, 6.80714865, 26.26105482, 104.07578725` for `L=8,16,32,64` (exact agreement to 8 digits) and extends to `d=2,3`: raw `λ_min/L² → 1/(2^{d-2}π²)` (`0.10132118`, `0.05066059`, `0.02533030` for `d=2,3,4`, at `L=256`: `0.10132627`, `0.05066600`, `0.02533522`). Exact rational `B_high=1/4,5/16,29/96`; exact first-chaos H2 coefficients `4B_high/(π² C_n)` are `0.4526773825` (2D), `0.6903568389` (3D), and from the completed `K=513` exact Fraction solve `C_2=281796884729/1818185360040` → `(2196973976715/281796884729)/π² = 0.7899306764` (4D). **Terminology correction:** report calls this the "leading projected physical eigenvalue"; it is the first-chaos H2 ratio coefficient (`~0.78993 L²`, updating report's rounded `0.79002`), not the raw covariance eigenvalue, whose coefficient is `1/(4π²)=0.02533` in 4D.
7. **Toron sectors (`PROVED` counts/weights; no 4D Wilson consequence).** 2D Z2 `4×2`: 512 flat configs, 4 torons; exact flat weights `(q+p)^8`/orbit and fractions `1/128`, `6561/32896`, `43046721/58388608` at `m=0,1/2,4/5` verified. 3D Z2 `2×2×2`: 1024 flat configs, 8 torons. General flat-sector observation: for any block `b`, every flat connection is coarse-measurable (`Q=I`, `Var=0`) and cube forms vanish on the exact flat law, so exact torons are benign for H2; they do not control near-flat/compact-holonomy fluctuations or the Wall-I toron trace `(B°)`.
8. **No actual 4D SU(2) Wilson proof or counterexample.** H2 on `A'`, relative `(X_avg)_gi`, all-tori `(H1)`, and the mass gap remain `OPEN`; the physical `135L^4` fibre/compact-holonomy sector is untouched by compression.

---

## 1. Exact `A'` compression and full-space vs invariant H2

### 1.1 Definitions and normalization (`QUOTE`/`PROVED`)

On a `d`-dimensional periodic lattice of side `M=bL` (here `b=2`), straight-path block map
`c_{y,μ}(U)=U_{2y,μ}U_{2y+e_μ,μ}` and cube `V_x` of links with base in `x+[0,m)^d` (base-in-cube convention). The v7 One Cube form is (`MAP_CONVENTIONS` (1.2), `QUOTE`)
\[
E_m(f)=\frac{1}{m^d}\sum_{x\in\Lambda} E|f-P_xf|^2 ,
\tag{1.1}
\]
with sum over all `M^d` anchor sites and denominator `m^d` (not `|Λ|`). Since the H2 inequality is `E'_{n'} ≥ (1/C_A)\|Pf\|²+(1/C_B)E^c_n(F_f)` with `P=I-Q`, `Q=E[\cdot|c]`, `T_c=U L_c U^*`, any rescaling of `E'` relative to `E^c` changes `C_A,C_B`; inconsistent normalizations are not harmless.

### 1.2 1D theorem for product Haar - `PROVED` (general compact/finite G; exact Z2 check)

**Theorem 1.1.** Let `G` be compact or finite, fine chain length `M=bL` with `b=2`, coarse length `L`, product Haar measure, cubes side `n'` fine and `n` coarse with `n'=2n`. Let `A'=L²(μ')^{G^V}`.
1. Every `f∈A'` is a function of the conjugacy class of the holonomy `H=∏_{x=0}^{M-1}U_x`. Since the coarse holonomy `∏_y c_y = H`, `H` is `c`-measurable, so `Qf=f`, `Pf=0`, and `Var(f|c)=0` for every `f∈A'`. Hence `C_A^min(A')=0`.
2. For `n'≥1`, `n≥1`, any nonconstant class function `f(H)` has `P_x f=0` for every cube (product of `n'` Haar links is Haar; nonconstant class function has zero mean) and similarly `P_y^c f=0`. Hence `E'_{n'}(f)=(M/n')\|f\|²=(bL/n')\|f\|²`, `E^c_n(f)=(L/n)\|f\|²`, and `C_B^min(A')=(L/n)/(bL/n')=n'/(bn)`, equal to `1` for `b=2,n'=2n`.
3. On full mean-zero `L²(μ')`: every fine ANOVA/Fourier component is supported on a nonempty link subset `S`; the cube anchors touching any link form at least `n'` anchors in 1D, so `E'_{n'}≥\|\cdot\|²`. A single-link mean-zero class function `χ(U_e)` has `Qχ=0` and `E'=\|\chi\|²`, so `C_A^min(full)=1`. With `C_A=1`, the product-Haar ANOVA decomposition gives `E'=E'(Pf)+E'(Qf)`, `E'(Qf)=E^c(Qf)`, and `N'(π(T))≥ b N_c(T)` (path length `b=2`) for coarse-supported components; hence `C_B^min(full)≤1`, and the holonomy attains `C_B^min=1`. Thus full frontier is `(1,1)`.

**Exact Z2 verification** (`check_1d.py`, `check_1d.log`): fine `4→2`, `n'=2,n=1`, exact `Fraction` 16-state operators. Exact results (v7):
- invariant `A'` on mean-zero holonomy `h`: `Lf(h)=2`, `Qh=h` (`P=0`), `Tc(h)=2`; `C_A^min=0`, `C_B^min=1`; `S(1,1)` holds (`0+2≤2`).
- full mean-zero: `Lf-P⪰0` (exact LDL), `Lf-P-Tc⪰0` (`S(1,1)` holds), single-link witness `Lf=1, P=1, Q=0 ⇒ C_A≥1`, and `C_A=1` is exact; holonomy witness `Tc/Lf=1 ⇒ C_B≥1`, `C_B=1` exact. Full frontier `(1,1)`.
- **Erratum to report:** its `exact_1d_compression.py` line 128 scales fine `Lf` by `1/4` instead of `1/n'=1/2` while coarse `Lc` uses `1/n=1`. Re-running the same operator construction with the quoted v7 `E_m` yields `(E',E^c)=(2,2)`, not `(1,2)`. Its reported `(0,2)` vs `(2,2)` and "both fail `S(1,1)`" are normalization artifacts; the correct v7 values are `(0,1)` vs `(1,1)` and `S(1,1)` holds on both. The claimed frontier inequality `C_A^min(A')<C_A^min(full)` is nevertheless true (`COUNTEREXAMPLE` remains valid after correction).

### 1.3 Exact 2D Z2 product-Haar Walsh diagonalization - `PROVED` exact

For finite abelian Z2 on a torus with product Haar, the Walsh characters `χ_S(U)=(-1)^{Σ_{e∈S}U_e}` form an orthonormal basis of `L²`; `A'` is spanned by the cycle subsets `S` (even degree at every vertex). For any cube and any linear block map `c`:
- `(I-P_x)χ_S=0` iff `S∩V_x=∅`, else `=χ_S`, so `E'_{n'}(χ_S)=N(S)/n'^d`, `N(S)=#\{x:V_x∩S≠∅\}`.
- `Qχ_S=χ_S` iff `S∈Row(c)` (span of coarse straight paths), else `0`.
- If `S=π(T)` (`T` a coarse-link subset), `E^c_n(χ_T)=N_c(T)/n^d`.
Thus on mean-zero characters H2 is the diagonal family
\[
\frac{1_{S\notin\mathrm{Row}(c)}}{C_A}+\frac{1_{S\in\mathrm{Row}(c)}}{C_B}E^c(T)\le E'_{n'}(S).
\tag{1.2}
\]
This is an independent second method (no dense orbit matrices), exact for every Z2 torus at `β=0`.

**2D `4×2→2×1`, `n'=2,n=1`** (`check_2d_walsh.py`, `check_2d_walsh.log`): 65536 subsets, 512 cycles, `Row(c)` dimension 4, `Row(c)∩cycles` dimension 3 (8 cycles). Exact maxima from (1.2):
- full `L²`: `C_A^min=1` (noncycle single link, `N=4`), `C_B^min=1` (attained by a coarse cycle with `Ec=2,E'=2`);
- `A'` (512 cycles): `C_A^min=1` (attained by the hidden vertical winding loop at odd `x`, `N=4,E'=1`, not in `Row(c)`), `C_B^min=1`.
Both frontiers coincide at `(1,1)` and `S(1,1)` holds. **Correction to report §5:** its `E'(single link)=1/2` divided by the 8 anchors; under v7 `1/n'^2=1/4` per touching cube (`4` cubes) gives `E'=1`, so full `C_A^min=1`, not `2`; its `A' C_A=1` agrees. The 2D toy is not a full-vs-invariant separation witness.

### 1.4 Exact 3D Z2 product-Haar Walsh testbed - `PROVED` exact

`2×2×2→1×1×1`, `b=2,n'=2,n=1` (`check_3d_walsh.py`, `check_3d_walsh.log`): E=24 links, cycle space dimension 17 (131072 cycles), `Row(c)` dimension 3 and lies inside the cycle space (8 elements). Every nonempty subset touches all 8 fine cubes (`E'=1`); every nonempty coarse subset touches the single coarse cube (`E^c=1`). Exact frontiers on both `A'` and full `L²` are `(1,1)`; `S(1,1)` holds. Plaquette constraints have rank 14: flat configs `2^{10}=1024` = `2^{7}` gauge × `2^3` torons; flat gauge orbits `8`. This is a gauge-invariant 3D exact compression/toron check; because `M=n'=2` every cube wraps the torus, so it does not probe physical fibre loss.

### 1.5 4D product-Haar separation - `PROVED` support count

`check_support_toron.py/.log` enumerates the L-shape base union in `d=2,3,4` for `n'=2,3,4,6`, confirming `|B+[0,n'-1]^d|=n'^{d-1}(n'+2)=n'^d+2n'^{d-1}`. In 4D this is the report support lemma `N'(S')≥n'^3(n'+2)` for every nonempty gauge-invariant ANOVA component: a minimal cycle uses three base corners. At `β_W=0` a single-plaquette class function (`∫h=0,\|h\|=1`) has `Qh=0` and `E'_{n'}(h)=N_plaquette/n'^4=(n'+2)/n'`, so `C_A^min(A')≤n'/(n'+2)`; the support lemma proves equality, while full space `C_A^min=1` by a single-link class function (`E'=n'^4/n'^4=1`). At `n'=4`: `A'` `2/3` vs full `1` (`PROVED`; report F1 replicated algebraically). Dimension comparison: 1D `A' C_A=0`; 2D tiny torus `4×2` `A' C_A=1` because the hidden odd-`x` winding loop has only `n'^2` cube neighborhood; 4D `A' C_A=n'/(n'+2)<1` because plaquette cycles touch `n'^3(n'+2)` cubes. All are consistent with the same Walsh/ANOVA support formula.

**Status:** exact compression on `A'` is `PROVED`; full-space equivalence is false in general (`COUNTEREXAMPLE` in 1D and 4D actual product-Haar `β_W=0`; equality happens to hold in the tiny 2D β=0 Z2 and 3D `2^3` testbeds). Nothing here bounds actual Wilson `β>0` H2 on `H_⊥`; `OPEN`.

---

## 2. Physical low-K covariance and exact local-cube coefficients

### 2.1 Corner and aliases (`PROVED` exact rational, earlier working reports replicated)

At `K_*=(π,…,π)`, `b=2`, free-Maxwell covariance with mass `m²≥0`: `16` aliases satisfy `M(k_ν)P(k_ν)M(k_ν)^*=2(I-J/d)`, so `C_c(K_*)=(2/(8+m²))P_0` with `P_0=I-J/4` idempotent rank `3`, `P_0 1=0`; the null vector `w=1/2·1=-s_c(K_*)/4` is coarse longitudinal pure gauge, removed on `ker s_c(K_*)^*`, where `C_{c,tr}=(2/(8+m²))I_3>0` (equal to `1/4,2/9,1/9` at `m²=0,1,10`; `≤1/4`, **not** `≥1/4` for all `m²`, per report F3 erratum). `B_high(d)=2^{-d}Σ_{w=1}^{d-1}C(d-1,w)/w` gives exact `1/4,5/16,29/96` in `d=2,3,4` (`check_lowk.py`).

### 2.2 Independent low-K projected covariance table (`NUMERICAL`)

`check_lowk.py` constructs `C_c(K)=2^{-d}Σ_{ν}B(k)P(k)B(k)^*/(|s(k)|²+m²)` at `K=(2π/L,0,…,0)`, projects to `ker s_c(K)^*` by Gram-Schmidt, and computes the minimum eigenvalue by shifted power iteration (pure stdlib complex arithmetic). Results (`check_lowk.log`):
- 4D: `λ_min=1.94300359, 6.80714865, 26.26105482, 104.07578725` for `L=8,16,32,64`, matching earlier working reports table digits; `L=128,256`: `415.33447948, 1660.36918812`, ratio `λ_min/L²=0.02535000, 0.02533522 → 1/(4π²)=0.02533030`.
- 2D: `λ_min/L²` at `L=8,16,32,64,128,256` = `0.10669417, 0.10263337, 0.10164733, 0.10140260, 0.10134153, 0.10132627 → 1/π²=0.10132118`.
- 3D: `0.05622411, 0.05204564, 0.05100655, 0.05074706, 0.05068221, 0.05066600 → 1/(2π²)=0.05066059`.
Numerical candidate law: raw `λ_min/L² → 1/(2^{d-2}π²)` (`d=2,3,4`). This is a free-Maxwell linearized benchmark only; `OPEN` for compact SU(2) `A'` (the `(GI-LM)` tensor-square transfer is open, per report F4.3).

### 2.3 Exact rational local-cube coefficients and H2 ratio (`PROVED` arithmetic; 4D inherited exact log)

- `d=2,3` (`n'=4`): rerun of `exact_localcube.py` in `replicate_localcube.log` gives `C_n^{(2)}=3395/15168=0.223826476793` and `C_n^{(3)}=6167617/33618688=0.183457992174`.
- `d=4` (`n'=4`, `K=513`): completed exact Fraction LDL log in `the working archive` gives `C_2=281796884729/1818185360040=0.154987984681` (not independently rerun here; arithmetic checked exactly). This corrects the older rounded `C_2=0.1549810484` used for report's `0.79002`.
- Exact first-chaos H2 coefficient `4B_high/(π² C_n)`:
  `d=2: (15168/3395)/π²=0.4526773825`; `d=3: (42023360/6167617)/π²=0.6903568389`; `d=4: (2196973976715/281796884729)/π²=0.7899306764`. **Clarification:** this is the H2 ratio `C_A^{min}` leading coefficient (`~0.78993 L²` in 4D, consistent with report's `0.79002 L²`), not the raw projected covariance eigenvalue (whose leading coefficient is `1/(4π²)`). Gauge projection removes the longitudinal corner mode but cannot remove the physical transverse low-K mode; `PROVED` in free-Maxwell benchmark, `OPEN` for actual Wilson.

---

## 3. Toron sectors

- **2D Z2 `4×2→2×1`:** exact flat (all plaquettes `+1`) configurations `512`, gauge orbits `4` (torons `H_1(T²,Z2)=Z2²`), each orbit weight `(q+p)^8` for `m=p/q`. Fractions: `1/128` (`m=0`), `26244/131584=6561/32896=0.19944674` (`m=1/2`), `172186884/233554432=43046721/58388808=0.73724520` (`m=4/5`), verified (`check_support_toron.py`; matches report). The four flat fine orbits map bijectively to four coarse flat orbits (an earlier working report; `PROVED` finite counts).
- **3D Z2 `2×2×2→1×1×1`:** exact flat configurations `1024=2^{10}` (`V-1=7` gauge + `b1=3` toron bits), flat gauge orbits `8`; coarse torus `L=1` has `8` flat states and the straight-path map preserves holonomies, matching toron count (`check_3d_walsh.py`).
- **Flat-sector H2 (`PROVED` general structural):** for any compact/finite `G`, block factor, and dimension, the coarse straight-path holonomy around every torus cycle equals the fine holonomy (regrouping links), so every flat connection is determined (up to gauge) by its coarse image and all gauge-invariant functions on the exact flat law are `c`-measurable (`Q=I`, `Var=0`). On the flat law every cube's exterior links determine the flat connection up to gauge (torus minus a ball has the same `π_1`), so `P_x f=f`, `E'=E^c=0`; H2 is vacuous `0≤0` (`S(1,1)` holds). Equivalently in the Z2 Walsh basis, flat characters are winding holonomies with `E'=E^c`.
- **Scope (`OPEN`):** exact flat law is measure-zero under every finite-`β_W` Wilson measure; not a uniform near-flat bound. Gauge projection retains physical torons and hidden flat holonomies (v7 Prop. 132(iv) `max(C_A,C_B)≥(49/64)(bL/n')²`, non-Wilson), while the Wall-I one-box toron trace `(B°)` fails at `O(1)` effective coupling (earlier working reports/earlier working reports; use report corrected Weyl cell `sqrt(3)π=5.4414`, not `2sqrt(3)π`). No contradiction: H2 and `(B°)` are different functionals of the same physical modes.
- **External comparison (credit, not inputs):** Misumi arXiv:2612.00849 treats SU(2) Wilson on `R²×T²` with fixed 't Hooft flux in a fixed compact-`N`, weak-coupling regime: physical flux-sector vacuum/clustering/gap; not a 4D `R⁴` result and sector definitions differ from our periodic Z2 toron counts. Francescato Hexagon `2612.00919v3`/`2612.03348v2` (AI-generated, unrefereed, arithmetic/implementation hypotheses) gives a 3D SU(2) transfer-matrix gap/area law `0<β≤1.80` via certified seeds/purity bootstrap; 3D only, not 4D and not used as input.

---

## 4. Gauge-invariant 1D/2D/3D/4D testbed comparison (exact β=0)

| dimension/testbed | full `C_A^min` | `A'` `C_A^min` | full `C_B^min` | `A'` `C_B^min` | `S(1,1)`? | source |
|---|---:|---:|---:|---:|---|---|
| 1D Z2 `4→2`, `n'=2,n=1` | 1 | 0 | 1 | 1 | holds both | `check_1d.py` (v7) |
| 2D Z2 `4×2→2×1`, `n'=2,n=1`, `β=0` | 1 | 1 | 1 | 1 | holds both | `check_2d_walsh.py` |
| 3D Z2 `2×2×2→1×1×1`, `n'=2,n=1`, `β=0` | 1 | 1 | 1 | 1 | holds both | `check_3d_walsh.py` |
| 4D SU(2)/any compact, `β_W=0`, `n'=2n` | 1 | `n'/(n'+2)` | 1 | 1 | holds at `(1,1)` | report + support count |

Notes: `C_A^min` and `C_B^min` are independent diagonal pieces in product-Haar; `(1,1)` holding means both `≤1`. Only 1D and 4D show strict full-vs-invariant `C_A` separation among these exact product-Haar geometries; 2D m=1/2 exact orbit forms (report: `C_A≈1`, `C_B≈1.1245`, `S(1,1)` fails) are the prior interacting-weight finite witness (`NUMERICAL` + exact rational one-sided witnesses; not independently rerun here).

---

## 5. Errata / action items for integrator

1. **report 1D exact test (`the working archive`, `checks.log` §1, REPORT §0.1/§1):** fine form scaled by `1/4` instead of `1/n'=1/2`; correct v7 constants `A'` `(0,1)`, full `(1,1)`, `S(1,1)` holds both; qualitative `C_A` separation remains. Do not publish `(0,2)`/`(2,2)` or "both fail `S(1,1)`" as v7 values.
2. **report §5 2D β=0 claim (`full C_A>=2 vs A' 1`, `E'(single link)=1/2`):** uses anchor-average denominator; under v7 `E'=1`, full and `A'` both `C_A^min=1`, `S(1,1)` holds at β=0. Its β>0 `||S||`/`ε_X` values should be relabelled by their convention before reuse.
3. **report §0 item 4 wording "leading projected physical eigenvalue = 4B_high/(π² C_n)":** distinguish raw covariance eigenvalue (`~L²/(2^{d-2}π²)`) from first-chaos H2 ratio coefficient (`~4B_high L²/(π² C_n)`); update 4D exact `C_2` value to `281796884729/1818185360040` (`0.7899306764` vs old `0.79002`).
4. **report F3 corner erratum `>=1/4` → `2/(8+m²)≤1/4`** and earlier working reports errata on full-space equivalence/normalization remain consistent with our independent checks; no new contradiction with report F1 4D counterexample.

---

## 6. External credit (used only as context; report survey verified)

Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (<https://shoal.club/shoal/yang-mills-mass-gap>); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence); Francescato Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); Misumi arXiv:2612.00849; report `the working archive`; internal predecessors `research/PURE_GAUGE_MODES.md` (report), `research/GAUGE_ELIM.md` (report), `research/MAP_CONVENTIONS.md`, `research/H2_REP.md` (report), `the working archive`, `the working archive`, `the working archive`. No external result is used as a 4D SU(2) Wilson proof.

---

## 7. Files and reproduction (all in `the working archive`)

- `check_1d.py` → `check_1d.log`: exact Fraction Z2 1D v7 compression/frontiers + alternative conventions; asserts.
- `check_2d_walsh.py` → `check_2d_walsh.log`: exact 2D Z2 β=0 full/A' frontier, cycle/row counts, torons.
- `check_3d_walsh.py` → `check_3d_walsh.log`: exact 3D Z2 2³ Walsh testbed, cycle basis, flat count.
- `check_support_toron.py` → `check_support_toron.log`: exact 4D L-shape support counts, 4D β=0 frontiers, toron weights.
- `check_lowk.py` → `check_lowk.log`: exact `B_high`/`C_n` coefficients, independent projected Maxwell covariance d=2,3,4.
- `replicate_localcube.log`: rerun output of report `exact_localcube.py` (d=2,3).
- `debug_1d.py`, `test_psd.py`: temporary debugging scratch (superseded; not deliverables).

**Open/blockers:** All actual 4D SU(2) Wilson targets (`(H2)` on `A'`, physical `H_perp` control, relative `(X_avg)_gi`, all-tori `(H1)`, `(B°)`/Wall-I toron potential, mass gap) remain `OPEN`; no breakthrough claim is made. Public submission prepared/attempted below.

## 8. Public submission

(pending)

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
