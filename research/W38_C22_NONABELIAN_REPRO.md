# report - Independent C22 reproduction, nonabelian `BP_loc` proof closure, and nonabelian full-support forward separators

**Slot:** report (Campaign C22, F2 Formalization/Reproducibility) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `OPEN`; audit flags `AUDIT`/`ERRATUM`.

---

## 0. Verdict card

1. **Actual 4D SU(2) Wilson / Clay status unchanged: `OPEN`.** No actual finite-β Wilson bridge input (`SC-W*`, `FT-W*`, level-uniform Gram rates, total-trace/FVC budget, `(H2)_diag`, `BP_loc`) is proved or refuted here. All separators below live in constrained pure-link/layered classes; all counterexamples are finite positive transfer spectra.
2. **Clean independent rerun packaged (`187 PASS / 0 FAIL`).** `reproduce_c22.py` re-derives from displayed formulas and exact rational/decimal arithmetic, without importing any prior agent code or reading files:
   - FVC/FT-W constants: `2/137`, `2/2055`, `η*=e^{1/2055}−1=4.867364226148e−4`, distinct `1−e^{−1/2055}=4.864996255275e−4`, `t_*=0.000486854994`, per-torus roots `t_i=(9.13242517e−4, 1.82815764e−3, 3.66303649e−3, 7.35320720e−3)`, `t_*/η*=1.000243605`;
   - Theorem A envelope `f(X)≤b≤g_M(X)`, closed-form `x_M(c)` to 40 digits, all `M=1,2,4,7,8,16,64,1000` table rows and `x_min(M)=ln(M/t_M)` values;
   - literal FT-W counterexamples A-D (`D=7.493930460, 28.223246219, 10.359816761, 29.948308228`), report rational witnesses (`5.784937, 24.904445`), report rational A (`8.816800`), and repaired-budget rejection;
   - `Γ∞(5.5)=181.826416658`, `exp(11)/Γ=329.29`, `Γ∞(1/2)=2.384231029`, `Γ∞(1)=4.768462058`, sharp dyadic products, `K1*=1/2`, boundary `K0+10K1=11`, level non-uniformity counterexamples;
   - finite-group reverse counts for 20 groups `N_G=|Hom(Z^4,G)|` (incl. `Q8:736`, `2T:5856`, `Heis3:26001`, `A5:5820`, `S4:2016`), `Q8` conjugation orbits `376=16·1+360·2`, restricted-Ω thresholds;
   - nonabelian full-support density identity, exact Q8/S3 character variances and conditional expectations, tiny exact density enumeration;
   - nonabelian `BP_loc` local-fiber invariance on `2×2` coarse tori (`Q8:20480`, `S3:3888` flat configurations).
3. **Nonabelian `BP_loc` extension is `PROVED` (closes report's `PROOF SKETCH WITH GAPS`).** report Lemma D already contains the correct proof; we supply the missing details (factorization over disjoint block paths + piecewise-constant coarse-to-fine gauge lift + constant fiber mean for local gauge-invariant `f`) and an exact finite certificate for nonabelian `Q8,S3` (§2).
4. **New theorem: full-support forward separator for every nontrivial finite group `G` (including nonabelian).** Extends the public report Thm 4B from finite abelian to all finite groups (§3): latent `τ∈G` uniform with central noise `δ_e + uniform`; positive density relative Haar; local product-Haar; `D=0` (`E/FVC`); coarse `(H1)` `BP(n_0,1)`; exact complex character variance `Var(fχ)=1/|S|+(1−1/|S|)m²` (proved via matrix Schur orthogonality, not multiplicativity); real-part variance `≥m²/2`; `E'≤(1−b ^{−2})^{−2}n_0/L_0`; composite split forces `C_AΓ ≥ (1−b^{−2})² v (L_0/n_0)→∞`, with `v≥m²/2` for every nontrivial finite `G`. Thus `E+FVC+(H1)+RP ⇏ (H2)_diag` in a full-support positive-density pure-link class for every nontrivial finite group (incl. `Q8,2T⊂SU(2)`, `S_3,S_4,A_4,A_5,Heis_3`). `BP_loc` in these full-support laws remains `OPEN` (the trial `f` is a global winding-line average, not a Def.-83 local function).
5. **Errata/reconciliation found by independent audit** (§4): report `log Γ∞` series is missing a factor `2^r` (and radius `|a|<1`, not `<2`); report/342 protect old lossy SC-W closure constants while report's sharp closure is authoritative; report's phrase "exact product certified `0.025754`" is a mislabel (that is the rigorous majorant; exact product is `≈0.06279`); report table row `(K_0,K_1,n_0)=(0,4,2)` violates its own `n>K_1` validity at first level; report optimizer table uses the old closure, not report's.

---

## 1. Reproducibility package and audit scope

**Run command (no third-party packages, no network, no file reads):**
```sh
python3 reproduce_c22.py > reproduce_c22.log
```
`MANIFEST.md` lists exact stdlib imports (`sys, math, platform, itertools, fractions, decimal`), Python version tested (3.9.6, Darwin arm64), SHA-256 hashes, artifact list, and reproducibility notes. Output ends `TOTAL PASS=187 FAIL=0 / ALL report CHECKS PASSED`, exit 0.

**Independent scope.** All checks recompute from formulas displayed in report/338/342/344/175 and report; no author code is imported or copied into `reproduce_c22.py`. Prior scripts (`report/checks.py`, `report/checks.py`, `report/checks.py`) were not re-executed wholesale; our harness independently reconstructs their load-bearing constants/identities. Exact rational `ln` intervals (`atanh` series) are used for the key inequality certificates (FVC constants, trace-envelope inequalities, `eta`), and 80-digit Decimal arithmetic plus explicit analytic tail bounds for products; no floating-point value is used as an exact proof step. **No missing artifact or non-stdlib dependency was found** in the C22 computation chain; all required inputs are displayed formulas and finite group tables, reconstructed inside the script. External inputs: none new; report survey status and credits unchanged (see report/344); this report makes no new external claim.

---

## 2. Theorem A (nonabelian `BP_loc` for flat-constraint finite-group separators) - `PROVED`

**Setting.** Let `G` be a finite group, `|G|=q≥2`, `b=2^k`, coarse torus `Λ_{L_0}^4`, fine torus `Λ_{bL_0}^4`, `c_b` the straight-path block map (disjoint block paths of length `b`; unused fine links are unconstrained). Let `μ_G` be product Haar on fine links conditioned on `c_b(U)` flat (`W(U)=1{c_b(U)∈F}`, `F={flat coarse connections}`). Write `n_j=2^j n_0`, `n_k=b n_0`.

**Theorem.** `μ_G` satisfies `(H2)` with `(C_{A,j},C_{B,j},Γ)=(1,1,1)`, `BP_loc(n_k,1)` with exponent `ε=(n_0/L_0)^4`, and fails full `BP` and `(H1)`; its defect is `D=15 log(N_G/q)`, `N_G=|Hom(Z^4,G)|`.

**Proof of `BP_loc` (fills report's gap; recovers report Lemma D).** Put `Z(U):=[h(c_b(U))]`, the conjugacy class of the four coarse holonomies. (i) For every fine cube `V_x` of side `n_k`, choose a coarse basepoint outside the `(n_0+1)`-wide coordinate window touched by `V_x` (possible since `L_0≥2n_0+4`); the four coarse coordinate loops through it lie outside `V_x`, so `Z` is outside-cube measurable. (ii) Let `𝒱_0={g∈L²(μ_G): E[g|Z]=0}`. Since `P_xg=E[g|outside V_x]`, the tower property gives `E[P_xg|Z]=E[g|Z]=0`, hence `P_x` and `K=L_f^{-4}∑_xP_x` preserve `𝒱_0`. (iii) **Local mean lemma:** for every zero-mean local real gauge-invariant `f`,
`F(V):=E_Haar[f|c_b(U)=V]` is constant on `F`. Proof: `c_b(U)` is the collection of products along pairwise disjoint block paths, so under Haar the block products are independent uniform and the conditional law factorizes across coarse links. Hence `F(V)` depends only on `V` restricted to coarse links whose block paths meet the support of `f` (and not on unused fine Haar links). On the contractible coarse projection of a local support, any two flat connections `V,V'` are related by a coarse gauge transformation `g` on that projection; lift `g` piecewise-constantly to fine vertices (assign `g(x)` to all fine vertices in cell `x`, identity/continuation outside). Haar invariance plus fine gauge invariance of `f` maps the fiber over `V` to the fiber over `V'` while preserving `f`, so `F(V)=F(V')`; averaging over `V∈F` gives `F(V)=μ_G(f)=0`. Thus `E[g|Z]=E[F(V)|Z]=0` for zero-mean local `g`. (iv) If `g∈𝒱_0`, `F_g(V):=E_μ[g|c_b=V]` is gauge-invariant (since `g` and `μ_G` are), hence a function of `Z(V)`, so `F_g=E[g|Z]=0` by tower. Therefore `μ_G(Var(g|c_b))=‖g‖²` and `E^c_{n_0}(F_g)=0`. Applying `S(n_k,n_0;1,1)` to `g∈𝒱_0∩L²_0` gives `E'_{n_k}(g)=L_f^4n_k^{-4}⟨g,(I−K)g⟩≥‖g‖²`, i.e. `⟨g,(I−K)g⟩≥(n_k/L_f)^4‖g‖²`. Spectral theorem gives `‖K^t g‖≤(1−ε)^t‖g‖`, `ε=(n_k/L_f)^4=(n_0/L_0)^4`, for all zero-mean local `f`. ∎

**Nonabelian finite certificate (`reproduce_c22.py §6`).** On a `2×2` coarse 2D torus with `b=2`, all flat coarse configurations are enumerated: `|F|=|G|^3|Hom(Z^2,G)|` gives `20480` for `Q8` and `3888` for `S3` (matches `N_{Q8}=40`, `N_{S3}=18` 2D). For local gauge-invariant loop observables (one path link + unused Haar links; full block path + one Haar link), the exact conditional expectation given every coarse link value `V_e` is constant `0` over all `V_e` for both nonabelian groups, confirming the local-fiber lemma with exact rational arithmetic.

---

## 3. Theorem B (full-support forward separator for every nontrivial finite group) - `PROVED` class theorem

Let `G` be any nontrivial finite group, `q=|G|`, `b=2^k≥2`, coarse 3D side `L_0` even, fine side `M=bL_0`, `n_0≥2`, `n'=bn_0`, `S={y∈(Z_M)^2:(y_2,y_3)∉(bZ_{L_0})^2}`, `|S|=M^2−L_0^2=(1−b^{-2})M^2`. Fix `m∈(0,1)`.

**Spatial slice `μ_sp`.** Draw `τ∈G` uniformly. Conditionally draw independent `σ_y∈G`, `y∈S`, with
`Pr(σ_y=τ ε | τ)=(1+(q−1)m)/q` if `ε=e`, and `(1−m)/q` if `ε∈G\{e}`.
On each non-path line `ℓ_y` draw its `M` links i.i.d. Haar on `G` conditioned on ordered line product `∏_{e∈ℓ_y}U_e=σ_y`; all other spatial links are i.i.d. Haar independent.

**Lemma B1 (`PROVED`).** For every finite group `G` (abelian or not):
1. `μ_sp` is `G`-gauge invariant with strictly positive density w.r.t. product Haar bounded by
   `(1−m)^{|S|} ≤ dμ_sp/dU_Haar ≤ (1+(q−1)m)^{|S|}`;
   every link set meeting each `ℓ_y` in a proper subset (in particular every contractible box of side `<M`) is exactly product-Haar; `c_{b*}μ_sp` is product Haar on `Λ_{L_0}^3`.
2. For every nontrivial irreducible character `χ` of `G` (degree `d_χ`, representation `ρ_χ`), with `f_χ=|S|^{-1}∑_{y∈S}χ(σ_y(U))`:
   `E f_χ=0`, `E[f_χ|c_b]=0`, and
   `E|f_χ|² = 1/|S| + (1−1/|S|)m² := V(m) ≥ m²`.
   Consequently for any real class function `g=Re χ` or `Im χ`, `Var(g)≥V(m)/2≥m²/2` (and `Var(g)=V(m)` when `χ` is real-valued, e.g. Q8 2D, S3 standard, A4 3D, sign).
3. `E^{(3D)}_{n'}(f_χ)≤(1−b^{-2})^{-2} n'/M`.

**Proof.** (1) Conditional on `τ`, each `σ_y` has density `qw(σ_yτ^{-1})` relative to uniform with `qw(g)∈{(1+(q−1)m),(1−m)}`; projecting i.i.d. Haar links to their ordered product preserves uniformity, so joint density ratio is `q^{-1}∑_τ∏_y[(1−m)+mqδ_{σ_y,τ}]` (exact identity in §5 log for `S_3,s=2`), giving the two bounds. A proper subset of links on a line has Haar marginal because the remaining links absorb the fixed product uniformly (valid in any finite group); `c_b` reads block-path links disjoint from non-path lines and i.i.d. Haar, yielding product Haar.
(2) Since `∑_{g∈G}ρ_χ(g)=0` and noise is central (`δ_e` plus uniform), `Eρ_χ(ε)=m I`; therefore `E[χ(σ_y)|τ]=Tr(ρ_χ(τ)Eρ_χ(ε))=mχ(τ)` (does not require multiplicativity of `χ`). Orthogonality `E_τ|χ(τ)|²=1`, `E_σ|χ(σ)|²=1` gives `E fχ=0`, and conditional independence given `τ` gives `E[χ(σ_y)\overline{χ(σ_{y'})}]=m²E|χ(τ)|²=m²` for `y≠y'`; expanding `E|fχ|²` gives `V(m)`. For complex `χ=u+iv`, `E u²+E v²=V(m)` and `Eu=Ev=0`, so one of `u,v` has variance `≥V(m)/2`; for real-valued `χ`, `V(m)` itself.
(3) A cube of side `n'` meets at most `n'^2` lines; for each, conditioning on cube links leaves at least one link of `ℓ_y` outside, whose Haar product makes the conditional line product uniform, so `P_xχ(σ_y)=Eχ=0` and `‖χ(σ_y)−P_xχ(σ_y)‖_2=‖χ‖_2=1` (and `≤1` for `g`). Averaging `M^3` translates gives `E'≤(n')^{-3}M^3(n'^2/|S|)^2=(1−b^{-2})^{-2} n'/M`. ∎

**4D layered law and separator (`PROVED`).** On `Λ_M^4`, take temporal links i.i.d. Haar independent and each time slice an independent copy of `μ_sp`; no temporal plaquettes. Full support/positive density on all 4D links; every contractible 4D box is product-Haar; reflection positivity holds across time planes; rank-one temporal transfer gives `θ_i≡0`, `D=0` (`E` and FVC exact); coarse pushforward is product Haar, so `BP(n_0,1)` (`(H1)`) holds. Set `f_4(U)=g(U|_{t=0})` for a nontrivial real class function `g` with `v=Var(g)>0` (choose `g=Re χ` or `χ` real; `v≥m²/2`). Then `E[f_4|c_b]=0`, `μ(Var(f_4|c_b))=v`, `E^c_{n_0}(F_{f_4})=0`, and the exact 4D slice count gives `E'^{4D}_{n'}(f_4)=E^{(3D)}_{n'}(g)≤(1−b^{-2})^{-2}n_0/L_0`. Hence any composite split `S(n',n_0;C_A,C_B)` forces
`C_AΓ ≥ (1−b^{-2})² v (L_0/n_0)` (with `v≥m²/2`; for real-valued `χ`, `v≥m²`). Along diagonal `L_{0,k}→∞`, the dyadic composition lemma gives `C_AΓ→∞`, contradicting uniform `(H2)_diag`. Examples: `b=2,m=1/2`: bound `≥9L_0/(64n_0)` for real character (`9L_0/(128n_0)` under universal `v≥m²/2`); `b=4`: `225L_0/(1024n_0)` real (half with universal v). Thus `E+FVC+(H1)+RP ⇏ (H2)_diag` in a full-support, positive-density, locally-Haar pure-link class for **every nontrivial finite `G`**, including nonabelian `Q8,2T⊂SU(2)`, `S_3,S_4,A_4,A_5,Heis_3`. `BP_loc` remains `OPEN` here (trial `f_4` is global winding-line average, not Def.-83 local). Exact tiny checks (`S_3,s=2` density identity/bounds; `Q8` and `S_3` exact variances and conditional character means) pass in `reproduce_c22.py §5`.

---

## 4. Independent audit, reconciliation, errata

- **E1 (`ERRATUM`, report §3.1).** Printed `log Γ∞(a)=∑_{r≥1}(−1)^{r+1}a^r/[r(2^r−1)]` omits the factor `2^r`. Correct:
  `log Γ∞(a)=∑_{r≥1}(−1)^{r+1}2^r a^r/[r(2^r−1)]`, radius `|a|<1` (not `<2`), since `Γ∞(a)=∏_{r≥0}(1+a2^{-r})` has zero at `a=−1`. At `a=1/2`, printed series gives `≈0.46`, correct series gives `0.868876653`, matching `Γ∞(1/2)=2.384231029`; at `a=5.5` the product value `181.826416658` is unaffected.
- **E2 (`AUDIT`, SC-W constants).** report (`K=K_0+2K_1+4C_A^0K_1/m`) and report (`K(u)=K_0+2K_1+4uK_1/m`) optimize the older report closure. report's sharp closure is `C_B^*(n)=(1+K_0/n)(1+rK_1/(n−K_1))`, `r=u/m`, `K∞=K_0+rK_1`, validity `n>K_1`. Exact dyadic product at `(K_0,K_1,n_0,a)=(0,1,2,0)`: `m=φ`, `u=φ²`, `K∞=φ`, `log P=1.805710`, `P=6.08429`, `ϖ_exact=0.0627909`, vs leading `0.0757393` and report rigorous bound `exp(2K∞/n_0+8rK_1²/(3n_0²))` giving `0.025754`. report's "exact product certified 0.025754" is a **label error**: `0.025754` is the rigorous majorant (valid certified bound); exact product is `≈0.06279`. report's `u_ex=3.040413, K_ex=7.9604, ϖ_ex=0.004661` is under the old closure and should not be quoted as sharp report constant.
- **E3 (`ERRATUM`, report table row).** Row `(K_0,K_1,n_0,a)=(0,4,2,0)` has `n_0=2≤K_1=4`, violating the sharp closure condition `n>K_1` at the first dyadic step (denominator `n−K_1≤0`); its `m,u,K∞,ϖ` values are formal leading-objective only unless early levels are absorbed/start level shifted. Rows with `n_0>K_1` reproduced exactly (e.g. `(0,1,2)`, `(0,1,4)`, `(0,2,4)`, `(1,1,2)`, `(0,0.5,2,0.5)`).
- **E4 (finite-group counts).** All 20 group counts reproduced exactly; `N_G≥6q k(G)−8q+3` verified on all 20; minimum ratio `N_G/q=8` unique at `Z_2`, giving sharper universal `D≥45ln2=31.191623` than the public report's `15ln(5/2)=13.7439` (both valid; public bound not sharp). `Q8` orbit count `376=16·1+360·2` verified; `N_Ω=9` minimal restricted-Ω failure for `Q8` (`D=15ln(9/8)=1.766746>2/137`) consistent with report.
- **E5 (literal FT-W witnesses).** Exponential A-D and rational witnesses all reproduced; report, report and report use different `ℓ_0`/state conventions (`D=5.784937, 8.816800, 24.904445, 29.948308` etc.); all are valid and mutually consistent; no contradiction.
- **E6 (`BP_loc`).** report downgraded nonabelian `BP_loc` to `PROOF SKETCH WITH GAPS`; report Lemma D proof is valid and is completed in §2 with exact certificate; status upgrades to `PROVED` in the constrained pure-link class. This does not touch actual Wilson `BP_loc` (`OPEN`).

---

## 5. Exact labels (final)

- `PROVED`: Theorem A nonabelian `BP_loc` proof + exact finite certificate; Theorem B full-support forward separator for every nontrivial finite group (class theorem); all exact arithmetic/enumeration identities in `reproduce_c22.py` (**187/187 PASS**); error `D=15log(N_G/q)` and `N_G` table.
- `PROVED-CONDITIONAL`: `SC-W*`/`FT-W*` implications conditional on open Wilson inputs (quoted; constants reconciled in §4).
- `COUNTEREXAMPLE`: literal `FT-W` finite positive spectra A-D and rational witnesses; reverse/forward finite-group separators in constrained pure-link classes (not finite-β Wilson).
- `NUMERICAL`: sharp dyadic product values and optimizer decimals (with rigorous tail/interval bounds as stated).
- `OPEN`: actual 4D SU(2) Wilson `SC-W*`, `FT-W*`, uniform Gram rates `(M1)-(M4)`, total-trace/FVC/gap/multiplicity inputs, `BP_loc` for actual Wilson and for full-support forward laws, `(H1)+(H2)+BP_loc ⇒ E`, Clay mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
