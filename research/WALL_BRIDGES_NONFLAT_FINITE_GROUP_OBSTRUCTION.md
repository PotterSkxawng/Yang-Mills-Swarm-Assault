# report - Campaign C22 S1 State Map: Non-flat Finite-Group Layered Obstruction to `(H1)+(H2)+BP_loc ⇒ E`

**Slot:** report (Campaign C22, Scout/Literature S1) · **Wave:** report · **Date:** 2026-12-23
**Artifacts:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (`107 PASS / 0 FAIL`).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; all statements below are constrained pure-link/finite-group/abstract unless explicitly labelled actual 4D Wilson. Final label ledger in §8.

---

## 0. Headline result

**Theorem (non-flat multi-orbit layered separator; `PROVED` finite-group/constrained-class theorem, `COUNTEREXAMPLE` to the abstract Wall-II bridge).** For every finite nonabelian group `G` (e.g. `Q8`, `2T`, `2O`, `2I` ⊂ SU(2); `S3`, `A4`, `S4`, `A5`; nonabelian finite subgroups of `SO(3)`), every `n0 ≥ 2`, every even `L0 ≥ 2 n0 + 4`, every `b = 2^k`, there is a gauge-invariant pure-link `G`-valued probability measure `μ = R_b(ρ)` on the fine 4-torus `Λ_{b L0}` (the straight-path Haar refinement of an explicit coarse law `ρ` supported on `|G|` gauge orbits of *non-flat* connections differing at one single defect link) such that:

1. the coarse law `ρ` satisfies `(H1)`, indeed `BP(n0, 1)` on `Λ_{L0}` with exponent `ϖ0 = 1` (uniform in `L0`);
2. every dyadic refinement step satisfies the exact split inequality `S(n_j, n_{j-1}; 1, 1)` (`(H2)` with `(C_A, C_B, Γ) = (1,1,1)`);
3. full `BP(n_j, 1)` holds at every level `j = 0,1,…,k` of the tower, hence `BP_loc(n_k, 1)` holds at the finest level with `ε = (n0/L0)^4 > 0`, uniformly in `k`;
4. **yet Smith's partition-function defect fails `E`:** with the unnormalized indicator weight on the coarse support, `Z(S) = |G|^{-3 L0^4+1}/|Z(G)|` and
   \[
   D := 16 \log Z(S) - \log Z(2S) = 15 \log \frac{|G|}{|Z(G)|} \ge 15 \log 4 = 20.794415\ldots \;>\; \frac{2}{137}=0.01459854\ldots
   \]
   For a general subset `H ⊆ G` of `m` defect values (all distinct orbits), `D = 15 log(m/|Z(G)|)`; e.g. `m=2` suffices for centerless `G` (`D=15 log 2 = 10.3972`), `m=3` suffices for `Q8` (`D=15 log(3/2)=6.08198`).

**Consequence (`COUNTEREXAMPLE` in constrained pure-link gauge class):**
\[
\boxed{\ (H1) + (H2)_{\mathrm{diag}} + BP_{\mathrm{loc}} \;\not\Rightarrow\; E\ }
\]
and even `(H1)+(H2)_diag + full BP` does not imply `E` in the constrained pure-link/layered class. This replaces the earlier working reports ledger entry "`(H1)+(H2)+BP_loc ⇒ E` OPEN, unrefuted" by a sharp class-level obstruction: at least one extra input not used in `(H1),(H2),BP_loc` - notably reflection positivity/positive transfer, homogeneous local Gibbs structure, or an appropriate trace/multiplicity bound - is indispensable. The theorem does **not** address actual finite-`β` 4D SU(2) Wilson measures, where both walls and the mass gap remain `OPEN`.

---

## 1. State map of Campaign C22 (Wall bridges `SC-W`/`FT-W`, finite groups, nonabelian `BP_loc`)

### 1.1 Pinned objects

- **mass-gap route / Smith `E`:** `D_N(h;S)=16 log Z_N(S) - log Z_N(2S)=∑_{i=0}^3 w_i b_i` (`w=(8,4,2,1)`), `b_i=2log(1+θ_i(S))-log(1+θ_i(2S))`, `θ_i = z_i + φ_i` total excited trace, full gap `Δ_i = min(Δ_{0,i}, Δ_{flux,i})`; `E`: `∃ℓ0,K: D_N(h;ℓ0)≤2/137` for all `N≥K`. In constrained pure-link models `D=16 log Z(S)-log Z(2S)` is evaluated with the unnormalized weight (earlier working reports convention); without reflection positivity `D` need not equal `∑w_i b_i≥0`.
- **mass-gap routeI:** `BP(n,ϖ): ϖ Var(f) ≤ E_n(f) = n^{-4}∑_x μ((f-P_x f)^2)` for all real gauge-invariant `f`; `S(n',n;C_A,C_B): μ'(Var(f|c))/C_A + E^c_n(F_f)/C_B ≤ E'_{n'}(f)`, `F_f∘c=E[f|c]`; dyadic tower `n_j=2^j n_0, L_j=2^j L_0`, `(H2)_diag`: uniform `C_{A,j}≤C_A`, `∏_{i=j}^k C_{B,i}≤Γ<∞`; `BP_loc(n_k,ϖ)` is local cube-chain contraction `‖K^t f-μ(f)‖_2≤(1-ϖ n_k^4/L_k^4)^t‖f-μ(f)‖_2` for local `f`; `(H1)` is coarse `BP(n_0,ϖ_0)`.
- **Quoted exact inputs (valid all compact `G`, including finite nonabelian):** v7 Thm 110 Haar refinement gives `S(n',n;1,(n'/(bn))^4)` for every gauge-invariant coarse law, hence `S(1,1)` at side-2 dyadic steps; v7 Thm 100/101 upward bootstrap carries `BP(n0,ϖ0)` across exact split steps; v7 Thm 84(i) `BP ⇒ BP_loc`; v7 Prop. 103/product-Haar and Prop. 67 `BP(n,1)` at `β=0` earlier working reports/report.

### 1.2 Audited status entering report

- **Literal/repaired wall forms:** literal `FT-W` is false (exact rational/Decimal finite positive spectra; report/285/287, report/338/343, report); repaired `FT-W*`/`FT-W^rep` (full gap + total trace at `t*<ℓ0` + weighted trace budget; multiplicity envelope `g_M(X)=2log(1+X)-log(1+X^2/M)`; exact thresholds `η*=e^{1/2055}-1=4.867364226148e-4`) is `PROVED` abstractly, actual-Wilson hypotheses `OPEN`. report repairs the piecewise branch rule of `FT-W**` (`Θ_E^*` `max` formula fails for `mℓ0≤-log x_*`; endpoint maximizer fails for `α>0.999756`) and proves restricted-`Ω` flat-refinement sharpness (`D_Ω=15log(N_Ω/|G|)`, no universal gap above `2/137`). report records A1-A4 errata/repairs (sharpness quantifier error, H1 target misuse, universal `N_G≥2|G|-1`, cubic Walsh/LP verification); report corrects the `Γ_∞` log-series by the missing `log(1+a)` term.
- **SC-W / level-uniform Gram:** report/338/340 sharpened `R_n`, `K_lead`, exact `Γ_∞(a)=∏_{r≥0}(1+a2^{-r})`; report A1 warns leading `K_lead` is asymptotic only (`n0=2` boundary row `R_2=256/225 > 9/8`, exact product `1.29098165 > e^{1/4}`), requiring exact `R_n` product or safe `K_safe=K0+2K1+4C_A^0K1/m`. All these are `PROVED-CONDITIONAL` on the open all-`f` Wilson inputs `(M1)-(M2)`; actual Wilson `OPEN`.
- **Nonabelian flat-constraint reverse separator:** for every finite `G`, `μ_G ∝ 1{c_b(U) flat} dHaar` has `(H2)(1,1,1)`, `BP_loc(n_k,1)` with `ε=(n0/L0)^4`, exact defect `D=15log(N_G/|G|)`, `N_G=|Hom(Z^4,G)|=#` commuting 4-tuples, and fails full `BP`/`(H1)`. Nonabelian `BP_loc` gap previously flagged in report is resolved (`PROVED`) by report Lemma D and the independent completions report (§1) / report (Thm 1): coarse gauge lift `c_b(h·U)=g·c_b(U)`, contractible-support constancy `F_f(V)=C`, `V_0=L²(σ(Z))^⊥` invariance + exact split `E'≥Var`, spectral step, with `P_x` positivity needed for powers. report sharpens `N_4(G)≥8|G|` (equality `C_2`), `N_4(G)≥21|G|` for nonabelian (`S_3`), so nonabelian `D≥15log21=45.6678`.
- **Restricted single-class / flat families cannot refute `(H1)+(H2)+BP_loc⇒E`:** report Thm 2 and report Thm 2 prove that conditioning flat connections to a single simultaneous-conjugacy class `C` gives `D=15log(|C|/|G|)≤0`, while ≥2 classes kill `(H1)` via the outside-measurable holonomy label. Our Theorem circumvents this precisely by leaving the flat-coarse family: the base connection has nonzero curvature and the support consists of `|G|` non-flat orbits differing at one defect link.
- **Forward/layered separators:** for every nontrivial finite `G`, rank-one/reflection-positive layered hidden-holonomy models satisfy `E+FVC+(H1)` and fail `(H2)_diag` (`C_A=∞` at top; report/338/340); report strengthens to full-support strictly positive density, report/363 supply product-form finite-group variants. Forward-model `BP_loc` remains `OPEN`: report Prop. 3.1 shows hidden global modes are orthogonal to all local functions via exact product-Haar proper-subset marginals, and report item 5(iv) kills the local-plaquette disproof attempt.
- **External/literature (an earlier working report and `external_research/HANDOFF.md`, snapshot 2026-12-23 04:05Z):** no external result supplies a 4D weak-coupling input for `E`, `(H1)`, `(H2)`, `BP_loc` or `P`. Credits/scope: Clay page still "Unsolved"; KITP statements 3/4 validate statement fidelity only, no gap; an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files) gives Wightman existence from Wilson lattice, explicitly no unique infinite-volume limit and no mass gap; Alpöge-Sussman (no licence; **cite only, do not copy**) SU(2) subsequential one-observable existence, no gap; Shoal `shoal/yang-mills-mass-gap` issues #8/#11 verification only; Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`/`2611.00369v2`, CC-BY-4.0) not 4D pure YM; Francescato 3D SU(2) (Hexagon `2612.00919v3`/`2612.03348v2`, CC-BY-4.0) 3D/unrefereed; Piazza-Shen arXiv:2610.35286 (2D LSI), Shen arXiv:2611.39042, Nissim arXiv:2510.22788, Misumi arXiv:2612.00849, Grover arXiv:2611.07400, an external public claim Haldane; conditional reductions Smith Zenodo 24094979, One Cube Hexagon `2610.00341v7`, da Silva Jr Zenodo 25508176 (MIT), arhancanli (no licence, cite only), rStation (AI-generated, no licence, cite URLs only), Yi Yu Zenodo 25530047 (no licence, cite only); reusable Lean: `bharathsrivats/fisher-lorentz-formalization`, `scottnarmstrong/yang-mills-informalization`, `scottnarmstrong/balaban-lean`, `ColinBundschu/mass-gap`, `hairer/humanise-yang-mills`. All external items are context/calibration only.

---

## 2. Main theorem and complete proof

### 2.1 Construction

Fix a finite nonabelian group `G`, identity `e`, centre `Z=Z(G)`, `z=|Z|`. Fix `n0≥2`, even `L0≥2n0+4`, `V=L0^4`, coarse 4-torus `Λ_{L0}` with `E_c=4V` directed links. Pick a link `e0=(0,0,0,0; direction 0)` and a generating pair `a,b` of `G`. Define a coarse configuration `V0` by setting one direction-1 link on the direction-1 loop through the origin to `a`, one direction-2 link on the direction-2 loop through the origin to `b`, and all other links (including `e0`) to `e`. Thus the holonomies of the loops `L_1,L_2` avoiding `e0` are `a,b`.

For `h∈G`, let `V_h` equal `V0` on every link except `V_h(e0)=h`. Let `G^V` act by gauge transformations `(g·V)_e=g(x)V_e g(y)^{-1}`, and let `O_h=G^V·V_h` be the gauge orbit of `V_h`.

Define the coarse probability law `ρ` as the uniform law on `O=∪_{h∈G} O_h`; equivalently the normalized measure with unnormalized weight `W_c=1_O`. On the fine torus `Λ_{bL0}` (`b=2^k`), let `c_b` be the straight-path block map and
\[
d\mu(U)=Z_0^{-1}\,\mathbf 1\{c_b(U)\in O\}\,d\mathrm{Haar}_{G}(U),
\]
i.e. `μ=R_b(ρ)` is the straight-path Haar refinement of `ρ`. This is a pure-link, `G`-valued, gauge-invariant probability measure on a singular constrained class (not a finite-`β` Wilson Gibbs measure).

### 2.2 Lemma 1 - orbit geometry (`PROVED`)

For every `h∈G`:
1. the stabilizer of `V_h` in `G^V` is exactly the group of constant central gauge transformations `g(x)≡z∈Z(G)`, of size `z`; hence `|O_h|=|G|^V/z`;
2. the orbits `O_h` (`h∈G`) are pairwise disjoint;
3. the defect is `D=15 log(|H|/|Z(G)|)` for any subset `H⊆G` used in place of `G`.

*Proof.* Let `g∈G^V` preserve `V_h`. On every edge `e≠e0`, `g(x)V0(e)g(y)^{-1}=V0(e)`, so on every closed loop `L` avoiding `e0`, holonomy is conjugated by `g(root)`: `hol_{V0}(L)=g(root)hol_{V0}(L)g(root)^{-1}`. The loops avoiding `e0` include `L_1,L_2` with holonomies `a,b`, which generate `G`; hence `g(root)∈Z(G)`. The graph `Λ_{L0}\setminus\{e0\}` is connected, so along any path from the root to `x`, `g(x)=U^{-1}g(root)U=g(root)`. Thus `g` is constant and central. Conversely every constant central gauge transformation preserves every link value. This proves (1). If `g·V_h=V_{h'}`, the same restriction to edges `e≠e0` forces `g` constant central, and then at `e0`, `g V_h(e0) g^{-1}=h` (since `g` is central) equals `V_{h'}(e0)=h'`; hence `h=h'`, proving (2). For (3), note `|O_H|=|H||G|^V/z`, `Z(S)=|O_H|/|G|^{E_c}=|H||G|^{-3V}/z`, while on the doubled coarse torus `Λ_{2L0}` (`V'=16V`, `E_c'=64V`) the same rule with one defect link gives `Z(2S)=|H||G|^{-48V}/z`; therefore
`D=16 log Z(S)-log Z(2S) = 16[\log|H|-3V\log|G|-\log z] - [\log|H|-48V\log|G|-\log z] = 15\log(|H|/z)`.
∎

### 2.3 Lemma 2 - coarse `(H1)` holds with `ϖ0=1` (`PROVED`)

The measure `ρ` satisfies `BP(n0,1)` on `Λ_{L0}`.

*Proof.* Since `G^V` acts transitively on each orbit `O_h` and the orbits are disjoint, every real gauge-invariant function on `O` is constant on each `O_h`: `f(U)=φ(h(U))` for a function `φ:G→R` on the orbit label (`h(U)=h` if `U∈O_h`). Assume `E_ρ f=0` (subtract the mean). Let `V_x` be a coarse cube of side `n0` (links with basepoint in `x+[0,n0)^4`) and let `W=Λ_{L0}\setminus V_x` be its link complement.

- If `e0∈V_x`, then `V_h|_W=V_0|_W` for all `h∈G`. For any outside data `w` achievable on `W`, a configuration in `O_h` agreeing with `w` on `W` has the form `g·V_h` with `g∈G^V`; the constraints `(g·V_h)|_W=w` depend only on `V_h|_W=V_0|_W`, hence the set of admissible `g` (mod the common stabilizer `Z`) is identical for every `h`. Since the prior weights on `O_h` are equal, the conditional law of the orbit label given outside `W` is uniform on `G`; therefore `P_x f=0` and `μ((f-P_xf)^2)=Var_ρ(f)`.
- If `e0∉V_x`, the contribution `μ((f-P_xf)^2)≥0` is nonnegative.

Every directed link lies in exactly `n0^4` cubes `V_x` (basepoint `y∈x+[0,n0)^4` has exactly `n0^4` solutions `x` on the torus when `n0≤L0`). Hence
\[
E_{n_0}(f)=n_0^{-4}\sum_{x}\mu((f-P_xf)^2)\;\ge\;n_0^{-4}\cdot n_0^4\cdot Var_\rho(f)=Var_\rho(f).
\]
Thus `BP(n0,1)` holds. The same count applies uniformly on `Λ_{L0}` for every even `L0≥n0`, so `(H1)` holds uniformly in volume with `ϖ0=1`. ∎

### 2.4 Lemma 3 - `(H2)` exact with `(1,1)` at every dyadic step (`PROVED`, quoted Thm 110)

Let `μ^{(0)}=ρ` and `μ^{(j)}=R_2(μ^{(j-1)})` be the straight-path Haar refinement along side-2 block maps on `Λ_{2^j L0}`. By v7 Thm 110 (valid for every compact group `G`, hence every finite nonabelian `G`), `S(n_j,n_{j-1};1,(n_j/(2n_{j-1}))^4)=S(n_j,n_{j-1};1,1)` holds for every `j≥1` and every real `f`. Composition of straight-path Haar refinements gives `μ^{(j)}=(c_{2^{k-j}})_* μ^{(k)}`, so the dyadic tower is consistent and `(H2)_diag` holds with `C_{A,j}=C_{B,j}=Γ=1`. ∎

### 2.5 Lemma 4 - full `BP` at every level and `BP_loc(n_k,1)` (`PROVED`)

By Lemma 2, `BP_{μ^{(0)}}(n0,1)`. Inductively assume `BP_{μ^{(j-1)}}(n_{j-1},1)`. The exact split `S(n_j,n_{j-1};1,1)` of Lemma 3 and the upward bootstrap (v7 Thm 100/101) yield `BP_{μ^{(j)}}(n_j,ϖ_j)` with `ϖ_j=min(1/C_A, ϖ_{j-1}/C_B)=1`. Hence `BP_{μ^{(k)}}(n_k,1)` holds on the finest torus `Λ_{L_k}`. By v7 Thm 84(i) `BP ⇒ BP_loc`, so `BP_loc(n_k,1)` holds with `ε=1\cdot(n_k/L_k)^4=(n0/L0)^4>0`, independent of `k`. ∎

### 2.6 Theorem proof and exact values

Lemmas 1-4 prove all assertions of §0. Numerically, for `H=G`:

| `G` | order | `z=|Z(G)|` | `D=15 log(|G|/z)` | `D > 2/137` |
|---|---:|---:|---:|---|
| `S3` | 6 | 1 | `26.876635` | yes |
| `Q8 ⊂ SU(2)` | 8 | 2 | `20.794415` | yes |
| `D4` | 8 | 2 | `20.794415` | yes |
| `A4` | 12 | 1 | `37.256433` | yes |
| `S4` | 24 | 1 | `47.670260` | yes |
| `2T ⊂ SU(2)` | 24 | 2 | `37.256433` | yes |
| `Z2`, `Z3` (abelian) | 2,3 | `|G|` | `0` | no (`E` holds algebraically) |

`checks.py` certifies `15 log(|G|/|Z(G)|)>2/137` by exact rational `ln` interval arithmetic for `S3,Q8,D4,A4,S4`, verifies `|G|/|Z|≥4` for nonabelian groups, verifies the orbit/stabilizer/conditional-expectation claims by exact finite enumeration of the `S3` and `Q8` models on a `2D` torus toy (`V=4`, `L=2`, cube side 1), verifies the `n^4` cube-incidence count, and reproduces the flat-separator `N_4` counts `S3:126, Q8:736, A4:576, D4:736`. `checks.log`: **107 PASS / 0 FAIL**.

**Why the flat-family no-go does not apply.** report Thm 2 / report Thm 2 concern flat coarse connections: there the holonomy-class label is measurable from outside every cube, so any `≥2`-orbit support kills coarse `BP`/`(H1)`. Here `V0` has nonzero curvature (plaquette product `a b^{-1}≠e` when `a≠b`); the orbit label is *not* determined from the complement of a cube containing the single defect `e0`, while the equal-fiber bijection still makes it uniform there. Cubes missing `e0` can only add nonnegative Dirichlet energy, leaving `E_n(f)≥Var(f)`. Because the support consists of `|G|` equal-size non-flat orbits and the top defect is `15 log(|G|/z)` (from the `L^0` orbit-multiplicity factor failing to scale as the 16th power), `E` fails despite `(H1)+(H2)+BP`.

---

## 3. Top three concrete attacks

1. **Reflection-positive/local-Gibbs bridge with positivity of defect (`attack P1`).** Since §2 produces a non-reflective (non-RP) constrained separator with `D>2/137`, determine the exact extra hypothesis that excludes it. Concrete target: prove for constrained pure-link models satisfying `(H1)+(H2)+BP` **plus** reflection positivity of the time transfer (or `D=∑ w_i b_i` with positive normalized transfer) and a uniform trace/multiplicity ceiling that `E` holds; or construct a reflection-positive counterexample. Minimal missing lemma: a positive-transfer trace/multiplicity bound or an RP analogue of the coarse orbit-label lower bound; kill test: an RP finite-group/compact model with `(H1)+(H2)+BP` and `D>2/137` (the present family is non-RP and non-translation-invariant, so it does not settle this). This directly feeds `SC-W*`/`FT-W*`.
2. **Forward layered model `BP_loc` (`attack P2`).** Decide `BP_loc` in the hidden-holonomy/full-support latent-`τ` finite-group models (report/340/338; report Prop. 3.1, report 5(iv)): either prove cube-chain contraction for local gauge-invariant `f` from exact product-Haar margins of proper line-subsets, or find a local `f` with `E_n(f)/Var(f)→0` along the dyadic cube chain. Minimal missing lemma: quantitative decay of conditional variance under cube resampling using line-product factorization; kill test: Thm 84(iv) pair `(local f, hidden mode h)` with `Cov(f,h)=Var(h)>0` (shown impossible for the current hidden mode because `h` is orthogonal to locals, but a different non-product/deterministic common-mode model could still fail).
3. **Actual-Wilson `E` trace/multiplicity inputs (`attack P3`).** For actual tuned 4D SU(2) Wilson, prove or refute the `FT-W*` package at one shorter time `t*<ℓ0`: uniform full gap, uniform total excited trace, and finite uniform multiplicity `M_i` (or the sharp staircase bound `β_M(A)` / report repaired branch threshold). Minimal missing lemma: cutoff-uniform trace/multiplicity estimate on the four transverse tori along Smith's tuning; kill test: multiplicity-growing positive-transfer toy (earlier working reports) and exact `θ_c(M)`/`ΔS` thresholds; do not extrapolate finite-`n` leading constants (report A1) or the invalid `max` branch of `Θ_E^*` (report).

---

## 4. Scope, red-team audit, and consumer bridge

- **Scope:** the theorem lives in **constrained pure-link gauge class** (singular non-flat orbit support, no Boltzmann plaquette weight). It is not a finite-`β` 4D SU(2) Wilson measure and does not refute any actual-Wilson implication. In particular, Smith's actual Wilson transfer positivity remains a genuinely stronger input.
- **Independent checks / red-team:** (i) orbit-stabilizer and disjointness are checked by exhaustive enumeration on `2D` `S3`/`Q8` toys and algebraically in any dimension; (ii) conditional-expectation uniformity on cubes containing the defect uses only `V_h|_W=V0|_W` and common stabilizer `Z`, verified exactly in the toys; (iii) `n0^4` cube incidence is verified on 4D tori `(L,n)=(8,2),(10,3),(12,4)`; (iv) `(H2)` inputs are the exact quoted v7 Thm 110 constants `(1,1)` (not asymptotic `K_lead`; report A1 respected); (v) exact rational `ln` lower bounds certify `D>2/137`; (vi) the construction explicitly avoids the flat-family no-go of earlier working reports; (vii) abelian groups yield `D=0` and are excluded as separators.
- **Consumer bridge:** this closes the `(H1)+(H2)+BP_loc ⇒ E` row of the Campaign C22 bridge ledger as `COUNTEREXAMPLE` (constrained class) while leaving `SC-W*`, `FT-W*`, actual-Wilson `E`, `(H2)_diag`, `BP_loc` and the Clay mass gap `OPEN`. It sharpens the known hierarchy: `(H2)+BP_loc ⇏ E` (flat/non-flat finite-group separators), `E+FVC+(H1)+RP ⇏ (H2)_diag` (layered hidden-holonomy models), and now even `(H1)+(H2)+BP_loc ⇏ E` without reflection positivity/local Gibbs homogeneity.
- **Errata/credit hygiene:** report nonabelian `BP_loc` "PROOF SKETCH WITH GAPS" withdrawn (report Lemma D + report/369); report A1 finite-`n0` `K_lead` warning; report missing `log(1+a)` in `Γ_∞` series; report `Θ_E^*` branch/endpoint erratum. Credit all external items as listed in §1.2; no unlicensed material copied.

---

## 5. Reproducibility

Run from the slot directory:
```sh
python3 checks.py > checks.log 2>&1
```
Pure Python 3 stdlib (`fractions`, `itertools`, `math`, `sys`), deterministic, no network/file reads. Expected tail: `SUMMARY: 107 PASS, 0 FAIL` / `ALL report CHECKS PASSED` (exit 0). Coverage: group axioms/centers for `S3,Q8,D4,A4,S4,Z2,Z3`; exact defect algebra and rational log certificates; explicit `2D` toy orbit enumeration for `S3` and `Q8`; exact conditional expectations and variance inequality; `n^4` incidence counts; flat-separator `N_4` replication.

---

## 6. Final label ledger

- **`PROVED`:** Lemma 1 (orbit geometry/stabilizer/disjointness/defect `D=15log(|H|/z)`); Lemma 2 (`BP(n0,1)` coarse `(H1)`); Lemma 3 (`(H2)(1,1,1)` via Haar refinement); Lemma 4 (full `BP` all levels, `BP_loc(nk,1)`); main non-flat layered separator theorem and exact defect table; nonabelian `BP_loc` for flat reverse separators (quoted/audited with earlier working reports/report); `N_4` replications.
- **`COUNTEREXAMPLE`:** to `(H1)+(H2)_diag+BP_loc ⇒ E` (and to `(H1)+(H2)_diag+full BP ⇒ E`) in the constrained pure-link gauge class, witness family of §2; prior flat-family/literal `FT-W` counterexamples cited.
- **`PROVED-CONDITIONAL`:** repaired `FT-W*`/`FT-W^rep` and level-uniform `SC-W*`/Gram closures conditional on named open Wilson inputs `(M1)-(M2)` / full-gap-trace-multiplicity.
- **`PROOF SKETCH WITH GAPS`:** none new; report nonabelian `BP_loc` label withdrawn.
- **`NUMERICAL`:** display decimals in defect table (exact rational certificates in `checks.py`); report boundary-layer/endpoint `Θ_E^*` corrections.
- **`OPEN`:** actual 4D SU(2) Wilson `SC-W*`, `FT-W*`, `E`, `(H1)`, `(H2)_diag`, `BP_loc`, mass gap, Clay problem; forward layered model `BP_loc`; RP-constrained bridge of §3(1).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
