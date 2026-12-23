# Campaign C16 F1: Lean rational core, exact finite certificate, and Lean/statement audit

**Role:** Formalization/Reproducibility 1 (F1), Campaign C16 (O4c/LOC2, `c_2^∞=B_L`, history independence, `B_eff`).
**Deliverables (all in this slot):** `REPORT.md`; `W38C16_RationalCore.lean` (219 lines, 28 theorems, 10 defs); `W38C16_HarmonicCore.lean` (100 lines, 10 theorems, 5 defs); `c16_certificate.py` (pure Python 3 stdlib); `certificate_output.txt` (**44 PASS / 0 FAIL**); `lean_compile.log` and `harmonic_compile.log` (**EXIT=0**); `axiom_audit.log`; `lean_audit.txt`; `AxiomAudit.lean`.

**Labels:** `PROVED` = kernel-checked Lean theorem or exact rational/algebraic identity verified here; `NUMERICAL`/bounded = finite-range arithmetic check only; `OPEN` = actual 4D SU(2) Wilson analytic targets. No actual Wilson analytic hypothesis is discharged or assumed proved.

---

## 0. Bottom line

1. **Machine-checked rational core delivered (`PROVED`, Lean 4.37.0-rc2, `import Init` only).** Two self-contained files prove 38 theorems over Lean core `Rat`/`Nat`:
   - `W38C16_RationalCore.lean`: exact 23 Wick pairings and connectivity; `9+6=15` cross-edge split; `463` differentiated monomials (`4+27+9+48+375`), `23·25=575≤1024`, weighted bound `271` (`2·271=542`); exact `K=[[2,1/2],[1/2,3]]` determinant `23/4`, inverse entries, and `ℓ(R)=(6a−2b+4c)/23 = ½Tr(K^{-1}R)`; scalar affine cascade fixed-point decomposition and exact transient model `c₂(k)=B_0+2−2(1/2)^k`; scheme covariance `B'=(B_0−bG)+(ℓ+b(1−λ))R+QR²`, `B'(0)=B_0−bG`, `B'(R_*)=B(R_*)` at fixed points; finite-jet fixed points `f_0(16/5)=16/5` and `f_{θ_M}(3201/1000)=3201/1000` with `θ_M=(1/2000)(1000/3201)^{M+1}` for every `M`, plus conditional straddle theorem; rank-one `Q` identity `(1/8)(361/2048)−(19/128)^2=0`; additive-tail values `121/2048`, `14027/153600`; Cauchy-min integer exponent bounds `T_{12}≤2 max(T_1,T_2)` and `⌈T_{12}/2⌉≤max`.
   - `W38C16_HarmonicCore.lean`: exact finite harmonic identity `2∑_{m=1}^N (H_N−H_m)/m = H_N^2−H_N^{(2)}` for all `N`, proved by induction from the exact shift formula `T_{N+1,M}=T_{N,M}+H_M/(N+1)`.
2. **Axiom/sorry audit (`PROVED` audit):** `#print axioms` in `AxiomAudit.lean` gives `wick_pairings_total` = **no axioms**, and `cascade_fixed`, `transient_orbit_closed`, `scheme_covariance_at_fixed_point`, `theta_M_fixed`, `finite_jet_straddle`, `harmonic_forced_identity` = `[propext, Classical.choice, Quot.sound]` only. Source scan (comments stripped) finds **0** `sorry`/`admit`/`native_decide`/custom `axiom`/`unsafe`/`implemented_by`/`extern` in both files. Compilation logs `EXIT=0`.
3. **Independent exact certificate (`PROVED` finite checks; `NUMERICAL` where float appears):** `c16_certificate.py` gives **44 PASS / 0 FAIL**, independently reproducing: exhaustive perfect-matching enumeration and hypergraph connectivity for all 23 pairings; exhaustive 3×3-grid Steiner DP on 3,645 configurations (`F` size 1-2, all `b_1,b_2`) confirming union and ceiling bounds, plus the exact counterexamples `T(F)=2,T_1=T_2=2,T_{12}=3` (`2max=4<5`) and `F=∅` union failure; exact 2×2 determinant/log-series coefficients through `u^{-3}`; exact rational local plaquette/matrix-cascade values including mixing (`90433/57600` vs no-mix `3463/2304`); certified rational bracket for `B_L(13)` with width `1.13×10^{-20}` and `149/1000 < B_L(13) < 3/20`; finite-jet checks `M=0..12`; harmonic identity `N=1..70` plus direct double sum at `N=25`; torus/ball arithmetic.
4. **Read-only public Lean audit (`lean_audit.txt`):** current `the public repository/lean/YM` has **101 `.lean` files**; after stripping comments, exactly **3 real `sorry` code placeholders** (`YM/ChallengeV02/YMChallengeV02.lean:625`; `the legacy Target.lean module:57,75`), **0** code hits for `admit`/`native_decide`/`implemented_by`/`extern`, and **0** custom `axiom` declarations. The count is consistent with the the prior campaign README's "3 declared placeholder sorrys", while `docs/FORMALIZATION.md` still says "source files avoid `sorry`": an integrator/public-doc correction item; `the public repository` was not edited from this slot.
5. **Scope boundary:** the Lean/certificate package formalizes only the finite rational/algebraic core. Complex-`B` holomorphy, `(LOC2*)⇒(O4c)` from the named Balaban/Smith readings `(W),(H),(A),(TL),(B5')`, identification `c_2^∞=B_L`, history independence, and `B_eff≤B_L`/`B_eff=B_L` for actual 4D SU(2) Wilson remain **`OPEN`**; no breakthrough or Clay claim.

---

## 1. Lean formalization detail and statement fidelity

### 1.1 Formalized statements (all `PROVED` in Lean)

| Lean namespace/name | Statement | Fidelity source |
|---|---|---|
| `perfectMatchings`, `pm_one/two/three`, `wick_pairings_total`, `vvccc_cross_counts` | Perfect matchings on 2/4/6 legs are `1,3,15`; total `23`; `vvCCC` split `9+6=15` | a prior report §5.1; a prior report §3 |
| `exact_monomials`, `crude_monomial_bound`, `weighted_monomial_bound` | `4+27+9+48+375=463`; `23·25=575≤1024`; `2·271=542` | a prior report §3 |
| `K_det`, `K_inverse_entries`, `ell_tr` | `det K=23/4`; exact inverse `[[12,-2],[-2,8]]/23`; `½Tr(K^{-1}R)=ℓ(R)` | a prior report §2.1 |
| `cascade_fixed`, `c2_cascade_decomposition` | Affine cascade `r_{j+1}=Fr_j+G` has `r_j−r_*=F^j(r_0−r_*)` and `c₂(j)=B_eff+ℓ(F^j(r_0−r_*))` whenever `Fr_*+G=r_*` | a prior report §2.2 |
| `transient_orbit_closed`, `c2_transient_obstruction` | `r_{k+1}=r_k/2+1`, `r_0=0` gives `r_k=2−2(1/2)^k` and `c₂(k)=B_0+2−2(1/2)^k` | a prior report §5.1; a prior report §5 |
| `scheme_covariance_formula`, `scheme_covariance_at_zero`, `scheme_covariance_at_fixed_point` | `B'=B+s(R)−s(FR)` equals `(B_0−bG)+(ℓ+b(1−λ))R+QR²`; `B'(0)=B_0−bG`; `B'(R_*)=B(R_*)` at fixed point | a prior report §2.1 |
| `fzero_fixed`, `theta_M_fixed`, `finite_jet_B_values`, `finite_jet_straddle` | `f_0(16/5)=16/5`; `f_{θ_M}(3201/1000)=3201/1000` for all `M`; `B` values `149/1000`, `3/20`; conditional rational bracket straddle | a prior report §3 |
| `Q_rank_one`, `local_additive_tail_values` | `(1/8)(361/2048)=(19/128)^2`; `1507/6144−167/384·(1/2)+1/8·(1/2)^2=121/2048`; same at `τ=2/5` gives `14027/153600` | a prior report §2.3; a prior report §6 |
| `cauchy_min_integer_exponent`, `cauchy_min_ceil_exponent` | If `T_{12}≤T_1+T_2` then `T_{12}≤2 max(T_1,T_2)` and `(T_{12}+1)/2≤max(T_1,T_2)` | a prior report Lemma 1; a prior report §2.2 |
| `H`, `H2`, `T`, `S`, `T_shift`, `harmonic_forced_identity`, `harmonic_forced_identity_div` | Exact finite `2S_N=H_N^2−H_N^{(2)}`; shift formula; ratio form | a prior report §4 |

### 1.2 What is deliberately not formalized

- Complex-`B` holomorphy/complexification and the analytic implications `(W),(H),(A),(TL)⇒(LOC2*)⇒(O4c)`: analytic hypotheses and Banach-space estimates are outside the rational/finite core. In Lean they would appear as explicit hypothesis fields, not as proved facts.
- `B_L(13)` transcendental bracket is certified in `c16_certificate.py` by outward rational bounds on `π` (Machin alternating series) and `log 13` (`atanh` series); Lean keeps only the conditional `finite_jet_straddle` theorem taking a rational bracket as hypothesis.
- Actual Wilson `B_eff=c_2(R_*^G)` evaluation, `c_2^∞=B_L`, and history independence are not formalized and remain `OPEN`.

### 1.3 Audit / statement-fidelity findings

1. **Our files:** only `import Init`; no Mathlib; no `sorry`; no custom axioms; compilation clean (`EXIT=0`); axiom outputs standard (`wick_pairings_total` even axiom-free).
2. **Public tree (read-only):** 101 Lean files; 3 code `sorry`s in 2 declared placeholder files; 0 code banned tokens otherwise; no custom `axiom` declarations. The documented count in `docs/FORMALIZATION.md` ("101 Lean source files across 33 module groups") matches the current tree, but its sentence "The source files avoid `sorry`" contradicts the three declared placeholders; `README`/the prior campaign guidance already describes them as 3 declared placeholder sorrys. Integrator should patch wording or list the two files explicitly.
3. **Weighted monomial count:** A prior report prints weighted total `271`; our Lean/Python certificate states the integer-safe form `2·271=542` for the doubled weighted sum (`4+27+9/2+48+375/2=271`). No conflict; convention made explicit.
4. **Finite-range versus general:** Lean theorems `cascade_fixed`, `c2_cascade_decomposition`, `harmonic_forced_identity`, `theta_M_fixed`, etc. are universal over their stated discrete/rational parameters. Python exhaustive enumerations (3,645 grid configurations; matching enumeration; `N=1..70`) are bounded sanity replicates, not the source of the general statements.

---

## 2. Exact certificate log (`c16_certificate.py`)

Run `python3 c16_certificate.py` from this slot. It writes `certificate_output.txt` (44 PASS / 0 FAIL) and `lean_audit.txt`. Highlights:

- **Wick:** matchings `1,3,1,3,15`; total `23`; every one of 23 factor-leg hypergraphs connected; `vvCCC` cross split `{1:9,3:6}`; monomials `463`; `23·25=575≤1024`; weighted `542=2·271`.
- **Cauchy-min/tree:** exhaustive `3×3` grid `(F size 1-2, b_1,b_2)` = 3,645 configurations all satisfy `T_{12}≤T_1+T_2≤2max` and `⌈T_{12}/2⌉≤max`; counterexample `(F={(0,0),(1,1)}, b_1=(0,1), b_2=(1,0))` gives `T(F)=2,T_1=T_2=2,T_{12}=3`, `2max=4<5`; `F=∅` counterexample gives `4>0`.
- **Determinant/cascade:** exact `K^{-1}` and log-series coefficients `1/2Tr M, −1/4Tr M², 1/6Tr M³`; transient model `c₂(k)=B_0+2−2(1/2)^k`; scheme covariance invariant at fixed point with `B_eff=82/35`, while `c₂(0)` takes 4 distinct values over `b∈{0,1,−5,7/3}`.
- **Local plaquette/cascade:** `2×2` rank-one `Q`; additive values `121/2048`, `14027/153600`; matrix cascade values `4075/451584`, `157/2304`, `16537/36864`; mixing gives `90433/57600` vs no-mix `3463/2304≈1.503038`.
- **Finite jet:** certified `B_L(13)` bracket width `1.131×10^{-20}` around `0.149213105997897…`; `149/1000 < B_L(13) < 3/20`; `M=0..12` fixed points and contraction derivatives `<0.51`; `M=100` derivative exact `1/2+(M+1)/6402=1/2+101/6402>0.51`.
- **Harmonic/neutral:** exact identity `N=1..70`; direct double sum `N=25`; neutral forced `W_N=gS_N` at `N=20`; power forcing sums `q=0,1,2` at `N=15`; torus `(ℓ/2+1)^{24}≤ℓ^{24}` for even `ℓ=2..64`, shell count `16n(4n²+1)=(2n+1)^4−(2n−1)^4` for `n=1..29`, winding lower bound.
- **Lean audit:** our files clean (`Init` only, no banned code tokens); public tree counts as above.

---

## 3. Consumer bridge (C16/C17 and existence chain)

- **O4c/LOC2 rational constants:** 23 pairings, 463 monomials, 271 weighted sum, and the Cauchy-min ceil refinement are now kernel-checked and independently enumerated; downstream use should cite `23`, `463`, `271`, `ceil(T_{12}/2)≤max(T_1,T_2)` with the exact conventions here.
- **`c_2`/tail algebra:** cascade fixed-point decomposition, transient obstruction model, scheme covariance, rank-one `Q`, local plaquette values, and matrix cascade are all exact rational theorems/certificates; they support C16/C17 counterexample and consumer arguments without floating-point dependence.
- **Neutral forcing frontier:** Lean `harmonic_forced_identity` proves the finite `(H_N^2−H_N^{(2)})/2` identity universally; report-level asymptotic `(log N)^2` conclusion remains analytic (`PROVED` calculus in a prior report, not a Lean analytic theorem here).
- **Integrator audit item:** correct `docs/FORMALIZATION.md` "avoid sorry" wording or list 3 declared placeholders; keep README public-tree count updated; no public edit was made by this slot.

---

## 4. Red-team notes

- **No overclaim:** Lean statements are finite rational/algebraic identities and conditional straddle; none implies `(O4c)`, `(LOC2*)`, `c_2^∞=B_L`, `B_eff≤B_L`, history independence, or mass gap for actual 4D SU(2) Wilson.
- **No hidden axioms:** our Lean files import only `Init`; `axiom_audit.log` shows no axioms for `wick_pairings_total` and only `[propext, Classical.choice, Quot.sound]` for algebraic theorems.
- **Finite checks are honest:** Python exhaustive checks cover the stated finite ranges; `B_L(13)` bracket is outward rational, not floating point; public audit is read-only.
- **Possible objection:** `grind` is a trusted tactic in Lean 4.37 kernel-checked elaboration; its generated proof terms are kernel-replayed by `lean`, and `#print axioms` confirms only standard axioms. Rejecting `grind` would require replacing proofs by explicit terms, not a mathematical defect.

---

## 5. Reproduction and labels

From this slot directory (Lean 4.37.0-rc2; no Mathlib required):
```sh
lean W38C16_RationalCore.lean       # EXIT=0
lean W38C16_HarmonicCore.lean       # EXIT=0
# axiom audit:
{ echo 'import Init'; tail -n +2 W38C16_RationalCore.lean; tail -n +2 W38C16_HarmonicCore.lean; ... } > AxiomAudit.lean
lean AxiomAudit.lean                # axiom_audit.log
python3 c16_certificate.py           # 44 PASS / 0 FAIL, writes certificate_output.txt, lean_audit.txt
```
Final status: finite/rational core and audit **`PROVED`**; bounded numerical/finite checks as labeled; actual 4D SU(2) Wilson `(O4c)/(LOC2*)`, `c_2^∞=B_L`, history independence, `B_eff≤B_L`/`B_eff=B_L` remain **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
