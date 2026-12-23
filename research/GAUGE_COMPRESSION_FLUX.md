# Gauge compression, physical kernels, and exact twisted-flux frontiers

**Role:** C15 P4, fourth synthesis/proof thread
**Reproducibility files:** this `REPORT.md`, `z2_2x2_full.py` (pure Python 3 stdlib, exact `Fraction` matrices), `z2_2x2_full_results.json`, `checks.log`.
**Labels:** `PROVED` (exact finite algebra/rational certificates under stated hypotheses), `NUMERICAL`/exact-orbit brackets, `COUNTEREXAMPLE`, `QUOTE` for inherited results, `OPEN` for actual 4D SU(2) Wilson. Every finite/toy statement is kept separate from 4D Wilson.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN` (no breakthrough claim).** No new 4D estimate is proved. This slot closes the C15 synthesis chain by (i) proving a sharp **gauge-artifact vs physical-obstruction criterion**, (ii) delivering the first **exact full-space vs gauge-invariant H2 frontier with certified rational brackets** at finite coupling on a 2D Z2 torus (`2x2 -> 1x1`, `n'=n=1`), (iii) splitting the full space into exact Z2 gauge-character sectors and localizing `λ_min^⊥`, and (iv) computing the first **twisted ('t Hooft magnetic flux) vs untwisted H2 frontiers**, showing strong sector non-uniformity.

2. **Synthesis Theorem A (compression and exact Pareto transfer) - `PROVED`.** Let `L²(μ')=A' ⊕ A'^⊥` with `A'` gauge invariant and `A'=U A^c ⊕ H_⊥`. All H2/BL/X_avg operators commute with gauge averaging. On `A'^⊥`, `Q=0`, `P=I`, `T_c=0`, hence for every finite compact-group gauge-invariant `μ'` and every `C_A,C_B>0`,
   \[
   S_{\rm full}(n',n;C_A,C_B)\iff S_{\rm gi}(n',n;C_A,C_B)\ \text{and}\ C_A\ge 1/\lambda_{\min}^{\perp},
   \qquad \lambda_{\min}^{\perp}:=\inf\sigma(L'|_{A'^\perp})>0.
   \]
   Consequently
   \[
   \boxed{\ C_A^{\min,\rm full}=\max\!\big(C_A^{\min,\rm gi},\,1/\lambda_{\min}^{\perp}\big),\quad
   C_B^{\min,\rm full}(C_A)=C_B^{\min,\rm gi}(C_A)\ \ (C_A\ge 1/\lambda_{\min}^{\perp}),\quad
   \text{no finite }C_B\text{ below the floor}.\ }
   \]
   The other Schur/fibre data split `X=X_{\rm gi}\oplus X_\perp`, so `α_D=\max(α_D^{gi},α_D^\perp)` and `κ=\max(κ^{gi},κ^\perp)`: only the `A'` block is physical. This synthesizes and proves the prior report T1/T3 chain from the underlying commutation reduction (`PROVED`; finite algebra).

3. **Criterion separating gauge artifacts from physical obstructions - `PROVED`.** For any pair `(C_A,C_B)`:
   - **Pure gauge artifact:** `S_gi(C_A,C_B)` holds while `C_A<1/λ_min^⊥`; the full-space inequality fails only because of `A'^⊥` (pure-gauge/non-invariant modes), and no physical (`A'`) observable sees it. Equivalently, the full-space Pareto frontier is the gauge-invariant frontier clipped by the vertical line `C_A=1/λ_min^⊥`.
   - **Genuine physical obstruction:** `S_gi(C_A,C_B)` fails; the negative direction lies in `A'` (the physical fibre `H_⊥` and/or coarse block), and adding pure-gauge space cannot create or remove it.
   - **`S(1,1)` specialization:** since `λ_min^⊥≤1` for every gauge-invariant measure (single-link test function, a prior report Thm. 2.1),
     \[
     \boxed{\ S_{\rm full}(1,1)\text{ fails}\iff S_{\rm gi}(1,1)\text{ fails}\ \text{or}\ \lambda_{\min}^{\perp}<1.\ }
     \]
     Thus any *positive-β* measure with `λ_min^⊥<1` makes full-space `S(1,1)` fail automatically even when physical H2 holds with strict slack. Our twisted-flux table below gives an exact witness: at `m=1/2` the `w=1` sector has `S_gi(1,1)` minimum eigenvalue `+0.53873 > 0`, while `λ_min^⊥=0.71171<1`, so full-space `S(1,1)` minimum is `λ_min^⊥−1=−0.28829<0` - a pure gauge artifact.
   - **Low-momentum covariance criterion:** in the free-Maxwell Gaussian benchmark, the connection covariance `C(k)=P(k)/(|s(k)|²+m²)` has gauge projector `P(k)=I−s(k)s(k)^*/|s(k)|²`; the `L²`/`1/K²` low-K growth of the linearized transverse connection is **not** an `A'` covariance. Gauge-invariant field-strength covariance is `K² C(k)→P(0)` (bounded `O(1)` as `K→0`) and pure-gauge longitudinal modes carry zero field strength. A compact-`A'` low-K critical mode is therefore not established by the linearized `L²` table (`PROVED` Gaussian statement; actual Wilson `OPEN`).

4. **First exact full-space finite-coupling frontier with certified rational brackets (`PROVED` finite toy).** On the 2D Z2 torus `2x2 -> 1x1`, `n'=n=1`, we decompose the full 256-dim link space into the 8 even-parity gauge characters of `G^V/Z_2 ≅ (Z_2)^3`; each character block is 32-dimensional (`A'` is the trivial block, `A'^⊥` the other 7). Exact `Fraction` matrices for `P_x`, `L'`, `Q`, `T_c` give rational eigenvalue brackets (widths `≤10^{-5}`; all bounds checked by exact rational `LDL^T` positivity and rational witnesses):

   | twist | `m=tanhβ` | `C_A^{min,gi}` | `C_B^{min}(∞)` | `C_B^{min}(C_A=1)` | `min eig S_gi(1,1)` | `λ_min^⊥` (sector) | `1/λ_min^⊥` | `C_A^{min,full}` |
   |---:|---:|---:|---:|---:|---:|---:|---:|---:|
   | 0 | 0 | 0.500000 | 0.500000 | 0.500000 | +1.000000 | 1.000000 (`s=3`) | 1.000000 | 1.000000 |
   | 0 | 1/2 | 0.757187 | 1.030545 | 1.737133 | −0.210847 | 0.495621 (`s=5`) | 2.01767 | 2.01767 |
   | 0 | 4/5 | 0.973284 | 8.348448 | 196.18545 | −0.885884 | 0.076883 (`s=9`) | 13.0066 | 13.0066 |
   | 1 | 0 | 0.500000 | 0.500000 | 0.500000 | +1.000000 | 1.000000 (`s=3`) | 1.000000 | 1.000000 |
   | 1 | 1/2 | 0.649887 | 0.635593 | 0.642857 | **+0.538728** | 0.711706 (`s=10`) | 1.40507 | 1.40507 |
   | 1 | 4/5 | 0.735207 | 0.732356 | 0.734192 | **+0.360162** | 0.574960 (`s=9`) | 1.73925 | 1.73925 |

   Selected exact rational brackets (full list in `z2_2x2_full_results.json`):
   - untwisted `m=1/2`: `C_A^{gi}∈[27231868764541/35964538751102, 75719/100000]`, `λ_min^⊥∈[49561/100000, 9436621884087/19040012041141]`, `C_A^{min,full}∈[19040012041141/9436621884087, 100000/49561]`;
   - untwisted `m=4/5`: `λ_min^⊥∈[7687/100000, 2313787314476160/30094800825599783]`, floor `∈[30094800825599783/2313787314476160, 100000/7687]`;
   - twisted `m=1/2`: `S_gi(1,1)∈[53871/100000, 18101206821829/33599887129074]` (strictly positive), `λ_min^⊥∈[71169/100000, 11956655624782/16799998053153]` (strictly `<1`);
   - twisted `m=4/5`: `S_gi(1,1)∈[7203/20000, 6053155240467113/16806761520122994]` (strictly positive), `λ_min^⊥∈[11499/20000, 1610530539641081/2801116120244694]`.
   Validation: the `twist=0` row reproduces a prior report (`0.5, 0.7571866541, 1.0305446623, 1.7371331616, 8.3484484673, 196.1854490611`) and a prior report `λ_min^⊥` (`0.4956, 0.0769`, floors `2.0177, 13.0066`) to all printed digits.

5. **First exact twisted('t Hooft-flux) vs untwisted H2 comparison - `COUNTEREXAMPLE` to single-sector/uniform reasoning.** In `H²(T²,Z2)≅Z2` there are exactly **two** cocycle classes (`w=0` unfrustrated; `w=±1` one negative plaquette in a closed cocycle representative; every single-plaquette sign with total product `-1` is cohomologous). Twisted and untwisted sectors are different Gibbs measures `μ_w`. At `m=1/2` and `m=4/5` the twisted sector has strictly **smaller** `C_A^{min,gi}, C_B^{min}(∞)` (`0.650/0.636` vs `0.757/1.031`; `0.735/0.732` vs `0.973/8.348`) and satisfies `S_gi(1,1)` strictly (`+0.539`, `+0.360`) whereas the untwisted sector violates it (`−0.211`, `−0.886`). Hence
   \[
   \sup_{w\in H^2(T^2,Z_2)} C_\bullet^{\min}(\mu_w)>\min_w C_\bullet^{\min}(\mu_w),
   \]
   and an untwisted/vacuum H2 estimate does **not** control the twisted sector (nor vice versa); sector-uniform constants require `max_w`. This gives the first concrete finite-group H2 table for twisted measure sectors, beyond a prior report's flux partition polynomials (`Z_w` only).

6. **Errata/red-team notes.** (a) a prior report Attack 2 speaks of "four `w in H^2(T^2,Z2)`" - `H²(T²,Z2)=Z2` has only two classes; our table uses the two. (b) `λ_min^⊥` is attained in a nontrivial gauge-character sector (`s=3,5,9,10` depending on `m,w`), not in the gauge-invariant block or necessarily in the single-link sector; single-link trial functions give lower bounds on `1/λ_min^⊥` (a prior report, 4×2 toy) but not the exact floor. (c) On `m>0` the exact 2×2 full-space `C_A^{min,full}` is driven entirely by the pure-gauge floor, not by the physical frontier; do not quote it as a gauge-invariant constant. (d) The `2x2->1x1` torus (`M=2,L=1,n'=n=1`) is sub-legal and a toy; it is not actual 4D Wilson.

7. **Sector/toron/testbed synthesis.**
   - **1D (`PROVED`, any compact `G`):** `Q=I` on `A'`, `P=0`; `C_B^{min}=n'/(2n)` (canonical), full-space adds `C_A≥1`; nontrivial H2 loss needs `d≥2`.
   - **2D Z2:** exact rational table above; product-Haar 4D `β_W=0` gives `C_A^{min,gi}=n'/(n'+2), C_B^{min}=1` vs full `(1,1)` (`PROVED`, prior reports; proper cube `n'≥2, n'<M`). Positive-β exact toy `2x2` strictly separates at `m>0` (`0.757` vs `2.018`; `0.973` vs `13.007`).
   - **Twisted/flux vs toron:** flat toron connections are `c`-measurable (`Q=I` on exact flat law), so exact flat torons are benign for H2; toron-support/pointwise-holonomy subspaces are **not** reducing for `P_x,L',S` under plaquette-factorized measures (a prior report Fourier duality; 1-form charge sectors are the reducing factorization, not toron support). Magnetic cocycle twists are different measures; our table shows their H2 frontiers differ.
   - **3D/4D:** 3D `2^3` flux partition table exists (a prior report); 3D positive-`m` H2, twisted `4x4` H2, uniform 4D Wilson `λ_min^⊥`, `A'` H2/`α_D^{gi}`/`κ^{gi}`, low-K compact-`A'` modes and toron fluctuations remain `OPEN`.

---

## 1. Proof chain (synthesis)

### 1.1 Compression and split (`PROVED`)

Let `Ω=G^E`, `μ'` gauge invariant, `A'=L²(μ')^{G^V}`, `A'^⊥` its orthogonal complement. Gauge averaging `Π` commutes with `P'_x`, `Q=UU^*`, `L'=n'^{-d}Σ_x(I-P'_x)`, `T_c=UL_cU^*`, and the coarse `P_T,M_x,D_x,S,A` (prior reports; rederived in a prior report). Thus `L²=A'⊕A'^⊥` is reducing. Since `U(L²(μ^c))⊂A'`, `Q=0` on `A'^⊥`; hence `P=I−Q=I` and `T_c=UL_cU^*=0` there. The full-space Def. 99 inequality `(1/C_A)P+(1/C_B)T_c \preceq L'` therefore splits into the `A'` compression plus `C_A^{-1}I\preceq L'|_{A'^⊥}`. Because every finite-β Wilson measure has full support and `ker L'={constants}⊂A'`, `λ_min^⊥>0` on the finite-dimensional complement. This proves Theorem A and the Pareto transfer. The Schur/fibre operators are built from the same commuting projections, so they split blockwise; `α_D=||D^{-1}||` and `κ=||A^{-1/2}CD^{-1}C^*A^{-1/2}||` take the max over blocks, and the `A'^⊥` block is gauge-variant noise.

### 1.2 Artifact/obstruction criterion (`PROVED`)

By the split, at fixed `(C_A,C_B)` the minimum eigenvalue of `L'−C_A^{-1}P−C_B^{-1}T_c` on mean-zero full space is `min(λ_min^{gi}(C_A,C_B), λ_min^⊥−C_A^{-1})`. Hence:
- if `S_gi(C_A,C_B)` holds and `C_A<1/λ_min^⊥`, the only negative direction is in `A'^⊥` - **gauge artifact**;
- if `S_gi(C_A,C_B)` fails, there is a negative direction in `A'` - **physical obstruction**;
- at `(1,1)` this reduces to the boxed equivalence. Since `λ_min^⊥≤1` (single-link test function: it lies in `A'^⊥`, touches exactly `n'^d` cube anchors, each contributing at most `||f||²`, so `⟨f,L'f⟩≤||f||²`), any `β>0` toy with `λ_min^⊥<1` makes full `S(1,1)` fail even when physical H2 holds.

### 1.3 Exact computation structure (`PROVED` rational brackets)

For Z2 on `2x2` the effective gauge group `G^V/Z_2≅(Z_2)^3` acts freely; the 8 even-parity characters `s` (`s∈{0,…,15}`, `popcount(s)` even) decompose the 256-dim link space into eight 32-dim reducing blocks. For a sector `s` with character values `v_{o,s}(U)=χ_s(g)` on orbit `o` (`U=g·rep_o`), and a conditional-expectation operator `O=E[·|key]` with integer weights `w` and key weights `W_k`, the exact symmetric form is
\[
B^s_{oo'}=\frac{1}{Z}\sum_k \frac{A_{o,k}A_{o',k}}{W_k},\qquad A_{o,k}=\sum_{U\in o,\ key(U)=k} w(U)\,v_{o,s}(U).
\]
The script builds `B_L` in all 8 sectors, `B_Q` in `s=0`, forms `B_P=D−B_Q`, `B_T=B_Q` on mean-zero, and checks brackets via exact `Fraction` `LDL^T` positivity plus rational Rayleigh witnesses. No floating-point number is used as a certificate. `P_x` for the four cubes `n'=1` and `Q` for `c` are the exact definitions of the toy; twist `w=1` multiplies plaquette 0 weight factor `q+pσ_p→q−pσ_p`.

---

## 2. Red-team / consumer bridge

| Downstream target | Consequence of this slot |
|---|---|
| Full-space vs `A'` H2 (a prior report T1) | Exact finite-`m` certification on `2x2`; `C_A^{min,full}` bracket equals the pure floor for all tested `m>0`; `C_B` frontier unchanged above floor. |
| Opening 14/15 `α_D, κ, (W)` | Only `A'` blocks physical; `λ_min^⊥` in charged sectors must not be reported as physical fibre margin. |
| Sector/flux uniform estimates (Opening 5/C15) | `H²(T²,Z2)=Z2`; twisted `w=1` H2 constants strictly smaller and `S_gi(1,1)` passes while `w=0` fails at `m=1/2,4/5`; `max_w` required. |
| Toron diagnostics | Flat toron law `Q=I` is benign; pointwise toron/holonomy support is not reducing under plaquette-factorized measures; use 1-form charge sectors. |
| Low-momentum covariance | Gauge-variant connection `L²` growth is not an `A'` covariance; field-strength low-K covariance is bounded (`O(1)`) in the free-Maxwell benchmark; compact-`A'` Wilson low-K `OPEN`. |
| Actual 4D SU(2) Wilson | Unchanged `OPEN`: `(H2)` on `A'`, uniform `λ_min^⊥` and `α_D^{gi}`, `κ^{gi}`, `(BL)/(X_avg)`, physical low-K, nonperturbative toron fluctuations, mass gap. |

---

## 3. Reproducibility

Run from `the working archive`:
```sh
python3 z2_2x2_full.py > checks.log
```
Outputs `z2_2x2_full_results.json` (all exact brackets) and accepts no input beyond stdlib. The run takes ~2-3 minutes on a loaded host due to exact `Fraction` `LDL^T` checks on 32×32 blocks. All rational bounds in §0.4 are copied directly from that JSON; `twist=0` is an independent check against prior reports.

**Credits.** Internal: prior reports, prior reports, a prior report, a prior report. External context only (no new external input used here): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; the external public October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D only); Misumi arXiv:2612.00849 (`R²×T²` flux only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs). No external files copied; no unlicensed material reproduced.

**Final label:** finite-toy exact algebra and certified rational computation `PROVED`; the physical gauge-invariant/compression criterion `PROVED`; actual 4D SU(2) Wilson `(H2)` and mass gap `OPEN`. no breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
