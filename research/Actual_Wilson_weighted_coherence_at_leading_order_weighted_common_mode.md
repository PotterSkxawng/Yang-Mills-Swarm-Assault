# Actual-Wilson weighted coherence at infinite temperature and leading small-coupling order, weighted common-mode obstruction, and seam/touch arithmetic

## Summary card

- **Exact claims / labels**
  1. **Actual 4D SU(2) Wilson at `beta_W=0` (`PROVED`):** for every mean-zero gauge-invariant coarse observable `g`, every cube leakage `w_x(g)=P P'_x Jg` vanishes identically, so the weighted coherence functional is well-defined and `W(g;0)=0` whenever its denominator is positive. This extends product-Haar weighted degeneracy to the actual Wilson block map.
  2. **Actual 4D SU(2) Wilson leading-order weighted coherence for the coarse-plaquette trial (`PROVED`, sufficiently small `beta_W>0`, leading nonzero order, even `n'>=4`, finite no-wrap torus):** with `g_P = chi_{1/2}(V_{\partial[0,2]^2})`, the exact cube-touch/seam count is `N_touch=n'^2(n'+2)^2=n'^4+4n'^3+4n'^2`, and
     `R_coh^(1)=n'(7n'^2+8)/(5n'+8)`,
     `L(g_P;beta_W)=beta_W^2 (5n'+8)/[16 n'(n'+2)^2]+O(beta_W^3)`,
     `W(g_P;beta_W)=beta_W^2 (7n'^2+8)/[16 n'^2(n'+2)^2]+O(beta_W^3)`.
     Exact limits `R_coh^(1)/n'^2->7/5`, `n'^2 L/beta_W^2->5/16`, `n'^2 W/beta_W^2->7/16`; `W=O(beta_W^2/n'^2)->0`, with `sup_{n'>=4} W/beta_W^2 = 5/384` at `n'=4`.
  3. **Weighted common-mode counterexample in the dense reflection-positive Gaussian (`PROVED` exact algebra/linear algebra; `COUNTEREXAMPLE` in this non-Wilson class):** for the constant coarse mode `g_c=sum_y c_y`, exact formulas for `D`, `||sum w||^2`, `sum_x ||R_x Jg_c||^2`, `L` and `W` are given; on the 4D block torus (`N=M=L^4`, `L=n'+2`, `V=(n'/2)^4`), `L->345/33856` and `W/n'^2->675/69184`, hence `W=Theta(n'^2)->infinity` while unweighted `R_coh=Theta(n'^4)`.
  4. **General weighted identity and exact missing input (`PROVED` fine-law algebra):** `W(g)=R_coh(g)L(g)/n'^2` with `L(g)=D(g)/(n'^4 A(g)) in [0,1]`; coherence alone gives only `W<=R_coh/n'^2`. A uniform actual-Wilson weighted constant requires a weight-specific seam/cutoff bound `L(g)<=K_L/n'` or a direct weighted-coherence proof; the product-law cut-state mechanism does not lift because actual Wilson cut cubes are not orthogonal scalar states and cross-cut Gram entries are already nonzero at `O(beta_W^2)`.
  5. **Seam/touch terms (`PROVED` exact geometry):** actual-Wilson `beta_W=0` touch polynomial `n'^4+4n'^3+4n'^2` for `g_P` and `n'^4+n'^3` for a single coarse link; corner-cut count `4n'^2`. These are order-4 cube-touch volumes, distinct from the inherited order-3 boundary row-sum conventions (`D_BASE=96n'^3-312n'^2+344n'-129`, `T_full=64n'^3-216n'^2+248n'-97`, `D_BASE-T_full=32(n'-1)^3`; per-offset row `4n'^3-18n'^2+28n'-15` with `T_full-16R_w=72n'^2-200n'+143>=37/9`).
- **Scope:** every actual-Wilson positive statement is at `beta_W=0` or at leading order `beta_W^2` for one gauge-invariant coarse-plaquette trial; no all-`g`/all-order actual-Wilson theorem is claimed. The dense-RP result is a nonlocal, non-Wilson Gaussian model class. Actual 4D SU(2) Wilson all-order weighted coherence, common-mode elimination, seam orthogonality/summability, mass gap and existence remain open.
- **Constants:** `N_touch=n'^2(n'+2)^2`; `n'=4` coefficients `R_coh^(1)=120/7`, `L/beta_W^2=7/576`, `W/beta_W^2=5/384`; limits `7/5, 5/16, 7/16`; dense-RP `a=V/(3N-2V)`, `R_coh=3M(N-V)/(3N-V)`, `N=16,V=1,M=16`: `R_coh=720/47`, `L=15/1472`, `W(n'=2)=675/17296`; 4D tower `W/n'^2->675/69184`, `L->345/33856`.
- **Reproducibility:** exact rational arithmetic, deterministic, pure Python 3 standard library; companion script `research/w51_weighted_coherence_checks.py` (log `research/w51_weighted_coherence_checks.log`) reports **195 PASS / 0 FAIL**.
- **One-line public summary:** Weighted coherence of actual 4D SU(2) Wilson vanishes at infinite temperature and is computed exactly at leading small-coupling order for the coarse-plaquette trial, while a reflection-positive Gaussian shows weighted common-mode coherence is unbounded, isolating the missing Wilson-specific weighted seam input.

---

## 1. Definitions and general weighted identities

On the 4D periodic torus with `b=2` straight-path block map `c(U)` (coarse link `C_{y,mu}=U_{2y,mu}U_{2y+e_mu,mu}`), let `mu'` be a fine probability law, `mu^c=c_*mu'`, `Q=E_{mu'}[ . | c]`, `P=I-Q`, `Jg=g o c`, `P'_x` the exterior conditional expectation (averaging cube links while holding exterior links fixed), and `w_x(g)=P P'_x Jg`. For mean-zero gauge-invariant coarse `g`, define
```
D(g)  = sum_x ||w_x(g)||^2,
A(g)  = n'^{-4} sum_x ||R_x Jg||^2,     R_x = I - P'_x,
R_coh(g) = ||sum_x w_x(g)||^2 / D(g),
L(g)  = D(g)/(n'^4 A(g)),
W(g)  = ||sum_x w_x(g)||^2 / (n'^6 A(g)).
```
**Theorem 1 (fine-law weighted identity; `PROVED`).** For every fine law and legal torus, with `A(g)>0`,
```
W(g) = R_coh(g) L(g) / n'^2,        ||w_x(g)|| <= ||R_x Jg||,        0 <= L(g) <= 1.
```
*Proof.* `Q Jg=Jg`, so `P Jg=0` and `w_x=P(Jg-R_x Jg)=-P R_x Jg`; hence `||w_x||<=||R_x Jg||`, summing gives `D<=n'^4 A` (`L<=1`). The ratio identity is immediate from the definitions. ∎

**Consequence.** Coherence alone yields only `W(g)<=R_coh(g)/n'^2`: even a uniform actual-Wilson coherence bound `R_coh<=C n'^3` gives only `W<=C n'`. A uniform weighted constant requires a weight-specific seam/cutoff input
```
L(g) <= K_L/n'   for all mean-zero coarse g,
```
which would give `W<=C K_L`. The closed product-Gaussian/product-law proof obtains `L<=2/(n'+3)` from a scalar cut-state decomposition (`D=sum_A p_A(1-p_A)N_A`, `T_0=N_I+sum_A(1-p_A)N_A`, `p_A<=1/2`) plus the geometric cut-to-inside incidence `C(n'-1)<=8N_I`. For actual Wilson the cut cubes are functions of shared Haar links/plaquettes, are not orthogonal scalar states, and cross-cut Gram entries are already nonzero at `O(beta_W^2)`; the incidence inequality alone cannot produce the needed `D<=C/4` and `T_0>=N_I+C/2`. This isolates the exact obstruction to lifting the product-law weighted proof; it is not a counterexample to a finite weighted constant.

---

## 2. Actual-Wilson `beta_W=0` weighted degeneracy (`PROVED`, actual Wilson)

At `beta_W=0` the fine links are iid Haar and the coarse links are products `C_e=U_{e,0}U_{e,1}` of the two fine links on each straight-path coarse link.

**Theorem 2.** For every mean-zero coarse gauge-invariant `g` and every cube anchor `x`, `P'_{x,0} Jg` is coarse-measurable and `w_x(g)=P_0 P'_{x,0} Jg=0`. Hence `W(g;0)=0` whenever `A(g)>0`.

*Proof.* Fix a cube `x`. If it contains an inside fine half-link of a coarse path `e`, averaging over that half-link integrates out the coarse variable `C_e` with its Haar law: `int dU_0 f(U_0U_1,C_others) = int dV f(V,C_others)`, independent of the exterior half; if both halves are inside, the same substitution `V=U_0U_1` leaves a function of the remaining coarse variables only. If the cube contains no support half-link, `P'_{x,0}Jg=Jg` is already coarse-measurable. After averaging all touched coarse paths, `P'_{x,0}Jg` depends only on coarse variables of paths with both halves outside the cube, hence is coarse-measurable. Since `Q_0` projects onto coarse functions, `P_0P'_{x,0}Jg=0` for every `x`. With `A(g)>0`, the weighted denominator `n'^6 A(g)` is positive, so `W(g;0)=0` (not `0/0`). ∎

---

## 3. Actual-Wilson leading-order weighted coherence for the coarse-plaquette trial (`PROVED`, actual Wilson, leading order)

Use the actual 4D SU(2) Wilson measure `Z(beta)^{-1} exp(beta_W F_1) dU`, `F_1=sum_p cos theta_p`, normalized single-plaquette expansion `1+(beta_W/2)chi_{1/2}(U_p)+O(beta_W^2)`, even cube side `n'=2n>=4`, finite no-wrap torus, and the gauge-invariant coarse observable `g_P=chi_{1/2}(V_{\partial[0,2]^2})`.

At first order `W_x(beta)=beta_W Q_{1,x}+O(beta_W^2)`, with `Q_{1,x}` nonzero on exactly `5n'^2` anchors (`4n'^2` corner-cut `|I|=1` anchors plus `n'^2` `|I|=2` anchors). Exact sums:
```
S_1 = sum_x ||Q_{1,x}||_0^2 = n'(5n'+8)/16,
N_1 = ||sum_x Q_{1,x}||_0^2 = n'^2(7n'^2+8)/16,
R_coh^(1) = N_1/S_1 = n'(7n'^2+8)/(5n'+8) = 4n(7n^2+2)/(5n+4).
```
For the weighted denominator, at `beta_W=0`, `||g_P||_0^2=int chi_{1/2}^2 dU=1`; for every cube anchor containing at least one of the 8 fine-link base points of the loop, `R_x Jg_P=Jg_P`, and otherwise `R_x Jg_P=0`. Inclusion-exclusion over the 8 base points gives
```
N_touch(n') = n'^2(n'+2)^2 = n'^4 + 4 n'^3 + 4 n'^2,
n'^4 A(g_P;0) = N_touch(n'),     n'^4 A(g_P;beta_W) = N_touch(n')+O(beta_W).
```
(For a single coarse link, 2 base points give `n'^3(n'+1)=n'^4+n'^3`.) Since `D(beta)=beta_W^2 S_1+O(beta_W^3)` and `||sum_x w_x(beta)||^2=beta_W^2 N_1+O(beta_W^3)`, Theorem 1 gives:

**Theorem 3 (actual-Wilson leading-order weighted coherence; `PROVED`, actual Wilson, leading order).**
```
L(g_P;beta_W) = beta_W^2 (5n'+8)/[16 n'(n'+2)^2] + O(beta_W^3),
W(g_P;beta_W) = beta_W^2 (7n'^2+8)/[16 n'^2(n'+2)^2] + O(beta_W^3).
```

| `n'` | `R_coh^(1)` | `L / beta_W^2` | `W / beta_W^2` | `n'^2 W / beta_W^2` |
|---:|---:|---:|---:|---:|
| 4 | `120/7` | `7/576` | `5/384` | `5/24` |
| 6 | `780/19` | `19/3072` | `65/9216` | `65/256` |
| 8 | `76` | `3/800` | `57/12800` | `57/200` |
| 10 | `3540/29` | `29/11520` | `59/19200` | `59/192` |
| 12 | `3048/17` | `17/9408` | `127/56448` | `127/392` |

Exact limits:
```
R_coh^(1)/n'^2 = 7/5 - 8(7n'-5)/[5n'(5n'+8)]           -> 7/5,
n'^2 L/beta_W^2 = 5/16 - (12n'+20)/[16(n'+2)^2]          -> 5/16,
n'^2 W/beta_W^2 = 7/16 - (7n'+5)/[4(n'+2)^2]             -> 7/16.
```
The `beta_W^2` coefficient `W_1(n')=(7n'^2+8)/[16n'^2(n'+2)^2]` is strictly decreasing for `n'>0` (logarithmic derivative numerator `-(14n'^3+32n'+32)<0`), so for even `n'>=4`, `sup_{n'} W(g_P;beta_W)/beta_W^2=5/384` at `n'=4`. Thus `W(g_P;beta_W)=O(beta_W^2/n'^2)->0`: the actual-Wilson weighted coherence of this trial is far below the closed product-Gaussian sharp constant `K_W=2`; the product-Gaussian weighted blow-up is not realized here and does not lift to actual Wilson. Actual-Wilson all-`g`/all-order weighted coherence remains open.

---

## 4. Weighted common-mode counterexample in the dense reflection-positive Gaussian (`PROVED` exact; `COUNTEREXAMPLE`, non-Wilson class)

Take `N` blocks with fine variables `x=(c_1..c_N,d_1..d_N)`, covariance `Cov(x_i,x_j)=I_{2N}+(1/N)J_{2N}`, coarse sigma-algebra generated by `c`, cube anchors of `V` blocks, and constant coarse mode `g_c=sum_y c_y`. Put `a=V/(3N-2V)`. For the `M=N` torus cube anchors,
```
D(g_c)                 = a^2 (N-V)(3N-V)/2,
||sum_x w_x(g_c)||^2   = (3/2) N a^2 (N-V)^2,
sum_x ||R_x Jg_c||^2   = N V (1+a),
R_coh(g_c)             = 3N(N-V)/(3N-V),
L(g_c)                 = a^2 (N-V)(3N-V)/[2 N V (1+a)],
W(g_c)                 = 3 a^2 (N-V)^2/[2 n'^2 V (1+a)].
```
Direct exact rational Gaussian linear algebra verifies these formulas for small `(N,V,M)` cube families and reproduces `R_coh(16,1,16)=720/47`. On the 4D block torus `L=n'+2`, `N=M=L^4`, `V=(n'/2)^4`, `rho=V/N->1/16`, `a->1/46`:
```
R_coh ~ (45/47)n'^4,       L -> 345/33856 = 0.010190217...,
W/n'^2 -> 675/69184 = 0.009756591...,
```
with `W/n'^2` decreasing to the limit and `W` strictly increasing. Selected exact values:

| `n'` | `N` | `V` | `R_coh` | `L` | `W/n'^2` |
|---:|---:|---:|---:|---:|---:|
| 2 | 256 | 1 | `195840/767` | `255/392192` | 0.0103759412 |
| 4 | 1296 | 16 | `155520/121` | `40/19521` | 0.0102877130 |
| 8 | 10000 | 256 | `18270000/1859` | `4872/1151875` | 0.0101484832 |
| 16 | 104976 | 4096 | `1985621040/19427` | `807040/125780931` | 0.0100067016 |
| 32 | 1336336 | 65536 | `318415460400/246467` | `162662400/20243068291` | 0.0099002529 |

Thus `W(g_c)=Theta(n'^2)->infinity`. This strengthens the known common-mode `R_coh=Theta(n'^4)` obstruction to the weighted functional itself: positivity, reflection positivity and bounded covariance cannot prove a uniform weighted constant, common-mode elimination, or weighted M2 transport in this abstract class. It is not an actual-Wilson counterexample; actual-Wilson common-mode elimination remains open.

---

## 5. Seam/touch terms and conventions

- **Actual-Wilson touch polynomials (new):** `N_touch(g_P)=n'^2(n'+2)^2=n'^4+4n'^3+4n'^2`; single coarse link `n'^3(n'+1)=n'^4+n'^3`; corner-cut first-order anchors `4n'^2` (plus `n'^2` `|I|=2` anchors = `5n'^2` nonzero first-order cubes). These order-4 cube-touch counts enter `L` and `W` directly in Theorem 3 and agree with the zero-weight (`p_A->0`) product-law touch count on the same support.
- **Inherited boundary row-sum convention (kept separate):** `D_BASE=96n'^3-312n'^2+344n'-129`, `T_full=64n'^3-216n'^2+248n'-97`, `D_BASE-T_full=32(n'-1)^3`; per-offset row `R_w=4n'^3-18n'^2+28n'-15` and `T_full-16R_w=72n'^2-200n'+143>=37/9>0` (minimum at `n'=25/18`). These are order-3 boundary row sums, not order-4 cube-touch volumes.
- **Verdict:** the exact counts establish `beta_W=0`/leading-order touch terms only; all-order actual-Wilson seam Gram/orthogonality decay and summability remain open.

---

## 6. Reproduction and scope verdict

- Exact checks: `python3 research/w51_weighted_coherence_checks.py > research/w51_weighted_coherence_checks.log` gives **TOTAL PASS=195 FAIL=0** (pure Python 3 standard library, exact `Fraction`, deterministic, reads no files): finite-group `beta_W=0` surrogate and weighted identity; brute/inclusion-exclusion touch counts and corner-cut counts; exact leading-order actual-Wilson tables/limits; direct rational Gaussian linear-algebra verification of all dense-RP formulas and torus table; inherited seam identities and convention separation.
- **Final labels:** actual-Wilson `beta_W=0` weighted degeneracy `PROVED`; actual-Wilson leading-order weighted coherence for the coarse-plaquette trial `PROVED` (restricted order/trial); general weighted identity/`L<=1` `PROVED`; exact touch/seam arithmetic `PROVED`; dense-RP weighted common-mode divergence `PROVED` exact / `COUNTEREXAMPLE` non-Wilson class; all-order actual-Wilson weighted coherence, common-mode elimination, seam orthogonality, uniform fibre margin, all-`g`/all-order coherence, mass gap, existence open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
