# report - Consumer-chain existence audit: `O4c / c2 / T / (SI+) / CFN / p-dilation / I1 / OPE / UV-OS / Ward`

**Slot:** report (Consumer Chain Existence, cross-wave support) · **Snapshot:** 2026-12-23 (report in progress; report opening 28-34 platoons mostly skeletons - see §1)

**Labels (strict):** `PROVED` = complete elementary argument or exact algebra/arithmetic checked in `chain_audit.py`; `PROVED-CONDITIONAL` = proved from explicitly named hypotheses/readings; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite arithmetic only; `COUNTEREXAMPLE` = stated model class (never actual Wilson unless stated); `OPEN`; `RED FLAG` = misleading/invalid inference. No unconditional actual 4D SU(2) Wilson claim is made.

---

## 0. Executive verdict

1. **The mission string is not a single implication chain.** It names three conditionally separate branches that meet only at the final Clay target, plus one independent finite-size/dilation branch:
   - **Branch A (UV/flow, L10):** `(B1)-(B3)(d), B5′, F1-lin, CH2` + `OC = (O4a)+(O4b+)+(O4c)` → repaired Theorem T under **`(SI+)`** → CFN normal form → conditional `T1` forward containment (`B_eff≤B_L`) or `T2` two-sided normal-form window (`B_eff=B_L`). Literal raw-coordinate pointwise `(E1)`/`T3` additionally needs `c_2(R_*^G−L^kR_*^G)≡B` for every `k` (transient vanishing); literal L10 remains `OPEN`.
   - **Branch B (`p-dilation`):** exact dilation-defect algebra `D_N−D_K = 16ρ(S)−ρ(2S)` on canonical finite-size residuals; for `p<4`, `(R_p^D) ⇔ (R_p)` with constants `16+2^p` and `1/(16−2^p)`; `p=4` is a resonance (log loss, exact positive-partition counterexample); transfer to the seed `E` needs an independent seed or `(UPT)`. This branch is **orthogonal** to Branch A and does not supply `(R_0)`, `E`, or any OS input.
   - **Branch C (UV→continuum→OS/Ward):** printed-Balaban containment `Thm 4.8(i)-(iv)` → UV stability `Thm 4.8(v)` (needs `0<β_B≤1/7` and the Remark 4.7 proof reading) → §5-6 marked-source/field readings → continuum Schwinger distributions `Thm 5.50` → scalar short-distance law `Thm 7.25` → **`(I1)`** → OPE `Thm 7.43`; **`(I2)`** (`R_ν` OPE + exact `d_C≤5` coincident subtraction + extended `(I1)`, `σ<2`) → `(IB)` → `(FT)` → **Ward/stress `Thm 8.46`**; `E` → `E4_coord`; `E+(I2)` → `E1_scalar`; OS Hilbert space → scalar Wightman; frame `E1`, sharp-time fields, contacts/full OS remain `OPEN`.
2. **No actual-Wilson node closes; no breakthrough result is claimed.** All 445 checks in `chain_audit.py` verify exact rational/numeric algebra, counterexample arithmetic, and the 72-node DAG; they do not prove any new analytic estimate for 4D SU(2) Wilson. Clay problem `OPEN`.
3. **No edge exists from Branch A (L10/CFN) or Branch B (p-dilation) to `I1`, `OPE`, `UV-OS`, `Ward`, `E` or `R_0`** (verified H4-H6, H20). Closure of L10/c_2 would give a UV-tubing/flow-containment engine only - not UV transfer, not OS axioms, not a mass gap. Conversely the OS/Ward chain gives no `B_eff`, no `(SI+)`, no `(O4c)`.
4. **Critical corrections that survive the audit:** (i) Theorem T is false under `(SI)` alone; explicit step-dependent `θ_k` model gives `B_eff(k)=3/10` vs `4/5` (`COUNTEREXAMPLE`, report); repair `(SI+)` (`c_{2,k}≡c_2`) restores the conditional proof. (ii) The asymptotic version of `(SI+)` must be a **uniform `O(1/u_k)` coefficient deviation** (hence `O(1/u_k²)` in `β`), not merely convergent step dependence: `θ_k=2^{−k}` still fails at fixed `k` (`ratio→10^{38.8}` at `k=10,u=10^{120}`; check C6). (iii) `T1`, `T2`, `T3/literal (E1)` are inequivalent targets with different root sets (`H9-H11, H23-H24`). (iv) Canonical `p<4` inversion needs thermodynamic normalization `G_r=o(S^4)` to kill the quartic kernel; without it `(R_p^D)⇏(R_p)`. (v) Smith's `varpi` is too large to be a density floor (`c_ϖ<7A_0/4` vs large-field suppression exponent `7A_0/4`); any per-cell floor needs `c_eff≥7A_0/4`. (vi) `d_C≤5` coincident subtraction, not `w≥7` parity, is the load-bearing OPE hypothesis for `σ<2`.
5. **Circularity:** the graph is acyclic (`H3`); six candidate circularity patterns (§4) are blocked. The remaining gaps are missing inputs/readings, not cycles.

---

## 1. report snapshot and what was re-checked

At the audit snapshot the report platoons for this chain were not complete:
- **Skeletons only** (`REPORT.md` 6-25 lines, "IN PROGRESS"): openings 28 (`report..255`), 29 (`report..262`, except an earlier working report), 30 (`report..273`, except an earlier working report artifacts), 31 (`report..282`), 32 (`report..291`, except `report/287`), 33 (`report..300`), 34 (`report..309`), 39 (`report..354`), reserves `report/424/426/427`.
- **Substantive report material used:** an earlier working report external survey (unchanged external baseline: an external public claim October package `319ecd5`, Shoal #8/#11, Alpöge-Sussman cite-only, no 4D gap); an earlier working report (Opening 29: spectral/Abel tail classification, Dini forcing frontier, hidden-attractor counterexamples, scheme covariance erratum to `C2_UNIFORM`; actual Wilson `OPEN`); an earlier working report (Opening 32: exact weighted-floor/martingale classification, `varpi` density-floor obstruction, exact channel power `σ=7−min(d_C,w)`, `w=6`/order-1 parity correction; actual Wilson `OPEN`); an earlier working report (Opening 32 bridge: sharp floor criterion `m≤C min q_{j,N}`, `σ_res=max(7−w,6−m+κ)`, `m_min(κ)=⌊4+κ⌋+1`, `κ<1` window; 20,779 checks reported); an earlier working report partial `cfn_bridge_checks.log` (78 PASS / 13 FAIL, in-progress; report still skeleton) and `consumer_map.csv` (15-node/17-edge map, its checks report cycle FAIL - superseded by this report's 72-node DAG and `chain_audit.py`).
- **Consequence:** this report audits the report baseline plus the above report partial results against the primary TeX/corpus statements; it is the reference inventory for openings 28-34. `§6` lists what will be re-checked when the report platoon reports finalize.

---

## 2. Chain inventory (node-by-node)

The machine-readable DAG is `chain_roots.json` (nodes with status, edges with justification tags, root sets). Key nodes:

### 2.1 Branch A - O4c / c2 / T / (SI+) / CFN

| Node | Content / dependency | Status | Missing implication / caveat |
|---|---|---|---|
| `(B1)-(B3)(d)` | Balaban structural inputs as printed | `PROVED-CONDITIONAL` (print-audited at OCR/page-header level, earlier working reports) | Locators: B1 cite `Bal85v` not `Bal85b`; B2 literal `C^{-1}`/`(3.132)` not load-bearing and bypassed by Lemma 4.22(O1)-(O2); `(B3)(b)` constant-order `a,ε_1` vs `B_0` specialist check; `HD=0` only at `J=0` critical backgrounds. |
| `(B5′)` Lemma 5.19 | inherited activities linear in `W_U`, uniform in old births, complex holomorphy | `PROVED-CONDITIONAL` | "verified from named inputs"; not in literal printed B5 (Smith says added-family lemma is not in printed B5). |
| `CH1` / `CH2` (Lemmas 5.20/5.21) | complex older-coupling holomorphy; new activity `≤C_T/u_k e^{−κ_T d}` | `PROVED-CONDITIONAL` / `PROOF SKETCH WITH GAPS` | `R_CH2`: `V_z` domain/dilation gap; companion records Steps 1-2 stay hypotheses; printed `(1.43)/(1.36),(2.19)-(2.20)` not line-verified (`RED FLAG` if cited unconditionally). |
| `(F1-lin)` | linear old-tail transport `‖L^m‖≤C_ir L^{−αm}` | `PROOF SKETCH WITH GAPS` | reading of Bal87 §5 `(0.29)` (Smith's own caveat `raw:3518-3519`); adapted norm Lemma 3.1 is exact algebra (`D1-D2`). |
| `(O4a)` | finite-torus `O(u^{-1} log^{20}u)` bound (Smith Prop 4.15) | `PROVED-CONDITIONAL` | printed B1/B2/B3(a,b)/B5. |
| `(O4b+)` | order-`g⁴` finite-torus remainder `O(g⁴ log^{4a+8})`, `a=6⇒M=32` | `PROVED-CONDITIONAL` | on `(A1)-(A3)/(H_C)` + RG2 complex-`B` reading `(A1-C)`; printed RG2 B-factor has no explicit complex superscript (report). |
| `O4c` / `(LOC2*)` | `Π^{(2)}` infinite-volume kernel, exponential decay `C_5 e^{−δ_1|x|}`, finite second moment, torus comparison | `PROVED-CONDITIONAL` on `(W),(H),(A),(TL)` + B1,B2,B3(a,b,d),B5,B5′,CH1,CH2; **print-only `OPEN`** | `(LOC2*)` requires undifferentiated `p=0` tree localization (`COUNTEREXAMPLE` without it, L10_E1 §2.3); only `F≠∅` connectedness (boundary `F=∅` counterexample `T({0,8})=4>T(∅)+T(8)=0`); row sums alone insufficient (`q_ii=exp(ΣχA)` slow-χ counterexample); `23` pairings/`575≤1024` monomials exact. **Missing for L_min:** `(O4c)` as quoted gives uniform constants in step/history/torus but not uniformly over the ball `R_*^G+B_r`, nor an `E`-norm dominating `W_1^{old},W_2^{old}` → add `UNIFORM_BALL_O4C`. |
| `c2` functional | `c_2(R)=c_2(0)+ℓ_0(R)+Q_0(R,R)`; `c_2=Σ_{x,μ≠ν}x_μx_νΠ^{(2)}_{μν}(x)`; `B_eff=c_2(R_*^G)` | `PROVED-CONDITIONAL` | bounded `ℓ_0,Q_0` on `R_*^G+B_r` needs `UNIFORM_BALL_O4C`; `c_2` quadratic in `R` uses `(B5′)` linearity + Wick `23` pairings; `(F2)` unused in Theorem T (harmless). |
| `(SI)` | `G_k≡G`, `b_k≡b`, `L` step-homogeneous; lock `b_j=A_L` via Smith Thm 4.24 | `PROVED-CONDITIONAL` (reading of rescaling invariance; not printed line) | Does **not** imply `c_{2,k}≡c_2`. |
| `(SI+)` | full step homogeneity: pure-background vertex/covariance and `c_{2,k}(R)≡c_2(R)` independent of `k`; asymptotic alternative `|c_{2,k}(0)−c_2(0)|≤C/u_k` uniformly in `R` | **`OPEN` for actual Wilson** | New explicit hypothesis (report §2.3); no counterexample found to repaired statement; plausible by rescaling invariance but not proved from B1-B5. |
| `Theorem T` (literal `(SI)`) | `B_eff=c_2(R_*^G)` single step-independent constant, `(NF1′)-(NF4)` | **`COUNTEREXAMPLE`** | `M(θ_k,N,s)`, `θ_k=0/1/2`: `B_eff=3/10` vs `4/5`, any fixed `B` misses a parity by `≥1/4` (`C1-C5`); all structural bounds and `(O4c),(LOC2),(CH2),(O4a),(O4b+)` hold uniformly. |
| `Theorem T` under `(SI+)` | same conclusions with `B_eff=c_2(R_*^G)` universal | `PROVED-CONDITIONAL` | Still needs: `δ_0=R_0−R_*^G∈B_r` (not `R_0∈B_r`); `UNIFORM_BALL_O4C`; `0<β_B` and `(B4)` not needed for local T; `M=32` threshold `U_*≈10^{30}` (`L=13` 29.79, `L=3` 30.03), not numerically small-coupling friendly; `(F2)` unused. |
| `CFN` | tail cohomology `a(δ)=−Σ[c(L^nδ)−B_eff]`, `v=u+a(δ)/u`; `v_{k+1}=v_k−A_L−B_eff/v_k+e_k`, `|e_k|≤Cv_k^{−2}(1+\log v_k)^{32}`; transient layer `k_*(u_0)`; `(L1)+(L2)⇒CFN`; `(L3)<`,`=` | `PROVED-CONDITIONAL` on Theorem T + `(SI+)` | `(L3)≤`/`=` are independent scalar inputs, not structural. Exact equivalence `[uniform second-order estimate in v with B_L] ⇔ B_eff=B_L` (`D10`). Raw-coordinate pointwise `(E1)` with fixed `B` iff `c_2(R_*^G−L^kR_*^G)=B` for all `k` (`TRANSIENT_IDENTITY`, `OPEN`); otherwise exact saturated model with `B_eff=B_L` still fails every fixed `B` at early steps (`D5-D9,D13`). Averaged bound `Σ(c_2−B_eff)/u_j=O(1)` survives (`D12`). |
| `T1_CONTAIN` | `B_eff≤B_L` via CFN + L10_LITERAL Thm 3.5/Fatou barrier ⇒ forward containment | `PROVED-CONDITIONAL`; roots `{CH2,F1LIN,L3_LE,LOC2_READINGS_WHAL,SI_PLUS,UNIFORM_BALL_O4C}` | `L3_LE` is `OPEN`; drift `((B_L−B_eff)/A_L)\log N+O_h(1)` if strict. |
| `T2_WINDOW` | `B_eff=B_L` ⇒ two-sided normal-form window | `PROVED-CONDITIONAL`; roots replace `L3_LE` by `SM_SCHEME_MATCH` | `(SM)` static analytic scheme matching reduces `L3_EQ` to a bounded two-loop perturbative computation; not proved; `C2_UNIFORM` has a scheme-covariance formula erratum corrected by report (`B1-B6`). |
| `T3_LITERAL_E1` | literal raw-coordinate all-step pointwise `(E1)` with fixed `B_L` | `OPEN`/`COUNTEREXAMPLE` without `TRANSIENT_IDENTITY` | Strictly stronger than `T2`; requires `c_2(R_*^G−L^kR_*^G)≡B_L` all `k`. |
| literal L10 | second-order flow computation + prescribed two-loop initial coupling + derived-flow invariant region | **`OPEN`** | Smith §4 is exact shooting/containment, not literal forward flow; `B_eff` not computed; Balaban RG I Thm 2 unpublished (LF2 p.355). |

### 2.2 Branch B - `p-dilation` (dilation defect, residual barrier, endpoint saturation)

| Node | Content | Status | Missing implication / caveat |
|---|---|---|---|
| Thermodynamic pressure `F_r` | `F_r := lim_{S→∞} S^{-4}\log Z_r(S)` exists per fixed cutoff; `G_r(S)=\log Z_r(S)−F_r S^4=o(S^4)` | `OPEN` in corpus (assumed, not proved in report) | Needed to fix canonical residual `c^can_{N,K}` and exclude the quartic kernel. |
| Dilation identity | `D_N(S)−D_K(S)=16ρ^{can}_{N,K}(S)−ρ^{can}_{N,K}(2S)`, `D_r=16\log I_r(S)−\log I_r(2S)` (or canonical) | `PROVED` algebra (exact `E6`; report/248/249) | Independent of gauge input. |
| Inversion for `p<4` | `(R_p^D)→(R_p)` canonical constants `1/(16−2^p)` = `1/15,1/14,1/12,1/8`; converse `(R_p)→(R_p^D)` constants `16+2^p=17,18,20,24` | `PROVED` (exact geometric identity `E4`) | Needs `G=o(S^4)`; without canonical subtraction kernel `cS^4` leaves defect unchanged even though `ρ/S^4=c≠0` (`E6-E7`). |
| `p=4` resonance | `(1/16)Σ(2^p/16)^j=1/16` per term → log; kernel `cS^4` survives | `COUNTEREXAMPLE` (+ exact `E5` `n/16`) | Exact positive-partition tower (report) with `R_4^D` uniform `C_D=16`, pressure `0`, yet `sup_S|ρ|/(S^4 3^{−K})=K→∞`; no positive/reflection-positive rescue in abstract class. |
| Transfer bound | `S_K=L^{(s−1)K}`, `Γ_p=a−υ−p(s−1)`; `p=0` every `s` (`Γ_0=a−υ=19/10` at `a=2,υ=1/10`); `s_max(p)=1+(a−υ)/p` = `2.9,1.95,49/30,59/40` for `p=1..4` | `PROVED-CONDITIONAL` | `p=3` does not rescue `s=5/3,2`; `p=4` does not rescue `s=3/2`; seed still required. |
| Seed separation | `(R_0)` holds with `C_0=0` while `E` fails (`D=\log2>2/137`, `E11`); `E` and `(R_3)` hold while `(R_0)` fails on disjoint sides `3^K` (`E12-E14`) | `PROVED` (abstract positive-partition class; `COUNTEREXAMPLE` to mutual implication) | No seed from `(R_0)` alone; `(R_0)` not terminal landing. |
| `(CB0)` two-box landing | two fixed coarse boxes `(2T_0)^3×T_0`, `(2T_0)^4`; `X≤1/8192` | `OPEN` for Wilson | As written does **not** imply `(R_0)`: disjoint `3^K` defect profile satisfies the two-box data while failing `(R_0)`. `(CB1)` approximate-RG telescope also open. |
| `(UCA)` / `(UPT)` | `(UCA)`: fixed-scale two-torus polymer `⇒E`; `(UPT)`: uniform all-torus KP response for `A_K^W` and `A_K^W+W_{N,K}` | `OPEN` | `(UPT)⇒(R_0)` with `C_0=C_poly A_0` and `(UPT)⇒E` directly; strictly stronger than `(CB0)`/`(UCA)`; proving `(R_0)` via `(UPT)` is at least as hard as a seed. |
| Smith Prop. 4.32 constants | displayed `C_B(S,h)≥C(A_0+2)(1+16S^4)e^{32E_*S^4}` | `PROVED` arithmetic lower bound on displayed constants | Rules out deriving any finite `p` (or `p<4`) from Smith's displayed estimates on growing boxes (`E10`); does **not** prove actual Wilson violates `(R_0)`. All actual-Wilson finite-`p` bounds `OPEN`. |
| Orthogonality | No edge `p-dilation → O4c/c2/T/(SI+)/CFN/L10`; no edge `L10/CFN → R_0/E` | `PROVED` graph (`H5-H6,H20`) | report §2.3 and report confirm: local L10 step and volume/dilation residual are separate routes. |

### 2.3 Branch C - I1 / OPE / UV-OS / Ward (Smith/OS side)

| Node | Content | Status | Missing implication / caveat |
|---|---|---|---|
| Smith containment `Thm 4.8(i)-(iv)` | shooting `β_N(h)`, band, `g_k≤γ`, AF `β_N(h)=h+A_LN+O((\log N)^{21})` | `PROVED-CONDITIONAL` on printed `(B1)-(B3)` + §4.5 one-loop chain | Lean partial: 80 built/44 bridge/7 partial/1 Balaban; `c_G=11/(3π²)` matches independent Liu; not every Lemma 4.22 line re-audited; `(B5)/(B6)` and readings needed only downstream. |
| `β_B>0`, `B4`, Remark 4.7 | printed CRE p.255 `β_0>0` arbitrary small and LF2 p.389 `β_0=1/7`; proof uses `(2.6)-(2.9)` + `(2.44)-(2.46)` summation, not literal lower `(0.31)` | `β_B>0` `PROVED-CONDITIONAL` on primary OCR; Remark 4.7 `PROOF SKETCH WITH GAPS` (reading, not theorem) | Formal lock still missing: Smith Thm 4.1(B4) and Lean `BalabanB4.lean` still `0≤β_B`; must add `0<β_B≤1/7`; R47 source sweep (CRE p.246 alternative `ε_0`; literal `0.33` only p.246/Thm 1 p.262; no `0.31` in CRE; no page-image line audit). |
| `Thm 4.8(v)` UV stability | containment ⇒ Balaban CRE/LF hypotheses | `PROVED-CONDITIONAL` on containment + `0<β_B≤1/7` + Remark 4.7 reading | Free of `I1,I2,E`; no an external public claim bridge. |
| §5-6 marked sources `READINGS_56` | `R_B5P` (complex inherited activities), `R_CH2` (CH2 domain/dilation), `R_TR2` (curvature/tangent scaling not printed), `R_BIRTH` (`BirthStep` `(B5)-(B6)`, `h_SP` vs `h_F`, `(SP)` for general dictionaries), `R_EXT` (extensive terminal constants), `R_WALK` (Prop 6.27/T123 200-line sketch, not Lean), `R_REFINV` (`d≥5` inverse) | `PROOF SKETCH WITH GAPS` | Dictionaries scalar only; no 20 frame components distributions; contact/dilation Ward excluded; not line-audited. |
| `CONT` `Thm 5.50` continuum Schwinger distributions | uniform signed cumulants + joint Schwartz + Cor 5.52 | `PROVED-CONDITIONAL` on containment/UV + readings | Scalar mark dictionaries/differences only; no probability measure on Wilson loops/area law. |
| `SCALAR_SD_LAW` `Thm 7.25` | scalar short-distance law | `PROVED-CONDITIONAL` | Uses no `(I1)/(I2)`. |
| `(I1)` | pointwise joining-scale history-weighted local-norm conditional expectation (`Remark 7.23`, `Thm 7.43`) | **`OPEN`** | `(I1')_good` pointwise only on good set `Ω'_{k+1}` (`PROVED`); `(I1')_av,scalar` averaged `L^1` (`PROVED`); `(I1')_av,real` `PROVED-CONDITIONAL`; complex-chart `PROOF SKETCH WITH GAPS`; **averaged+tower ⇏ pointwise** (Counterexample A `h=(M/p)1_{V=1}`; Counterexample B finite-state jets); weighted `(I1')_varpi` needs atom-wise density floor `w_geo≤Cν_j(A)`; Smith `varpi` too large (`c_ϖ<7A_0/4` vs large-field exponent `7A_0/4`, `F18-F20`), so floor `c_eff≥7A_0/4`; exact floor criterion `m≤C min q_{j,N}`, uniform `m`-ary minimal `C=m^N` (`F14-F17`). |
| `OPE` `Thm 7.43` | scalar OPE + matching; `Thm 1.1(c)` | `PROVED-CONDITIONAL` on `(I1)` + CONT | Uses `(I1)`; dictionary closed under lower mixing but **not** containing `R_ν`. |
| `(I2)` `(IB)` | increment-birth bound `|Cov_{μ_a}(F_π,D_j)|≤C‖χ‖L^{(1+η)(j−N)}‖I_j‖/‖χ‖_∞`; needs residual `R_ν` OPE with frame fields, coincident subtraction `d_C≤5`, `σ<2`, extended `(I1)` | **`OPEN`** | Exact missing inputs `(H-I1-ext)+(H-OPE-ext)`; conditional channel sum `O(β_N a(\log)^Q)`, raw `σ=1<2` (`w=7`); parity removes `d_C=6` log but no power; `w=6` after subtraction still `σ=1` (not `σ=2`, corrects report); unremoved `d_C=4` gives `β_N a^{−1}`, `d_C=5` gives `β_N`; weight floor exponent `κ`: `σ=1+κ`, window `η∈(0,1−κ]` (`F4-F13`). |
| `(FT)` `Prop 8.35` | follows from `(IB)`/`(I2)` | `PROVED-CONDITIONAL` on `(I2)` | chain `ResidualOPE ⇒ (IB) ⇒ (FT) ⇒ Ward`. |
| `Ward` `Thm 8.46` | conserved symmetric stress tensor; Ward identity on scalar-sector probes; `Thm 1.1(d)` | `PROVED-CONDITIONAL` on `(I2)` + `(FT)` + CONT | Scalar-sector probes only; no Ward on frame lists; contact/dilation Ward/improvement uniqueness excluded (an external public claim own formal stress not Smith `F3`). |
| `E` seed / `Hyp 10.16` | fixed-box `D_N(h;\ell_0)≤2/137` etc. | **`OPEN`** | Smith: "This paper does not prove it."; Dobrushin/evolved-form/H2/strong-coupling routes fail or open; `E⇔FVC` only up to dyadic dilation. |
| `E4_coord` | coordinate-direction exponential clustering rate `m` | `PROVED-CONDITIONAL` on `E` only | No `I1/I2` needed; no other directions. |
| `E1_scalar` | O(4) covariance on scalar `D_0`, tests `S_{n,≠}` | `PROVED-CONDITIONAL` on `E+(I2)` via `F3` + twisted identity | Independence `COUNTEREXAMPLE`s: anisotropic massive Gaussian satisfies E0-E3/B4/mass gap/coordinate E4 but not E1; massless free scalar satisfies E1/E0-E3 but not E4; sharp-time `:φ²:` norm divergence; zero-diagonal contact blindness. |
| `E1_frame` | nonscalar/frame covariance | **`OPEN`** | Needs extra `(SD)` two-frame lists, Ward on frame lists, `(AN)`; not proved. |
| `OS` `Prop 11.3` / `WIGHTMAN` `Thm 11.5` | OS Hilbert space `H,Ω,e^{−tH},P_i`; scalar Wightman reconstruction on `H_0` for `D_0` only | `OS_HILBERT` `PROVED-CONDITIONAL` on CONT; `WIGHTMAN_SCALAR` `PROVED-CONDITIONAL` on `E+I2+E1+OS` | No sharp-time operator fields, no restriction across spatial coincidences, no full all-field contacts/OS; nontriviality only excludes specified finite Wick/free descriptions. |
| `an external public claim_FORMAL → OPENAI_BRIDGE` | T1-T4 formal targets within project definitions | formal `PROVED`; bridge **`OPEN`** | No proved equivalence to Smith's `β_N(h)`, `D_0`, `R_ν`, `(I1),(I2),E`, `F3`; citing an external public claim as closure is `RED FLAG` (EXISTENCE_CHAIN §2.5). |

---

## 3. Missing implications (exhaustive list from the DAG)

- **M1 - Branch split (L10 ↛ OS):** no edge from `O4c/C2_FUNCTIONAL/THEOREM_T_SI_PLUS/CFN/T1_CONTAIN/T2_WINDOW/L10_LITERAL` to `I1, I1_VARPI, OPE_THM743, I2_IB, FT_PROP835, WARD_THM846, CONT_SCHWINGER, OS_HILBERT, E1_SCALAR, WIGHTMAN_SCALAR, SEED_E, R0, MASS_GAP_CLAY` (`H4,H6`). Closing Branch A does not fill Branch C; `E`/mass gap remains untouched.
- **M2 - `p-dilation` ↛ L10/OS:** no edge from `DILATION_INVERSION_P/R_P_D_EQUIV/P_DILATION_TRANSFER` to any L10/CFN target (`H5`); `(R_p)` does not give `E` (`H20-H21`) nor terminal landing; `(CB0)` two-box does not give `(R_0)`; `(UPT)` gives `E` directly (not a weaker route).
- **M3 - `(O4c)` printed derivation:** four readings `(W),(H),(A),(TL)` for `(LOC2*)` remain `OPEN`; `(B5′)` added-family lemma, `CH1/CH2`, complex-`B` reading, `p=0` tree localization all must be supplied; `(LOC2*)` without `p=0` has a Gaussian counterexample.
- **M4 - `(O4c)` ball uniformity / `Q_0`:** `(O4c)` as quoted lacks uniform constants over `R_*^G+B_r` and `E`-norm domination of `W_1^{old},W_2^{old}`; without `UNIFORM_BALL_O4C` the boundedness of `ℓ_0,Q_0` on the ball is not a theorem (quantifier gap, report §3.2).
- **M5 - `(SI) → Theorem T`:** invalid without `(SI+)` (`COUNTEREXAMPLE` `θ_k` parity model); `(SI+)` itself is `OPEN` for actual Wilson. Asymptotic `(SI+)` must be a uniform `O(1/u_k)` coefficient deviation; convergence `θ_k=2^{−k}` alone fails at fixed `k`.
- **M6 - coefficient identification:** `B_eff=c_2(R_*^G)` is universal only under `(SI+)`; `B_eff≤B_L` (`L3_LE`) and `B_eff=B_L` (`L3_EQ`) are independent of all audited structural bounds (models with free `B_eff` straddle `B_L`); `(SM)` scheme matching reduces `L3_EQ` to a bounded two-loop perturbative computation not done. `C2_UNIFORM` scheme-covariance formula erratum (`C+B c0−A c1` in minus-`C` convention; c2-shift cancels) confirmed (`B1-B6`), `A,B` invariance exact.
- **M7 - transient obstruction:** literal raw-coordinate `(E1)` needs `c_2(R_*^G−L^kR_*^G)≡B` all `k` (`TRANSIENT_IDENTITY`, `OPEN`); even `B_eff=B_L` fails literally if transient feedback is nonzero (exact saturated model; residual ratio `2·u/(1+\log u)^{32}` diverges); normal form `v` or averaged bound is the valid target.
- **M8 - canonical pressure/kernel:** `F_r` existence is assumed, not proved in the corpus; without `o(S^4)` canonical normalization the quartic kernel breaks `(R_p^D)⇒(R_p)`; `p=4` is critical (no bounded inversion); `p<4` equivalence is exact.
- **M9 - seed/dilation coupling:** Smith Prop 4.32 constants `e^{32E_*S^4}` are volume-exponential, giving no finite `p`; `(R_0)` and `E` are mutually independent in the abstract positive-partition class; `(UPT)` open; `(T_p)`/`(FSR_p)` terminal response open.
- **M10 - I1:** pointwise joining norm is not implied by averaged UVL+tower (`COUNTEREXAMPLE`s A/B); weighted `(I1')_varpi` floor criterion `w≤Cν_j(A)`; Smith `varpi` cannot serve as a density floor (`c_eff≥7A_0/4` required); actual Wilson floor `FLOOR_DENSITY` open; exact channel weight-loss window `η∈(0,1−κ]` closed at `κ≥1` unless stronger `d_C≤6` subtraction.
- **M11 - I2/OPE:** `Thm 7.43` dictionary does not contain `R_ν`; `(H-I1-ext)` and `(H-OPE-ext)` open; exact `d_C≤5` coincident subtraction is load-bearing; `w=7` gives `σ=1<2` conditional; `w=6` after subtraction still `σ=1`; unremoved `d_C=4,5` destroy margin; parity `w≥7` buys only a log.
- **M12 - UV transfer:** `β_B>0` statement-lock missing in Smith/Lean (formal defect, not new analytic gap); Remark 4.7 is a reading of CMP 119/LF2 proofs, not a printed theorem; full line-by-line sweep `R47` (finite exponent list, `β_0` fixed before `γ`, p.246 vs p.248, `E_±` torus-independence) open.
- **M13 - §5-6 marked sources:** `R_B5P,R_CH2,R_TR2,R_BIRTH,R_EXT,R_WALK,R_REFINV` all open at line level; `CH2` `V_z` domain/dilation gap; `WalkLoc` 200-line sketch not Lean; scalar dictionaries/`d≥5` slice limited.
- **M14 - E1/E4/Ward scope:** `E` open; `E⇒E4` only coordinate directions; `E+I2⇒E1` only scalar sector on noncoincident tests; frame E1 needs extra `(SD,WK,AN)`; Ward only scalar probes; sharp-time fields, contact extensions/full OS, nontriviality-all-Gaussian-composites remain `OPEN`; extraction is subsequential, no infinite-volume uniqueness or rate.
- **M15 - an external public claim bridge:** no equivalence/bridge from an external public claim formal targets to any Smith premise; only `OPENAI_BRIDGE` reachable; `RED FLAG` to cite otherwise.

---

## 4. Circularity audit

Six candidate circularity patterns checked (`H3`: 72 nodes/89 edges acyclic; topological check no cycle):

1. **Seed/E circularity:** using `E` as reference seed for `(R_p)` transfer and then claiming `E` from `(R_p)` is circular. In the graph, `P_DILATION_TRANSFER` requires an independent `SEED_E`; `(CB0)/(CB1)/(UCA)` give `E` directly without `(R_p)`; `(UPT)` gives both `(R_0)` and `E`, so it is strictly stronger. No cycle (`H4-H6,H20`).
2. **Theorem T / `(SI+)` / `B_eff`:** `(SI+)` is used to make `B_eff` universal; the value identity `B_eff=B_L` is never used to prove `(SI+)`; `(SM)` is a separate root. No cycle.
3. **`(O4c)` / `c_2` / `Q_0`:** `(O4c)` supplies the Wick decay for `c_2(R)`; boundedness of `ℓ_0,Q_0` on `R_*^G+B_r` needs the stronger `UNIFORM_BALL_O4C`, which is a missing hypothesis, not derived back from `c_2`; no cycle.
4. **I1 → OPE → I2 → Ward → E1:** `I2` needs extended `(I1)` and residual-OPE; `Ward` uses `(I2)+(FT)`; `E1` uses `Ward/F3 + E`; `I2` never uses `E1`; `E` is independent; `E1_scalar` reaches Wightman; `E1_frame` is downstream of scalar only and not used to prove Ward/OPE. No cycle.
5. **UV transfer / containment / Remark 4.7:** `Thm 4.8(v)` uses containment `Thm 4.8(i)-(iv)`, `β_B>0`, and Remark 4.7 proof reading; containment does not use `(B4)`/Remark 4.7/`β_B`; no cycle. `E` is downstream of both branches and of `I2` for E1; nothing returns to `E`.
6. **Dilation defect/canonical residual:** uses only `F_r` existence and `G_N−G_K`; does not feed back into `F_r` or `E`; quartic kernel excluded only by `o(S^4)`; no cycle.

No circularity found in the conditional reductions; the report `consumer_map.csv` cycle FAIL is an artifact of its 15-node partial map, not a mathematical cycle (it omits `(SI+)`/CFN ordering); superseded by `chain_audit.py` H3.

---

## 5. Reproducible exact checks (`chain_audit.py` → `chain_audit.log`, **445 PASS / 0 FAIL**)

Run from `[redacted]/yang-mills`: `python3 the working archive` (pure Python 3 stdlib; exact `Fraction`; no network, no third-party code; no files outside this slot written except `chain_roots.json` here). Sections:
- **A constants (10 checks):** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ_2=c_*/c_G²=51/121`, `A_L,B_L` at `L=3,13` match audited values to `1e-12`, `B_L/A_L=17/(11π²)` independent of `L`.
- **B scheme covariance (18 checks):** exact Laurent conjugation for `T(u)=u−A−B/u−C/u²`, `φ(u)=u+c0+c1/u+c2/u²+c3/u³`: `A,B` invariant on 4 tuples; `C'=C+B c0−A c1` (minus-`C` convention; sign flip in plus-`C` convention); `φ=u+1/u²` leaves `C` unchanged; `C2_UNIFORM` displayed formula gives `C−c2` wrong on witness `C=0,c2=1`.
- **C `(SI)` vs `(SI+)` (15 checks):** `θ_k=0/1/2` gives `B_eff=3/10,4/5`, gap `1/2`, max fixed-`B` miss `1/4`; `|θ+NR|≤5/4<10/e`; `r_bound=73/64<10`; residual ratio `1.1×10^{24}` at `u=10^{100}`; convergent `θ_k=2^{−k}` fails at `k=10,u=10^{120}` (`log10=38.8`); `C/u_k` coefficient deviation absorbed as `C/u_k²≤C u^{−2}(1+\log u)^{32}`.
- **D CFN (29 checks):** adapted-norm matrix contraction on 5 vectors, `‖M^m‖_∞=8·4^{−m}`; cohomology identity exact at 4 rational points; transient `c_{2,k}=B_eff−2^{1−k}` through `k=5`, distinct early coefficients; averaged sum `<4/h` at `h=50` (`0.079677<0.08` actual toy sum `0.07948`); normal-form equivalence ratios; `k_*` formula; saturated-model residual growth.
- **E `p-dilation` (46 checks):** constants `16+2^p=[17,18,20,24,32]`, `16−2^p=[15,14,12,8,0]`, exact geometric inversion for `p<4` at `n=1,5,20`, `p=4` partial sums `n/16`, quartic kernel identity on 9 (c,S) pairs, thresholds `s_max(p)=29/10,39/20,49/30,59/40`, `2/137<1/50<\log2`, disjoint-side defect `D_{K+1}(S_K)=1,D_K(S_K)=0`, `3^K>17C_0`, `17/15`.
- **F I1/OPE/weights (many exact checks):** channel sums at `L=3,5,7`, `N=1..8`, `(w,d)` pairs `(7,4),(7,5),(7,6),(7,8),(6,6),(6,7),(6,8)` all exact; `w=6,d=6` `a^{−1}N` vs wrong shortcut O(1); `σ(w,d)=7−min(d,w)`; `σ=3` (`d=4` unremoved), `σ=2` (`d=5`), `σ=1` (`w=7,d=6`; `w=6,d=6` with log); `κ<1` window; `m_min(κ)=⌊4+κ⌋+1=5,5,6,6,7` at `κ=0,1/2,1,3/2,2`; finite `m`-ary tree `q=m^{−N}` and `C_min=m^N`; normalized-weight construction feasible at `C=4`, infeasible at `C=2`; `2A_0/(1+β_0)=7A_0/4>c_ϖ`.
- **G thresholds (5 checks):** exact rational ordering `1/4096<1/450<2/137<1/48<0.058`; `2/137=0.01459854`; `G5` max miss.
- **H DAG (25 checks):** 72 nodes, 89 edges acyclic; endpoint existence; orthogonality `H4-H6`, `H20`; `H7-H8` an external public claim isolation; root sets `H9-H19`, `H23-H24`; status counts `{PROVED:6, PROVED-CONDITIONAL:36, OPEN:24, PROOF SKETCH:4, COUNTEREXAMPLE:2}`.
- **I root summary:** printed in log; written to `chain_roots.json`.

**Limits:** checks verify algebra/arithmetic/graph edges; they do not prove `(SI+)`, `B_eff≤/=B_L`, `(R_p)`, `(UPT)`, `F_r`, `(I1)`, `(I2)`, `E`, Remark 4.7 or any analytic input. All interval/floating comparisons are finite arithmetic; exact constants are `Fraction`.

---

## 6. Re-check queue once report opening 28-34 reports finalize

1. `report..255` (O4c/LOC2 complex-B, 23-pairing constants, Cauchy-min, torus split): verify any upgraded readings `(W,H,A,TL)`, uniform-in-`R` `(O4c)`, and constants against my M3-M4.
2. `report..262` (c2∞=B_L, history, tail attractor): an earlier working report already corroborates spectral/Dini and scheme covariance; check remaining `c2∞=B_L` claims for non-identification vs scheme matching; confirm `B_eff=B_L` still `OPEN`.
3. `report..273` (literal L10/T/(SI+)/CFN): an earlier working report checks log currently has 13 FAIL and no final report; re-check its CFN bridge, `k_*`, transient saturated model, scale/volume thresholds against my C/D sections; adopt any corrected constants (e.g. `U_*` thresholds).
4. `report..282` (p=0/p<4 dilation): compare any new endpoint-saturation/(UPT) results with E section and graph edges; confirm canonical pressure assumption still explicit.
5. `report..291` (R10 weighted I1'/OPE): integrate final versions of report/287; check exact floor criterion, `m_min(κ)`, `varpi` obstruction; reconcile with report/234 `(H4-lf)`.
6. `report..300` (I1/I2 OPE Ward): check final coincident subtraction `d_C≤5`, `σ` bookkeeping, Ward/F3 scalar scope; update M11/M14 if any upgraded lemma proof.
7. `report..309` (UV-OS transfer/Balaban print): check primary-text locators, `β_B` lock, Remark 4.7, `E_±`, and any Lean replay status; update M12.
8. `report..354` (existence theorem package/Lean): check axiom/sorry audit and consumer DAG consistency; an earlier working report DAG can be cross-checked against their Lean statements.

---

## 7. Public submission status and credits

- Public candidate submitted via `the release process/submit_public.py --wave report --slot report --theme existence` from `the working archive` to `research/EXISTENCE_L10_CONSUMER_CHAIN.md` (permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; no direct `the public repository` edit). Submission ID recorded in final reply/status below.
- **Internal credits:** report (CFN/L_min), report ((SI+) counterexample, quantifier fixes), report/240/241/244 (L10 split/minimal lemma/scale), report/220/224/225/261 (O4c/LOC2/Balaban print), report/283/287 (I1'/OPE channel power), report/249 (p-dilation/inversion/UPT), report/294/320 (referees/triage), report/283/287, report (external survey), report (partial artifacts), EXISTENCE_CHAIN/L10_E1/L10_STATUS/P0_SMITH/O4C_LOC2/I1I2_OPE/UV_OS_PROOF syntheses.
- **External credits (from report/README; none used as proof input):** Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit, no mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (SU(2), subsequential, one observable, no gap; no licence → cite only, no copying); KITP statements 3/4; Clay page Unsolved; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not pure 4D YM) and Hexagon 2611.00321v2/2611.00369v2; Francescato Hexagon 2612.00919v3/2612.03348v2; Grover arXiv:2611.07400; rStation AI preprints (no explicit licence, cite only, CLAIMED); arhancanli/yang-mills-mass-gap (WIP, no licence, cite only, no gap); da Silva Jr Zenodo 25508176; Smith Zenodo 24094979; Yi Yu Zenodo 25530047 (cite only); Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849. See `the working archive` §7-8 for full URLs/commits/licences. All external statements remain `CLAIMED`/context; no external 4D weak-coupling input exists.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
