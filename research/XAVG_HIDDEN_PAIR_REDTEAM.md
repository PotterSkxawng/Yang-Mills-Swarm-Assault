# report - Red-Team Audit of Direct `(X_avg)` via `(LD)+(SC)`, Hidden-Pair Obstructions, Pinning, and Low-Dimensional Separators

**Campaign:** C13 (`X_avg/H2/BL` direct attack, pinning, low-dimensional testbeds) · **Role:** X1 Adversarial/Red-Team
**Scope:** adversarial audit, exact counterexample/parameter family, constant/quantifier audit, consumer bridge. All new positive theorems below are finite-dimensional, exact 1D/coarse-law results; **no actual 4D SU(2) Wilson step is proved or refuted**.

---

## 0. Verdict at a glance

1. **The C13 layer architecture survives audit (`PROVED` algebra; no circularity).** The implications `(LD)+(SC) ⇒ S≤(B_dir/n')A` (`B_dir=C_L²q²C_sec/(1−ρ)`) and `p=1 (X_avg) ⇒ (BL)` on minimal-side tori (`C_∂≤B(2+8/n')^4≤256B`) are correct. No hidden assumption in the Cauchy-Schwarz/layer-chain proof was found.
2. **report all-`d` product-measure singleton-max proof FAILS audit (`COUNTEREXAMPLE` to its Lemma D; consistent with report).** Lemma B (1D interval erosion) and Lemma C (same-orientation box families) are sound, but the mixed-orientation union step Lemma D is false: `U_1={1,…,10}`, `U_2={5,…,14}`, `ε=1/2`, `V_1=V_2={5,…,9}` gives `|V_j|=5≥(1/2)|U_j|` while `|V_1∪V_2|=5<7=(1/2)|U_1∪U_2|`. The all-`d` singleton-max theorem therefore reverts to `OPEN`/`PROOF SKETCH WITH GAPS`; only `d=1` (all subsets), all-`d` collinear chains, and all-`d` `|A|≤2` (report) are proved. The exact single-link constant `C_sec^(1)(n',d,ρ)=n'M_e/T → 2(d+1−ρ)/(1−ρ)` (`→18` at `d=4,ρ=1/2`) is independently reproduced (`79/20, 4019/576, 730531/69632, …`).
3. **report two-link hidden-island law is correct (`PROVED`/`COUNTEREXAMPLE`, non-Wilson), and its mechanism is now shown to be robust and exactly interpolated (new theorem).** Define the v7 base-in-cube pair-correlated law with island correlation `ε=E[c_{e_L}c_{e_R}]` (`ε=1` is the hidden island; `ε=0` is product; any `ε∈(−1,1)` is full support). Exact formula:
   \[
   C_{\rm sec}^{\rm req}(\varepsilon)=n'\,\frac{(1-\varepsilon^2)M_e+\varepsilon^2N_I}{(1-\varepsilon^2)T+\varepsilon^2N_I},
   \qquad T=(n'+1)n'^{d-1},\quad N_I=n'^{d-1},\quad
   M_e=T-(1-\rho)\sum_{r\ge1}G_r\rho^{r-1}.
   \]
   At `ε=0` this is the single-link product constant `C_sec^(1)`; at `ε=1` it is `n'`; it is nondecreasing in `ε²`. For fixed `ε<1`, `C_sec→2(d+1−ρ)/(1−ρ)+ε²/(1−ε²)` as `n'→∞` (finite); choosing the **full-support** correlation `1−ε²=1/n'` gives `C_sec = n'/2 + O(1) → ∞`. Therefore `(SC)` failure is not an artifact of measure-zero support, and any `n'`-uniform `(SC)` bound needs quantitative decorrelation (or absence) of shared hidden-fibre bits at cube scale.
4. **Pinning erratum (`ERRATUM`, minor but exact) - report item 7 Dobrushin threshold.** The joint row sums are `R_h=2tanh(2|J_h|)+2tanh(2|J_c|)` and `R_e=2tanh(2|J_c|)`. At equal coupling `J_h=J_c=J`, the binding condition is `4tanh(2J)<1`, i.e. `J<¼ln(5/3)=0.1277064059…`, **not** `ln3/4=0.274653…`. The value `ln3/4` solves `2tanh(2J)=1` (the visible row and the conditional hidden chain), where `R_h=2>1`. At `J=1`, `R_h=4tanh2=3.856110>1` (not `2tanh2=1.928055`, which is `R_e=R_{h|e}`). The qualitative conclusions (Dobrushin is not necessary and far from sharp; conditional-independence bound `C_A^{min,line}≤n'/M` survives for all `J_c` at `J_h=0`) are unchanged and strengthened.
5. **Convention flag - report hidden-block constant.** In the standard `XAVG_DIRECT` normalization `n'` = fine cube side, the site-block law of report (cube side `n`, `λ=1`) has `C_sec=n'Q_1/Q_0=n`, not `2n`; `C_sec=2n` uses its declared "toy normalization `n'=2n`". Divergence conclusion is unchanged; public text must state the normalization.
6. **Low-dimensional separators remain as labelled.** 1D Ising all-`L` `(BL)` divergence and normalized `(X_avg)≤1` (`PROVED`, finite-toy), boundary-rank counterexample `rank(D_x)=2^{L-|T|}` (`COUNTEREXAMPLE`), 2D Z2 tube exacts (`NUMERICAL`/`TOY`), and full `L`-uniform `H2` for 1D Ising (`OPEN`) are not changed by this audit. The 1D Ising coarse marginal is `2^{-L}∏_y(1+tc_y)(1+t^Lχ(c))/(1+t^{2L})`, i.e. a biased product law times an exponentially small global parity tilt; it is therefore a weak testbed for non-product `(SC)` obstructions.

---

## 1. Independent audit of report (product covering and hidden island)

### 1.1 Product-measure singleton-max proof - Lemma D refuted; all-`d` statement `OPEN`

Let `B_μ` be the v7 base-in-cube box: side `n'+1` along direction `μ`, side `n'` along the other `d−1` coordinates. A fixed coarse link `e` has `T`-set a translate of `B_μ`, with deep sets `S_e^{(r)}` (`r≥1`) boxes trimmed by `r+1` at both ends along `μ` and by `r` along every other axis, count
`G_r=(n'−2r−1)(n'−2r)^{d−1}`, and `T=(n'+1)n'^{d−1}`.

- 1D interval erosion `|U_r|/|U|≥(a−2r)/a` (Lemma B): valid on a line by connected components/gap counting (`min(a−2r,g)≥((a−2r)/a)g`) and on a cycle by cutting at a point outside `U_r`.
- Same-orientation box families (Lemma C): eroding one coordinate at a time preserves common interval length on every parallel line; Lemma B applies line by line and multiplies to `G_r/T`; valid.
- Mixed orientations (Lemma D, false): the claimed set-union step `|V_j|≥ε|U_j| ⇒ |∪V_j|≥ε|∪U_j|` fails for `ε<1`. Counterexample: `U_1={1,…,10}`, `U_2={5,…,14}`, `V_1=V_2={5,…,9}`, `ε=1/2`: `|V_j|=5=ε·10`, but `|V_1∪V_2|=5<7=ε·14=ε|U_1∪U_2|`. The induction line `|X'∪W'|≥|X'|+|W'|−|X'∩W'|≥ε|X|+ε|W|−|X∩W|` does not imply `ε(|X|+|W|−|X∩W|)` when `ε<1`. This matches the independent erratum report.

Hence `|U_r|/|U|≥G_r/T` is proved only for `d=1` (all subsets), same-orientation sets (collinear chains), and `|A|≤2` in all `d` (report exact two-link tail dominance). General mixed-orientation `|A|≥3` and the all-`d` singleton-max theorem are `OPEN`. Exact verification `src/pair_correlation_audit.py` Part A/D: box/tail counts match `(T,M_e,N_I)` in `d=1,2`; exhaustive d=1 subset check (`L=6,n'=4,ρ=1/2`, all `2^6−1=63` nonempty subsets) attains the maximum at singleton `9/10=0.9` with zero violations. The `d=4` single-link constants in §2 are independent of Lemma D.

**Quantifier note (convention, not an error).** In the v7 geometry the single-link product benchmark is `C_sec^(1)→2(d+1−ρ)/(1−ρ)`; inserting another asymptotic (e.g. `38/3=2+8/(1−ρ²)` from the squared-coupling `(WLE)_ξ` table, or the site-cube toy limit `4/(1−ρ)`) would be a convention error. The correct faithful-geometry single-link values are `6,10,14,18` at `d=1,2,3,4`, `ρ=1/2`.

### 1.2 Hidden-island law - confirmed, with exact counts and layer mechanism

For `e_L=((0,…,0),0)`, `e_R=((n,0,…,0),0)` (`n'=2n≥4`, torus side `L>n'`), let `c_{e_L}=c_{e_R}=Z` (fair Rademacher), all other coarse links iid fair, `F=Z=c_{e_L}`. A cube `x` contains both links in `T(x)` iff its axis-0 interval covers a path base of each island link; with wrap-around excluded, the only possibility is `x_axis=1`, where the cube `[1,n']` cuts both paths (contains base `1` of `e_L`, base `n'` of `e_R`). Hence
`N_I=#{x:e_L,e_R∈T(x)}=n'^{d-1}`, every common cube has `d_x(e_L)=d_x(e_R)=0` (cut paths), and `N_I/T=1/(n'+1)`.
For `x∈S_{e_L}\S_{e_R}` (only `e_L` in `T(x)`), exterior contains `e_R` and reveals `Z` iff `e_R∈T(x)`; when `e_R∉T(x)`, `g_x=Z` and the layer chain reveals `e_L` at its depth `d_x(e_L)`, giving `ρ^{d_x(e_L)}`. Summing gives `Q_0=Q_1=N_I` and `C_sec=n'`. Exact validation (`src/pair_correlation_audit.py` Parts A-B): geometry `T,M_e,N_I` match formulas at `(d,L,n')=(1,8,4),(1,10,8),(2,8,4),(2,10,6)` (`N_I=1,1,4,6`; `min depth=0` on all common cubes); full finite-state `Fraction` enumeration at `d=1,L=5,n'=4` with `ε=1,ρ=1/2` gives `Q_0=Q_1=1`, `C_sec=4=n'`.

---

## 2. New theorem: correlated-pair interpolation of the `(SC)` obstruction

### 2.1 Statement (`PROVED`; exact finite-state verification)

Fix `d≥1`, `n'=2n≥4`, torus side `L>n'` (no wrap; in particular v7 legal `L≥n'+4`), `ρ∈(0,1)`, and `ε∈[−1,1]`. Let `μ^c_ε` be the coarse law with `(c_{e_L},c_{e_R})` joint fair signs of correlation `ε` (`P(c_Le_R=1)=(1+ε)/2`; weight `2^{-E}(1+ε\,c_{e_L}c_{e_R})` on all `{±1}^E` configurations, so support is full for `|ε|<1`), all other coarse links iid fair, and set `F=c_{e_L}`. Then:
\[
Q_0(\varepsilon)=N_I+(1-\varepsilon^2)(T-N_I),\qquad
Q_1(\varepsilon)=N_I+(1-\varepsilon^2)(M_e-N_I),
\]
\[
\boxed{\ C_{\rm sec}^{\rm req}(\varepsilon):=\frac{n'Q_1(\varepsilon)}{Q_0(\varepsilon)}
= n'\,\frac{(1-\varepsilon^2)M_e+\varepsilon^2N_I}{(1-\varepsilon^2)T+\varepsilon^2N_I}\ }
\]
with `T=(n'+1)n'^{d−1}`, `N_I=n'^{d−1}`, `M_e=T−(1−ρ)Σ_{r≥1}G_rρ^{r−1}`.

**Proof.** Partition cube starts into three sets:
- `e_L∉T(x)`: `F=c_{e_L}` is measurable from the exterior, so `P_TF=F`, `g_x=0`, and all `Δ_{x,r}F=0`.
- `e_L∈T(x), e_R∉T(x)`: exterior contains `e_R`; `P_TF=E[c_{e_L}\mid c_{e_R}]=\varepsilon c_{e_R}`, so `g_x=c_{e_L}−\varepsilon c_{e_R}` with `‖g_x‖²=1−\varepsilon²`. The layer chain `P_{x,r}` reveals `e_L` exactly at its depth `d_x(e_L)` (for `r<d_x(e_L)` it conditions on links with depth `≥r+1`, excluding `e_L` and including `e_R`; at `r=d_x(e_L)` it includes `e_L`), so `Δ_{x,d_x(e_L)}F=g_x` and `Q_1` contribution `ρ^{d_x(e_L)}(1−\varepsilon²)`. Summing over `S_{e_L}\S_{e_R}` gives `(1−\varepsilon²)(M_e−N_I)` because common cubes have `d_x(e_L)=0` and contribute `N_I` to `M_e=Σ_{x∈S_{e_L}}ρ^{d_x(e_L)}`.
- `e_L,e_R∈T(x)`: exterior contains neither island link; `P_TF=E[c_{e_L}]=0`; `g_x=c_{e_L}` (`‖g_x‖²=1`). Both links have depth `0`, so `P_{x,0}` conditions on all links outside `T_x^{≥1}`, which includes both `e_L,e_R`; hence `P_{x,0}F=c_{e_L}` and `Δ_{x,0}F=c_{e_L}`. Contribution `N_I` to both `Q_0` and `Q_1`. ∎

### 2.2 Consequences (all `PROVED` from the formula)

1. **Interpolation endpoints.** `ε=0` gives the single-link product-ANOVA constant `C_sec^(1)=n'M_e/T` (for `F=c_{e_L}`); `ε=1` gives `C_sec=n'`. Since `M_e≤T`, `C_sec^(1)≤n'`, and `C_sec_req(ε)` is nondecreasing in `ε²`, with maximum `n'` at `ε=±1`. No correlated-pair law beats the universal ceiling `n'`. (The all-`A` product-measure `(SC)` supremum beyond single-link/pairs/collinear remains `OPEN` per §1.1; the formula above needs only `M_e` and `N_I`.)
2. **Fixed correlation is bounded in `n'`.** As `n'→∞` with `ε²<1` fixed,
   \[
   C_{\rm sec}^{\rm req}(\varepsilon)\longrightarrow \frac{2(d+1-\rho)}{1-\rho}+\frac{\varepsilon^2}{1-\varepsilon^2}
   =\frac{2(d+1-\rho)}{1-\rho}+\frac1{1-\varepsilon^2}-1,
   \]
   finite (e.g. `18+ε²/(1−ε²)` at `d=4,ρ=1/2`), strictly above the product limit.
3. **Full support still breaks uniform `(SC)`.** Take `1−ε²=1/n'` (i.e. `ε=±√(1−1/n')`, all configurations positive). Then
   \[
   C_{\rm sec}^{\rm req}=\frac{n'}2+\frac{C_{\rm sec}^{(1)}-1}{2}+\frac{C_{\rm sec}^{(1)}}{2n'}\longrightarrow\infty
   \quad\left(\sim\frac{n'}2\right).
   \]
   Thus unbounded `C_sec` does not require zero-probability constraints (hidden island), only an `O(1/n')` failure of decorrelation between two coarse links at distance `n'`. Combined with report's full-support weak-seam Gaussian (translation-invariance breaking), `(SC)` cannot follow from full support, bounded range, or bounded aspect alone.

### 2.3 Exact tables (`src/pair_correlation_audit.py`, `Fraction` arithmetic)

Full finite-state exact checks (`d=1`, `n'=4`, `F=c_0`, all `2^L` coarse states, exact conditional expectations and layer increments):

| `L` | `ε` | `ρ` | `Q_0` | `Q_1` | formula `Q_0,Q_1` | `C_sec_req` |
|---:|---:|---:|---:|---:|---|---:|
| 5 | 0 | 1/2 | 5 | 9/2 | match | `18/5=3.600000` |
| 5 | 1/2 | 1/2 | 4 | 29/8 | match | `29/8=3.625000` |
| 5 | 3/5 | 1/2 | 89/25 | 81/25 | match | `324/89=3.640449` |
| 5 | 1 | 1/2 | 1 | 1 | match | `4` |
| 5 | 1/2 | 4/5 | 4 | 77/20 | match | `77/20=3.850000` |
| 6 | 3/5 | 1/2 | 89/25 | 81/25 | match | `324/89=3.640449` |

`d=4, ρ=1/2`, `C_sec^(1)` from geometry and the full-support slice `1−ε²=1/n'`:

| `n'` | `C_sec^(1)` exact | decimal | `C_sec(ε=1)` | `C_sec(ε²=1−1/n')` exact | decimal |
|---:|---|---:|---:|---|---:|
| 4 | `79/20` | 3.950000 | 4 | `127/32` | 3.968750 |
| 8 | `4019/576` | 6.977431 | 8 | `7603/1024` | 7.424805 |
| 16 | `730531/69632` | 10.491311 | 16 | `1713571/131072` | 13.073509 |
| 64 | `1109944103338147/71468255805440` | 15.530589 | 64 | `5543174986530979/140737488355328` | 39.386627 |
| 256 | (exact rational in log) | 17.336543 | 256 | (exact rational in log) | 136.202132 |

Exact singleton constants agree with earlier working reports (`79/20, 4019/576, 730531/69632, …`), independently confirming the product table.

---

## 3. Pinning audit and explicit erratum

### 3.1 Conditional-independence theorem survives (`PROVED`)

No counterexample was found to the ANOVA argument behind `C_A^{min,line}≤n'/M` for hidden rows conditionally independent given the visible field (`J_h=0`). The identity `E'=(M/n'^2)Σ_A N_A‖f_A‖²`, `N_A≥n'` for every nonempty hidden factor set `A`, is valid without sign restrictions. report's separation (Dobrushin fails at `J_h=0` for `J_c>ln3/4` while the exact bound holds for every `J_c`) is confirmed.

### 3.2 `ERRATUM`: report item 7 equal-coupling Dobrushin threshold

report states `R_h=2tanh(2|J_h|)+2tanh(2|J_c|)`, `R_e=2tanh(2|J_c|)`, then "Thresholds `|J|<ln(3)/4=0.274653…`; exact check `2tanh(2 ln3/4)=1`." The exact check only shows `R_e=1` (and conditional hidden chain `R_{h|e}=1`). Exact values:
- `J=ln3/4`: `2J=ln3/2`, `e^{2(2J)}=3`, `tanh(2J)=1/2`; hence `R_e=1`, `R_{h|e}=1`, but `R_h=4·(1/2)=2>1`.
- Equal-coupling joint threshold: `R_h<1 ⇔ 4tanh(2J)<1 ⇔ tanh(2J)<1/4 ⇔ J<¼ln(5/3)=0.127706405941…`. Check: `J=¼ln(5/3) ⇒ e^{2(2J)}=5/3 ⇒ tanh(2J)=1/4 ⇒ R_h=1`, `R_e=1/2`.
- General exact region: `2tanh(2|J_c|)<1` and `2tanh(2|J_h|)+2tanh(2|J_c|)<1` (equivalently `tanh(2|J_h|)+tanh(2|J_c|)<1/2`). At `J_h=0` the bound `|J_c|<ln3/4` is correct.
- At `J_h=J_c=1`: `R_h=4tanh(2)=3.856110320>1`, `R_e=R_{h|e}=2tanh(2)=1.928055160` (not `R_h=2tanh2`).

All qualitative conclusions in report remain valid (Dobrushin sufficient only on a smaller region; the pinning failure region is only larger). Exact numeric checks in `logs/pair_correlation_audit.log` Part C.

### 3.3 Convention flag: report hidden-block constant

report §2 proves `Q_0=Q_1=m^d` for the site-block law (block side `n`, cube side `n`, `λ=Q_1/Q_0=1`), then writes `C_sec=n'·λ=n'` with "toy normalization `n'=2n`". In `XAVG_DIRECT`'s normalization `n'` is the fine cube side, here `n`, so the standard constant is `C_sec=n`; `C_sec=2n` holds only under the declared doubled normalization. The conclusion `C_sec→∞` and invariance in aspect/dimension are unaffected; the synthesis/public text should not mix this `2n` with v7 `n'`.

---

## 4. Low-dimensional separator ledger (audited; no upgrade)

| Testbed | `(BL)` | p=1 `(X_avg)` | `(H2)` | Exact status / caveat |
|---|---|---|---|---|
| 1D Ising product-block (fine side `2L`, coarse `L`, `β>0`) | fails all `L`: `⟨χ,Sχ⟩≥(q_n/2)L→∞` | holds: `ε_X≤1` uniformly; global-mode ratio `→q_n/a_n` | finite `L=4,6` tame (`C_A≈1.123,C_B≈1.006` at `β=0.1,n=1`); `L`-uniform **OPEN** | `(BL)` failure `PROVED`; full `L²` sharp `ε_X(L)` only `NUMERICAL`; `H2` uniform not proved. Coarse law `2^{-L}∏(1+tc_y)(1+t^Lχ)/(1+t^{2L})` is product×tiny parity tilt. |
| 1D Ising boundary rank | - | - | - | `rank(D_x)=2^{L−|T|}` (`8/4` at `L=4,n=1`) refutes `rank≤4`; `PROVED`/`COUNTEREXAMPLE`. |
| 2D Z2 tube `4×2,8×2` (`n'=2,4`) | toy `‖S‖` finite | `n'ε_X` constant (`p=1` on toy) | `C_A^{min}=1` degenerate tube | `NUMERICAL`/`TOY`, sub-legal; conventions flip `S(1,1)` sign at `n=1`. |
| 2D Ising `4×4,n'=2` | `‖S‖=0.128,2.209,4.103` | `ε_X=0.0142,0.230,0.456` at `β=.1,.3,β_c` | - | `NUMERICAL`/`TOY`, reproduced to `≤1.5e-4`; sub-legal. |
| Hidden-island / correlated-pair coarse laws | can make `C_sec` up to `n'`; `(SC)` fails | `(X_avg)` implication not applicable | - | `PROVED`/`COUNTEREXAMPLE`, non-Wilson; full-support slice `1−ε²=1/n'` gives `C_sec≈n'/2→∞`. |

No new `L`-uniform `(H2)` proof or actual-Wilson `(BL)/(X_avg)/(H2)` theorem is obtained. All actual 4D SU(2) Wilson C13 targets remain `OPEN`.

---

## 5. Consumer bridge to mass-gap routeI / C13

- **What the red-team changes.** The `(LD)+(SC)` route is algebraically sound; the finite-geometry product-measure `(SC)` input is proved only for the single-link constant (`→18` in 4D, `ρ=1/2`), `d=1` all subsets, collinear chains, and all-`d` pairs (report); the all-`d` singleton-max proof via Lemma D is invalid (`COUNTEREXAMPLE`). Independently, the correlated-pair theorem shows a *single* coarse pair with correlation `1−O(1/n')` already forces `C_sec≈n'/2`, and fixed `ε` lifts the constant above the product single-link benchmark by `ε²/(1−ε²)`. For Wilson, any proof of uniform `(SC)` must therefore establish quantitative decorrelation of shared hidden-fibre information between coarse links at cube separation (or prove the remaining all-`d` product covering lemma and the Wilson mixing input), or use a direct all-layer cancellation that does not pass through `(SC)`.
- **Needed Wilson lemma (named residual).** A scale-uniform bound `C_sec(β_W,ρ)<∞` for the actual blocked Wilson coarse law, e.g. via strong-coupling cluster/Dobrushin mixing, or an alternative layer decomposition with `(LD)` on the true Hilbert module; both remain `OPEN`. The hidden-island/pair-correlation family gives the exact sharp benchmark any such bound must beat (`≥2(d+1−ρ)/(1−ρ)` in the independent-pair limit).
- **Downstream.** Preserves the C12/C13 consumer constants (`B_dir=C_L²q²C_sec/(1−ρ)`, `K=B_dir+800√(B_dir/ϖ)`, dyadic product `exp((2+√2)K/√N_1)`) conditional on Wilson `(LD)+(SC)`; the Dobrushin erratum affects only toy pinning thresholds, not any Wilson consumer constant.

---

## 6. Labels (exact, once)

**PROVED:** layer implication algebra; single-link product constant and d=1/all-pair special cases (with report for |A|≤2); correlated-pair `(SC)` formula and limits; conditional-independence pinning theorem; 1D Ising BL divergence/X_avg bound and rank formula (with inherited finite checks); exact finite-state verification.
**COUNTEREXAMPLE (non-Wilson):** report Lemma D and hence its all-`d` singleton-max proof (matching report); hidden-island `C_sec=n'`; full-support correlated-pair `C_sec≈n'/2→∞`; boundary-rank `≤4` refutation.
**ERRATUM:** report item-7 equal-coupling Dobrushin threshold replacement `ln3/4 → ¼ln(5/3)` and `R_h(J=1)=4tanh2`; report `n'=2n` normalization flag; report Lemma D proof gap.
**NUMERICAL/TOY (quoted/audited, not upgraded):** 2D Z2 tube and 2D Ising `4×4` tables; 1D Ising sharp `ε_X(L)`; weak-seam Gaussian table.
**OPEN:** all-`d` product-measure singleton-max for `|A|≥3` mixed orientations; actual 4D SU(2) Wilson `(LD)`, `(SC)`, `(X_avg)`, `(BL)`, `(H2)`; full `L`-uniform `H2` for 1D Ising; Clay problem.

---

## 7. Files and reproducibility

All work in `the working archive`; pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic; no shared or `the public repository` edits.
- `src/pair_correlation_audit.py` → `logs/pair_correlation_audit.log` (**ALL CHECKS PASSED**): v7 geometry counts `T,M_e,N_I` (`d=1,2`), `d=4` correlated-pair table, full finite-state exact checks (`d=1,L=5,6,n'=4`, six `(ε,ρ)` cases), Dobrushin erratum arithmetic, exhaustive d=1 singleton-max check.
- Run: `python3 the working archive`.
- Public submission via `submit_public.py --wave report --slot report` only; integrator owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
