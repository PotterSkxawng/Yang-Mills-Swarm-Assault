# report - Opening 28: O4c/LOC2, complex-B holomorphy, 23-pairing exact bounds

**Slot:** report (B1 Breach-Direct, Opening 28) · **Date:** 2026-12-23

**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Bottom line

1. **No closure and no refutation of O4c/LOC2.** `(LOC2*)⇒(O4c)` remains `PROVED-CONDITIONAL` on the four named local readings `(W),(H),(A),(TL)` plus the inherited-family clause `(B5')`/Smith Lemma 4.5/newer Lemma 5.19 (report Proposition 1 and §5). From the **literal printed** Balaban/Smith items alone, `(O4c)`/`(LOC2*)` remains `OPEN`/`PROOF SKETCH WITH GAPS`. No counterexample to the actual 4D SU(2) Wilson construction was found. No mass-gap or a breakthrough claim is made.

2. **Sharp Cauchy-min lemma and extremals (`PROVED`).** Under holomorphy on a polydisc of radius `R=2r` and single-derivative bounds `|∂_{b_j}f|≤M_j` on that polydisc, the optimal mixed-derivative bound at the centre is
   ```
   |∂_{b₁}∂_{b₂}f| ≤ min(M₁,M₂)/R  (not M/r),
   ```
   attained by the extremal `f(z₁,z₂)=c z₁z₂` with `|c|=min(M₁,M₂)/R`. Thus report Lemma 1's constant `1/r` is valid but **non-sharp by a factor 2**. The exponent halving `δ→δ/2` **is sharp** in the symmetric chain geometry `T({b_j}∪F)=d`, `T({b₁,b₂}∪F)=2d`: the same `z₁z₂` extremal saturates it. Our independent Steiner-tree checks confirm the tree inequality whenever `F≠∅`; the artificial exception `F=∅` is excluded because every base factor has a nonempty fluctuation tuple.

3. **23 pairings / 463 differentiated monomials independently reproduced (`PROVED`).** Exact enumeration gives `qC:1, rCC:3, aaC:1, avCC:3, vvCCC:15` (total **23**), all **23** pairing hypergraphs connected. Labeled product-rule assignments are `1·4+3·9+1·9+3·16+15·25 = 463` (not merely the crude `575≤1024`); same-factor assignments = **101**, distinct-factor = **362**. Max base factors = **5**, max internal fluctuation indices = **6**, giving the crude polynomial power `p₀=6·4=24` (`PROVED` combinatorial; checks §1).

4. **`N_b³` expectation vs pointwise/extremal covariance (`PROVED` algebra / `COUNTEREXAMPLE` to crude-constant sharpness).** The old `K₂^z` bound (O4AB §4.1) is valid but **not extremal**. A diagonal covariance `C=C_C I_D` gives exact Gaussian moments `E||B||²=DC`, `E||B||⁴=D(D+2)C²`, `E||B||⁶=D(D+2)(D+4)C³`; the crude double-factorial bounds `3(DC)²` and `15(DC)³` overcount by factors approaching **3** and **15** (ratios `(D+2)/(3D)` and `(D+2)(D+4)/(15D²)`). The `N_b³` scaling itself is **sharp** (diagonal leading term `D³C³`). Using the exact quadratic-form trace moment formulas and row/column-sum bounds of `C_A`, we derive a sharpened `K₂^z` with leading coefficient `(15/8)a²d³C³ → (1/8)a²d³C³` (**factor 15**), quartic `3/2→1/2`, cross `3/2→1/2`, plus explicit subleading terms. This is a constant-only improvement; it changes no exponent or status.

5. **Complex-B holomorphy: printed intent vs OCR-literal audit (`PROVED-CONDITIONAL` reading / strict-print `OPEN`).** Printed RG2 Lemma 1 (1.33)-(1.36) and Lemma 2 (1.41)-(1.43) state the localized activities are “defined and analytic on the space (1.34)”, with `(1.34)` having `𝔘^c_{k+1}(Y,...)×{B:|B|<ε₁g_k^{-1}}`; RG2 also states (line 30) “analytic and nonlocal functions of the configurations `U,J,B`”, uses `g^c`-valued `X` (line 88), analytic fixed-point `B'` (line 120), and analytic continuation in `tΠ` (line 146). Thus joint holomorphy in complex `(U,J,B)` is the mathematical content/printed intent, **but the OCR displays the `B`-ball without an explicit complex superscript `c`**, so a strict OCR-literal audit still flags it as a reading. The secondary note `BP_RG2_COMPLEX_B.md` cited by report is **absent/dangling** (`RED FLAG` textual); it only supplied a constant `C₁→2C₁` factor absorbable into `a'`, and is **not needed for analyticity** once the printed RG2 locators are used. Repair: replace the dangling citation by `rg2.txt:190,226` plus “absorb factor 2 into `a'`”. If the reading is refused, the exact single residual hypothesis remains `(A1-C)` of O4AB §2.3.

6. **Torus split and `(O4c)` constants audited.** The `ℓ^{24}` polynomial power, outside-ball tail `ℓ/4` (used conservatively as `δ₀/8`), winding length `≥ℓ/2`, interface `O(ℓ³)` absorption, and `κ_V^{(2)}=½min(κ₀,δ₀/8)` are consistent; no arithmetic error or missing boundary term was found in report §5. The sharpened Cauchy-min constant only halves `A₀` (or improves `1/r` to `1/(2r)` at the centre), leaving exponents unchanged.

7. **External integration (report, verified survey).** No verified external result closes `E`, `(H1)`, `(H2)`, `P`, `(LOC2*)`, or `(O4c)`; all remain `OPEN`. External items are usable only as verification/statement-fidelity comparators or Calibration constants (see §5 with credits).

---

## 1. Printed vs derived complex-B holomorphy

### 1.1 Primary text locators (RG2 = Balaban, CMP 116 (1988) 1-22; OCR in `the working archive`)

| Item | Locator (`rg2.txt`) | Content (paraphrase/quotation) |
|---|---|---|
| Analytic functions of `U,J,B` | line 30 | “They are analytic and nonlocal functions of the configurations `U,J,B`.” |
| `g^c`-valued field | line 88 | “`X` is an arbitrary `g^c`-valued function on `Y`” (complexified Lie algebra used in Cauchy bounds). |
| Fixed point analytic in complex field | lines 106-128 | `D(H(s(Y₀))A')` and `H_k(s(Y₀),B')` are analytic functions of `s(Y₀),B'` with `|B'|<...` complex bounds. |
| Analytic continuation | line 146 | “we extend the expression in (1.10) analytically with respect to `tΠ` ...”. |
| Lemma 1 | lines 186-194 | `E_k(U_k(exp iB'))−E_k(U_k(·))=Σ_Y V'_k(Y,U_{k+1},B)`; each `V'_k(Y,U,J,B)` “defined and analytic on the space `𝔘^c_{k+1}(Y,(1+β)α₀,(1+β)α₁,α₀)×{B:|B|<ε₁g_k^{-1} on Y}`” (1.34). |
| Lemma 2 | lines 222-232 | `V_k(Y,U,J,B)` “defined and analytic on the space (1.34)”, with bounds (1.36)/(1.42)/(1.43). |

**Finding (`PROVED-CONDITIONAL` reading; strict OCR-literal `OPEN`).** report/258 read the printed RG2 analyticity as already complex-`B`; report notes the OCR `B`-factor has no explicit `c`-superscript. Both are compatible: the *printed mathematical statement* is holomorphy on an open product domain (otherwise “analytic in `B`” on a norm ball would only be real-analytic and would not support Cauchy bounds on a complex bidisc), and RG2 explicitly uses complexified fields and analytic continuation in `B`/`tΠ`; but the OCR text alone cannot literally verify a superscript on `B`. We therefore keep `(A1-C)` as the exact named hypothesis if a strict print-only audit refuses the reading.

### 1.2 Dangling secondary reconstruction

- `the working archive` cites `the working archive` (#BH.1-1, #BH.6-5-2b). That path is **absent** from the workspace (`RED FLAG`, textual only).
- The note supplied a complex-`B` reconstruction with `C₁→2C₁` for `V_k''`; the factor `2` is absorbed into `a'` in O4AB §2.2 (line 74), and the analyticity leg follows from printed RG2 Lemmas 1-2 plus Smith Lemma 4.22(O1) for `C_A`. No mathematical gap is created by dropping the dangling citation, only a possible constant factor.
- **Load-bearing scope:** `O4a` does not need complex-`B`; `O4b(+)` and `(LOC2*)`/`(O4c)` do use holomorphy on `D_{r₀/2}` (inside `(A)`/`(TL)` and `(A1-C)`). No counterexample to complex-`B` holomorphy was found.

---

## 2. Tree localization, Cauchy-min extremals, and 463 monomials

### 2.1 Sharp Cauchy-min lemma (`PROVED`)

**Lemma (sharp polydisc form).** Let `f` be holomorphic on the polydisc `{|z_j−A_j|<R, j=1,2}` (other background variables fixed), `R=2r`, and suppose
```
|∂_{z_1} f(z)| ≤ M_1,    |∂_{z_2} f(z)| ≤ M_2
```
on that polydisc. Then at the centre `A`,
```
|∂_{z_1}∂_{z_2} f(A)| ≤ min(M_1,M_2)/R.
```
**Proof.** Cauchy's integral formula in `z_2` on radius `R` around `A_2` gives `|∂_2∂_1 f(A)|≤M_1/R`; interchanging gives `≤M_2/R`; take the minimum. ∎

**Extremal and sharpness (`PROVED`).** For `M_1=M_2=M`, the function `f(z_1,z_2)=c z_1 z_2` with `|c|=M/R` satisfies `|∂_1 f|≤M`, `|∂_2 f|≤M` on the polydisc and attains `|∂_1∂_2 f(A)|=M/R`. Hence the constant `1/R=1/(2r)` is **exact**; report Lemma 1's `M/r` is valid but loses a factor `2` (or, on the inner polydisc `|A|<r`, the sharp pointwise radius is at most `2r−|A_j|`, giving `1/(2r)` at the centre).

**Exponent sharpness (`PROVED`).** Suppose `T({b_j}∪F)=d_j` for `j=1,2`; the union inequality gives `T({b₁,b₂}∪F)≤d₁+d₂≤2max(d₁,d₂)`. Cauchy-min produces `exp(−δ max(d₁,d₂))`, which is `≤exp(−(δ/2)T_union)`. In the symmetric chain geometry `d₁=d₂=d`, `T_union=2d`, the extremal `f(z_1,z_2)=c z_1 z_2` with `|c|=(M/R)e^{−δd}` satisfies both first-derivative bounds and attains the mixed bound `(M/R)e^{−δd}=(M/R)e^{−(δ/2)T_union}`. Thus exponent `δ/2` cannot be improved by any argument using only pointwise single-derivative holomorphic bounds. The same factor-2 constant improvement applies to the torus-difference `h_T=t^{T_ℓ}−t^∞` in `(L3*)`.

**Holomorphy is load-bearing (`COUNTEREXAMPLE` in real-analytic class).** `f_ε(x)=√(ε²+x²)−ε` satisfies `|f_ε'(x)|<1` uniformly in `x,ε`, while `f_ε''(0)=1/ε→∞` as the complex singularity approaches the real axis (`NUMERICAL` illustration in checks §2). This confirms that `(A1-C)`/`(LOC2*)`'s fixed complex polydisc, not merely real analyticity plus first-derivative bounds, is needed for Cauchy-min.

**Tree inequality and `F≠∅`.** The union step requires both trees to share `F`. Every base factor (`C_A` has 2 fluctuation indices; coefficient tensors have degrees 1-4) has `F≠∅`. Exhaustive Steiner-tree DP on a 5×4 grid (735 tested terminal configurations) found 0 violations of `T({b₁,b₂}∪F)≤T({b₁}∪F)+T({b₂}∪F)≤2max(...)`. For artificial `F=∅`, `T({b_j})=0` while `T({b₁,b₂})>0`, so the failure is excluded (`PROVED` combinatorial).

### 2.2 Exact 23 pairings and 463 differentiated monomials (`PROVED`; independent of report)

With `W₁=a_iB_i+v_{ijk}B_iB_jB_k` and `W₂=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l`, `z₂=E_A[W₂+½W₁²]` has the five channels. Explicit perfect-matching enumeration gives:

| Channel | Pairings | Base factors `s` | Derivative assignments `s²` | Contributions | Same-factor |
|---|---:|---:|---:|---:|---:|
| `qC` | 1 | 2 | 4 | 4 | 2 |
| `rCC` | 3 | 3 | 9 | 27 | 9 |
| `aaC` | 1 | 3 | 9 | 9 | 3 |
| `avCC` | 3 | 4 | 16 | 48 | 12 |
| `vvCCC` | 15 | 5 | 25 | 375 | 75 |
| **Total** | **23** | - | - | **463** | **101** |

- **Connectivity:** all 23 pairing hypergraphs are connected when each coefficient tensor is one hyperedge joining its legs and each covariance `C` is a node/edge joining the two tensor factors whose legs it contracts. No vacuum/disconnected pairing occurs. (`qC` has one tensor `q` and one `C`; `rCC` one `r` and two `C`; etc.)
- **463:** exact count of labeled product-rule assignments of two ordered background derivatives to the `s` base factors; `101` put both derivatives on the same factor, `362` on distinct factors. The old `575=23·25` bound is valid but not sharp; `463≤575≤1024`.
- **Tree localization:** for each differentiated monomial, every base factor contributes `A₀exp(−δ₀T(S_f))`; the union of spanning trees (glued at shared fluctuation indices) connects all fluctuation indices to the differentiated background bonds at `0,x`, so `Σ_f T(S_f)≥T({0,x}∪F_all)≥|x|₁`, giving `A₀^5e^{−δ₀|x|₁}` up to constants. The `vvCCC` term has 6 internal fluctuation indices; crude summation yields `p₀≤6·4=24`, absorbed into `C₅^{(2)}` without changing the exponent.

---

## 3. `N_b³` expectation vs pointwise/extremal covariance

### 3.1 Old `K₂^z` reproduced exactly (`PROVED` algebra)

From O4AB §4.1, with `D=d_GN_b`, `C=C_C`, `c=1/2` etc.:
```
|W_{A,1}| ≤ ½aε₁^{-1}||B||³ + a'ε₁^{-1}N_b||B||,
|W_{A,2}| ≤ ½aε₁^{-2}||B||⁴ + a'ε₁^{-2}N_b||B||².
```
With crude Wick moments `E||B||²≤DC`, `E||B||⁴≤3(DC)²`, `E||B||⁶≤15(DC)³`, expanding `Q₂=W_{A,2}+½W_{A,1}²` gives exactly
```
K₂^z(old) = ε₁^{-2}[ (3/2)a(D C)² + a' D C + (15/8)a²(D C)³
                    + (a'^2/2)D C + (3/2)aa'(D C)² ].
```
The five terms correspond respectively to `W_{A,2}` quartic, `W_{A,2}` quadratic, `W_{A,1}²` cubic², `W_{A,1}²` linear², and `W_{A,1}²` cubic×linear; two terms use `N_b^p≤N_b³` for `p=2,3`. Our independent expansion reproduces every coefficient (`PROVED`; check §3).

### 3.2 Extremal covariance: crude double-factorial constants are not sharp (`PROVED` / `COUNTEREXAMPLE` to extremality)

Take the diagonal covariance `C=C_C I_D` on `D=d_GN_b` real components (`X∼N(0,C)`, `Q=||X||²=C_C χ²_D`). Then exactly
```
E Q = D C_C,   E Q² = D(D+2) C_C²,   E Q³ = D(D+2)(D+4) C_C³.
```
Ratios to the crude Wick bounds `3(D C_C)²` and `15(D C_C)³` are `(D+2)/(3D)→1/3` and `(D+2)(D+4)/(15D²)→1/15`. For `D=4`, exact quartic/sextic are `24C²` and `192C³` versus crude `48C²` and `960C³`. Thus:
- **`N_b³` scaling is sharp** (the `D³C³` term grows as `N_b³`), so the O4b exponent `N_b³` cannot be lowered uniformly in this class.
- **The double-factorial constant `(2p−1)!!` is NOT pointwise/extremal**; it overcounts by up to `(2p−1)!!` (leading factor 15 for `p=3`). The `D` in `D=d_GN_b` includes colour; for `D=1` the crude bound is sharp.

### 3.3 Sharpened Wick moment inequalities (`PROVED` under O1 row/column bounds)

For a Gaussian quadratic form `Q=||B||²=B^T B` with symmetric covariance matrix `C` (`D=dim`), the exact moments are
```
E Q² = (tr C)² + 2 tr(C²),
E Q³ = (tr C)³ + 6 tr(C) tr(C²) + 8 tr(C³)
```
(analytic continuation in complex `A` preserves these polynomial identities for the complex symmetric `C_A`). For `C_A` with `|(C_A)_{ij}|≤C_C` and row sums (equivalently row and column sums by symmetry) `≤C_C`:
```
|tr C| ≤ D C_C,
|tr C²| ≤ Σ_{i,j}|C_{ij}|² ≤ D C_C²,
|tr C³| ≤ Σ_{i,j,k}|C_{ij}||C_{jk}||C_{ki}| ≤ D C_C³.
```
Hence
```
|E||B||⁴| ≤ (D C_C)² + 2D C_C²,
|E||B||⁶| ≤ (D C_C)³ + 6(D C_C)(D C_C²) + 8D C_C³.
```
These replace the old `3(DC)²` and `15(DC)³` bounds. (`PROVED` algebra/inequalities; `C_A` symmetry and row-sum bounds are O1 `PROVED` in O4AB §2.1.)

### 3.4 Sharpened `K₂^z` (`PROVED` algebra; constant-only improvement)

Substituting into `Q₂` and bounding by `N_b³` for `N_b≥1` gives
```
K₂^{z,new} = ε₁^{-2}[
  (1/2)a d²C² + a d C²  + a'd C
  + (1/8)a² d³C³ + (3/4)a² d²C³ + a² d C³
  + (1/2)a'^2 d C
  + (1/2)aa' d²C² + aa'd C²
],       d:=d_G, C:=C_C.
```
Exact `N_b`-dependent version before replacing `1/N_b≤1`:
```
ε₁^{-2}[ (1/2)a d²C²/N_b + a d C²/N_b² + a'd C/N_b
        + (1/8)a²d³C³ + (3/4)a²d²C³/N_b + a²dC³/N_b²
        + (1/2)a'^2 d C + (1/2)aa'd²C² + aa'dC²/N_b ].
```
Coefficient changes from old: cubic² leading `15/8→1/8` (`×1/15`), quartic `3/2→1/2`, cross `3/2→1/2`; extra positive lower-order terms `a d C² + (3/4)a²d²C³ + a²dC³ + aa'dC²` are retained explicitly (so the inequality is rigorous for all `N_b≥1`). Checked on exact rational samples and `N_b=1,2,3,10,100`, `K_new≤K_old` (`PROVED` algebra; checks §3). This lowers `K₂^F=2K₂^z` constants only; `O4b(+)` status and all exponents are unchanged. Whether localization/translation invariance can further lower the `N_b`-power is left `OPEN`.

---

## 4. Torus split and `(O4c)/(LOC2*)` constants ledger (`PROVED-CONDITIONAL` on report inputs)

| Constant/step | Value/check | Audit verdict |
|---|---|---|
| Cauchy-min exponent | `δ₀=δ₁/2` from `max(d₁,d₂)≥T_union/2` | valid; exponent sharp (§2.1); constant factor 2 improvable |
| Cauchy-min constant | report `A₀' / r`; sharp centre value `min(M₁,M₂)/(2r)` | valid non-sharp; factor-2 repair available |
| Row-sum convention `(L1*)` | operator row sum `sup_{i₁}Σ_{i₂…i_m}`; degree-1 `sup_i|a_i|` | required; literal total sum volume-extensive (`OPEN` if misread) |
| Domain summation | `|Y|≤16(1+d(Y))`, `Σ_{Y∋□}e^{−κd(Y)}≤c_Σ`, old births geometric `Σ_j L^{−(k−j)(4+α)}` | valid uniform in history/depth given `(B5')`; no volume factor |
| `(L2*)` `p=0,1,2` | undifferentiated `e^{−δT(F)}`; first derivative `(H)` `e^{−δ_H dist}`; second via sharp/old Cauchy-min | valid conditional on `(W),(H),(A)` |
| 23 pairings / 463 monomials | all connected; 5 base factors; `575≤1024`; `p₀≤24` | valid; 463 exact and sharp for labeled factors |
| Torus inside-ball error | product of ≤5 factors; ≤6 internal sums ×4 coords ⇒ `C_loc ℓ^{24}e^{−κ₀ℓ}` | valid crude polynomial; any finite power absorbed |
| Inside exponent | `ℓ^{24}e^{−κ₀ℓ} ≤ (sup_{ℓ≥ℓ₀}ℓ^{24}e^{−κ₀ℓ/2})e^{−κ₀ℓ/2}` | valid for `ℓ≥ℓ₀`, exponent `κ₀/2` |
| Outside-ball tail | spanning tree contains `0` and outside point at distance `≥ℓ/4` ⇒ `≤C_out e^{−δ₀ℓ/4}` | valid; report's `δ₀/8` is conservative |
| Winding walks | endpoints in `ℓ/4` ball have `|i_μ−j_μ|≤ℓ/2`; winding walk length `≥ℓ/2` ⇒ `ρ^{ℓ/2}` | valid |
| Interface/boundary terms | no surface terms for exact torus-local factors; `O(ℓ³)` interface times exponential tail absorbed by `ℓ^{24}e^{−δ₀ℓ/8}` | valid; no missing term found |
| `κ_V^{(2)}` | `½min(κ₀,δ₀/8)` | valid; ledger checks `κ_V≤κ₀/2`, `κ_V≤δ₀/8` |
| `ℓ₀` / uniformity | `ℓ≥ℓ₀=16LM`; constants independent step/history/torus/`g` | valid conditional on `(W),(H),(A),(TL)` and `(B5')` |

**Bottom line for §4:** no arithmetic or boundary-term error found in report §5; the only refinement is the factor-2 sharper Cauchy-min constant (and exponent `δ₀/2` sharpness). All constants remain uniform as claimed, conditional on the named local readings.

---

## 5. External integration (from report verified survey; no new math input to this opening)

**Verified external context (credit as required; none closes 4D pure YM gap or `(O4c)`):**

- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files): constructs Wightman QFT from 4D Wilson lattice for every simple compact `G`; **no unique infinite-volume limit and no mass gap**; KITP statements 3-4 validate existence tests but not uniqueness/gap; not conventional peer review. Comparator only.
- **Shoal**, `shoal/yang-mills-mass-gap` issues **#8** (isolated Linux rerun, real-vs-development mode separation) and **#11** (Alpöge-Sussman full build 12,589 modules ~9h54m, standard axioms, SU(2), one observable, subsequential, no gap): verification/statement protocol comparator; **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` is **unlicensed - cite only, do not copy files**.
- **humanise PR #339** (`hairer/humanise-yang-mills`, CC-BY-4.0): free-field control proves `YangMills.JointExistence` from a scalar generalized free field; shows public existence statement is not YM-specific. **Cohen “One phase or many?”**: Lean equivalences one phase ↔ clustering ↔ unique heat-invariant vector ↔ character singleton; does not settle uniqueness. Use for statement-fidelity/consumer-chain only.
- **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2` CC-BY-4.0; `scottnarmstrong/balaban-lean` Apache-2.0): full Lean no-hypothesis 3D abelian Higgs/scalar QED3 mass gap, not 4D pure YM; method/Lean template only.
- **Conditional/adjacent external**: rStation #2/#4/#10/#11/#19 (AI-generated, no explicit licence - cite only; strong-coupling LSI/purity windows); Francescato 3D SU(2) Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); arhancanli/yang-mills-mass-gap (no licence - cite only; conditional reduction, internal AI referees only); Smith Zenodo 24094979 (CC-BY-4.0), One Cube Hexagon `2610.00341v7` (CC-BY-4.0), v4 six-author Preprints v4, da Silva Jr Zenodo 25508176 (MIT), SYLforge, Rémondière 24287758 (CC-BY-4.0), Maloney 24628312 (CC-BY-4.0), George 23227070 (CC-BY-4.0), Agience/Sessford v0.4.3; Misumi `2612.00849`, Shen `2611.39042`, Piazza-Shen `2610.35286`, Nissim `2510.22788`; Yi Yu Zenodo 25530047 (no licence - cite only); bharathsrivats `fisher-lorentz-formalization` (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); AIdevsmartdata/yang-mills-lean-statement (Apache-2.0); Armstrong `yang-mills-informalization` (Apache-2.0). All are comparators/templates; **no new estimate for `E`, `(H1)`, `(H2)`, `P`, `(LOC2*)`, or `(O4c)`**.

---

## 6. Claim/status ledger

| Claim | Status | Witness |
|---|---|---|
| Sharp Cauchy-min constant `min(M₁,M₂)/R` (`R=2r`); `z₁z₂` extremal; report factor-2 loss | `PROVED` | §2.1; checks §2 |
| Exponent `δ/2` sharp in symmetric chain geometry | `PROVED` | §2.1; `z₁z₂` extremal |
| Real-analytic `|f'|≤1` with unbounded `f''` | `COUNTEREXAMPLE` (analytic class) `NUMERICAL` check | `f_ε=√(ε²+x²)−ε`; §2.1 |
| Tree inequality `T_union≤T₁+T₂≤2max` for `F≠∅`; fails `F=∅` | `PROVED` | §2.1; 735 Steiner DP checks |
| 23 pairings `1+3+1+3+15`, all connected; 463 labeled monomials (101 same / 362 distinct); `p₀=24` | `PROVED` | §2.2; checks §1 |
| Old `K₂^z` algebraic expansion matches O4AB §4.1 | `PROVED` | §3.1; checks §3 |
| Diagonal covariance extremal; crude Wick constants overcount by 3 (quartic) and 15 (sextic); `N_b³` scaling sharp | `PROVED` / `COUNTEREXAMPLE` to crude-constant extremality | §3.2 |
| Sharpened `K₂^z` with leading factor `15→1`; explicit lower-order terms; `K_new≤K_old` | `PROVED` algebra | §3.4; checks §3 |
| Complex-B holomorphy from printed RG2 analyticity in `(U,J,B)` | `PROVED-CONDITIONAL` reading; strict OCR-literal `OPEN` | §1; RG2 lines 30,88,120,146,190,226 |
| Dangling `BP_RG2_COMPLEX_B.md`; only constant `C₁→2C₁` (absorbable); repair by RG2 locators | `PROVED` textual; `RED FLAG` citation | §1.2; checks §4 |
| `(LOC2*)⇒(O4c)` on `(W),(H),(A),(TL)` + `(B5')`; torus split/constants valid | `PROVED-CONDITIONAL` | §4; report Prop. 1/§5 |
| `(O4c)` from literal printed B1-B5 alone | `OPEN` / `PROOF SKETCH WITH GAPS` | four named readings + reading of RG2 complex-B |
| `c₂=c_*log L`, `B_eff=B_L`, history independence, Smith `E`, `(H1)/(H2)`, mass gap | `OPEN` | unaffected; no a breakthrough claim |
| Can localization/translation invariance lower `N_b³` expectation to `N_b²`? | `OPEN` | crude bound sharpened constants only |

---

## 7. Reproducibility and limits

```
cd [redacted]/yang-mills
python3 the working archive > the working archive
```
`checks.log`: **SUMMARY PASS=40 FAIL=0** (pure stdlib; exact `Fraction` arithmetic for Wick/monomial/Cauchy/trace/K₂/κ_V checks; numeric only for the `l^24e^{-l/2}` illustration and `f_ε`). The script checks RG2 OCR locators and absence of the dangling secondary note, all 23 pairing hypergraphs, all 463 derivative assignments, 735 Steiner-tree samples, exact Gaussian moment extremals, sharpened `K₂^z` vs old, torus split exponents, and winding/boundary arithmetic.

**Limits.** This note does not prove `(LOC2*)` or `(O4c)` from the literal printed Balaban/Smith statements alone; it audits and sharpens their conditional derivation, resolves the complex-`B` textual status as a named reading, and improves constants only. It does not touch `c₂`, `B_eff`, Smith `E`, `(H1)/(H2)`, or any 4D Yang-Mills mass-gap statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
