# report - R1 Red-Team: Opening 21 (Higher-chaos SDPI exact blocks)

**Slot:** report (R1 Red-Team, Opening 21) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (plus `ERRATUM` for located arithmetic/slip corrections). "Actual Wilson" always means the 4D SU(2) Wilson lattice measure at weak coupling along a dyadic tuning; none of the finite/toy statements below is an actual-Wilson theorem.

---

## 0. Verdict at a glance

1. **No actual-Wilson claim in Opening 21 survives or is proved here; all actual-Wilson targets remain `OPEN`.** The audited corpus contains exact finite-dimensional algebra, exact product-Gaussian/product-Haar sector theorems, and small-torus numerics, but no all-`g`, all-chaos, all-order Wilson estimate for `S,A,δ²,ℓ,α,κ` and no Wilson counterexample. The opening's "compressed SDPI bounds" are `OPEN` for actual Wilson.
2. **Independent exact verification passed (`PROVED` finite algebra/arithmetic; `src/checks.py` → `logs/checks.log`, 99 PASS / 0 FAIL).** I independently re-derived and exactly checked: (a) the mode-resolved Gram lemma and its rational strictness/blow-up certificates; (b) the product-Gaussian occupation theorem at `L=4,n=2` for chaos `m=1..4` (all seven constants) and `m=5` `||S||=9/16, eps_X=9/112`, plus all-chaos binary gap formulas for `||S||,eps_X,eps_D` on `n≤4,L≤10`, the exact `m=2` formulas for `δ²_max(n),ℓ_max(n)` (`n≤3,L≤7`), no `m=3,4` exceedance on a small grid, and the binary-reduction inequalities on 106 sectors; (c) product-Hermite seam counts in 2D `(C,I,T)=(4,4,8)` and 4D `(32,32,64)` for `n=2`, the exact `λ_A(S_w)` monomial formula, the annealed expectation identity, and the report explicit 4-link support giving `λ=4`; (d) the RP Gaussian constant-sector arithmetic `A=47/1472, C²=675/1472², D=77/1472, κ=675/3619, δ²=675/124` and legal-torus sequence `κ_2=195075/979459, κ_4=1600/8107, κ_6=16120225/82344353`, all `>675/3619` decreasing to it; (e) two located errata in the report product-Gaussian quadratic model.
3. **Confirmed core claims (with scope corrections):**
   - **Mode-resolved Gram (`PROVED`, finite algebra).** For block-diagonal `(T,T_A,T_B)`, sectorwise `(C_A-α_K)(C_B-β_K)≥δ_K²` is sufficient and `max_K C_B^min(K;C_A) ≤ max_K[β_K+δ_K²/(C_A-α_K)] ≤ β_max+δ_max²/(C_A-α_max) ≤ β_max C_A/(C_A-α_max)`. The exact rational examples `64/15 < 5 < 8` at `C_A=16`, `96/23 < 9/2 < 6` at `24`, multirank `4/3 < 3/2 < 2`, and the mode-blind blow-up `1.10 / 1.11099 / 1.11111` vs `2 / 101 / 1001` at `C_A=11,10.01,10.001` all reproduce exactly. But all 4D alias-block evidence (report) is **first-chaos tree-level linearized Gaussian**; an earlier working report/an earlier working report show first-chaos truncation is not an upper bound for SDPI constants, and report's own path  gives `κ~n^{-0.9}`, not `n^{-2}`. So "compressed SDPI bounds via mode-resolved Gram" is not proved for Wilson; no refutation either.
   - **Product-Hermite blocks (`PROVED` in product-Gaussian model, `NUMERICAL`/toy elsewhere).** The product-Hermite diagonal formula for `D_x` and seam eigenvalues reproduces exactly; the annealed sparse-support family proves an explicit boundary-supported `S_w` lower bound `Ω((L/n')^4 n'^3)`, i.e. `Θ(n'^3)` at bounded aspect ratio and `Θ(n'^4)` once `L/n' ≳ n'^{1/4}`. This refutes aspect-uniform `O(n'^3)` **in the non-Wilson product-Gaussian full-`L²` model**; it does not refute actual Wilson and does not contradict the proved $\Theta(n'^3)$ conditional bound at bounded aspect.
   - **Chaos 2+ defect (`PROVED` exact rational at `m=1,2` product and `m=1` massive; `NUMERICAL` `m=3..5`).** Product Gaussian cumulative `D=4/5` stabilizes at `D=2`: `(1,1/5,1,15/14,1/100,1/16,1/48)`; first chaos misses every SDPI defect. Massive `m²=1` `α` rises `0.94017→0.96186→0.97445→0.98046→0.98419` (`m=1..5`), `δ²,ℓ` peak at `m=3` (`0.020416,0.030341`) then decay; first-chaos truncation is **not** an upper bound for `α,δ²,ℓ` (also product-Haar/SU(2) chaos sectors show first-chaos-only bounds fail for `β,ε_D`). report's all-chaos lower bound `liminf_{m→∞} α_m ≥ 1` for any SPD covariance on the 1D block model is sound (Rayleigh test `v_m=:φ_j^m:`); checking the proof, the Rayleigh ratio tends to `M/n'=a=L/n` (`=2` at `L=4,n=2`), so `α=(1/a)λmax→1` and the `m=1` margin `α_1<1` is destroyed in the all-chaos supremum, though finite-`m` crossing `α_m>1` stays `OPEN`.
   - **Non-Gaussian RP leakage (`OPEN`; exact Gaussian obstruction verified).** The only persistent-`κ` RP witness remains the earlier working reports all-to-all Gaussian `κ=675/3619` (`PROVEN` arithmetic and exact obstruction to positivity/RP/coarse-law-only proofs). No non-Gaussian RP model with persistent `κ≥c>0` on legal tori is constructed anywhere in the audited corpus; conversely no proof exists that non-Gaussianity/local RP rules it out. Exact finite non-Gaussian correlated Ising testbeds (earlier working reports) show `κ` decaying fast in `n'` at fixed `M` and hidden-fibre `C_A^min→∞` at strong coupling; they are non-Wilson toys and do not settle the class question. Hence "non-Gaussian RP leakage" is `OPEN`.
4. **Errata / repairs (`ERRATUM`):**
   - **report product-Gaussian quadratic block law:** `A(g)=3/n'` is a miscount; the correct count gives `A(g)=2+1/n'` (both-inside cubes `(n'-1)n'^3`, splitting cubes `2n'^3`). Consequently the headline `R_coh` remains `(2/3)n'^3`, but `N/(n'^6 A)=n'/(4n'+2)→1/4`, `κ_diag=1/[2n'(2n'+1)]→1/(4n'^2)`, and the bounds `1/(2n'+1)^2 ≤ κ ≤ 1/[2n'(2n'+1)]` give `n'^2κ→1/4`; report's `κ=1/(6n')`, `N/(n'^6A)=n'/6→∞` are false. This agrees with report's material-error flag (I independently re-derived the counts and Cauchy-Schwarz bounds; no public file cites the bad values - grep of `the public repository` found none).
   - **report product-Gaussian quadratic finite formula:** the same `A=2+3/n'` miscount yields `W=n'/(4n'+6)` (`2/11,4/19,8/35,16/67,32/131,128/515`); corrected `W=n'/(4n'+2)` (`2/9,4/17,8/33,16/65,32/129,128/513`). Limit `1/4` and qualitative conclusions unchanged; finite table should not be exported as printed.
   - **Residual certificate gap (inherited, non-fatal):** product `m=2` `δ²=1/100` has an exact rational kernel eigenvalue certificate (`K v=1/50 v`) but no exact rational PSD upper certificate; upper bound is float/algebraic only. Massive `m=2..5` and all `m=4,5` tables are double-precision (`NUMERICAL`), not interval-certified.
   - **report vs report reconciliation:** independently checked; `δ²_max(n)=max{1/[4(2n+1)^2],4n(n+1)Var_{(1/4,1/2,1/4)}(1/(2n+1),1/(2n+2),1/(2n+3))}` is attained at `m=2` and matches sector enumeration for `n=1..3`; at `n=2` the maximum is `1/100` (the second term is `~0.00993<0.01`), and at `L=4,n=2` product `m=2` attains it at sector `(0,0,0,2)`. No conflict found.

---

## 1. Opening 21 claim inventory and red-team verdicts

| Claim / object | Source | Status after audit | Scope / caveat |
|---|---|---|---|
| Mode-resolved Gram identity, per-sector sufficiency, exact≤mode Gram≤mode-blind≤triangle | report §1 (earlier working reports) | **`PROVED`** (finite-dimensional algebra; exact checks §A) | Applies to any orthogonal sector decomposition; no Wilson input |
| 4D `L=8,n=2` all-70-orbit cube/path alias scan; mode-resolved Gram=exact to `8e-16` on cube, `5.9e-5` on path | report §2-4 | **`NUMERICAL`**, not re-run here; lemma/certificates verified | First-chaos linearized SU(2)=lattice Maxwell tree-level alias blocks only; path `κ` exponent `~0.9` not `2`; not Wilson |
| Product-Hermite diagonalization of `S_w`, exact combinatorial seam formula | report §3 (report/SEAM_TERMS) | **`PROVED`** in product-Gaussian model; exact 2D/4D checks §C | Product coarse law `c~N(0,1/2)`, no gauge/non-Gaussian; `|C|=4n^3, |I|=4n^3(n-1), |T|=4n^4` verified in 4D `n=2`; 2D `(4,4,8)` verified |
| Boundary-supported sparse monomial lower bound `Ω((L/n')^4 n'^3)`; two-sided `Θ(n'^3)` at bounded aspect; refutes aspect-uniform `O(n'^3)` in product model | report §3 | **`PROVED`** (expectation/annealing; explicit A `λ=4` verified; `NUMERICAL` upper for `d=2`) | Non-Wilson local Gaussian; does not refute Wilson `O(n'^3)` or actual M2/H2 |
| Product-Gaussian exact sector theorem and exact constants table | report Thm 1; report §2-3; report | **`PROVED`** exact rational (independently recomputed `m=1..5`; `m=6` reference replay) | 1D product Gaussian toy; not actual Wilson |
| Product-Gaussian all-chaos binary formulas: `S_max`, `eps_X=1/(2n+1)`, `eps_D_max=⌊L/n⌋/(8L)`, `m=2 δ²,ℓ` maxima, binary reduction | report §2-3 | **`PROVED`**; exhaustive binary checks `n≤4,L≤10`; `m=2` formula `n≤3,L≤7`; binary reduction 106 sectors | Exact in toy; maxima at degree growing with `L/n` for `S,β,ε_D`, fixed degree 2 for `δ²,ℓ`, degree 1 for `eps_X` |
| First-chaos truncation not an upper bound (`α,δ²,ℓ`; `β,ε_D` also in parts/product-Haar) | report, report/111/117/118 | **`PROVED` exact `m≤2` anchors + `NUMERICAL` `m=3..5`**; product-Haar/SU(2) `PROVED` formulas | Massive `m≥2` numerical; product-Haar `β,ε_D` exact table; actual Wilson OPEN |
| `liminf_{m→∞} α_m ≥ 1` for any SPD covariance on 1D block model | report §0.2/§3 | **`PROVED`** (proof checked: single-site Wick-power Rayleigh quotient → `M/n'=1/a`, `α=(1/a)λmax→1`) | Shows no fixed `α<1` margin survives all-chaos supremum; finite-`m` crossing OPEN; toy |
| SU(2) product-Haar ANOVA `E[χ_i(U)χ_j(V)|UV]=δ_{ij}χ_i(UV)/(i+1)`, coarse rank fraction `1/(i+1)^2` | report §0.3 | **`PROVED`** (quoted algebra; not re-derived here) | Strong-coupling/product-Haar only; tail coarse fraction `~3/P^3`; no Wilson estimate |
| RP Gaussian `κ=675/3619` persistent; legal-torus `κ_n` sequence; `α=47/2, β=77/62, δ²=675/124` | earlier working reports/report/134 | **`PROVED`** exact arithmetic checked §D; `COUNTEREXAMPLE` to universal RP/positivity/coarse-law statements | All-to-all Gaussian, nonlocal/non-Wilson; does not refute actual Wilson |
| Non-Gaussian RP persistent leakage | Opening 21 angle | **`OPEN`** | No non-Gaussian persistent-κ witness; no non-Gaussian exclusion proof; Ising toys show decay or hidden-fibre growth only |
| Compressed SDPI bounds (mode-resolved/compressed κ criterion) | report/132/134, report | **`OPEN`** for actual Wilson; exact criterion `κ=1-λ_min(A^{-1/2}SA^{-1/2})=‖A^{-1/2}CD^{-1}C^*A^{-1/2}‖`, `c_0^{-1}Λ≤κ≤αΛ` **`PROVED`** algebra | First-chaos tree-level evidence not sufficient; no all-`g`, all-chaos, all-order Wilson bound or counterexample |

**External-adaptation note (Cohen one-phase hierarchy).** Alexander Ross Cohen, *One phase or many?* (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`, unrefereed `CLAIMED`, cited via report) concerns equivalence of one-phase/uniqueness/clustering/heat-invariant-vector notions in the an external public claim hierarchy. It is a statement-fidelity/existence-side comparison only; it supplies no bound on `S,A,δ²,ℓ,α,κ`, no product-Hermite or RP leakage input, and is not used as a Wilson estimate here. All Opening 21 calculations above are independent finite-block algebra or finite Gaussian/Ising toys.

---

## 2. Independent exact checks (`src/checks.py`: 99 PASS / 0 FAIL)

Run from repo root:
```sh
python3 the working archive > the working archive 2>&1
```
Sections and representative results (full log `logs/checks.log`):

- **§A Mode-resolved Gram (19 assertions).** Exact scalar blocks `(α,β,δ²)=(8,1,8),(1,4,4)`:
  `C_A=16`: exact=`mode Gram`=`64/15`, global Gram `5`, triangle `8`; `C_A=24`: exact=`mode Gram`=`96/23`, global `9/2`, triangle `6`.
  Blow-up family `(10,0,0)+(1,1,1)`: exact=mode `1+1/(C_A-1)` = `1.10, 1.11099, 1.11111`; global Gram `2, 101, 1001` at `C_A=11,10.01,10.001`.
  Multirank `T=I2`, `T_A=diag(1,1/2)`, `T_B=diag(1/2,1)`, `C_A=2`: exact `4/3`, Gram `3/2`, triangle `2`. 200 random valid scalar block systems satisfy the ordering.
- **§B Product-Gaussian occupation theorem (40 assertions).** `L=4,n=2,a=2`:
  `m=1`: `(β,δ²,ε_D,ℓ; S,ε_X)=(1,0,0,0;1,1/5)`;
  `m=2`: `(15/14,1/100,1/16,1/48;1,1/7)`;
  `m=3`: `(29/28,29/3675,1/32,7/384;3/4,3/28)`;
  `m=4`: `(29/28,1/160,1/32,1/64;5/8,5/56)`;
  `m=5`: `S=9/16, eps_X=9/112` (also reference replay `m=6`: `S=17/32, eps_X=17/224`, matching closed form `1/2+2^{-(m-1)}`).
  Binary all-chaos checks: `S_max` formula and `eps_X_max=1/(2n+1)` on all binary patterns `n=1..4,L≤10`; `eps_D_max=⌊L/n⌋/(8L)` same grid; `m=2 δ²_max(n),ℓ_max(n)` exact formulas `n=1..3,L≤7`; no `m=3,4` exceedance on the checked grid; binary reduction `β(ms)≤β(binary)`, `ε_D(ms)≤ε_D(binary)` on 106 sectors (`L≤4,n≤2,m≤3`). Single-block `m=2` sector gives `β=9/10, ε_D=-1/8` (sector values below 1 / negative are allowed; global `ε_D` is a max over sectors).
- **§C Product-Hermite seam blocks (10 assertions).** 4D coarse geometry `L=3,n=2` (torus offsets `w=0`, `w=(1,1,1,1)`, `w=(1,0,0,0)`): uniform `(C,I,T)=(32,32,64)= (4n^3,4n^3(n-1),4n^4)` per coarse cube. 2D `L=4,n=2`: uniform `(4,4,8)` for all four offsets; single-link `λ=cnt/2`; annealed expectation `L^2(1-p)^{|I|}[(1-p/2)^{|C|}-(1-p)^{|C|}]` matches direct per-cube binomial sum at `p=1/4,1/2,1/3`; report explicit support `A={(0,1;0),(1,3;1),(2,1;1),(3,3;1)}` gives `λ_A(S_w)=4` at `w=0` exactly (matching its 4-link example), and all pair supports have `λ≤4`.
- **§D RP Gaussian arithmetic (18 assertions).** `γ=1/736`, `r=1/46`, `A=47/1472`, `C²=675/1472²`, `D=77/1472`, `S=A-C²/D=2/77`, `κ=C²/(AD)=675/3619=(1-r)²/((1+r)(5+r))`; with `B_c=1/31` (report convention) `β_0=1472/1457`, `β=77/62`, `δ²=675/124=α_Dβ_0κ/(1-κ)²` with `α_D=1472/77`. Legal torus `L=2n+4`: `κ_2=195075/979459`, `κ_4=1600/8107`, `κ_6=16120225/82344353`, all `>675/3619` and decreasing.
- **§E Erratum arithmetic (12 assertions).** For `n'=4,8,16,32,64`: old report `A=3/n'` gives `N/(n'^6A)=n'/6` diverging (2/3,4/3,8/3,16/3,32/3), false; corrected `A=2+1/n'` gives `n'/(4n'+2)` = `2/9,4/17,8/33,16/65,32/129`; report's `A=2+3/n'` gives `n'/(4n'+6)` = `2/11,4/19,8/35,16/67,32/131`; Cauchy-Schwarz bounds `1/81≤κ≤1/72`, etc., with corrected `n'^2κ→1/4`.

**Reference replay in slot (`src/w36118_ref/`, copied from report, attribution).** `verify_exact.py` reproduces all exact rational kernel/PSD certificates (`logs/w36118_verify_exact.log`: product `m=1,2`, massive `m=1` `L=4,8`; `delta²=1/100` kernel only, PSD upper absent as flagged). `product_occupation.py 6` reproduces `logs/w36118_product_occ.log`, confirming `||S||_m=1/2+2^{-(m-1)}`, `eps_X,m=.../7` through `m=6`. Massive `m=2..5` values quoted in §3 are from earlier working reports and were not rerun at `m=4,5` here (only exact `m=1` anchor replay and independent product table), so they remain `NUMERICAL` as labelled by their authors.

---

## 3. Red-team analysis of the four opening angles

### 3.1 Mode-resolved Gram and compressed SDPI bounds
The mode-resolved Gram lemma (report) is pure finite-dimensional quadratic-form algebra and is correct as stated: if the three Riesz forms are block-diagonal in an orthogonal decomposition, operator positivity is equivalent to positivity on each sector; the scalar Gram criterion on sector `K` is sufficient, hence exact threshold `≤` mode-resolved Gram `≤` mode-blind global Gram `≤` triangle. The strictness examples and unbounded blow-up are exact (§2A). The important red-team caveats are:
1. **Sharpness is numerical and -only.** "Mode-resolved Gram equals exact to machine precision" is a `NUMERICAL` observation on 4D `L=8` first-chaos alias blocks (tree-level linearized Gaussian), not a theorem about the compressed SDPI operator at higher chaos or actual Wilson. On per-orbit non-frontier sectors the gap remains (up to `13.3%` cube, `0.78%` path in report's table).
2. **The target operator is not scalar-Gram-controlled by first chaos.** earlier working reports show first-chaos truncation understates `δ²,ℓ,α` in massive Gaussian, and product-Haar/SU(2) product-Haar sectors show first-chaos-only `β,ε_D` fail. A scalar Gram bound with first-chaos coefficients would not be an all-chaos Wilson bound without a uniform chaos-tail theorem, which is `OPEN` (report's SU(2) tail analysis: no `β`-uniform fixed-spin truncation; strong-coupling tails small, linked-cluster/cumulant bound missing).
3. **Path  does not support the `1/n'²` exponent.** report's own first-chaos path fits give `κ~n'^{-0.9}` (2D) and `~n'^{-0.25}` (3D), while cube is `~n'^{-3.0}`; `β-1` is pre-asymptotic on path. This is a warning, not a counterexample to Wilson M2 (different operator/nonlinear measure).
4. **Exact criterion vs numerical proxies.** The exact direct criterion `κ=1-λ_min(A^{-1/2}SA^{-1/2})=‖A^{-1/2}CD^{-1}C^*A^{-1/2}‖` and `c_0^{-1}Λ≤κ≤αΛ` (report) are `PROVED` algebra; the actual Wilson target `κ≤K/n'^2` (or weighted `(W)`) is `OPEN`. The only persistent obstruction is the nonlocal RP Gaussian `κ=675/3619`; no Wilson counterexample is known, and no local finite-range non-Wilson persistent-`κ` model is known (report §4; report Ising shows decay). Compressed SDPI bounds therefore remain `OPEN`, with the mode-resolved Gram lemma useful only as a reformulation/testing tool.

### 3.2 Product Hermite blocks and seam leakage
The product-Hermite calculation is exact for the product coarse Gaussian `c_e iid N(0,1/2)` with independent fine halves `X1=c+r, X0=c-r` (`r~N(0,1/2)`). The projection factor on a degree-`n_e` Hermite monomial cut by a cube is `2^{-n_e}` (indeed the description is equivalent to report `φ0,φ1` product model: `X1=φ1, X0=φ0`). The seam formula
`λ_A(S_w)=Σ_{y:A∩T(y)⊂C(y),A∩C(y)≠∅}∏_{e∈A∩C(y)}2^{-n_e}` was checked in 2D/4D counts and on the explicit 4-link support (`λ=4`). The annealed sparse-support argument is valid: for `A` random with link probability `p`, expected eigenvalue per offset is
`L^4(1-p)^{|I|}[(1-p/2)^{|C|}-(1-p)^{|C|}]` with `|C|=4n^3`, `|I|=4n^3(n-1)` (4D), yielding `Ω((L/n')^4 n'^3)` for `p≈1/(4n^4)`; exact expectation formula verified in 2D (§2C). Red-team scope notes:
- This is a product-Gaussian (non-interacting, non-gauge, non-Wilson) full-`L²` model; the sparse support is boundary-supported (no bulk seam variables) and exploits multi-link monomials, so it does not affect Wilson `(C2)`/H2 directly, nor the local massive-Gaussian `O(n'^3)` at bounded aspect.
- It does show that "boundary support + seam counts + bounded covariance/product law" alone cannot give an aspect-uniform `O(n'^3)` constant: at `L/n'≳n'^{1/4}` the product-model `||S_w||=Θ(n'^4)`. The RP block/fibre Gaussian similarly gives `Θ(n'^4)` at constant aspect (`BL_BOUND`/report §4), but is all-to-all nonlocal.
- Actual Wilson weighted cross-seam `O(n'^3)` at bounded aspect remains `OPEN`; proof needs coarse-fibre locality/common-mode orthogonality (report §7; report/155) and Wilson-specific pinning.

### 3.3 Chaos 2+ defect
Exact checks confirm report/117/118 at all exact-rational points and extend independent product sector enumeration through `m=5`:
- **Product Gaussian:** `α=1` for all `L>n` and all `m` (proved by sector variance; checked); `m=2` gives the only SDPI defect `β=15/14, δ²=1/100, ε_D=1/16, ℓ=1/48`; `m≥3` pointwise terms decrease and cumulative `D≥2` stabilizes. All-chaos `S_max` grows with `L/(n+1)` even though fixed-`m` single-block `S_m=1/2+2^{-(m-1)}→1/2`; `eps_X` cumulative max is already at `m=1`; `eps_D` max at degree `~L/n`; `β` maxima near period-`n` sparse binary supports, `β-1~1/(8n)` scanned/conjectured (report §3; not proved uniformly in `L`). `δ²,ℓ` controlled by `m=2` with `O(1/n²)` scaling.
- **Massive `m²=1`:** exact rational `m=1` anchors `||S||=23547/13585, ε_X=7849/27115, α=110/117, β=880/741, ε_D=139/880`; `m=2` `δ²=1/100` product exact; massive `m=2..5` numbers are `NUMERICAL` (earlier working reports, validated to `1e-8` against `m≤3` exact). First chaos understates `δ²` by `~7×`, `ℓ` by `~10×`, `α` rises monotonically through `m=5` to `0.98419`.
- **All-chaos theorem report:** for any SPD covariance on the 1D block model `M=2L, n'=2n`, the test vector `v_m=:φ_j^m:` gives Rayleigh ratio `(1-q_j^m)/(1-(1/M)Σρ_{x,j}^m)→1/(n'/M)=a`; hence `sup_m α_m≥1`, destroying a uniform `α<1` margin at all chaos. Proof check: `ρ_{x,j}=1` on the `M-n'` cubes avoiding `j`, `<1` on the `n'` cubes containing `j`, so `ρ^m→0`; `q_j<1` for SPD `C` with coarse projection onto a proper subspace; denominator `1-(M-n')/M=n'/M=1/a`, numerator `→1`, so `λmax(T_A,T_0)≥M/n'=a` and `α=(1/a)λmax→1` (for `L=4,n=2,a=2` the limit is `2/2=1`), destroying a uniform `α<1` margin at all chaos.

### 3.4 Non-Gaussian RP leakage
- **Exact RP Gaussian audit (verified §2D).** The report model has `2N` variables `(c_y,d_y)` with covariance `I_{2N}+N^{-1}J_{2N}`, fine cube average `M_fine=ρI_{2N}+[N(3N-2V)]^{-1}Σ_S 1_{2S}1_{2S}^T`, coarse `M_coarse` with `2N-V`; the constant `(e_c,e_d)` mode gives `M_0=ρI_2+γJ_2`, `γ=ρ²/(3-2ρ)`, and in `C_0=[[2,1],[1,2]]`-orthonormal coarse/vertical basis `A=(ρ+γ)/2, C=(-ρ+γ)/√12, D=(5ρ+γ)/6`, hence `κ=(1-r)²/((1+r)(5+r))`, `r=ρ/(3-2ρ)`. At `ρ=1/16`, `κ=675/3619`; legal torus `L=2n+4` gives `ρ_n→1/16`, `κ_n↓675/3619` from above (`κ_2=195075/979459` etc.). Reflection positivity holds since `C_{A,θA}=N^{-1}J≥0`. This is exact and refutes any proof of `κ≤K/n'^2` or `R_coh≤Cn'^2` using only positivity/RP/uniform covariance/coarse-law structure.
- **Non-Gaussian extension (`OPEN`).** The obstruction uses Gaussian conditional projections (covariances). Non-Gaussian RP laws are not covered by the calculation, and no persistent-`κ` non-Gaussian RP witness is constructed in the audited corpus. The exact non-Gaussian testbeds available are: 1D Ising ring block-product (`M=8`, `β=0.1..0.5`, `n'=2..8`; report tables: `κ` drops `~100×` per `+2` in `n'` at fixed `M`, `κ/X_c∈[1.14,3.05]`, `R_coh/M` up to `10^6` larger than `κ`), 2D `4×4` Ising (`R_coh=3.1-5.0` O(1)), and hidden-fibre 1D Ising (`C_A^min` grows exponentially at large `β`, earlier working reports). These show non-Gaussian models can have large raw coherence, hidden fibre-gap failure, or decaying direct leakage, but none gives persistent `κ` at legal growing tori. Conversely, no theorem uses non-Gaussianity/compactness locality to rule it out. Thus "non-Gaussian RP leakage" is `OPEN`; the Gaussian RP witness remains the sharpest class obstruction, and actual Wilson requires local curvature/pinning not present in either model.

---

## 4. Located errata details (`ERRATUM`)

1. **report §2.1 (product-Gaussian quadratic block law).** In the model of one coarse link pair `(φ0,φ1)` with `c=(φ0+φ1)/√2`, `d=(φ1-φ0)/√2`, `g(c)=c²-1`, `2n'^3` splitting cubes and `(n'-1)n'^3` cubes containing both fine links contribute:
   `A(g)=[2n'^3·(3/2)+(n'-1)n'^3·2]/n'^4 = 2+1/n'` (not `3/n'`).
   Then `W(g)=N/(n'^6A)= [n'^6/2]/[n'^6(2+1/n')]=n'/(4n'+2)→1/4`, `κ_diag=W/n'^2=1/[2n'(2n'+1)]→1/(4n'^2)`, and Cauchy-Schwarz gives `1/(2n'+1)^2≤κ≤κ_diag` (since `α≤1` on this product sector; exact `α=1`), so `n'^2κ→1/4` bounded. The old `κ=1/(6n')`, `κn'^2=n'/6→∞`, `N/(n'^6A)=n'/6→∞` are wrong (they used `A=3/n'` and dropped the `D^{-1}` compression; note even the old diagonal formula `N/(n'^6A)` should equal `κ_diag` not `κ`). At `n'=4`: corrected `W=2/9=0.2222` vs old `2/3=0.6667`; corrected `κ∈[1/81,1/72]=[0.01235,0.01389]` vs old `1/24=0.04167`.
2. **report §2 (same model).** `A=2+3/n'` is the same miscount; corrected `A=2+1/n'`, so `W=n'/(4n'+2)` (not `n'/(4n'+6)`): values `2/9,4/17,8/33,16/65,32/129,128/513` at `n'=4,8,16,32,64,256` (not `2/11,4/19,8/35,16/67,32/131,128/515`). The limit `1/4` and the qualitative verdict that product Gaussian leaves `(W)` intact survive unchanged. report's `A_0=( (n'+2)^2-1)/n'^2` for the Wilson single-plaquette trial is a separate formula; report's corrected `A_0=(n'+1)(n'+3)/n'^2` (same algebra: `(n'+2)^2-1=n'^2+4n'+3=(n'+1)(n'+3)`) is identical, so no conflict there.
3. **earlier working reports/report confirmed; no error found.** The 4D seam counts, product sector table, `δ²/ℓ` `m=2` maxima, and the RP arithmetic all reproduced exactly. Minor non-load-bearing: report's phrase "eps_D max attained at chaos degree ceil(L/n)" agrees on tested grid; `eps_X` max for degenerate `L=n` is strict (`1/16` at `L=n=2`), so its formula should be quoted with `L≥n+1`; report states this.

---

## 5. Files and reproducibility

All under `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this red-team report.
- `src/checks.py` - independent pure-stdlib exact checks (§A-E), `logs/checks.log` (`SUMMARY PASS=99 FAIL=0`).
- `src/probe_product.py` - exploratory exact sector table driver (reproduces `L=4,n=2` `m=1..4` table).
- `src/probe_seam2d.py` - exploratory 2D seam search.
- `src/w36118_ref/` - read-only copy of report `src` used for reference certificate replay; `logs/w36118_verify_exact.log`, `logs/w36118_product_occ.log`.
- External credits (context only, no external files copied): report survey credits; Alexander Ross Cohen, *One phase or many?* (2026-11-27, URL above, unrefereed `CLAIMED`); internal sibling reports credited in §0/§1.

**Reproduce:**
```sh
cd [redacted]/yang-mills
python3 the working archive > the working archive 2>&1
cd the working archive
python3 verify_exact.py > ../../logs/w36118_verify_exact.log 2>&1
python3 product_occupation.py 6 > ../../logs/w36118_product_occ.log 2>&1
```

---

## 6. Bottom line for Opening 21

Actual 4D SU(2) Wilson compressed SDPI bounds remain **`OPEN`**. The opening's exact finite blocks are real and now independently checked: mode-resolved Gram is exact finite algebra with verified strictness/blow-up examples; product-Hermite seam blocks give exact product-model counts and a boundary-supported `Ω((L/n')^4 n'^3)` sparse family; product-Gaussian chaos `m=1..5` exact table confirms first-chaos truncation is not an upper bound and `m=2` gives the entire stable SDPI defect; the RP Gaussian obstruction `κ=675/3619` is exact arithmetic and legal-torus monotone. But all positive estimates fail at actual Wilson: no uniform all-chaos `α,β,δ²,ℓ,κ` bound, no non-Gaussian persistent-leakage verdict (`OPEN`), and the 4D alias/mode-resolved Gram sharpness remains first-chaos tree-level `NUMERICAL`. Two report product-Gaussian quadratic formulas (`A=3/n'`, `A=2+3/n'`) are refuted and repaired to `A=2+1/n'`; no public text carries the wrong values. No top-tier/a breakthrough; nothing here proves or refutes the Clay mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
