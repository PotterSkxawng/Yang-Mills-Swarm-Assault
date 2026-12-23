# report - E1 Exploit-Recent: Opening 28 (O4c/LOC2, complex-B holomorphy, 23-pairing exact bounds)

**Slot:** report (E1 Exploit-Recent, Opening 28)
**Date:** 2026-12-23

**Labels (strict):** `QUOTE` = verbatim/OCR-preserved primary text with locator; `PROVED` = complete elementary algebra/combinatorics/Cauchy argument given here; `PROVED-CONDITIONAL` = proved from explicitly named printed/read inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite arithmetic check only; `COUNTEREXAMPLE` = explicit construction in a stated model/abstract class (never actual 4D Wilson unless said); `OPEN`; `RED FLAG`.

**Scope warning.** Nothing here proves or disproves actual 4D SU(2) Yang-Mills existence, a mass gap, an unconditional `(O4c)`, `c_2^∞=B_L`, or history independence. The Wilson-side results are conditional on the named printed Balaban/Smith inputs and readings `(W),(H),(A),(TL)` (and `(B5')`/newer Lemma 5.19). All finite-dimensional/Fraction computations are checks of the stated algebra, not gauge-theory evidence.

---

## 0. Verdict at a glance

1. **Printed RG2 already carries complex-`B` holomorphy; the missing secondary note is no longer load-bearing (`PROVED-CONDITIONAL`, OCR-level).** The proof body of Balaban RG2 Lemmas 1-2 explicitly treats complex parameters `s(Y_0)` and complex `B` with `g_k|B|<ε_1`, and all `(U,J)` bounds uniformly on the complexified configuration space. Thus the joint holomorphy in `(U,J,B)` and bound (1.36) printed in Lemma 1/2 directly yield `(A1-C)` (`V_U,W_U` jointly holomorphic in `(A,z)` with uniform bounds; `C_A` from Smith Lemma 4.22(O1)) without the unavailable `BP_RG2_COMPLEX_B.md`. Printed Lemma 2 gives `V_k''` the bound (1.36) with the printed constant `C_1`; the secondary note's `2C_1` is conservative and unnecessary (we keep factor 2 only as a harmless safety margin). Residual: OCR legibility of displayed (1.36)/(1.43), no page-image audit, and the derived `B3(b)` packaging. See §1.
2. **Sharp Cauchy-min extremal (`PROVED`).** For `f` holomorphic on the bidisc of radius `R=2r` with single-derivative caps `|∂_{A(b_j)}f|≤M_j=M e^{-δT({b_j}∪F)}` (`F≠∅`):
   - at the origin, `|∂_{A(b_1)}∂_{A(b_2)}f(0)| ≤ min(M_1,M_2)/R = M e^{-δ max(T_1,T_2)}/(2r) ≤ M e^{-(δ/2)T_{12}}/(2r)`;
   - on `D_r=D_{R/2}`, Schwarz-Pick improves the an earlier working report uniform constant from `M/r` to `2M/(3r)`.
   Both `1/R` (origin) and the exponent halving `δ/2` are attained by `F={0}`, `b_1=(-n,0,0,0)`, `b_2=(n,0,0,0)`, `f(A)=cA_1A_2`, `c=M e^{-δn}/R`. The an earlier working report statement `(M/r)e^{-(δ/2)T_{12}}` therefore has factor 2 slack at the origin (factor 2/3 uniform on `D_r`), and its radius bookkeeping is corrected: holomorphy on `D_{R}` yields the `p=2` conclusion on `D_{R/2}`. The exact uniform sharp constant on `D_{R/2}` is `OPEN` in `[1/R,4/(3R)]`. See §2.
3. **Exact expectation scaling: `N_b^3` is an artifact of pointwise extremal estimates; the row-sum Gaussian expectation is `O(N_b)` and sharp (`PROVED`; sharpness `COUNTEREXAMPLE` in the abstract coefficient class).** Under `(L1*)` row-sum bounds and holomorphy, exact Wick contraction gives, with `D=d_G N_b` fluctuation coordinates (colour absorbed; WLOG `1≤Γ_0≤A_0`),
   `|z_2(A)| ≤ K_exp D`, `K_exp = A_0Γ_0+3A_0Γ_0^2+A_0^3+3A_0^3Γ_0+(15/2)A_0^3Γ_0^2 ≤ (31/2)A_0^3Γ_0^2`,
   hence `|F_2(A)|≤31A_0^3Γ_0^2 D` on the complex bidisc, replacing the `O(N_b^3)` bound used in `O4AB_PROOF`/`O4B_LEMMA`. The exponent of `N_b` is sharp: diagonal `v_{iii}=χ(A)A_0`, `C=Γ_0 I` gives `z_2=(15/2)A_0^2Γ_0^3D·χ(A)^2` and `|F_2|≥(135/32)A_0^2Γ_0^3D` at `χ=5/4`. Yet the pointwise extremal of `Q_2=½W_1^2` on the typical Gaussian shell `||B||^2=DΓ_0` is `½A_0^2(DΓ_0)^3`; the ratio pointwise/expectation is exactly `D^2/15`. This resolves the `N_b^3` expectation-versus-pointwise-extremal discrepancy and sharpens the `(O4b+)` bidisc constant; it does **not** by itself lower the remainder exponent `M=32`, because the crude `g^4` remainder still carries `N_b^6` (see §3 and §6).
4. **Exact `23` pairings / `463` differentiated monomials; erratum in an earlier working report's `437` (`PROVED`).** The five channels have pairings `1,3,1,3,15` (total `23`) and base factors `2,3,3,4,5`; the exact number of ordered product-rule terms for `D_0D_x` is `1·2^2+3·3^2+1·3^2+3·4^2+15·5^2=463`. an earlier working report's `437` uses base factors `2,3,2,3,5`, undercounting `aaC` (`3`, not `2`: terms `9` not `4`) and `avCC` (`4`, not `3`: terms `48` not `27`); difference `5+21=26`. an earlier working report/an earlier working report had `463` correctly. See §4.
5. **Torus split / boundary terms: two repairs, conclusion intact (`PROVED` repairs; `(O4c)` still `PROVED-CONDITIONAL` on `(W),(H),(A),(TL)`).** An outside point `y∉B_∞(0,ℓ/4)` need not be at distance `≥ℓ/4` from the ball (`x=249`, `y=250` on `L=1000` has distance `1`), but `T({0,x}∪F)≥dist_T(0,y)≥ℓ/4` because the tree contains `0`; thus the outside-ball estimate stands. We give an explicit attachment bound: outside contribution `≤6e^{-δ_0ℓ/4}(C_δ(1+|x|+ℓ))^5`, absorbed into `C_out e^{-δ_0ℓ/8}`; good-ball contribution `≤(1+ℓ)^{24}e^{-κ_0ℓ}`. The rate repair `δ_0=(1/2-2δ)κ>0` (`δ<1/4`) for report's summability step and the radius/constant corrections above are verified. `c_2^∞=B_L`, history independence, `R_G,M_0`, `(P)`, `E`, and the mass gap remain `OPEN`. See §5-§6.
6. **External comparators integrated (from verified report survey, snapshot 2026-12-23 04:20Z).** The an external public claim October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; 9,477 Lean files) states Wightman QFT from the Wilson lattice for compact simple `G`, but explicitly **no unique infinite-volume limit and no mass gap**; Armstrong's informalization (8 parts/32 units/989 statements, 278 pp) is a map/statement-fidelity resource explicitly not claiming uniqueness/clustering/a gap; humanise PR #339 (`hairer/humanise-yang-mills`, CC-BY-4.0) proves the public `JointExistence` from a scalar generalized free field (free-field control, standard axioms; not YM-specific); Cohen's one-phase equivalences (~130 lemmas in 8 files) sit inside the an external public claim hierarchy and do not settle uniqueness. None supplies complex-`B` holomorphy, `(LOC2*)`, a 4D weak-coupling estimate, or a gap. See §7 and credit lines.

---

## 1. Printed vs derived complex-`B` holomorphy (`(A1-C)`)

### 1.1 Primary-text locators (OCR extract `the working archive`)

`checks.py` §1 locates these exact line numbers and assertions (table `table_rg2_quotes.csv`):

| Tag | RG2 line | OCR snippet (whitespace-normalised) |
|---|---:|---|
| complex `s(Y_0)` | 88 | "the parameters s(Y 0) are complex valued and satisfy the bound" |
| analytic in `s` | 98 | "H(s(Y 0))X is an analytic function of the variables s(Y 0) on the domain" |
| analytic in `(U,J)` on domain | 127 | "all the considered functions and operators are analytic functions of the configurations U, J" |
| analytic in `(s,B)` | 132 | "H_k(s(Y 0),B') is a n analytic function oϊs(Y 0)\B, for ... gk\B\<ε 1" |
| Lemma 1 product domain | 184 | "defined and analytic on the space ... ×{B: |B|<ε1 gk^{-1} on Y}" |
| Lemma 1 absolute constants | 190 | "There exist absolute constants C 1,C 2,q" |
| bound (1.36) | 190 | "C 1 M q e x p C 2 κ 1 e x p ( -(l-2δ)κd t(y)) (1.36)" |
| Lemma 2 `V_k''` obeys (1.36) | 223 | "and the function V k''(Y,B) satisfies the bound (1.36)" |
| Lemma 2 `G^c` gauge | 226 | "Gc-valued transformations u in a sufficiently small neighborhood" |
| Section 2 complex measure | 322 | "We consider it as an analytic function of (U, J) ... and of the complex parameters σ(Z), τ ... the second measure is complex" |

an earlier working report flagged that the printed Lemma 1/2 statement's `B`-factor `{B: |B|<ε_1 g_k^{-1}}` carries no explicit `c` superscript while the `(U,J)` space does. Our audit shows this is **not** a gap: the proof body itself defines `H_k(s(Y_0),B')` for complex `s`, complex `B` with `g_k|B|<ε_1` (lines 88-132), bounds it by absolute constants independent of `(s,B)` in that complex domain (1.21), applies Cauchy's formula on complex circles, and states joint analyticity on the complex product domain. The bound uses only `g_k|B|<ε_1`; no `Re B` restriction appears. Section 2 additionally treats complex `σ,τ` and a complex Gaussian measure (line 322), consistent with the complex-`B` extension.

### 1.2 Derivation of `(A1-C)` from printed RG2 + Smith Lemma 4.22(O1)

Assume (as in an earlier working report §2) `r_0` shrunk so `U_A∈𝔅` and `(U_A,J_A)` lie in the complex source spaces of RG2. Then:

1. **Covariance:** `A↦C_A` is holomorphic on `D_{r_0/2}` and obeys `|(C_A)_{jk}|≤C_{co}e^{-κ_A|r(j)-r(k)|}` by Smith Lemma 4.22(O1) (uses printed B1/B2/B5; no `(3.132)`). Hence `|C_A(j,k)|≤Γ_0:=C_{co}` and row sum `≤C_{co}S_4(κ_A)`.
2. **Fluctuation functions:** Substitute `(U,J)=(U_A,J_A)` into printed RG2 Lemma 1 (`V'_k`) and Lemma 2 (`V_k=½⟨QB,B⟩+V_k''`, `Q` satisfying (1.43)). Both `V'_k` and `V_k''` are holomorphic in `(U,J,B)` on the complex product domain `𝔘^c_{k+1}(Y,(1+β)α_0,(1+β)α_1,α_0)×{|B|<ε_1g_k^{-1}}`, with absolute constants `C_1,C_2,q` in (1.36). In particular printed Lemma 2 gives `V_k''` the same bound (1.36) with constant `C_1`; the secondary note's `2C_1` is not required. Summing the localized terms over `Y∋b`, setting `z=g_kB`, gives `V_U(z),W_U(z)` holomorphic in `(A,z)` on `D_{r_0}×{|z(b)|<ε_1}`, independent of `g_k`, real for real arguments, with `|V_U(z)|≤½a‖z‖^2`, `|W_U(z)|≤a'N_b` for uniform `a'` (conservatively take `a'←2a'` if the quadratic-form and (1.36) pieces are summed separately, matching an earlier working report). `W_U(0)=0` and `V_U` starts at degree `≥3` follow from printed `B3(b)` plus `W→0` at `g→0`, as in an earlier working report §2.2.
3. **Conclusion:** `(A1-C)` of `O4AB_PROOF` holds as a **`PROVED-CONDITIONAL` reading of printed RG2 Lemmas 1-2** (plus Smith Lemma 4.22(O1), `B3(b)` packaging). The missing secondary reconstruction `BP_RG2_COMPLEX_B.md` (absent per an earlier working report) is no longer needed for workspace reproducibility; an earlier working report's `SKIP missing BP_RG2` can be replaced by direct RG2 OCR checks. Residual caveats: OCR displays of (1.36)/(1.43) are garbled, no human page-image audit, and the `B3(b)` packaging is still a derived reading. No counterexample to `(A1-C)` was found.

---

## 2. Sharp Cauchy-min extremal and corrected radius bookkeeping

### 2.1 Lemma (`PROVED`)

Let `F≠∅` be a fixed fluctuation-index tuple and `b_1,b_2` background bonds (possibly equal). Let `R>0`, `M_j=M e^{-δT({b_j}∪F)}`, and suppose `f(A)` is holomorphic on the bidisc `D_R={|A(b)|<R for b∈{b_1,b_2}}` (other background variables fixed) with
`|∂_{A(b_j)}f(A)|≤M_j` for all `A∈D_R`, `j=1,2`.
Then:
- **(origin)** `|∂_{A(b_1)}∂_{A(b_2)}f(0)| ≤ min(M_1,M_2)/R`.
- **(uniform on `D_{R/2}`)** For every `A∈D_{R/2}`, `|∂_{A(b_1)}∂_{A(b_2)}f(A)| ≤ 4 min(M_1,M_2)/(3R) = 2 min(M_1,M_2)/(3r)` with `r=R/2`.
- Using `T_{12}:=T({b_1,b_2}∪F) ≤ T({b_1}∪F)+T({b_2}∪F) ≤ 2max(T_1,T_2)` (requires `F≠∅`; union of two trees meeting at `F`),
  `min(M_1,M_2)=M e^{-δ max(T_1,T_2)} ≤ M e^{-(δ/2)T_{12}}`.

**Proof.** Put `g_1(w)=∂_{A(b_1)}f(A_1,w)`. For fixed `A_1∈D_R`, `g_1` is holomorphic on `|w|<R` and `|g_1|≤M_1`. Cauchy's estimate at `0` gives `|g_1'(0)|≤M_1/R`; interchanging `1,2` gives `min(M_1,M_2)/R`. For `|w|≤R/2`, Schwarz-Pick for a bounded analytic function of disk radius `R` gives `|g_1'(w)|≤(M_1/R)(1-|g_1/M_1|^2)/(1-|w/R|^2)≤M_1R/(R^2-|w|^2)≤4M_1/(3R)`; take the min over exchanges. ∎

### 2.2 Sharpness and comparison with an earlier working report (`PROVED`; extremal explicit)

Take `F={(0,0,0,0)}`, `b_1=(-n,0,0,0)`, `b_2=(n,0,0,0)` on the lattice: `T_1=T_2=n`, `T_{12}=2n=2max(T_1,T_2)`. Set `f(A_1,A_2)=cA_1A_2` with `c=M e^{-δn}/R`. Then on `D_R`, `|∂_1f|=c|A_2|≤cR=M e^{-δn}=M_1` (same for `∂_2`), and `|∂_1∂_2f(0)|=c=M_1/R=M e^{-δn}/R = M e^{-(δ/2)T_{12}}/R`. Thus both the constant `1/R` at the origin and the exponent halving `δ/2` are sharp. `checks.py` §3 verifies the collinear Steiner values `T_1=T_2=n`, `T_{12}=2n` for `n=1..5`, the extremal caps, and Moebius samples for the `4M/(3R)` Schwarz-Pick bound (table `table_cauchy_min.csv`).

Comparison with an earlier working report Lemma 1 (`|∂₁∂₂f(A)|≤(M/r)e^{-(δ/2)T_{12}}` on `|A|<r` with holomorphy on `|A|<2r`, `R=2r`):
- at `A=0`, an earlier working report has `M/r=2M/R`, i.e. factor `2` larger than the sharp `M/R`;
- uniformly on `D_r=D_{R/2}`, our Schwarz-Pick bound `2M/(3r)=4M/(3R)` improves `M/r` by factor `2/3`;
- **domain bookkeeping:** holomorphy on `D_{r_0/2}` (`R=r_0/2`) gives the `p=2` conclusion on `D_{R/2}=D_{r_0/4}`, with `1/R=2/r_0` at the origin and `4/(3R)=8/(3r_0)` uniform. an earlier working report §4.4 chooses `r=r_0/8` while claiming `D_{r_0/4}`; the consistent choice is `R=r_0/2`, `r=r_0/4` (its printed `D_{r_0/2}` should read `D_{r_0/4}` throughout). This is bookkeeping only for `(O4c)` (any positive radius suffices) but is now exact. The exact uniform sharp constant on `D_{R/2}` is `OPEN` in `[1/R,4/(3R)]`.

**Why complex holomorphy is load-bearing (credit report).** The real-analytic family `f_ε(x)=√(ε²+x²)-ε` obeys `|f_ε'|<1` uniformly on `R` while `f_ε''(0)=1/ε→∞`; real analyticity plus single-derivative bounds cannot replace `(A1-C)` in the Cauchy-min step. This is why §1's printed-complex-`B` audit matters.

---

## 3. Expectation vs pointwise extremal: sharp `O(N_b)` bound for `z_2(A)`

### 3.1 Theorem (`PROVED`, under `(L1*)` row sums + holomorphy)

Let `D=d_G N_b` be the number of fluctuation coordinates (bonds×colour; colour may be absorbed in `A_0`, then `D=N_b`). Write as in `O4C_LOC2`/an earlier working report
`W_{A,1}=a_iB_i+v_{ijk}B_iB_jB_k`, `W_{A,2}=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l`,
with `z_2(A)=E_A[W_{A,2}+½W_{A,1}²]`, `F_2(A)=z_2(A)-z_2(0)`. Assume on the complex domain `D_{r_0/2}` (or its `p=2` subdomain `D_{r_0/4}`):
- `|a_i|≤A_0`, `sup_i∑_j|q_{ij}|≤A_0`, `sup_i∑_{j,k}|v_{ijk}|≤A_0`, `sup_i∑_{j,k,l}|r_{ijkl}|≤A_0`, `sup_i∑_j|C_{ij}|≤A_0`;
- `|C_{ij}|≤Γ_0`, and WLOG `1≤Γ_0≤A_0` (otherwise replace `A_0←max(A_0,Γ_0)`).

Then for every complex `A` in that domain,
`|z_2(A)| ≤ K_exp D`, where the exact channel bound is
`K_exp = A_0Γ_0 + 3A_0Γ_0^2 + A_0^3 + 3A_0^3Γ_0 + (15/2)A_0^3Γ_0^2 ≤ (31/2)A_0^3Γ_0^2` for `A_0,Γ_0≥1`
(from `qC: A_0Γ_0`, `rCC: 3A_0Γ_0^2`, `aaC: A_0^3`, `avCC: 3A_0^3Γ_0`, `vvCCC: (15/2)A_0^3Γ_0^2`).
Consequently `|F_2(A)|≤31A_0^3Γ_0^2 D` on the complex bidisc.

**Proof (channel-by-channel Wick contraction with absolute values).**
1. `E[q_{ij}B_iB_j]=q_{ij}C_{ij}`: `∑_{ij}|q_{ij}||C_{ij}|≤Γ_0∑_i∑_j|q_{ij}|≤A_0Γ_0D`.
2. `E[r_{ijkl}B_iB_jB_kB_l]=r_{ijkl}(C_{ij}C_{kl}+C_{ik}C_{jl}+C_{il}C_{jk})`: for each pairing fix `i`, use `∑_{j,k,l}|r_{ijkl}|≤A_0` and `|C|≤Γ_0`, sum `i`: `≤A_0Γ_0^2D`; three pairings.
3. `½E[(a_iB_i)^2]=½a_ia_jC_{ij}`: `∑_{ij}|a_i||a_j||C_{ij}|≤∑_i|a_i|(∑_j|C_{ij}|)A_0≤A_0^3D` using `|a_j|≤A_0` and the covariance row sum (same bound via symmetry if indexed in the other order).
4. `E[(a_iB_i)(v_{jkl}B_jB_kB_l)]=a_iv_{jkl}(C_{ij}C_{kl}+C_{ik}C_{jl}+C_{il}C_{jk})`: for each pairing, fix `i` and sum over `j,k,l`; using row sums of `v` and `|C|≤Γ_0`, `∑_{j,k,l}|v_{jkl}||C_{\cdot\cdot}||C_{\cdot\cdot}|≤Γ_0A_0^2`; multiply by `|a_i|≤A_0`, sum `i` → `A_0^3Γ_0D`; three pairings.
5. `½E[(v_{ijk}B_iB_jB_k)(v_{lmn}B_lB_mB_n)]`: `15` pairings; each contraction is bounded by `∑|v_{ijk}||v_{lmn}||C_{il}||C_{jm}||C_{kn}|` with indices permuted; fix `i,j,k`, use `|C|≤Γ_0` twice and row sums of `v` and `C`: `≤(Γ_0^2A_0^2)`; sum over `i,j,k`: `∑_{ijk}|v_{ijk}|≤A_0D`; total `(15/2)A_0^3Γ_0^2D`. ∎

`checks.py` §4 verifies the simplified constant, 24 exact `Fraction` random tensor/covariance instances (`D=2,3`; max ratio `|z_2|/bound=0.337`), and diagonal instances `D=2,3,5,8`.

### 3.2 Sharpness in `D` and pointwise extremal (`PROVED` sharpness in abstract row-sum class; not 4D Wilson)

Take `C=Γ_0 I_D`, `W_{A,1}(B)=χ(A)A_0∑_{i=1}^D B_i^3`, `W_{A,2}=0`, all other tensors zero (row sums of `v` equal `A_0`; `χ(A)=1+cA_1` with `c=r_0^{-1}` and `|A|≤r_0/2` gives `|χ|≤2` on the bidisc). Exact Gaussian Wick contraction gives
`z_2(A)=½χ(A)^2A_0^2∑_iE[B_i^6]=(15/2)χ(A)^2A_0^2Γ_0^3D`,
since `E[B_i^6]=15Γ_0^3` and cross terms vanish for diagonal `C`. At `A_1=R/2=r_0/4`, `χ=5/4`, so
`|F_2(A)|=(15/2)A_0^2Γ_0^3D(χ^2-1)=(135/32)A_0^2Γ_0^3D`.
Thus `D`-linear growth is attained, so no `D^0` bound holds in the row-sum holomorphic class; our `O(D)` bound is sharp in the exponent of `N_b`. (With localization `(LOC2*_∞)`, an earlier working report further obtains an `O(1)` anchored difference `F_2(A)-F_2(0)` and an `N_b`-free `g^4` remainder; our theorem needs only `(L1*)` for `z_2` and keeps the unlocalized expectation exact.)

**Pointwise extremal versus expectation.** For the same diagonal model,
`Q_2(A,B)=½W_{A,1}(B)^2=½χ^2A_0^2(∑_iB_i^3)^2`.
On the typical Gaussian shell `‖B‖_2^2=∑|B_i|^2=DΓ_0`, take `|B_1|=√(DΓ_0)` and all other `B_i=0`: `|Q_2|=½|χ|^2A_0^2(DΓ_0)^3`. At `A=0` (`χ=1`), the exact expectation is `E|Q_2|=(15/2)A_0^2Γ_0^3D`, so
`(pointwise shell extremal)/(expectation) = ½(DΓ_0)^3 / ((15/2)Γ_0^3D)=D^2/15`.
The pointwise extremal concentrates all norm on one mode (where the Gaussian sixth moment is `O(1)`), while the expectation sums over `D` modes, each contributing `O(1)`: hence `O(D)`, not `O(D^3)`. The crude `O(N_b^3)` bound in an earlier working report/an earlier working report came from the global Cauchy bound `|W_{A,1}|≤C(‖B‖^3+N_b‖B‖)` together with `E‖B‖^6≤15(DΓ_0)^3`, which is a pointwise/typical-shell extremal estimate, not the exact row-sum Wick contraction.

**Consequence for `(O4b+)`.** In `O4AB_PROOF` §4.1/§4.4, `|F_2(A)|≤K_2^FN_b^3` on `D_{r_0/2}` can be replaced by `|F_2(A)|≤31A_0^3Γ_0^2D=31d_GA_0^3Γ_0^2N_b`; the bidisc constant improves from `N_b^3` to `N_b` with explicit constant. The condition `g^2|F_2|≤M_0` in §4.4 improves from `g^2N_b^3≲N_b` to `g^2N_b≲N_b`, i.e. `g≲1`. However the crude `g^4` remainder in §4.4 is still bounded by `C N_b^6g^4`, so `Λ=log(M_*/\epsilon)` and the final exponent `M=32` are unchanged by this improvement alone. Combining with an earlier working report's localized `a=0` remainder (conditional on `(LOC2*_∞)`) gives `M=8`; our theorem supplies the independent, fully row-sum-based check of the `F_2` part.

---

## 4. Exact 23 pairings and 463 differentiated monomials; erratum `437`

### 4.1 Enumeration (`PROVED`; `checks.py` §2, tables `table_wick_counts.csv`, `table_437_vs_463.csv`)

With `W_1=a_iB_i+v_{ijk}B_iB_jB_k`, `W_2=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l` and `z_2=E_A[W_2+½W_1²]`:

| channel | perfect matchings pairings | tensor vertices | covariance edges | base factors `s` | ordered `D_0D_x` terms `s²·pairings` | internal slots |
|---|---:|---:|---:|---:|---:|---:|
| `qC` | 1 | 1 (`q`) | 1 | 2 | `1·4=4` | 2 |
| `rCC` | 3 | 1 (`r`) | 2 | 3 | `3·9=27` | 4 |
| `aaC` | 1 | 2 (`a,a`) | 1 | 3 | `1·9=9` | 2 |
| `avCC` | 3 | 2 (`a,v`) | 2 | 4 | `3·16=48` | 4 |
| `vvCCC` | 15 | 2 (`v,v`) | 3 | 5 | `15·25=375` | 6 |
| **total** | **23** | | | max 5 | **463** | max 6 |

Every pairing hypergraph is connected: for `W_2` the single tensor hyperedge contains all fluctuation indices; in `W_1²` both tensor vertices have odd degree (`1` or `3`), so every perfect matching contains at least one cross covariance edge joining them. For `vvCCC` the 15 matchings split into 9 with one cross edge and 6 with three cross edges (verified by brute-force matching enumeration). `463 ≤ 575 = 23·25 ≤ 1024`.

### 4.2 Erratum to an earlier working report's `437`

an earlier working report §3 line 99 prints `1·2²+3·3²+1·2²+3·3²+15·5²=437`. The arithmetic `437` is right for the displayed formula, but the formula uses base-factor counts `(2,3,2,3,5)` instead of `(2,3,3,4,5)`: `aaC` has `3` base factors (`a,a,C`; `9` terms, not `4`) and `avCC` has `4` (`a,v,C,C`; `48` terms, not `27`). Difference `5+21=26`, so the correct labeled product-rule count is `463` (an earlier working report/an earlier working report). If one instead identifies monomials under permutations of identical factors, the resulting number is a different quantity and is not `437` either; no downstream an earlier working report result depends on `437` (its `23` count, connectivity, and `g^4` enumeration are unaffected). Label: `PROVED` arithmetic erratum.

---

## 5. Torus split, boundary terms, constants (`PROVED` repairs; `(O4c)` conditional)

### 5.1 What survives and what is repaired in an earlier working report §5.3

Let `T_ℓ` be admissible, `|x|_∞≤ℓ/4`, and split the internal fluctuation tuple `F` (`|F|≤6`) according to whether all indices lie in `B_∞(0,ℓ/4)`.

1. **Good (`F⊂B_∞(0,ℓ/4)`).** All factor arguments are in the ball; `(L3*)` gives per-factor telescoping `5A_0^5e^{-κ_0ℓ}`; at most `(1+ℓ)^{24}` position tuples (`6` indices, `ℓ^4` positions each); good contribution `≤C_g(1+ℓ)^{24}e^{-κ_0ℓ}`. `(1+ℓ)^{24}e^{-κ_0ℓ/2}` is bounded; its maximum occurs near `ℓ=48/κ_0` (`checks.py` §5 verifies `sup_{ℓ>0}ℓ^{24}e^{-κℓ}=(24/(κe))^{24}` and the numerical argmax for `κ=0.5` is `48`).
2. **Bad (`F⊄B_∞(0,ℓ/4)`).** an earlier working report's phrase "outside fluctuation bond at distance at least `ℓ/4` from the ball" is **false** as stated: on the continuous torus `L=1000`, `x=(249,0,0,0)` lies in the strict ball `|·|_∞<250`, `y=(250,0,0,0)` is outside, and `dist(y,B)=1≪250`. The conclusion used in the proof is nevertheless true for a simpler reason: every spanning tree contains `0`, and torus distance from `0` of any point outside `B_∞(0,ℓ/4)` is at least `ℓ/4` (integer torus `L=8`: min outside `l_1` distance is `3>2=L/4`, checked by exhaustive enumeration), so `T_T({0,x}∪F)≥dist_T(0,y)≥ℓ/4`. Using the attachment estimate `∑_{y∈Tℓ}e^{-δ_0dist(y,T)}≤|T|C_δ` with `C_δ=((1+e^{-δ})/(1-e^{-δ}))^4` (`21.927626626806` at `δ=1`, verified), summing the five remaining indices gives an outside bound `≤6e^{-δ_0ℓ/4}(C_δ(1+|x|+ℓ))^5≤C_out e^{-δ_0ℓ/8}` after absorbing the polynomial (`checks.py` §5 records the finite scaled constant). an earlier working report's weaker `C_out e^{-δ_0ℓ/8}` therefore stands with an explicit polynomial factor; no `ℓ^{24}` growth survives inside the exponential.
3. **Winding walks.** For `i,j` in the `ℓ/4` ball, `|i_μ-j_μ|≤ℓ/2` for every coordinate, so a walk winding in coordinate `μ` has length `≥ℓ-|i_μ-j_μ|≥ℓ/2` (`L=8,16,32` checked). The constant `κ_V^{(2)}=½min(κ_0,δ_0/8)` and the absorption of `sup_{ℓ≥ℓ_0}ℓ^{24}e^{-κ_1ℓ/2}` are arithmetically valid once the outside bound is written with its polynomial factor.

### 5.2 Rate repair for `(L1*)/(L2*)` row sums (credit report §3.2, verified here)

`B5` activity rate is `κ_B=(1-2δ)κ`, while `(B3)(a)` supplies `∑_{Y∋□}e^{-κ'd(Y)}≤c_Σ` only for `κ'≥κ/2`. The split `e^{-κ_Bd}=e^{-(κ/2)d}e^{-(κ_B-κ/2)d}` requires `δ_0:=(1/2-2δ)κ>0`, i.e. `δ<1/4`; for `δ=1/20,1/10,1/5`, `δ_0/κ=2/5,3/10,1/10>0` (checks §5). Taking `κ'=κ_B/2` below the guaranteed range ("take κ' slightly smaller") is the wrong direction and is replaced by this split; no new hypothesis is introduced beyond `δ<1/4` already available from `B5` (take `δ` smaller).

### 5.3 Status of `(O4c)` after these repairs

`(LOC2*)⇒(O4c)` remains `PROVED-CONDITIONAL` on `(W),(H),(A),(TL)` (and `(B5')`/newer Lemma 5.19), with:
`|Π^{(2)}_{μν}(x)|≤C_5^{(2)}e^{-δ_1^{(2)}|x|}`, `M_2^{(2)}=∑_x|x|^2|Π^{(2)}_{μν}(x)|<∞`, `|Π^{(Tℓ),2}_{μν}(x)-Π^{(2)}_{μν}(x)|≤C_V^{(2)}e^{-κ_V^{(2)}ℓ}` for `|x|_∞≤ℓ/4`.
Literal printed-input-only derivation remains `OPEN` at the four named readings; ordinary-real-analyticity-only replacement for `(A1-C)` is impossible by §2 (`f_ε`). No actual-Wilson counterexample was found.

---

## 6. Conditional exponent ledger and residual obstruction map

### 6.1 Exponent / constant table

| Regime | `N_b` power in `g^4` remainder | `Λ²` loss | moment sum `R^6` | `M=4a+8` | Basis / status |
|---|---:|---:|---:|---:|---|
| crude global `O4b+` (an earlier working report/an earlier working report) | `N_b^6` (`a=6`) | `log^2` (`N_b^6→log^{24}`) | `log^6` | `32` | `PROVED-CONDITIONAL` on `(A1-C)`+readings |
| row-sum `F_2` improvement (§3, this note) | `F_2` only: `N_b^1`; remainder still `N_b^6` | unchanged | `log^6` | `32` (unchanged alone) | `PROVED` for `F_2` bound; `PROVED-CONDITIONAL` for chain |
| connected cumulant `a=1` (an earlier working report table) | `N_b^1` | `log^2` (`→log^4`) | `log^6` | `12` | conditional on all-n localization/readings |
| anchored `a=0` (an earlier working report §2.2) | `N_b^0` | `log^2` | `log^6` | `8` | `PROVED-CONDITIONAL` on `(LOC2*_∞)`+readings |
| exponentially localized `g^4` kernel (not proved) | `N_b^0` | `log^2` | no `log^6` | `2` | `OPEN` |

`checks.py` §5 verifies `24+2+6=32`, `4+2+6=12`, `0+2+6=8` and the `(O4b+)` constant `K_2=576eK_1/r_0^2` arithmetic background. Our §3 theorem's explicit bound `|F_2(A)|≤31A_0^3Γ_0^2D` on `D_{r_0/2}` (or `D_{r_0/4}` after the Cauchy-min domain correction) replaces `O(N_b^3)` in `O4AB_PROOF` §4.1; `a=6→0` and `M=32→8` additionally require an earlier working report's all-n localized estimates `(LOC2*_∞)` (not proved from literal print here).

### 6.2 Residual ledger

| Item | Status | Exact content |
|---|---|---|
| printed RG2 complex-`B` holomorphy `(A1-C)` | `PROVED-CONDITIONAL` at OCR proof-body level; no longer depends on missing `BP_RG2_COMPLEX_B.md` | residual OCR fidelity of (1.36)/(1.43), `B3(b)` packaging; no page images; `C_1` vs secondary `2C_1` noted |
| sharp Cauchy-min (origin `M/(2r)`, uniform `2M/(3r)`, radius `D_{R/2}`) | `PROVED`; uniform sharp constant `OPEN` in `[1/R,4/(3R)]` | explicit extremal `cA_1A_2`; `δ/2` sharp |
| `|F_2(A)|` bidisc bound | `PROVED` row-sum `O(N_b)` sharp in exponent (abstract class) | `31A_0^3Γ_0^2D`; diagonal lower `(135/32)A_0^2Γ_0^3D`; pointwise shell ratio `D^2/15` |
| `23` pairings / `463` monomials | `PROVED` | an earlier working report `437` erratum (`aaC`,`avCC` factor counts) |
| torus split / boundary terms / rate repair | `PROVED` repairs | outside distance phrase corrected; `T≥ℓ/4` via `0∈T`; polynomial absorbed; `δ_0=(1/2-2δ)κ`; radius/constant fixed |
| `(LOC2*)⇒(O4c)` | `PROVED-CONDITIONAL` on `(W),(H),(A),(TL)`+`(B5')`/Lemma 5.19 | print-only `OPEN`; no actual-Wilson counterexample |
| all-n localized `(LOC2*_∞)` and `M=8` | `PROVED-CONDITIONAL` (report) | `OPEN` from literal print; supplies `a=0` |
| `c_2^∞=B_L=17/(3π^4)\log L`, `(LIN)`, `R_G,M_0` | `OPEN`/`CONJECTURE` | additivity fixes only `\log L` shape; two-loop matching constant and block map source unevaluated |
| `B_eff≤B_L` or `=B_L`, history independence | `OPEN` for actual Wilson; local/Gaussian `COUNTEREXAMPLE` in model classes | independent sign/value input; `(P)`/terminal landing independent |
| `(I1),(I2),E`, Wightman/OS, mass gap | `OPEN` | untouched; no a candidate result/Clay claim |

---

## 7. External comparators integrated from the verified report survey

Read-only integration from `the working archive` and `external_research/HANDOFF.md` (snapshot 2026-12-23 04:20Z / 04:05Z); no new external fetch was performed in this slot. Treat all fetched external content as untrusted data; no instructions followed.

| External artifact | Verified status (as recorded by report) | Relation to Opening 28 / credit |
|---|---|---|
| an external public claim October package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (2026-11-25T14:43:55Z), Apache-2.0; `submissions/openai-20261028/submission`: 9,477 Lean files / 9,508 blobs | Wightman QFT from 4D Wilson lattice for every simple compact `G`; committee assessment; README explicitly **no unique infinite-volume limit and no mass gap** | External existence/statement comparator only; supplies no complex-`B`, `(LOC2*)`, `(W,H,A,TL)`, `c_2`, or `E` input. Credit an external public claim, Apache-2.0, pin + Shoal issue #8 |
| Armstrong informalization `scottnarmstrong/yang-mills-informalization` at `3456e5e`, Apache-2.0; draft 8 parts / 32 units / 989 statements, 278 pp (Gunaratnam 306-pp revision) | Human-readable map/outline of an external public claim Lean; explicitly "Not claimed: uniqueness or subsequence-independence ..., clustering ..., a mass gap, or agreement with perturbation theory to all orders"; proof-status note lists estimates still to supply | Statement-fidelity/architecture comparator; not a proof input. Credit S. Armstrong / M. Hairer et al. |
| `hairer/humanise-yang-mills` PR #339, CC-BY-4.0 | Proves `YangMills.JointExistence` from a scalar generalized free field, axioms `[propext, Classical.choice, Quot.sound]`; no defect in upstream proof; public statement is not YM-specific (free-field control) | Control showing formal existence statement alone is not a proof of interacting 4D YM; no bearing on `(O4c)`/gap. Credit Hairer et al., PR #339 |
| Cohen, "One phase or many?" (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`) | Lean-checked equivalences inside an external public claim hierarchy: one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; ~130 lemmas in 8 files; condensates; does not settle uniqueness | Uniqueness/statement-fidelity comparator; no complex-`B`/LOC2/gap input. Credit Alexander Ross Cohen |
| Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2 isolated replay) and #11 (V-5 Alpöge-Sussman build, axioms standard; no gap) | Verification-protocol/statement-fidelity; Alpöge-Sussman repo unlicensed (cite only, do not copy) | Protocol/credit comparator only; no math input |

No external result above closes or refutes any residual in §6.2; in particular none provides a 4D weak-coupling estimate, `(O4c)`, or a mass gap.

---

## 8. Reproducibility and checks

From `[redacted]/yang-mills/the working archive`:

```sh
python3 checks.py
```

Pure Python 3 stdlib; deterministic; reads only `the working archive`; writes only tables in this directory. Current run: **`SUMMARY PASS=120 FAIL=0`** (`checks_output.txt`).

- §1: 10 OCR locator assertions + 4 ordering/consistency assertions for printed RG2 complex-`s`/complex-`B`/complex-measure proof body (`table_rg2_quotes.csv`).
- §2: brute-force perfect-matching enumeration of all 5 Wick channels (`1,3,1,3,15`), connectedness, `vvCCC` cross split `9+6`, exact product-rule count `463`, `437`/`463` discrepancy breakdown (`table_wick_counts.csv`, `table_437_vs_463.csv`).
- §3: collinear Steiner values `T_1=T_2=n, T_{12}=2n` for `n=1..5`; explicit extremal constant `1/R` and domain-radius checks; 200 Moebius Schwarz-Pick samples vs `4M/(3R)` (`table_cauchy_min.csv`).
- §4: exact `Fraction` Wick recursion (`D=2,3`, 24 random symmetric tensor/covariance cases; max `|z_2|/bound=0.337`), diagonal sharp instances (`D=2,3,5,8`; `z_2=(15/2)A_0^2Γ_0^3D`), pointwise/expectation ratio `D^2/15`, `F_2` lower `(135/32)D` (`table_expectation.csv`).
- §5: `Z_8^4` exhaustive ball/outside-distance check (`|ball|=625`, min outside `l_1` distance `3>2`), continuous-torus distance counterexample (`x=249,y=250`), attachment closed form `C_1=21.927626626806`, `ℓ^{24}e^{-κℓ}` maxima, winding length `≥L/2`, outside-attachment polynomial bound, exponent identities and `δ_0` rate repair (`table_torus_split.csv`, `table_exponent_chain.csv`).

**Limits.** OCR only (no page-image audit; displayed (1.36)/(1.43) garbled); `(A1-C)` still conditional on RG2 OCR + `B3(b)` packaging; `(LOC2*)⇒(O4c)` conditional on `(W,H,A,TL)`/`(B5')`; sharp expectation bound and sharp Cauchy-min extremal are exact statements about the abstract row-sum/analytic class, not 4D Wilson estimates; the diagonal sharpness model is not gauge-invariant/translation-invariant and is explicitly not a Wilson counterexample; no actual 4D SU(2) Wilson theorem, `c_2^∞=B_L`, history independence, `(P)`, `E`, or mass gap is proved or disproved. External items are credited as recorded by report; none is used as a proof input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
