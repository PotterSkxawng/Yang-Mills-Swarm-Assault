# report (E1 Exploit-Recent) - Opening 22: Seam/offset weighted Gram and boundary layers

**Slot:** report (E1 Exploit-Recent, Opening 22) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`.

---

## 0. Verdict at a glance

1. **16 offset classes and exact seam counts - `PROVED` (exhaustive `n'=4,L=6` geometry, 16×1296 cubes, 5184 paths).** For every offset `w∈{0,1}^4`: `|T(x)|=4n^4=n'^4/4`, `|C(x)|=4n^3=n'^3/2`, `|I(x)|=4n^3(n-1)`, `|C|/|T|=2/n'`, and exactly `n^3` cut paths per direction on the one active face selected by `w_μ` (`w_μ=0`: lower face `x_μ=2-n'`, outside half `X_1`; `w_μ=1`: upper face `x_μ=1`, outside half `X_0`). For every fixed coarse path `e` and offset `w`: `T=n^4, C=n^3, I=n^3(n-1)`; each fixed outside half-link is the outside half of `n'^3` cut cubes across all offsets (`n^3` in each of the 8 parity-matched offsets). Full 16-row table: `tables/16_offsets_n4.csv`.
2. **Exact 16×16 cross-offset overlap matrix and correction to report's `W(n')` - `PROVED`.** Enumerating the actual cut-path sets on `L=6,n'=4` gives a symmetric overlap matrix `N_{w,w'}` depending only on Hamming distance `h=d_H(w,w')`:
   \[
   N_h=4s^3-\binom{4-h}{2}s^2+\binom{4-h}{3}s-\binom{4-h}{4},\qquad s=n'-1,
   \]
   with `N_h=(65,84,99,108,108)` at `n'=4` and Krawtchouk eigenvalues `(1535;-364,-150,20,-1)` (multiplicities `1,4,6,4,1`). Its row sum is the **actual fixed-cube cut-overlap row sum**
   \[
   W_{\rm actual}(n')=64(n'-1)^3-24(n'-1)^2+8(n'-1)-1
   =64n'^3-216n'^2+248n'-97,
   \]
   enumerated independently for `n'=2,4,6,8` as `47,1535,7439,20831`. report's `(2n'-1)^4-(2n'-4)^4=96n'^3-360n'^2+504n'-255` is the raw union `D_e-D_e` of fixed-path anchor differences (`81,2145,10545,29889`), **not** the Schur row sum of the active cut-path intersection graph: at `n'=4` it is `2145` vs actual `1535` (39.7% overcount), because the straight-path grid is invariant only under even fine translations, so odd-shift pairs in `D_e-D_e` cannot be realized from a fixed cube `x`. The corrected row sum still has the same leading `64n'^3`; `16R_w=64n'^3-288n'^2+448n'-240≤64n'^3` (per-offset grouping) is slightly tighter at finite `n'`. Also report's printed `R_w` polynomial `4n'^3-6n'^2+4n'-1` is a typo (`175` at `n'=4`); correct is `4n'^3-18n'^2+28n'-15` (`65`), while its value `(n'-1)^4-(n'-2)^4`, leading `4n'^3`, and `≤64n'^3` bound survive (`PROVED` correction).
3. **Weighted `O(n'^3)` - `PROVED` conditionally (abstract Schur), with sharpened constants.** If `||A_x||≤1` and seam innovations on disjoint cut-boundary sets are orthogonal, then per offset `||S_w||≤R_w=(n'-1)^4-(n'-2)^4` and `||S||≤16R_w≤64n'^3`; under joint actual cut-overlap orthogonality `||S||≤W_actual=64n'^3-216n'^2+248n'-97`. For actual SU(2) Wilson `β_W>0`, boundary orthogonality/decay remains `OPEN` (report/BL_BCK/BL_LOC counterexamples to substitutes).
4. **Boundary-only dichotomy and a new strict boundary-supported `Θ(n'^4)` counterexample - `PROVED` (exact algebra + counterexample in a non-Wilson Gaussian coarse-covariance class).** Let `H=(R^E,⟨·,·⟩_Σ)` with `Σ` positive definite of condition number `κ=λ_max/λ_min`, and let `0≤D_x≤I` have range in functions supported on a boundary set `B(x)` of covering multiplicity `M=max_e#{x:e∈B(x)}`. Then
   \[
   \boxed{\ \Big\|\sum_xD_x\Big\|_{H\to H}\le \kappa M.\ }
   \]
   Per offset `M=n^3`, so `||S_w||≤κ n^3`; all 16 offsets `||S||≤2κ n'^3`, **`L`-uniform**. For `Σ=I` (`κ=1`) this is sharp: `D_x=P_{\ell^2(B(x))}` has eigenvalue exactly `n^3` per offset (`2n'^3` all offsets), verified at `n'=4` (`8` per offset, `128` total; traces `41472`, `663552`). For general `Σ` the bound is sharp at the threshold `κ=Θ(n')`: take the translation-invariant equicorrelated coarse covariance `Σ=I+a^2J_E` (`N=|E|=4L^4`, `κ=1+a^2N`), `h_x=1_{B(x)}`, and rank-one projections `D_x=|h_x⟩⟨h_x|_Σ/||h_x||_Σ^2`. These are **strictly boundary-supported** (no common mode `e_0`), translation-covariant, `0≤D_x≤I`, and their exact Gram top eigenvalue is
   \[
   \boxed{\ \lambda_{\max}(\kappa)=\frac{\kappa n^3}{1+(\kappa-1)n^3/L^4},\qquad
   \lambda_{\max}(1)=n^3,\quad \lim_{\kappa\to\infty}\lambda_{\max}=L^4.\ }
   \]
   Along the minimal torus `L=n'+2` with `κ=n'`, `λ_max/n'^3=0.491,0.957,1.864,3.653,7.215` at `n'=4,8,16,32,64` (`→Θ(n')`, i.e. `Θ(n'^4)`). Thus a strict boundary-only `Θ(n'^4)` family **exists** if and only if the ambient covariance condition number grows like `n'`; bounded `κ` forces `O(n'^3)` `L`-uniformly. report's common-mode family is not strict boundary support: `λ_max=α^2L^4+ε^2n^3`, verified `652` (`ε²=1/2`) and `974` (`ε²=1/4`) at `n'=4,L=6`, and minimal-torus ratios `10.188,9.828,12.877,20.453,36.254` for `n'=4..64`.
5. **`L`-aspect quantifiers - settled per class (exact table in §4).**
   - Strict coordinate-boundary + bounded `κ` (in particular `Σ=I`): `O(κ n^3)` per offset, `O(κ n'^3)` total, **uniform in `L`**; sharp projection constant `n^3`/`2n'^3`.
   - Strict coordinate-boundary + `κ=Θ(n')`: `Θ(n'^4)` at fixed aspect (new family above), so no `O(n'^3)` without bounded `κ`.
   - Product coarse law cylinder boundary (`QUOTE`/rechecked report): `||S||≤8/(n'+7)(2L)^4=O((L/n')^4 n'^3)`: `O(n'^3)` on bounded aspect (constant `→128` along minimal tori `L=n'+2`; exact values in table), **not `L`-uniform**; `L^4` growth at fixed `n'`.
   - Local iid product-Gaussian testbed (report): `Θ((L/n')^4 n'^3)`; minimal torus `16≤liminf≤limsup≤64`; `L`-uniform false (`floor(L/n)^4→∞` at fixed `n'`).
   - Abstract boundary-support common mode (report) and asymmetric RP Gaussian `s>0` (report): `Θ(n'^4)` even at fixed/minimal aspect (`B(1)=960/43493`, `(2/3)B(1)=640/43493`, `B(2)=60/437` verified); `s=0` reverts to `O(n'^3)`.
   - Actual 4D SU(2) Wilson: `β_W=0` trivial (`D_x=0`); bounded aspect `β_W>0` is **`OPEN`**; literal `L`-uniform `(BL)` is false in the strong-coupling clustering window via separated defects (`QUOTE` LOOP_SOUP, conditional) and `L`-independent `(BC_K)` is false for `0≤β_W≤1/300` (`QUOTE` BL_BCK). No Wilson counterexample on bounded aspect is claimed.
6. **Corrections used and rechecked (`PROVED`):** linear iid-fibre straight-path Gaussian has `||S_lin||=n'^3`, `C_∂=1`, per-offset `n'^3/16`, `ε_X^{lin}=1/n'` (earlier working reports correction, not `n'^3/2`/`1/2`); report geometry constant `C_sec^{(1)}(n'=4,ρ=1/2)=79/20` checked from `T=(n'+1)n'^3`, `G_r=(n'-2r-1)(n'-2r)^3`; **report's off-by-one constants are not used**. report has no report; its angle is covered by report and this note.

---

## 1. Exact 16-offset enumeration (`PROVED`)

Closed-link convention as in `SEAM_TERMS` / report/156: fine torus `Λ_{2L}` (`2L=12`, `L=6`), coarse torus `Λ_L`, `n'=2n=4`, fine link `(z,μ)` has endpoints `z,z+\hat μ`; cube `V'_x` is the set of fine links with both endpoints in `{x,…,x+n'-1}^4`; coarse path `e=(y,μ)` has fine links based at `2y` and `2y+\hat μ`; `x=2y-w` (`w∈{0,1}^4`) is a bijection `Λ_L×{0,1}^4→Λ_{2L}`. `T(x)`, `C(x)`, `I(x)` are touch/cut/interior coarse paths.

For `n'=4,L=6`, exact enumeration over all 20,736 anchors and 5,184 paths (code §1; `logs/w37_196_checks.log`) verifies for all 16 offsets and all 1296 cubes:
- `|T|=64=4n^4`, `|C|=32=4n^3`, `|I|=32=4n^3(n-1)`, `C⊂T`, exactly `8=n^3` cut paths per direction;
- for every fixed path and every offset: `T=16=n^4`, `C=8=n^3`, `I=8=n^3(n-1)`;
- active face parity: `w_μ=0` ⇒ `x_μ=(2-n') mod 2L=10` (lower face), outside half `X_1`; `w_μ=1` ⇒ `x_μ=1` (upper face), outside half `X_0`;
- fixed outside half-link: for each direction/half, exactly `64=n'^3` cubes across all offsets (`8=n^3` per parity-matched offset).

Exact general formulas for all 16 offsets (exact integer checks `n'=4,6,8,12,16,32`): `|T(x)|=n'^4/4`, `|C(x)|=n'^3/2`, `|I(x)|=n'^3(n'-2)/4`, `|C|/|T|=2/n'`, fixed-path cut multiplicity over all 16 offsets `16n^3=2n'^3`, and active-face/outside-half as above. Rows for all 16 offsets (binary `w`, `|w|`, `k_+=\#\{μ:w_μ=0\}`, active faces, observed outside halves, counts, `R_w`, first-chaos eigenvalue) are in `tables/16_offsets_n4.csv`.

### 1.1 Exact cross-offset overlap matrix `N` and row-sum correction

For fixed cube `(w,0)` and offset `w'`, let `N_{w,w'}=\#\{z∈Λ_L:C_w(0)\cap C_{w'}(z)\ne∅\}`. Exact geometry gives a symmetric matrix depending only on Hamming distance `h=d_H(w,w')`:
\[
N_h=4s^3-\binom{4-h}{2}s^2+\binom{4-h}{3}s-\binom{4-h}{4},\qquad s=n'-1.
\]
At `n'=4`: `(N_0,N_1,N_2,N_3,N_4)=(65,84,99,108,108)`; `65+4·84+6·99+4·108+108=1535`. Its Hamming-scheme eigenvalues are `λ_r=Σ_h C(4,h)N_h K_r(h)=(1535,-364,-150,20,-1)` with multiplicities `(1,4,6,4,1)` (`K_r` Krawtchouk; exact integers). The diagonal is `N_0=(n'-1)^4-(n'-2)^4=R_w`.

Summing over all 16 `w'` gives the actual fixed-cube cut-overlap row sum
\[
W_{\rm actual}(n')=\sum_{h=0}^4\binom{4}{h}N_h
=64s^3-24s^2+8s-1
=64n'^3-216n'^2+248n'-97,\quad s=n'-1.
\]
Direct union enumeration of cut anchors of all paths cut by cube `x=0` (minimal legal torus `L=n'+2`) matches exactly: `47,1535,7439,20831` for `n'=2,4,6,8`.

**Correction to report §1.2 (`PROVED`).** report's `W(n')=(2n'-1)^4-(2n'-4)^4=96n'^3-360n'^2+504n'-255` was obtained as the union over rotations of `D_e-D_e` for one fixed path `e`, where `D_e` is the set of all anchors cutting `e`. It equals `81,2145,10545,29889` at `n'=2,4,6,8`, but it is **not** the row sum of the weight "cubes `x,x'` have intersecting active cut-path sets": translation by `-x` is not a symmetry of the straight-path grid when `x` is odd, so arbitrary pairs `x,x'∈D_e` cannot be aligned with a fixed cube `x`. Enumerating the actual cut-path intersection graph gives `W_actual` above (1535 at `n'=4`, not 2145). The qualitative `O(n'^3)` conclusion and all `||S||≤C n'^3` uses survive; the correct leading constant for the overlap row sum is `64n'^3`, not `96n'^3` (a 1.5× asymptotic correction). The per-offset sum `16R_w=64n'^3-288n'^2+448n'-240≤64n'^3` is slightly tighter than `W_actual` at finite `n'`. **Minor erratum to report:** its printed polynomial `R_w=4n'^3-6n'^2+4n'-1` should be `4n'^3-18n'^2+28n'-15`; its value `(n'-1)^4-(n'-2)^4`, leading term `4n'^3`, and `≤64n'^3` bound are unaffected.

---

## 2. Weighted `O(n'^3)` Schur bounds (`PROVED`-conditional algebra)

Let `A_x:\dot H_x→L^2(μ')` with `||A_x||≤1`, `S_w=Σ_yA_{2y-w}A_{2y-w}^*`. If `B(x)∩B(x')=∅⇒ran A_x⊥ran A_{x'}`, then Schur gives `||S_w||≤R_{B,w}=max_y#{y':B(2y-w)∩B(2y'-w)≠∅}`.

- **Cut-boundary weight:** `B(x)=C_w(x)` gives `R_w=(n'-1)^4-(n'-2)^4`; hence `||S_w||≤R_w` and `||S||≤Σ_w||S_w||≤16R_w=64n'^3-288n'^2+448n'-240≤64n'^3`.
- **All-offset actual cut-overlap weight:** using the exact `N` row sum gives `||S||≤W_actual=64n'^3-216n'^2+248n'-97`.
- **First-chaos/coordinate boundary:** if `D_x=P_{C(x)}D_xP_{C(x)}`, `0≤D_x≤I`, then `⟨h,Σ_{x∈w}D_xh⟩≤Σ_{x∈w}||h_{C(x)}||^2=n^3||h||^2` (each path is cut `n^3` times per offset), so `||S_w||≤n^3` and `||S||≤16n^3=2n'^3`, `L`-uniform.
- **Exact iid-fibre linear chaos:** `||S_{w,\rm lin}||=n^3/2=n'^3/16`, `||S_{\rm lin}||=n'^3`, `C_∂=1`, `ε_X^{lin}=1/n'` (`PROVED`; correction report/157; exact Fractions `n'=4..32`).

`W_actual` and `16R_w` at `n'=2..32`:
| `n'` | `R_w` | `16R_w` | `W_actual` | report `W_dd` | `64n'^3` | `2n'^3` |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 16 | 47 | 81 | 512 | 16 |
| 4 | 65 | 1040 | 1535 | 2145 | 4096 | 128 |
| 6 | 369 | 5904 | 7439 | 10545 | 13824 | 432 |
| 8 | 1105 | 17680 | 20831 | 29889 | 32768 | 1024 |
| 16 | 12209 | 195344 | 210719 | 308865 | 262144 | 8192 |
| 32 | 113521 | 1816336 | 1883807 | 2792961 | 2097152 | 65536 |

All these are conditional on boundary orthogonality; for actual Wilson it is `OPEN`.

---

## 3. Boundary-support dichotomy, condition-number theorem, strict `Θ(n'^4)` family

### 3.1 Strict coordinate-boundary bound (`PROVED`)

Ambient `H=(R^E,⟨·,·⟩_Σ)` with symmetric positive definite `Σ`; `λ_max≥λ_min>0`, `κ=λ_max/λ_min`. For `B(x)⊂E`, let `V_x={f:supp f⊂B(x)}`. Suppose `D_x` self-adjoint on `H`, `0≤D_x≤I`, `ran D_x⊂V_x`. Then:
- `D_x≤P_{V_x}` (the Σ-orthogonal projection), so `⟨f,D_xf⟩_Σ≤||P_{V_x}f||_Σ²`;
- writing `w=Σf`, the Σ-projection of `f` onto coordinate subspace `V_x` has `||P_{V_x}f||_Σ²=w_{B(x)}^T(Σ_{B(x),B(x)})^{-1}w_{B(x)}≤λ_min^{-1}||w_{B(x)}||_2²`;
- summing over `x`: `Σ_x||w_{B(x)}||_2²=Σ_{e∈E}M_e|w_e|²≤M||w||_2²≤Mλ_max||f||_Σ²`;
- hence `Σ_x||P_{V_x}f||_Σ²≤κM||f||_Σ²`, i.e. `||Σ_xD_x||≤κM`.

For `Σ=I` (`κ=1`) this is sharp: at `n'=4,L=6`, `D_x=P_{\ell^2(C(x))}` gives eigenvalue `n^3=8` per offset (`trace=41472`) and `2n'^3=128` all offsets (`trace=663552`), independent of `L`. Exact covering multiplicities: every coarse path is cut in `n^3=8` cubes of each offset (`2n'^3=128` total).

### 3.2 Strict boundary-only `Θ(n'^4)` counterexample (`PROVED` exact, non-Wilson Gaussian class)

The bound above is sharp in the threshold `κ~n'`: no bounded-`κ` boundary-supported family can exceed `O(n'^3)`, but `κ=Θ(n')` achieves `Θ(n'^4)` **with no common vector**. Take `E` the `N=4L^4` coarse links, `B(x)=C_w(x)` of size `b=4n^3` for one offset, coarse covariance `Σ=I+a^2J_E` (eigenvalues `1` mult `N-1`, `1+a^2N` mult `1`; `κ=1+a^2N`), `h_x=1_{B(x)}` (strictly supported on `B(x)`), and rank-one projections
\[
D_x=\frac{|h_x⟩⟨h_x|_Σ}{||h_x||_Σ^2},\qquad \operatorname{ran}D_x=\operatorname{span}\{h_x\}\subset V_x,\quad D_{x+t}=\tau_tD_x\tau_t^{-1}.
\]
Because `H_0=(|B(x)\cap B(y)|)` has row sum `b·n^3` and `J_E` acts only on the constant vector, the Gram top eigenvalue is exactly
\[
\lambda_{\max}(\kappa)=\frac{n^3+a^2bL^4}{1+a^2b}
=\frac{\kappa n^3}{1+(\kappa-1)n^3/L^4}\in[n^3,L^4].
\]
Exact Fraction checks (code §3) for `a^2=(κ-1)/(4L^4)` at `n'=4..64` and `κ∈{1,2,5,n',n'^2}` verify the identity and `λ_max≤κn^3`. At `κ=n'`, minimal torus `L=n'+2`:
| `n'` | `L` | `λ_max` (float) | `λ_max/n'^3` | `λ_max/(κn^3)` |
|---:|---:|---:|---:|---:|
| 4 | 6 | 31.418 | 0.491 | 0.9818 |
| 8 | 10 | 490.046 | 0.957 | 0.9571 |
| 16 | 18 | 7633.534 | 1.864 | 0.9318 |
| 32 | 34 | 119698.487 | 3.653 | 0.9132 |
| 64 | 66 | 1891376.899 | 7.215 | 0.9019 |

Phase transition at `n'=16,L=18`: `λ_max/n'^3=0.125,0.249,0.613,1.864,6.120,14.262` for `κ=1,2,5,16,64,256`. So `O(n'^3)` holds for `κ=O(1)` and fails at `Θ(n'^4)` once `κ=Θ(n')`; a strict boundary-support-only `Θ(n'^4)` counterexample **does** exist when the ambient coarse covariance is allowed condition number `Θ(n')`, and **does not** exist in an orthogonal link Hilbert space or uniformly conditioned kernel. This is a non-Wilson Gaussian counterexample; actual Wilson covariance condition number is not determined here.

### 3.3 Common-mode comparison (`PROVED` check of report)

On the same actual `n'=4,L=6` aligned geometry (`b=32`, `sum_y|B(0)∩B(y)|=b·n^3=256`, nonzero overlaps `65`), the report rank-one family `u_x=αe_0+εv_x` gives `G=α^2J+ε^2H`, `λ_max=α^2L^4+ε^2n^3`: `652` (`ε²=1/2`) and `974` (`ε²=1/4`), matching report. Minimal-torus `ε²=1/2` ratios `λ_max/n'^3=10.188,9.828,12.877,20.453,36.254` (`n'=4,8,16,32,64`). It uses a global vector `e_0` outside every `ℓ^2(B(x))`; §3.2 shows strict boundary support reaches the same order without `e_0` if `κ=Θ(n')`.

---

## 4. `L`-aspect quantifier settlement

Exact Fraction ratios (`code §4`; all `L≥n'+2` legal):

| `n'` | `L` | common-mode `λ/n'^3` | product-ANOVA `U/n'^3` | packing `⌊L/n⌋^4` |
|---:|---:|---:|---:|---:|
| 4 | 6 | 10.188 | 235.636 | 81 |
| 4 | 18 | 820.188 | 19086.545 | 6561 |
| 8 | 10 | 9.828 | 166.667 | 16 |
| 8 | 26 | 446.328 | 7616.267 | 1296 |
| 16 | 18 | 12.877 | 142.630 | 16 |
| 16 | 42 | 379.908 | 4227.848 | 625 |
| 32 | 34 | 20.453 | 133.848 | 16 |
| 32 | 74 | 457.621 | 3003.463 | 256 |
| 64 | 66 | 36.254 | 130.493 | 16 |
| 64 | 138 | 691.808 | 2494.181 | 256 |

Fixed `n'=4` (`L=6,8,12,16,24,48,96`): product-ANOVA `U/n'^3=235.6,744.7,3770,11916,60323,965167,15442665` (`U=8/(n'+7)(2L)^4`); common-mode `λ/n'^3=10.19,32.06,162.1,512.1,2592,41472,663552`; packing `81,256,1296,4096,20736,331776,5308416`. All grow as `L^4` at fixed `n'`, so no `L`-uniform `C_∂`. Conversely along minimal/standard tori (`L=n'+2` or `L=n'+4`) with `n'→∞`:
- common-mode `λ_max=α^2L^4+ε^2n^3=Θ(n'^4)` (refutes uniform `O(n'^3)` even at bounded/minimal aspect in the abstract boundary-support/common-mode class);
- product-ANOVA `U=8/(n'+7)(2L)^4≈128n'^3` on `L=n'+2` (`O(n'^3)` on bounded aspect, constant `→128`, not `L`-uniform);
- local product-Gaussian report: `Θ((L/n')^4n'^3)`, on minimal torus `16≤liminf≤limsup≤64`, and `||S||/n'^3≥⌊L/n⌋^4→∞` at fixed `n'`;
- strict boundary bounded-`κ`: `≤κ·2n'^3`, `L`-uniform; strict boundary `κ=Θ(n')`: `Θ(n'^4)`;
- asymmetric RP Gaussian report: `Ray(s,n)=(2B(s)/3)n^4+O_s(n^3)` fixed standard torus for `s>0` (`Θ(n'^4)`), `s=0` cancels to `O(n'^3)`.

**Verdict matrix.** (i) On bounded aspect `Λ=L/n'`, the weighted cross-seam Gram bound `(0.1)` is a genuine `O(n'^3)` target only for the strict-boundary bounded-`κ` class, product-cylinder/local-product classes, and conditionally for actual Wilson; it is false for common-mode/asymmetric-Gaussian abstract classes even on minimal tori. (ii) Literal `L`-uniform `(BL)` is false in local product-Gaussian (`L/n'→∞`), product-Haar (`(BC_K)` `L`-independent false for actual Wilson `β_W≤1/300`, `BL_BCK`), and conditionally actual Wilson strong coupling (`LOOP_SOUP`). (iii) The viable actual-Wilson target is fixed-aspect `C_∂(β_W,Λ_0)` along the Cor. 102 tower; bounded-aspect actual Wilson `(BL)` remains `OPEN` at every `β_W>0`. (iv) Trivial support-only ceiling `||S_w||≤L^4` is `O(L^4)`, `O(n'^4)` only when `L=O(n')`; it is never `O(n'^3)` uniformly (report quantifier correction survives).

---

## 5. Corrections ledger and consistency checks (`PROVED`)

| Item | Result | Label |
|---|---|---|
| 16 offsets counts `T=4n^4,C=4n^3,I=4n^3(n-1)`, active-face parity, outside halves, fixed-path `n^4,n^3,n^3(n-1)`, half-link `n'^3` | exhaustive `n'=4,L=6` + formulas `n'=2..32` | `PROVED` |
| `N_h` formula / `W_actual` / `R_w` exact polynomials | `n'=4` full geometry; fixed-cube union `n'=2,4,6,8` | `PROVED` |
| report `W(n')` raw `D-D` union not row sum; actual `W_actual=64n'^3-216n'^2+248n'-97` | `2145` vs `1535` at `n'=4`; correction `96→64` leading | `PROVED` correction |
| report printed `R_w` polynomial | typo `4n'^3-6n'^2+4n'-1`; correct `4n'^3-18n'^2+28n'-15`; bound `≤64n'^3` intact | `PROVED` erratum |
| Weighted Schur bounds `16R_w≤64n'^3`, `W_actual`, coordinate `2n'^3` | exact integer tables | `PROVED` (conditional on orthogonality for Wilson) |
| First-chaos constants `||S_lin||=n'^3`, `C_∂=1`, per-offset `n'^3/16`, `ε_X=1/n'` | exact Fractions `n'=4..32`; report/157 erratum | `PROVED` |
| report single-link `C_sec^{(1)}(4,1/2)=79/20` | `T=320,G_1=8,M=316`; no report off-by-one constants | `PROVED` check |
| Boundary-support bound `||ΣD_x||≤κM`; `κ=1` sharp `M=n^3` | proof + exact `n'=4` traces/eigenvalues | `PROVED` |
| Strict boundary-supported `Θ(n'^4)` family `Σ=I+a²J`; `λ_max=κn^3/[1+(κ-1)n^3/L^4]` | exact Fractions `n'=4..64`; threshold `κ=Θ(n')` | `PROVED` / `COUNTEREXAMPLE` (Gaussian class, not Wilson) |
| report common-mode family `652/974`; minimal torus `10.188..36.254` | exact Fractions / geometry `n'=4,L=6` | `PROVED` check |
| report `B(1)=960/43493`, `(2/3)B(1)=640/43493`, `B(2)=60/437` | exact Fraction algebra | `PROVED` check |
| Actual SU(2) Wilson bounded-aspect `(BL)`/weighted Gram | not proved/refuted; Wilson-specific locality/decay missing | `OPEN` |

All checks: `python3 src/w37_196_checks.py` → `logs/w37_196_checks.log`, exit 0, `ALL report CHECKS PASSED: 240736 exact integer/Fraction checks`. Tables: `tables/16_offsets_n4.csv`, `tables/overlap_matrix_n4.csv`, `tables/overlap_hamming_n4.csv`. Exploratory script `src/explore_geom.py` kept for provenance.

---

## 6. External context and credits (no external result used as proof input here)

report's survey finds no external 4D Wilson mass-gap proof; all external claims below are `CLAIMED`/`NO-BEARING` for this opening. Required credit lines for public text: Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; no unique infinite-volume limit and no mass gap); Alpöge-Sussman `yang-mills-group`/`ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence, do not copy); KITP Yang-Mills Working Group statements 3-4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and S. Armstrong `balaban-lean` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0) and `hairer/humanise-yang-mills` (CC-BY-4.0); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); Aronow-Lopatto Hexagon `2610.00512v1` (CC-BY-4.0); Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; rStation papers (AI-generated, no explicit licence, cite only); arhancanli/yang-mills-mass-gap (no licence, cite only); Yi Yu Zenodo 25530047 (no licence, cite only); Cohen "One phase or many?"; da Silva Jr Zenodo 25508176 (MIT); SYLforge; Rémondière; Maloney; George; Grover arXiv:2611.07400 and an external public claim Haldane gap. None supplies a 4D Wilson `(BL)` estimate; internal reports report, report/156/157/159/161 are the direct evidence base credited throughout.

---

## 7. Bottom line

- **Exact geometry new:** 16-offset table and closed-form Hamming overlap matrix `N_h`; `W_actual=64n'^3-216n'^2+248n'-97` corrects report's `96n'^3` raw `D-D` union, and `R_w` polynomial typo in report is fixed.
- **Weighted `O(n'^3)`:** per-offset `16R_w≤64n'^3`, joint `W_actual`, coordinate-boundary `2n'^3`, linear chaos `n'^3` with `C_∂=1`; all `PROVED` algebra/conditions, Wilson boundary orthogonality/decay `OPEN`.
- **Boundary-only dichotomy:** strict coordinate-boundary + condition number `κ` gives `≤κM` (`L`-uniform, sharp at `κ=1` with `M=n^3`); a strict boundary-supported `Θ(n'^4)` family exists iff `κ=Θ(n')`, with exact formula `λ_max=κn^3/[1+(κ-1)n^3/L^4]`; common-mode report family is `Θ(n'^4)` but not strict boundary support.
- **`L`-aspect:** bounded aspect is necessary for `O(n'^3)` bounds and does not by itself exclude abstract `Θ(n'^4)`; actual Wilson bounded-aspect `(BL)` remains `OPEN`; literal `L`-uniform form refuted in strong coupling/general classes. No top-tier/a candidate result overclaim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
