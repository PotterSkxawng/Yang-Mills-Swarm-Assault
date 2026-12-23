# report - E2 Exploit-Bridge: Opening 28 (O4c/LOC2, complex-B holomorphy, 23-pairing exact bounds)

**Slot / role:** report, E2 Exploit-Bridge · **Date:** 2026-12-23

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Bottom line (strict, no overclaiming)

1. **Complex-B holomorphy is printed in the RG2 proof body; the missing secondary reconstruction is not load-bearing (`PROVED-CONDITIONAL` on printed RG2 + Smith B3(b)).** The literal product space (1.34) in RG2 Lemma 1 prints `{B: |B|<ε1 g_k^{-1}}` without an explicit complexification superscript on `B` (confirmed in OCR). However the printed proof body uses `g^c`-valued fields `X`, complex parameters `s(Y0)`, contraction/fixed-point analyticity in complex Banach spaces, and explicitly states that `H_k(s(Y0),B')` is an analytic function of `s(Y0),B` for `g_k|B|≤ε1` (rg2 lines 88, 104-110, 120-136), and Lemma 2/cluster expansion use complex parameters and a complex Gaussian measure (lines 226, 336). Thus RG2 Lemmas 1-2 are analytic in `B` on the complex ball without the absent `BP_RG2_COMPLEX_B.md`; combined with Smith's printed `B3(b)` holomorphy of `V_U,W_U` on `{|z(b)|<ε1}` and Osgood's lemma (report), `(A1-C)` is `PROVED-CONDITIONAL` on printed `B1,B2,B3(a,b),B5` and RG2 Lemma 1-2 proof lines. Refusing the printed proof-body reading leaves `(A1-C)` as the exact unmet hypothesis; no counterexample exists.

2. **Exact combinatorics unchanged and reconciled (`PROVED`).** `report=a_iB_i+v_{ijk}B_iB_jB_k`, `report=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l` give `1+3+1+3+15=23` Wick pairings, all connected (no vacuum pairing; `vvCCC` has 9 one-cross + 6 three-cross matchings; `avCC` all 3 one-cross). The exact number of labeled two-derivative product-rule monomials for `D_0D_x` is `4+27+9+48+375=463`, sharper than the crude `23·25=575≤1024`. The earlier `437` formula used wrong base-factor counts for `aaC` (2 instead of 3) and `avCC` (3 instead of 4); the difference is `5+21=26`. The unlabeled factor-allocation count is `4+9+9+16+25=63`. All base factors have nonempty fluctuation tuples (`|F|≥1`).

3. **Sharp centered Cauchy-min extremal (`PROVED`).** On a polydisc centered at the evaluation point with radius `2r`, if `|∂_{A(b_j)}f|≤M_1 e^{-δ T_j}` (respectively `M_2 e^{-δT_2}`) on the polydisc, then at the center
   `|∂_{A(b_1)}∂_{A(b_2)}f| ≤ min(M_1 e^{-δT_1}, M_2 e^{-δT_2})/(2r)`; for equal caps `M_j=M e^{-δT_j}` this is `≤ (M/(2r)) exp(-δ max(T_1,T_2)) ≤ (M/(2r)) exp(-(δ/2)T_{12})`.
   The bound is attained by `f(A+z)=c z_1z_2`, `|c|=M e^{-δT_1}/(2r)` whenever `T_1=T_2=T_{12}/2` (tree-sharp configurations `F={0}`, `b_1=-n e_1`, `b_2=+n e_1`). The repeated-bond extremal `f=c z^2` similarly attains `M_0/(2r)`. report's constant `M/r` is valid but has an exact **factor 2 slack**; no exponent or radius cost. For a fixed-domain query (disc fixed at 0, evaluation point `|A|≤r`), Schwarz-Pick gives the valid but center-weaker constant `2M/(3r)`. The correct Blaschke extremal `M_0 R(w-a)/(R^2-\bar a w)` has boundary modulus `M_0` and derivative `M_0 R/(R^2-|a|^2)` (`=2M_0/(3r)` at `a=r=R/2`); dropping the factor `R` gives boundary modulus `M_0/R` and derivative `M_0/(R^2-|a|^2)`. Likewise `M(z-a)/(R-\bar a z)` is not bounded by `M` on `|z|=R` for `0<a<R`; its use as a Schwarz-Pick sample is invalid.

4. **Row-sum Wick expectation is `O(D)` not `O(N_b^3)`; pointwise extremal is `O(D^3)`-`O(D^5)` (`PROVED`).** Let `D=d_G N_b`, with tensor row sums `≤A0` (`sup_{i_1}Σ_{i_2…i_m}|t_{i_1…i_m}|≤A0`), covariance entry bound `|C_{ij}|≤Γ0`, and covariance row sum `G:=sup_iΣ_j|C_{ij}|≤A0`. For every complex symmetric `C_A` and complex tensors, absolute-value Wick contraction gives
   ```
   |z_2(A)| = |E_A[W_{A,2}+½W_{A,1}²]|
     ≤ D [ A0 Γ0 + 3 A0 Γ0² + ½ A0² G + 3 A0² Γ0 G + (15/2) A0² G³ ] =: B_exp.
   ```
   The bound is sharp channel-by-channel on diagonal families `C=GI`: `v_{iii}=A0` attains `(15/2)A0²G³D`, `q_{ii}=A0` attains `A0Γ0D`, `r_{iiii}=A0` attains `3A0Γ0²D`, `a_i=A0` attains `½A0²GD`. Random exact rational tensors (D=2,3) satisfy it with max ratio `0.0331`. The old O4AB §4.1 bound `|z_2|≤K_2^z N_b^3` is valid but loses a factor `N_b²` (concretely at `d_G=3,N_b=10,A0=2,Γ0=G=1`: old `82125`, new `3120`, factor 26.3). A pointwise-shell bound using coefficient-wise `v≤A0` scales as `D³` (ratio `D²/15` to the sharp expectation) and using row-sum pointwise `|W_1|≤A0 D Ξ³` scales as `D⁵` (ratio `D⁴/15`); pointwise extremals are therefore far from saturating the Gaussian expectation.

5. **Conditional constant sharpening of the O4 chain (`PROVED-CONDITIONAL`).** Assuming `(A1-C)` (printed RG2 proof body + Smith B3(b), §1), `(B1),(B2),(B3)(a,b),(B5)`, and the row-sum localized bounds for `W_{A,1},W_{A,2}` already contained in `(L1*)` of report, replacing the crude `N_b^3` Wick moments by §4 yields:
   - `|z_2(A)|, |F_2(A)| = O(D)=O(d_G N_b)` uniformly on `D_{r0/2}`;
   - `E|Q_4| = O(D^3)` (terms `W_4` and `W_1W_3` dominate) and higher even `j≥6` satisfy `g^jE|Q_j| ≤ C N_b³g⁴·g^{(7j-35)/8}` (`j=6` exponent `7/8>0`; all compositions with `k≤6` factors obey `E≤j`);
   - `|Z_T-1|, |e_T| ≤ C D g²` for small `g` (improved Lemma 4.13 from `N_b³g²` to `N_bg²`; log quadratic term `N_b²g⁴≤N_b³g⁴`);
   - `O4b(+)` remainder `|e_T(g,A)-e_T(g,0)-g²F_2(A)| ≤ K_4 N_b³ g⁴` (`a=3`, improved from `a=6`);
   - `O4a` error `|Π^{(T)}_{μν}(g;x)-Π^{(T),Z}_{μν}(x)| ≤ K_2 N_b g² log²(1/g)` (improved from `N_b³`); under `N_b≤g^{-1/8}`, `N_b g²≤g^{15/8}` and `N_b³g⁴≤g^{29/8}` (old `13/8`, `13/4`);
   - finite-torus comparison error `O(N_b³g⁴log²(1/g))` gives infinite-volume log exponent `4·3+2+6 = 20` (improved from `4·6+2+6 = 32`);
   - two-constants ratio `M_*/(K_4N_b³g⁴) ≤ C N_b^{-2}g^{-4} ≤ Cg^{-4}` (no `N_b` growth in `Λ`).
   All of this is conditional on the printed Balaban/Smith/RG2 inputs and the named readings; it is **not** an unconditional 4D Wilson estimate and changes no logical status.

6. **Torus split and boundary terms exact (`PROVED-CONDITIONAL` on `(LOC2*)`).** Split on the closed ball `B_\infty(0,\ell/4)`. Good configurations (all fluctuation indices in the ball): each of the 463 differentiated monomials has at most 5 base factors, so telescoping gives `≤5 A0^5 e^{-κ0ℓ}` per monomial before summing at most `(2⌊ℓ/4⌋+1)^{24}≤ℓ^{24}` placements (6 legs only in `vvCCC`); using 463 instead of the crude 1024 lowers the constant to `463·5 A0^5` from `1024·5 A0^5`. Bad configurations (some `y∉B_\infty(0,\ell/4)`): torus distance `d_T(0,y)≥ℓ/4` (integer `≥⌊ℓ/4⌋+1` for integer side), so the connected tree spanning `{0,x}∪F` has length `≥ℓ/4`; every bad monomial is `≤A0^5e^{-δ0ℓ/4}` and summing over `≤ℓ^{24}` placements gives `≤C_bℓ^{24}e^{-δ0ℓ/4}`. Consequently any `κ_V<min(κ0,δ0/4)` works; explicitly `κ_V=½min(κ0,δ0/4)=min(κ0/2,δ0/8)` improves report's `min(κ0/2,δ0/16)` by a factor 2 in the `δ0` term. A boundary point at distance exactly `ℓ/4` is in the closed good ball; there is no missing boundary term. Winding walks between two ball points have length `≥ℓ/2` in some coordinate (checked for `ℓ=8,12,16,24`). The rate repair `δ0=(½−2δ)κ>0` for `δ<¼` (needed because `(B3)(a)` summability holds only at `κ/2`) is exact; at `δ=1/20`, final `δ0=κ/5` after p=1 and Cauchy-min p=2.

7. **Logical status of Opening 28 is unchanged.** `(O4c)/LOC2` remains `PROVED-CONDITIONAL` on the four named readings `(W),(H),(A),(TL)` (or on the alternate readings `(OP),(ACT)` of report); from literal printed statements alone it remains `OPEN` at those reading points. `c₂^∞=B_L=17/(3π⁴)log L`, `c₂^∞≤B_L`, history-uniform `B_eff≤B_L`, tail contraction/invariant ball `(A-RG)/(LIN)`, Smith `E`/Hyp. 10.16, v4 `(P)`, `(CB0)/(CB1)`, and the 4D SU(2) mass gap remain `OPEN`. No a candidate result, existence, continuum, or Clay claim is made. The exact algebra/constants above sharpen the conditional chain and retire three bookkeeping errors (437→463, `M/r`→`M/(2r)`, `A0³G²`-only expectation bound).

8. **External comparators (verified in report; no mathematical input to O4c/LOC2).**
   - **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0: Lean-checked Wightman QFT from 4D Wilson lattice for every simple compact `G`, explicitly **not** unique infinite-volume limit and **no mass gap**; use as statement/consumer/Lean architecture reference only.
   - **Cohen, "One phase or many?"**: Lean-checked equivalences inside the an external public claim hierarchy (`one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point`; phase differences only via condensates); does not settle uniqueness, no gap/O4c input; cite author, URL, no copying.
   - **Humanise PR #339** (`hairer/humanise-yang-mills`, CC-BY-4.0): proves `YangMills.JointExistence` from a scalar generalized free field under the public statement (free-field control showing the public statement is not YM-specific); no gap input.
   - **Armstrong informalization** (`scottnarmstrong/yang-mills-informalization`, Apache-2.0): existence map/natural-language outline of an external public claim Lean at `3456e5e` (8 parts/32 units/989 statements, 278 pp), explicitly not claiming uniqueness, clustering, or mass gap; statement-fidelity context only.
   - **Shoal** `shoal/yang-mills-mass-gap` issues #8 (V-2 isolated rerun) and #11 (V-5 Alpöge-Sussman build, standard axioms, SU(2), one observable, subsequential, no mass gap): verification-protocol/statement-fidelity comparators, no proof input.
   - Alpöge-Sussman is cite-only (no licence file; do not copy files); none of these supplies `E`, `(H1)`, `(H2)`, `(P)`, or changes `(O4c)`.

---

## 1. Printed vs derived complex-B holomorphy

### 1.1 Exact printed locators (`QUOTE`)

- **RG2 Lemma 1 product space** (`rg2.txt:186-190`, OCR CMP 109 p.9): `Lemma 1. ... E_k(U_k(exp iB'))-E_k(U_k(V))=Σ_Y V'_k(Y,U_{k+1},B)` `(1.33)`; "for each term ... there exists a function `V'_k(Y,U,J,B)`, defined and analytic on the space `W^c_{k+1}(Y,(1+β)α_0,(1+β)α_1,α_0) × {B: |B|<ε1 g_k^{-1} on Y}` `(1.34)`". The `B`-factor is printed without an explicit `c` superscript (OCR).
- **RG2 proof body uses complex variables and analyticity in `B`**:
  - `rg2.txt:88`: "`X` is an arbitrary `g^c`-valued function on `Y(σ)`, the parameters `s(Y_0)` are complex valued ...";
  - `rg2.txt:104-110`: fixed-point map on `{X:|X|<4C_2ε_2}` is "contractive ... hence the fixed point is an analytic function of `A', s(Y_0)`";
  - `rg2.txt:120`: "the solution of Eq. (1.4) is an analytic function of `B', s(Y_0)`";
  - `rg2.txt:130-136`: "all the considered functions and operators are analytic functions of the configurations `U,J`... `B'=g_kCB-hD(g_kCB)` ... `H_k(s(Y_0),B')` is an analytic function of `s(Y_0),B`, for `|s(Y_0)|≤e^{κ1}` and `g_k|B|≤ε1`";
  - `rg2.txt:226`: Lemma 2 `V_k(Y,U,J,B)` "defined and analytic on the space (1.34)"; `rg2.txt:336`: cluster expansion "complex parameters `σ(Z),τ`... the second measure is complex... `U` can be written ... and `A',J` have values in `g^c`".
- **Smith TeX `B3(b)`** (`sec03.tex:168-182`): `W(g,U,B)=g^{-2}V_U(gB)+W_U(gB)` with `V_U,W_U` "holomorphic and independent of `g` on `{|z(b)|<ε1}, real for real arguments", bounds `|V_U(z)|≤½a||z||²`, `|W_U(z)|≤a'N_b`; `B3(a)` analyticity on complex domains; `B5` localized holomorphic activities (`sec03.tex:233-240`).
- **Hygiene fact (`PROVED` workspace):** `BP_RG2_COMPLEX_B.md` is absent from the retained workspace; the older report checker's `SKIP` was silent inside `ALL CHECKS PASS` (report). Our script does **not** skip: missing required source extracts fail hard; the BP file absence is recorded as a fact but not used.

### 1.2 Derived statement (`PROVED-CONDITIONAL`)

**Lemma 1.1 (complex-B upgrade from printed proof body).** Assume (i) printed RG2 Lemma 1-2 proof lines above, so `V'_k(Y,U,J,·)` and `V_k(Y,U,J,·)` are holomorphic in complex `B` on the ball `{|B(b)|<ε1 g_k^{-1}:b∈Y}` with the bounds `(1.36),(1.43)`, uniformly for `(U,J)` in the complex domain; (ii) `U_A=U_{k+1}(e^{iA})`, `J_A` holomorphic in `A` on `D_{r0}` (`B1`), landing in the complex activity domains after shrinking `r0`; (iii) Smith `B3(b)` holomorphy of `V_U,W_U` in complex `z` on `{|z(b)|<ε1}` with the two bounds. Then:
- `(A,z)↦(V_{U_A}(z),W_{U_A}(z))` is jointly holomorphic on `D_{r0/2}×{|z(b)|<ε1/2}` with uniform bounds, by `A`-holomorphy for fixed `z`, `z`-holomorphy for fixed `A`, local boundedness, and Osgood's lemma (report Lemma O);
- all homogeneous coefficient tensors `W_{A,n}` (`n=1,2` from `B5` localization; `n≤4` from Cauchy in `z`) are holomorphic in `A` with volume-uniform bounds;
- `A↦C_A(i,j)` is holomorphic with exponential kernel bound by Smith Lemma 4.22(O1) (`sec03.tex:2049-2056`), independent of the unproved `(3.132)`.

*Proof.* The only gap between RG2 Lemma 1's displayed space and its proof is the missing `c` on the `B`-factor; the proof body derives analyticity in `B` by contraction/Cauchy on complex `g^c` fields and bounds it on the complex ball, and `B3(b)` supplies the remaining `z`-holomorphy and bounds. Osgood then yields joint holomorphy. Constants are uniform in step/history/torus by the printed absolute bounds. ∎

**Status.** `PROVED-CONDITIONAL` on printed RG2 proof-body reading + printed Smith `B3(b)`; `OPEN` only if a strict audit refuses the missing `c` superscript in the OCR of (1.34). The formerly load-bearing missing secondary file is not required; this upgrades report's "workspace support missing" to "printed proof-body support present in OCR". OCR page-image fidelity is still advisable. No new analytic hypothesis is introduced; no counterexample exists.

---

## 2. Exact 23 pairings, 463 monomials, and the 437 erratum (`PROVED`)

| channel | prefactor in `z₂` | pairings | base factors `k` | `k²` labeled `D₀D_x` terms | channel total | covariances | internal legs |
|---|---:|---:|---:|---:|---:|---:|---:|
| `qC` | `1` | 1 | 2 | 4 | 4 | 1 | 2 |
| `rCC` | `1/24` per matching | 3 | 3 | 9 | 27 | 2 | 4 |
| `aaC` | `1/2` | 1 | 3 | 9 | 9 | 1 | 2 |
| `avCC` | `1/6` | 3 | 4 | 16 | 48 | 2 | 4 |
| `vvCCC` | `1/72` per matching | 15 | 5 | 25 | 375 | 3 | 6 |
| **total** | | **23** | | | **463** | | |

- All 23 pairings are connected hypergraphs on the coefficient tensors: for `W₁²` both factors have odd degree, so every matching has at least one cross covariance edge (`vvCCC`: 9 one-cross + 6 three-cross; `avCC`: 3 one-cross; `aaC`: 1). Hence no vacuum/disconnected pairing contributes to `Π^{(2)}` or `F₂`.
- Exact count: `1·2²+3·3²+1·3²+3·4²+15·5² = 4+27+9+48+375 = 463 ≤ 575 = 23·25 ≤ 1024`.
- **Elaboration of report's `437`:** `1·2²+3·3²+1·2²+3·3²+15·5²=437` wrongly used base-factor count 2 for `aaC` (true 3: `a,a,C`) and 3 for `avCC` (true 4: `a,v,C,C`). Errors `9-4=5` and `48-27=21` sum to 26, and `437+26=463`.
- Unlabeled allocation count is `Σ_channels k² = 4+9+9+16+25=63` (used in report checks).
- Tree-connectedness: every Wick hypergraph has nonempty fluctuation tuple per base factor; the union of spanning trees over base factors is connected and spans `{0,x}∪F`, so `Σ_j τ(B_j∪F_j)≥τ({0,x}∪F)` (the `F=∅` caveat of report is irrelevant because every base factor has degree ≥1). Six internal legs occur only in `vvCCC`; with `δ0>0` this gives polynomial prefactor at most `(1+|x|)^{24}` and `δ₁^{(2)}=δ₀/2` after absorption.

---

## 3. Sharp Cauchy-min extremal and Schwarz-Pick/Blaschke audit (`PROVED`)

**Lemma 3.1 (sharp centered Cauchy-min).** Let `f` be holomorphic on the polydisc `|z_1-z_{1,0}|<2r`, `|z_2-z_{2,0}|<2r` centered at `A=(z_{1,0},z_{2,0})`, and suppose on that polydisc
`|∂_{z_1}f|≤M_1 e^{-δT_1}`, `|∂_{z_2}f|≤M_2 e^{-δT_2}`.
Then at the center,
```
|∂_1∂_2 f(A)| ≤ min(M_1 e^{-δT_1}, M_2 e^{-δT_2})/(2r)
               ≤ (M/(2r)) e^{-δ max(T_1,T_2)} ≤ (M/(2r)) e^{-(δ/2) T_{12}}   (M_1=M_2=M).
```
*Proof.* `g=∂_1f` is holomorphic and bounded by `M_1e^{-δT_1}` on the disc of radius `2r` in `z_2`; Cauchy's coefficient estimate at the center gives `|∂_2g(A)|≤M_1e^{-δT_1}/(2r)`. Symmetry gives the second bound; `T_{12}≤T_1+T_2≤2max(T_1,T_2)` (union of the two trees plus gluing at shared `F`) yields the last inequality. ∎

**Sharpness (`PROVED`).** Let `T_1=T_2=n`, `T_{12}=2n` (e.g. `F={0}`, `b_1=-n e_1`, `b_2=+n e_1` on `Z⁴`). Set `f(A+z)=c z_1z_2` with `c=M e^{-δn}/(2r)`. Then `|∂_{z_1}f|=|c||z_2|≤|c|·2r=Me^{-δn}` and same for `∂_{z_2}f`; `∂_1∂_2f(A)=c=(M/(2r))e^{-δT_{12}/2}`. Equality holds on all `n=1..5` checked. For repeated bond `b_1=b_2`, `f=c z²` with `|c|=M_0/(4r)` gives `|f'|≤M_0` and `f''=2c=M_0/(2r)`.

**Consequences / errata (`PROVED`).**
1. report Lemma 1 prints `(M/r)e^{-(δ/2)T_{12}}`; it is valid but exactly **factor 2 non-sharp** at the center for every tree-sharp configuration. In the application `r=r0/8`, conclusion on `D_{r0/4}` is consistent with centered polydiscs radius `2r=r0/4` inside `D_{r0/2}`; the radius convention `D_{r0/2}` in `(LOC2*)` should still be harmonized to `D_{r0/4}` as in report.
2. Schwarz-Pick on a fixed disc `|w|<R` with evaluation point `|w|≤r=R/2` gives `|g'(w)|≤(M/R)/(1-r²/R²)=2M/(3r)`. This is a valid fixed-domain bound but at the center `w=0` it reduces to `M/R=M/(2r)`, which is strictly sharper and attained by `f=c z_1z_2`. Hence the sharp uniform constant for the centered Cauchy-min application is `M/(2r)`, not `2M/(3r)`; the latter is not an improvement at the point where (L2*) p=2 is evaluated.
3. **Blaschke normalization:** the unique-up-to-phase automorphism of the radius-`R` disc vanishing at real `a` is `B_a(w)=R(w-a)/(R²-aw)` with `|B_a|=1` on `|w|=R` and `B_a'(a)=R/(R²-a²)`. The unscaled `(w-a)/(R²-aw)` has boundary modulus `1/R` and derivative `1/(R²-a²)`; at `R=2r,a=r` the scaled extremal gives `2M_0/(3r)` while the unscaled map gives `M_0/(3r²)` (missing factor `R`). Our script checks both with exact rational complex arithmetic at `w=R(3+4i)/5`.
4. **Moebius sample bug:** `g(w)=M(w-a)/(R-aw)` suggests modulus `M` on `|w|=R` but actually `|g(R)|/M=(R-a)/(R(1-a))>1` for `0<a<R` (e.g. `R=13/10,a=1/2`: `|g|²=1024/169>4=M²`). A Schwarz-Pick test using this normalization fails for a trivial reason; the valid normalized map is `MR(w-a)/(R²-aw)`.
5. **O4AB line 82 pointwise bound:** `|W^{cal}_{A,n}(B)|≤a'N_bε1^{-n}||B||^n` and `||B||≤√(d_G N_b)Ξ` gives `|W_{A,n}|≤C N_b^{1+n/2}Ξ^n` (or keep `||B||`), not `C N_b Ξ^n` with `C` independent of `N_b`. Downstream §4.1 uses the `||B||` form and is correct; only the displayed line-82 simplification is missing `N_b^{n/2}`. On the complex polydisc, homogeneous Cauchy in each variable gives the volume-free linear bound `|W_1(B)|≤a'N_b Ξ/ε1` (no `√D` gain); the `√D` extremal applies only if the bound is on the Euclidean `||z||_2` ball, which is not `B3(b)`'s polydisc.

---

## 4. `N_b^3` expectation vs pointwise extremal (`PROVED`)

Let `D=d_G N_b` be the total number of real fluctuation components (bond × colour). In `(L1*)` (report) on `D_{r0/2}`:
`sup_{i_1}Σ_{i_2…i_m}|t_{i_1…i_m}|≤A0` for `W_{A,1},W_{A,2}` tensors and covariance row sum `G:=sup_iΣ_j|C_{ij}|≤A0`, entrywise `Γ0:=max_{ij}|C_{ij}|≤G`, `A0≥1`. For complex `A`, `E_A` is the algebraic Wick pairing with complex symmetric `C_A`; bounding absolute values channel by channel:

| channel | exact absolute bound | sharp diagonal (`C=GI`) |
|---|---:|---:|
| `qC` | `D A0 Γ0` | `A0 G D` (`q_{ii}=A0`) |
| `rCC` | `3 D A0 Γ0²` | `3 A0 G² D` (`r_{iiii}=A0`) |
| `aaC` | `½ D A0² G` | `½ A0² G D` (`a_i=A0`) |
| `avCC` | `3 D A0² Γ0 G` | `3 A0² G² D` (`a_i=v_{iii}=A0`) |
| `vvCCC` | `(15/2) D A0² G³` | `(15/2) A0² G³ D` (`v_{iii}=A0`) |
| **total `z₂`** | `B_exp = D[A0Γ0+3A0Γ0²+½A0²G+3A0²Γ0G+(15/2)A0²G³]` | diagonal models saturate each channel |

*Proof sketch (`PROVED`).* Expand `z₂=E_A[W₂]+½E_A[W₁²]`; each channel sum is bounded by:
- `qC`: `Σ|q_{ij}||C_{ij}| ≤ Γ0 Σ_i Σ_j|q_{ij}| ≤ D A0 Γ0`;
- `rCC`: three equal matchings, each `Σ|r||C_{ij}||C_{kl}| ≤ Γ0² Σ_i row_i(r) ≤ D A0 Γ0²`, total `3D A0Γ0²`;
- `aaC`: `½Σ|a_i||a_j||C_{ij}| ≤ ½ A0 G Σ_i|a_i| ≤ ½ D A0²G`;
- `avCC`: three equal matchings, `Σ_i|a_i|Σ_j|C_{ij}|Σ_{k,l}|v_{jkl}||C_{kl}| ≤ D A0²Γ0G`, total `3D A0²Γ0G`;
- `vvCCC`: 15 matchings, each `≤D A0²G³` (use row sum of one `v` and three covariances; one-cross and three-cross types checked separately), total `(15/2)DA0²G³`.
Random exact rational Wick evaluations (`D=2,3`, 12 cases) have max ratio `0.0331` to `B_exp`; exact diagonal values reproduce table entries. ∎

**Why O4AB got `N_b³`.** O4AB §4.1 bounded `|W_{A,2}|≤½aε1^{-2}||B||⁴+a'ε1^{-2}N_b||B||²`, `|W_{A,1}|≤½aε1^{-1}||B||³+a'ε1^{-1}N_b||B||`, then used `E||B||^{2p}≤(2p-1)!!(d_G N_b C_C)^p`, yielding `K₂^z N_b³`. This is valid but discards the row-sum structure of the coefficient tensors (`||B||` couples all `D` modes), overcounting by `N_b²` relative to `D`. Numerically at `a=a'=ε1=C_C=1,d_G=3,N_b=10`, `K₂^z N_b³=82125`; with row sums `A0=2,Γ0=G=1`, `2B_exp=3120` (factor 26.3). The diagonal family `v_{iii}=A0,C=GI` shows the new `O(D)` scaling is sharp in `D` (the old `N_b³` cannot be sharp: its ratio to actual is `∝N_b²`).

**Pointwise extremals.** With row sums, `|W₁(B)|≤A0 D(Ξ+Ξ³)` and `|W₂(B)|≤A0 D(Ξ²+Ξ⁴)`. On a Gaussian shell `Ξ²≈DG`:
- coefficient-wise bound ` |W₁|≤A0 Ξ³` gives `|Q₂|≈½A0²(DG)³=½A0²D³G³`, while the sharp expectation is `(15/2)A0²DG³`; ratio `D²/15`.
- row-sum pointwise bound `|W₁|≤A0DΞ³` gives `½A0²D⁵G³`; ratio `D⁴/15`.
Thus pointwise shell bounds scale `D³` or `D⁵` versus the exact expectation `O(D)`; the large gap is genuine polynomial slack, not a constant.

---

## 5. Conditional sharpening of O4a/O4b+ constants (`PROVED-CONDITIONAL`)

**Proposition 5.1 (row-sum sharpened O4 chain).** Assume: `(A1-C)` as in §1 (complex holomorphy and bounds of `C_A,V_U,W_U` on `D_{r0/2}`), `(B1),(B2),(B3)(a),(d),(B5)`, and the row-sum localized coefficient bounds `(L1*)` for `W_{A,1},W_{A,2}` (equivalently `(A)`+Cauchy in `z`). Then, with constants depending only on fixed Balaban/Smith data (`A0,G,Γ0,ε1,a,a',d_G,r0`):

1. `|z₂(A)|≤B_exp(D)` and `|F₂(A)|=|z₂(A)-z₂(0)|≤2B_exp(D)=O(d_G N_b)` uniformly on `D_{r0/2}`.
2. **`Q₄`:** writing `Q₄=∑_{n₁+…+n_k=4,1≤n_i≤4} (1/k!)\prod W_{A,n_i}`, each term has `E|∏|` bounded by `C N_b³`: `W₄` has `L¹` bound `O(N_b³)`; `W₁W₃` has `L²` bounds `O(N_b^{1/2})·O(N_b^{5/2})=O(N_b³)`; `W₂²`, `W₁²W₂`, `W₁⁴` are `O(N_b²)`. Hence `E|Q₄|≤C N_b³` (old `N_b⁶`).
3. **Higher `j≥6`:** write `e^{P₄}=S₆+O(...)`; `Q_j` has at most `k≤6` factors `W_{1..4}` with `∑n_i=j`. Assign `L^p` norm exponents `e₁=1/2` (row-sum `W₁`), `e₂=1` (row-sum `W₂`), `e₃=5/2` (crude `W₃`), `e₄=3` (crude `W₄`), so `E|∏W_{n_i}|≤C N_b^{∑ e_{n_i}}` (Gaussian hypercontractivity for fixed degree ≤6; constants absorbed). Since `e_n≤n`, `E:=∑e_{n_i}≤j`; using `N_b≤g^{-1/8}`, `g^jN_b^E≤g^{j-E/8}≤N_b³g^{(7j-3)/8}=N_b³g⁴g^{(7j-35)/8}` (`j=6` exponent `7/8>0`, increasing with `j`). Summing even `j≥6` gives `O(N_b³g⁴)`. This exponent check holds for all `k≤6` compositions (script max `E-j=-1/2`).
4. **Parity / Lemma 4.13:** on `𝒯={Ξ≤g^{-1/14}}` (or the O4AB cutoff `𝒯₂`), odd terms vanish. The cutoff/tail contributions are bounded by `exp(O(g^{-1/8}) - c g^{-1/7})`, which is smaller than any power `g^M N_b^C` for small `g` because `1/7>1/8`; in particular they are absorbed into `C N_b³g⁴` without using any `N_b` inequality. Thus `Z_T(g,A)=1+g²z₂(A)+O(N_b³g⁴)`. Since `g²|z₂|≤C N_b g²` and `N_b³g⁴/(N_b g²)=N_b²g²≤g^{7/4}`, for small `g`:
   `|Z_T-1|≤C' N_b g²`, `|e_T|≤2C' N_b g²`, and `e_T-g²z₂=O(N_b³g⁴)` because `u²=(N_b g²)²=N_b²g⁴≤N_b³g⁴`. This improves Smith Lemma 4.13 from `N_b³g²` to `N_b g²`.
5. **O4a:** two-constants with `ε=2K_1' N_b g²` gives `Λ=max{1,log(2M_0/ε)}≤C_Λ+2log(1/g)` (since `M_0~N_b`; ratio `~g^{-2}`), hence
   `|Π^{(T)}_{μν}(g;x)-Π^{(T),Z}_{μν}(x)|≤K_2' N_b g² log²(1/g)` (old `N_b³`).
6. **O4b(+):** `F₂` holomorphic, `F₂(0)=0`, `|F₂|≤K_2^F N_b` (old `N_b³`); `|e_T(g,A)-e_T(g,0)-g²F₂(A)|≤K_4' N_b³g⁴` (`a=3`, old `a=6`).
7. **Finite-torus comparison:** `φ_g=F_g-ℓ̃-g²F₂` has `|φ_g|≤5M_0` on `D_{r0/2}`, `|φ_g|≤K_4'N_b³g⁴` on the real square, ratio `≤C N_b^{-2}g^{-4}≤Cg^{-4}`, so `Λ≤C+4log(1/g)` and
   `|Π^{T}_{μν}(g;x)-Π^{T,Z}_{μν}(x)-g²Π^{(T),2}_{μν}(x)|≤C_6 N_b³g⁴ log²(1/g)`.
   Under `(O4c)` and Smith's infinite-volume summation (auxiliary torus `N_b≤C log⁴(1/g)`, moment sum `Σ_{|x|≤R}|x|²≤C R⁶`), the exponent is `4·3+2+6=20`:
   `β^B_{j+1}=b_j+g²c₂+O(g⁴(1+\log(1/g))^{20})` (old exponent 32).

**Status.** All steps are elementary interval/moment algebra from the named inputs; the only reading-dependent ingredients are `(A1-C)` (now printed proof-body, §1) and the row-sum localized bounds `(L1*)` (already named readings of `(B5)`/`(B5')`). The `j≥6` and `Q₄` arguments use Gaussian hypercontractivity for polynomials of fixed degree in `B` (or explicit Wick moment bounds); constants are finite and independent of `N_b`. This is a genuine quantitative sharpening of the conditional chain (downstream targets: Lemma 4.13, O4a error constant, O4b+ remainder exponent `a=3`, finite-torus log exponent `20`), **not** a new estimate for actual 4D Wilson and **not** a closure of `(O4c)`.

---

## 6. Torus split, boundary terms, and O4c/LOC2 constants (`PROVED-CONDITIONAL`)

Let `T_ℓ` be admissible, `|x|∞≤ℓ/4`, and fix one of the 463 differentiated monomials contributing to `Π^{(T_ℓ),2}_{μν}(x)-Π^{(2)}_{μν}(x)`. Split its internal fluctuation index set `F` (`|F|≤6`):

1. **Good (`F⊂B_∞(0,ℓ/4)` closed ball).** All arguments of every base factor (background derivatives at `0,x` in the ball, fluctuation indices in `F`) lie in `B_∞(0,ℓ/4)`. `(L3*)` gives `|∂^p t^{T_ℓ}_F(A)-∂^p t^∞_F(A)|≤A0e^{-κ0ℓ}` for `p=0,1,2`; each factor value is bounded by `A0` (`τ≥0` in `(L2*)`). Telescoping a product of at most 5 factors gives `≤5A0^5e^{-κ0ℓ}` per differentiated monomial. Summing placements (at most `(2⌊ℓ/4⌋+1)^{24}≤ℓ^{24}` for 6 four-dimensional legs; only `vvCCC` reaches 6 legs) and using exact 463 in place of 1024 yields `≤C_gℓ^{24}e^{-κ0ℓ}` with `C_g=463·5·A0^5` times geometric volume constant; any `κ_g<κ0` absorbs `ℓ^{24}` into `C e^{-κ_gℓ}`.
2. **Bad (`F⊄B_∞(0,ℓ/4)`).** Pick `y∈F` outside. On `T_ℓ`, `d_T(0,y)≥ℓ/4` (for integer `ℓ`, `≥⌊ℓ/4⌋+1` when `y` outside closed ball; e.g. `ℓ=8`, ball sup-dist ≤2, outside min l1=3). The connected-tree inequality for the monomial gives `τ_T({0,x}∪F)≥d_T(0,y)≥ℓ/4`, so by torus `(L2*)` the monomial is `≤A0^5e^{-δ0ℓ/4}` (and its infinite-volume version is also exponentially small if `|y|∞>ℓ/4`; on the torus only `T_ℓ` term appears). Summing at most `ℓ^{24}` placements gives `≤C_bℓ^{24}e^{-δ0ℓ/4}`.
3. **Combine.** Set `κ_1=min(κ0,δ0/4)`, `κ_V^{(2)}=κ_1/2=½min(κ0,δ0/4)=min(κ0/2,δ0/8)`; absorb `sup_{ℓ≥ℓ0}ℓ^{24}e^{-κ_1ℓ/2}` into `C_V^{(2)}`. Then
   `|Π^{(T_ℓ),2}_{μν}(x)-Π^{(2)}_{μν}(x)|≤C_V^{(2)}e^{-κ_V^{(2)}ℓ}`, `|x|∞≤ℓ/4`.
   This is the same conclusion as report/`O4C_LOC2` with the bad-set exponent improved from `δ0/8` (inside `½min`) to `δ0/4` and exact constant 463.

**Boundary audit.** Points at distance exactly `ℓ/4` are in the closed good ball; outside means strictly `>ℓ/4`, and the minimum distance is ≥`ℓ/4` (integer ≥`⌊ℓ/4⌋+1`). There is no lost boundary collar. A walk contributing to torus-minus-infinite difference with both endpoints in the ball must wind in some coordinate; its length is `≥ℓ-|Δ|≥ℓ/2` (checked `ℓ=8,12,16,24`). The background perturbation `A` supported on `0,x` stays inside the ball; `(L3*)` applies for all `p≤2`.

**Rate and summability repairs (`PROVED`).** `(B3)(a)` gives `Σ_{X∋□}e^{-κ'd(X)}≤c_Σ` only for `κ'≥κ/2`; activities have rate `κ_B=(1-2δ)κ`. For `δ<¼` write `e^{-κ_Bd}=e^{-(κ/2)d}e^{-δ_pre d}` with `δ_pre=κ_B-κ/2=(½-2δ)κ>0`. Then p=0 `(L2*)` rate is `δ_pre`; p=1 rate `δ_1=min(δ_pre,δ_H)`; p=2 Cauchy-min halves to `δ0=δ_1/2` (or `δ_pre/2` for repeated bond). At `δ=1/20`: `δ_pre=2κ/5`, `δ_1=min(2κ/5,δ_H)`, final `δ0=κ/5` if `δ_H≥2κ/5`. This makes the κ-split of report rigorous with no new hypothesis.

**Constants table (`table_o4c_constants.csv`)** includes: exact 463 monomials; good constant `463·5A0^5` vs `1024·5A0^5` (factor 2.21); `M/(2r)` vs `M/r`; `B_exp`; `S₁(1/2)=81`, `M₂(1/2)=1296`; attachment sum `(1+2/(e-1))^4=21.927626626806`; `sup_{ℓ≥0}ℓ^{24}e^{-ℓ/2}=(48/e)^{24}` finite; `κ_V=min(κ0/2,δ0/8)`; finite-torus exponent 20.

---

## 7. Residual ledger and consumer chain (no closure)

| Item | Status | Exact residual / comment |
|---|---|---|
| Printed-vs-derived complex-B `(A1-C)` | `PROVED-CONDITIONAL` on printed RG2 proof body + Smith `B3(b)`; `OPEN` only if strict print refuses missing `c` superscript in (1.34) | Secondary `BP_RG2_COMPLEX_B.md` absent but **not load-bearing**; OCR page-image audit advisable; no counterexample. |
| `(W)` covariance walk expansion on complex `D_{r0/2}` | `PROVED-CONDITIONAL` reading of `(B2)`+Smith Lemma 4.11 proof; not `(3.132)` | no counterexample; `(3.132)` literal unproved and unused. |
| `(H)` complex-uniform first lift variation | `PROVED-CONDITIONAL` reading of `B1,B2` + quoted Bal85c Thm 3.12/(3.133); or replace by `(OP)`+implicit variation (report) | line-level audit; no counterexample. |
| `(A)` history-uniform localized activities (newer `(B5')`/Lemma 5.19) | `PROVED-CONDITIONAL`; printed `B5` lacks added-family clause | exact print-only reading point; report §3.2, report R4. |
| `(TL)` torus locality of complex lifts/minimizers/derivatives | `PROVED-CONDITIONAL`; full nonlinear `(TL0)` reading or derived from `(OP)` | no counterexample; boundary audit §6. |
| `(LOC2*)` from `(W),(H),(A),(TL)` | `PROVED-CONDITIONAL` | rate/radius bookkeeping repaired (κ split, `D_{r0/4}`, sharp constant `M/(2r)`); logic unchanged. |
| `(O4c)` exponential decay / finite second moment / torus comparison | `PROVED-CONDITIONAL` on `(LOC2*)`; literal printed-only `OPEN` | 463 monomials, tree localization, sharp Cauchy-min, torus split with exact boundary terms; no 4D counterexample. |
| Row-sum sharpened `O4a`/`O4b+` (`a=3`, exponent 20) | `PROVED-CONDITIONAL` on §1 + `(L1*)` row sums + printed `B3(b)` | quantitative only; no new input; exact check `PASS=136 FAIL=0`. |
| `c₂^∞=B_L=17/(3π⁴)log L`; `c₂^∞≤B_L` | `OPEN` for actual 4D Wilson | additivity fixes only log shape; determinant cascade / matching constant not evaluated; Gaussian-class counterexample to implication from `(O4a-c)` stands. |
| History independence / `B_eff≤B_L` / `(LIN)/(A-RG)` contraction | `OPEN` for actual Wilson; conditional theorem on contracting tail or `(LIN)`; `COUNTEREXAMPLE` in abstract analytic classes | finite jets at `R=0` do not decide sign (an earlier working report, an earlier working report); actual `R_G,M_0` uncomputed. |
| Smith `E`/Hyp. 10.16, `H1`, v4 `(P)`, `(CB0)/(CB1)`, `(I1),(I2)` | `OPEN` | untouched; no path to `E` closes without `(P)` or `(CB0)/(CB1)`. |
| 4D SU(2) Yang-Mills mass gap / a candidate result | `OPEN` | no unconditional theorem; `(O4c)` alone not mass gap. |

**What this report moves downstream.** It gives the exact constant budget and boundary-term audit behind `(LOC2*)⇒(O4c)`, retires three printed bookkeeping errors, and sharpens the conditional `O4a/O4b+` constants (`N_b³→N_b`, remainder `a=6→3`, finite-torus exponent `32→20`) for any downstream pinning/consumer estimate using these steps. It does **not** change the logical dependency chain or close any open input.

---

## 8. Reproducibility and limits

Run from `[redacted]/yang-mills/the working archive`:
```sh
python3 w37_251_checks.py
```
Pure Python 3 stdlib; reads only `rg2.txt`, `sec03.tex` (required; missing fails), checks `BP_RG2` absence as a recorded fact; writes `w37_251_checks_output.txt` and the eight CSV tables. Expected output: `SUMMARY PASS=136 FAIL=0`.
Covered checks: (S0) 24 source/hygiene checks; (S1) 16 exact Wick/tree/count checks; (S2) 18 Cauchy-min/Blaschke/Schwarz-Pick/O4AB pointwise checks; (S3) 38 exact rational Wick random/diagonal/scaling checks; (S4) 33 exponent/rate/kappa/torus-boundary checks; (S5) 7 moment/constant checks.

**Limits.** All source checks are OCR/text-extract level, not human page-image audits; Smith's paper is unrefereed; `BP_RG2` is absent (we argue it is not needed from printed proof lines). No proof of `(LOC2*)`, `(O4c)`, `(A1-C)` unconditionally from literal printed Theorem 4.1 statements alone, no proof of `c₂^∞=B_L`, history independence, `B_eff≤B_L`, `H1`, v4 `(P)`, Smith `E`, or any 4D Yang-Mills mass gap. The sharp Wick/Cauchy-min/pointwise checks are finite exact algebra/combinatorics, not lattice or continuum evidence. No external result is reused as a Yang-Mills proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
