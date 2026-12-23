# report - Opening 38: repaired trace/FVC budgets, level-uniform constants, and finite-group pure-link separators

**Slot:** report (E1 Exploit-Recent, Opening 38 "Wall bridges SC-W/FT-W and separators") · **Snapshot:** 2026-12-23
**Deliverables:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (**181 PASS / 0 FAIL**).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, plus `QUOTE`/`ERRATUM` in the audit ledger. All separator theorems below are in **constrained pure-link gauge classes** (layered/singular or flat-coarse supports), not finite-β 4D SU(2) Wilson Gibbs measures. Actual-Wilson `SC-W`/`SC-W*`, `FT-W`/`FT-W*`, `E`, `(B_*)`, `(H1)`, `(H2)_diag`, `BP_loc`, and the Clay mass gap remain **OPEN**.

---

## 0. Verdict at a glance

1. **No actual 4D SU(2) Wilson bridge is closed, and no top-tier/a candidate result or Clay claim is made.** Both non-vacuous source-aware bridges (`SC-W*`: actual-Wilson `E/FVC ⇒ (H2)`; `FT-W*`: actual-Wilson `(H2)/BP_loc + Wilson dynamics ⇒ E/FVC`) remain `OPEN` (consistent with report..289, report).
2. **Erratum + exact repair of the level-uniform margin-scale optimizer (report §0(3)/eq. (3.8)).** In the boundary regime `a<1`, `K_1 ≤ K_1^* = n_0(1-a)^2/[16(1+a)]` of the quoted `SDPI_GRAM_CLOSE` Gram closure, the exact optimal constants are `u_opt=2`, `m_opt=1-a`, and
   \[
   K_{\rm bdy}=K_0+2K_1+\frac{8K_1}{1-a}\quad\text{(at }a=0:\ K_0+10K_1\text{)},\qquad
   \varpi_{\max}=\tfrac12 e^{-2K_{\rm bdy}/n_0},
   \]
   not the printed `K_0+2K_1+4K_1(1+a)/(1-a)` (`K_0+6K_1` at `a=0`). report's printed table row already used the correct `K_0+10K_1` (`K=1.25`, `ϖ=0.1432524` at `K_1=1/8,n_0=2,a=0`). The interior branch (`K_1>K_1^*` or `a≥1`) with `m^*=(c+\sqrt{c^2+4cu_0})/2`, `c=8K_1u_0/n_0`, is confirmed by independent grid maximization. In the fixed-`K` model the pre-factor `e^{-2K/n_0}/n_0` is maximized at `n_0^*=2K` (`PROVED` algebra; constants `K_0,K_1,a` themselves remain `OPEN` for Wilson).
3. **New Theorem 1 (`PROVED` in the constrained full-support pure-link class; `COUNTEREXAMPLE` there): `E+FVC+(H1)+RP/rank-one transfer ⇏ (H2)_diag` for every nontrivial finite group `G`, with strictly positive density on all link configurations.** A latent-`τ` tilted class-function mixture on non-path line holonomies (generalizing report's `Z_2` model) gives, for any finite group `G` with nonconstant real class function `g` (exists for every `|G|>1`), full support, density `2^{-|S|}≤ρ≤(3/2)^{|S|}` at `m=1/(2G_{\max})`, exact product-Haar contractible local marginals, exact `D=0`, coarse `(H1) BP(n_0,1)`, and composite split failure
   \[
   C_A\ge \frac{9}{64}\frac{v}{G_{\max}^2}\frac{L_0}{n_0}\quad\Longrightarrow\quad +\infty\ \text{along }L_{0,k}=2^k,
   \quad v=\mathbb E_{\rm Haar}g^2,\ G_{\max}=\max|g|.
   \]
   (Using `m↑1/G_max` improves `9/64` to `9/16`.) Table: `Z_2` (1), `Z_3` (1/2), `Z_4` (1/2), `Q_8` (1/4), `2T` (1/4), `S_3` (1), `D_8` (1), `A_4` (1/9) for `v/G_max^2`.
4. **New Theorem 2 (`PROVED` finite algebra; constrained class): classification of the flat-coarse finite-group reverse family under `(H1)`.** For any finite group `G`, exact flat count `|\mathcal F|=|G|^{V-1}N_G`, `N_G=|\mathrm{Hom}(\mathbb Z^4,G)|`, and full-flat defect `D=15\log(N_G/|G|)` (an earlier working report). Refining to the uniform law over flat connections with based holonomy in a single simultaneous-conjugacy class `C` gives `D=15\log(|C|/|G|)≤0` (single-orbit is `C={e}`, `D=-15\log|G|`). Coarse `(H1) BP(n_0,ϖ_0)` for some `ϖ_0>0` holds **iff** the holonomy conjugacy-class label is a.s. constant, hence in this family `(H1)+(H2)+BP_loc` forces `D≤0<2/137` and cannot refute `(H1)+(H2)+BP_loc⇒E`. New exact `N_G` values: `S_3:126`, `D_8:736`, plus checks of `Q_8:736`, `2T:5856`.
5. **New Theorem 3 (`PROVED` upper bound, sharp in the saturated multiplicity class): multiplicity-sharpened total-trace/FVC budget.** With full gap `Δ_i≥m_i`, total excited trace `θ_i(t_*)≤Θ_i` at `t_*<ℓ_0`, `k=ℓ_0/t_*>1`, `u_i=e^{-m_i t_*}`, and at most `M_i` excited states (all sectors) on torus `i`,
   \[
   D=\sum_i w_i b_i\ \le\ \sum_i w_i\,\beta_{M_i}(A_i),\qquad
   \beta_M(A):=2\log(1+A)-\log(1+A^2/M)\ (\beta_\infty=2\log(1+A)),
   \]
   where `A_i=A^*_{M_i}(Θ_i,u_i,k)` is the exact staircase maximum of `Σx_j^k` under `0≤x_j≤u_i`, `Σx_j≤Θ_i`, `≤M_i` terms: `M_i u_i^k` if `M_i u_i≤Θ_i`, else `⌊Θ_i/u_i⌋u_i^k+r^k`, `r=Θ_i-⌊Θ_i/u_i⌋u_i`. This strictly sharpens report `FT-W*`, report Lemma 3.2 and report §4 (it keeps per-torus weights, the exact staircase and the two-time term `-log(1+A^2/M)`; `M→∞` recovers the weighted staircase, `M=1` recovers `f(θ)=2\log(1+θ)-\log(1+θ²)`). Exact two-time trace roots: `θ_c(1)=0.000486854994`, `θ_c(2)=0.000486795694`, `θ_c(16)=0.000486743830`, `θ_c(1000)=0.000486736541`; required `ΔS=log(M/θ_c(M))=7.62754, 8.32081, 10.40036, 14.53554`. Staircase sample `(m,t_*,ℓ_0,k)=(0.2,5,10,2)`: `Θ_* = 0.022062` vs linearised `0.001323` (`16.68×`).
6. **Trace/twist budgets verified exactly.** `t_i = f^{-1}(2/(137w_i))` are the `M=1` two-time per-torus thresholds, `s_i` with `2\log(1+s_i)=2/(137w_i)` are the `M=∞` one-time thresholds (`s_i<t_i`); `η_*=e^{1/2055}-1`, `s_m=η_*^{2^{-m}}`, `x_*`, cubic-like `r` thresholds (`r_min<r_all<r_13<r_23<r_1c`) and the `K_7` extremal at `x_*` are all confirmed (`checks.py`).
7. **External report findings integrated without overclaim:** no external result supplies an actual-Wilson estimate for `E`, `FVC`, `(H1)`, `(H2)` or `P`; external strong-coupling/purity/twist constants and conditional reductions are comparators only (§1).

---

## 1. Integration of verified report external findings (status and bearing)

All external items below are as classified in `the working archive` (snapshot 2026-12-23 04:20Z; fetched content treated as data). Their labels there (`FACT`, `QUOTE`, `CLAIMED`) carry over; none is re-audited here and none is an actual-Wilson input.

| External source (credit) | Verified status / scope | Bearing on Opening 38 |
|---|---|---|
| **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files) | Lean-checked Wightman QFT from 4D Wilson lattice for every simple compact `G`; README/KITP: **no unique infinite-volume limit and no mass gap** (`QUOTE` report §0, §3.1) | Existence-side only; supplies neither `E`/FVC trace budget nor `(H2)`/`SC-W*` estimates. Any public statement must keep the no-gap/no-uniqueness scope. |
| **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no license file; **cite only, do not copy**) | SU(2), subsequential, one renormalized Lagrangian-density observable, OS axioms; Shoal #11: full build 12,589 modules, standard axioms, no mass gap (`FACT`/`QUOTE`) | Same: existence context only; not a gap or `FT-W*` input. |
| **Shoal**, `shoal/yang-mills-mass-gap`, issues **#8** (V-2 isolated Linux second-party rerun) and **#11** (V-5 Alpöge build); watch open R-7, P-1/5/7/8, V-8, R-2 | Open verification project, not a proof; frozen statement satisfied by free field (`FACT`) | Verification-protocol and statement-fidelity comparator; no `E/H1/H2/P` estimate. |
| **Cohen, "One phase or many?"** (2026-11-27, othermindset.com; `CLAIMED`, not replayed) | Inside an external public claim's hierarchy: one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; does not settle uniqueness | Finite-toy consistency only: in our Theorem 2 flat family, coarse `(H1)` BP holds iff the gauge-invariant character/holonomy-class space is a singleton; multi-class support gives `(H1)` failure while single class gives `D≤0`. No implication for 4D Wilson or gap. |
| **rStation** papers #2/#4/#10/#11/#19/#20 (AI-generated, unrefereed, no explicit licence; cite URLs) | #2/#11 claim 4D SU(2) strong-coupling LSI at `β_W<1/8` / `9/56`; #4 purity recursion `1−Q≤1/69`, gap at `1/450`; #10 Dobrushin `β<1/9`; all fixed-spacing/strong-coupling `CLAIMED` | Calibration only for strong-coupling LSI/purity templates; far below the weak-coupling tuning of `E`, and no trace/multiplicity estimate at the four `FT-W*` tori. |
| **Purity-bootstrap lineage**: an external public claim Haldane (2026-09-24) + Grover arXiv:2611.07400; Francescato 3D SU(2) Hexagon `2612.00919v3`,`2612.03348v2` (CC-BY-4.0, `CLAIMED`); Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon `2611.00321v2`,`2611.00369v2`) | Finite-system purity/one-box criteria, 3D SU(2) certified seeds, 3D scalar QED3 continuum+gap Lean artifact; none 4D pure YM | Method templates only (purity/doubling vs our trace-multiplicity bound `β_M`); not actual-Wilson `FT-W*` or `SC-W*`. |
| **Conditional reductions**: Smith Zenodo 24094979; One Cube Hexagon `2610.00341v7`; six-author v4; da Silva Jr Zenodo 25508176 (MIT); Maloney; George; Agience; `arhancanli/yang-mills-mass-gap` (no licence; cite only) | All conditional/WIP with named open seeds (`D≤2/137` vs `0.058`, one-box thresholds, etc.); no proof; internal AI referees only (`CLAIMED`) | Confirms the campaign's `E`/FVC/one-box targets are open externally; `arhancanli` threshold 0.058 and obstructions are candidate cross-checks only, not inputs. |
| **Yi Yu**, Zenodo 25530047 (no licence; cite only) | Certified SU(3) plaquette bounds at `β=6`, exact rational certificates + two checkers; fixed spacing, no continuum/gap, unrefereed | Certificate-packaging format reference; no `E/H1/H2/P` input. |
| **Piazza-Shen** arXiv:2610.35286 (2D SU(N) LSI all couplings), **Nissim** arXiv:2510.22788 (U(N) 't Hooft), **Shen** arXiv:2611.39042 (anisotropic semi-strong), **Misumi** arXiv:2612.00849 (`R²×T²` 't Hooft flux), **Adhikari-Cao** (finite gauge groups weak coupling finite lattice), **Meurice** arXiv:2612.06189 | `CLAIMED`; lower-dimensional/fixed-spacing/semi-strong; not 4D weak-coupling `R⁴` | No new input to `SC-W*`/`FT-W*`; 2D two-scale LSI is at most a method analogy. |
| **Tensor geometry** an external public claim/ATZ follow-ups (Bryant-Tupper arXiv:2612.34058; Feng arXiv:2612.21913) | No measure/lattice/transfer operator; scalars price 0 | `NO-BEARING` for Opening 38. |
| **Full-claim flood / maps**: wirkung-research, umpolungfish, Eriksson Programme, `PotterSkxawng` (our the public repository mirror, not independent), QCD/chiral related submissions | No independent verification; mirror not corroboration | `CLAIMED`/no bearing; do not cite as evidence or corroboration. |

**Credit lines.** Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, keep LICENSE/NOTICE); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, cite only); KITP Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); Cohen "One phase or many?" (2026-11-27); rStation papers (URLs, AI-generated, no licence); an external public claim Haldane gap (Sept 24, 2026) and Grover arXiv:2611.07400; Francescato Hexagon `2612.00919v3`,`2612.03348v2` (CC-BY-4.0); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon `2611.00321v2`,`2611.00369v2` (CC-BY-4.0); Yi Yu Zenodo 25530047 (no licence); Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; Shen arXiv:2611.39042; Misumi arXiv:2612.00849; Meurice arXiv:2612.06189; Smith Zenodo 24094979; One Cube Hexagon `2610.00341v7`; da Silva Jr Zenodo 25508176 (MIT); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); arhancanli `yang-mills-mass-gap` (no licence, cite only).

---

## 2. Level-uniform constants: exact repair of the margin-scale optimizer

Inputs are the quoted `SDPI_GRAM_CLOSE` Prop. 3 hypotheses along a dyadic tower `n_j=2^j n_0`: at each coarse level `n`, `α≤1+a` (`a≥0`), `β_0≤1+K_0/n`, `κ≤K_1/n` (constants independent of `j`). Fixing `C_A^0=u=1+a+m` gives `C_{B,j}≤1+K(u^h)/n_{j-1}` with
\[
K(u)=K_0+2K_1+\frac{4uK_1}{u-(1+a)},\qquad \varpi(u)=\min(\tfrac12,\tfrac1u)\,e^{-2K(u)/n_0}.
\]
(`PROVED` algebra; `PROVED-CONDITIONAL` for Wilson because `(M1)-(M2)` remain `OPEN`.)

**Proposition 2.1 (`PROVED`, repairs report §0(3)/(3.8)).** Put `u_0=1+a`, `c=8K_1u_0/n_0`. The maximum of `ϖ(u)` over `u>u_0` is:
- **Boundary regime** (`a<1` and `K_1≤K_1^* := n_0(1-a)^2/[16(1+a)]`): `u_opt=2`, `m_opt=1-a`, and
  \[
  K_{\rm bdy}=K_0+2K_1+\frac{8K_1}{1-a},\qquad \varpi_{\max}=\tfrac12 e^{-2K_{\rm bdy}/n_0}.
  \]
  At `a=0`: `K_1^*=n_0/16` and `K_{\rm bdy}=K_0+10K_1` (not `K_0+6K_1`).
- **Interior regime** (`a≥1`, or `a<1` and `K_1>K_1^*`): `m^*=(c+\sqrt{c^2+4cu_0})/2`, `u_opt=u_0+m^*`, `K_opt=K(u_opt)`, `ϖ_max=u_opt^{-1}e^{-2K_opt/n_0}`.

The derivative calculation (`d/du logϖ = -1/u + 8K_1u_0/(n_0(u-u_0)^2)` for `u≥2`) and the boundary threshold equation `(1-a)^2=c((1-a)+u_0)=2c` are verified exactly with `Fraction` arithmetic; the interior closed form matches an independent 20,000-point grid to `<2×10^-3` relative (`checks.log` §A). Correction: the printed `4K_1(1+a)/(1-a)` omits a factor `(2)/(1-a)?` - it should be `8K_1/(1-a)`. The numerical table values in report already used the correct `K` (`K=1.25` at `K_1=1/8` gives `ϖ=0.1432524`), so only the displayed formula needs erratum.

**Proposition 2.2 (`PROVED` algebra, fixed-`K` model).** At fixed `K`, `m_*^{imp}=ϖ/(16e^2ℓ)` with `ℓ=n_0a_0` scales as `e^{-2K/n_0}/n_0`; this is maximized at `n_0^*=2K` (if `K` is independent of `n_0`). In practice `K_0,K_1` depend on `n_0`, so this is a structural remark, not a uniform optimization over Wilson.

---

## 3. Theorem 1 - full-support finite-group forward separator

**Setting.** Let `G` be any finite group of order `|G|>1` with Haar (uniform) measure. Fix a nonconstant real class function `g` on `G` with `E_Haar g=0` (for every `|G|>1`, take `g=Re χ` for any nontrivial irreducible character; mean zero by Schur orthogonality and nonconstant since `χ(1)=dim χ>0`). Put `G_{\max}:=max|g|>0`, `v:=E_Haar g²>0`. Fix `0<m<1/G_max`. Geometry: `b=2^k≥2`, `n_0≥2`, even `L_0≥2n_0+4`, `M=bL_0`, `n'=bn_0`, spatial 3-torus `Λ_M³` with direction-1 lines `ℓ_y`, `y=(y_2,y_3)∈S:=((Z_M)^2\setminus(bZ_{L_0})²)`, `|S|=M²-L_0²=(1-b^{-2})M²≥(3/4)M²`.

**Construction (`PROVED`).**
1. Draw latent `τ∈{±1}` uniformly. Conditional on `τ`, draw `σ_y∈G` independently with density w.r.t. uniform Haar
   \[
   q_\tau(h)=\frac{1+\tau m g(h)}{|G|}\quad (h\in G),
   \]
   valid since `1-mG_max>0`. Unconditional on `τ`, each `σ_y` is uniform on `G`.
2. Conditional on `(τ,(σ_y))`, on each line `ℓ_y` draw its `M` link variables i.i.d. uniform on `G` subject to the single product constraint `∏_{e∈ℓ_y}U_e=σ_y`; all other spatial links are i.i.d. Haar independent of everything.
3. 4D torus: temporal links i.i.d. Haar; each time slice an independent copy of the spatial law `µ_sp`; no temporal plaquette weights.
4. Test mode: on slice `t=0` (`b≥2`, independent of the composite block map `c_b`), `f_4(U)=\frac1{|S|}\sum_{y∈S}g(\sigma_y(U_{\upharpoonright t=0}))`.

**Theorem 1.1 (`PROVED`; `COUNTEREXAMPLE` in the full-support pure-link `G` class).** For every finite `G`, `|G|>1`, and every admissible geometry:
1. **Full support, positive density, local Haar marginals.** `dµ_sp/dU_Haar = ½[∏_{y∈S}(1+m g(σ_y)) + ∏_{y∈S}(1-m g(σ_y))]`, so
   \[
   (1-mG_{\max})^{|S|}\le \frac{dµ_{\rm sp}}{dU_{\rm Haar}}\le(1+mG_{\max})^{|S|};
   \]
   at `m=1/(2G_max)`, `2^{-|S|}≤ρ≤(3/2)^{|S|}` uniformly in `G` (`m=1/2` for `G=Z_2` recovers report Thm A exactly). `µ_sp` is gauge invariant; any link set meeting every `ℓ_y` in a proper subset (in particular every contractible box or cube of side `<M`) is exactly product Haar.
2. **Coarse pushforward and `(H1)`.** `c_b⁴_D µ` is product Haar on the coarse 4D torus `Λ_{L_0}⁴`, hence coarse `(H1) BP(n_0,1)` holds.
3. **Exact `E`/FVC and rank-one transfer.** Time transfer is rank one `Tφ=∫φ dµ_sp`; `θ_i(t)≡0`, `D=0≤2/137` on every torus/box; `µ` is reflection-positive across time planes.
4. **Hidden-mode variance.** `E f=0` and
   \[
   \operatorname{Var}_\mu(f)= \frac{v}{|S|}+\Big(1-\frac1{|S|}\Big)m^2v^2\ \ge\ m^2v^2.
   \]
5. **Cube averaging and split failure.** Every cube `V_x` of side `n'` meets at most `n'^2` lines of `S`; each affected `g_y` satisfies `‖g_y-P_xg_y‖_2≤√v`, so
   \[
   E'^{3D}_{n'}(f)\le \frac{M^3n'}{|S|^2}v\le\frac{16}{9}\frac{n_0}{L_0}v,
   \qquad E'^{4D}_{n'}(f_4)=E'^{3D}_{n'}(f)\le\frac{16}{9}\frac{n_0}{L_0}v,
   \]
   while `µ(Var(f_4|c_b))=Var(f_4)≥m²v²`, `E^{c_b}_{n_0}(F_{f_4})=0`. Hence any composite split `S(n',n_0;C_A,C_B)` forces
   \[
   C_A\ge \frac{9}{16}m^2 v\,\frac{L_0}{n_0}; \qquad m=\frac{1}{2G_{\max}}\Longrightarrow C_A\ge\frac{9}{64}\frac{v}{G_{\max}^2}\frac{L_0}{n_0}.
   \]
   Along the legal diagonal `L_{0,k}=2^k` (`b_k=2^k`, `n_k=2^kn_0`, `log L_{0,k}<2^k/(17k)`), the bound diverges; no finite `(C_A,Γ)` satisfies dyadic `(H2)_diag`. (Letting `m↑1/G_max` replaces `9/64` by `9/16`.)

**Consequence (`COUNTEREXAMPLE` in the constrained class).** For every finite group `G≠1` (abelian or nonabelian: `Z_N`, `Q_8`, `2T`, `S_3`, `D_8`, `A_4`, …), `E+FVC+(H1)+RP/rank-one transfer` does not force `(H2)_diag`, already in a full-support, positive-density, locally-Haar pure-link `G`-model. This removes the singular-support objection for all finite groups and generalizes report Theorem A (`Z_2`) and report Theorem A (contractible/singular compact `G`). It does **not** touch finite-β 4D SU(2) Wilson (`SC-W*` remains `OPEN`): the measure has no temporal plaquettes and its hidden mode is a nonlocal line-holonomy mixture.

Exact table (checked in `checks.py` §B): for each `G`, `G_max`, `v`, and `v/G_max²` (coefficient `(9/64)(v/G_max²)` at `m=1/(2G_max)`):

| `G` | `|G|` | class function `g` | `G_max` | `v` | `v/G_max²` |
|---|---:|---|---:|---:|---:|
| `Z_2` | 2 | sign | 1 | 1 | 1 |
| `Z_3` | 3 | `Re ω^k` | 1 | 1/2 | 1/2 |
| `Z_4` | 4 | `cos(πk/2)` | 1 | 1/2 | 1/2 |
| `Q_8` | 8 | `2·Re(quaternion)` | 2 | 1 | 1/4 |
| `2T` | 24 | `2·Re(quaternion)` | 2 | 1 | 1/4 |
| `S_3` | 6 | sign | 1 | 1 | 1 |
| `D_8` | 8 | `(-1)^b` | 1 | 1 | 1 |
| `A_4` | 12 | standard `χ` (3, -1, 0) | 3 | 1 | 1/9 |

(All moments are exact `Fraction` identities; `Z_2` density bounds also verified by exhaustive enumeration for `|S|=1,2,4`.)

---

## 4. Theorem 2 - flat-constraint finite-group classification under `(H1)`

**Setup.** `G` finite, coarse torus `Λ_{L_0}⁴` (`V=L_0⁴`), `L_0≥2n_0+4` even, `b=2^k`, fine torus `Λ_{bL_0}⁴`, straight-path block map `c_b`. Let `F_C` be the set of flat coarse `G`-connections whose based holonomy tuple lies in a fixed simultaneous-conjugacy class `C⊂Hom(Z⁴,G)`. Define `W_C(U)=1{c_b(U)∈F_C}` and `dµ_C=W_C dHaar/Z_C`.

**Theorem 2.1 (`PROVED` finite-group algebra; `COUNTEREXAMPLE`/positive control in the pure-link flat-refinement class).**
1. **Counts and defect.** `|F|=|G|^{V-1}N_G`, `N_G=|Hom(Z⁴,G)|`; more generally `|F_C|=|G|^{V-1}|C|`, `Z_C(S)=|C||G|^{-3V-1}`, and
   \[
   D=16\log Z_C(S)-\log Z_C(2S)=15\log\frac{|C|}{|G|}\le 0.
   \]
   Full union over all classes gives `D=15\log(N_G/|G|)` (report; fails `E` whenever `N_G/|G|>e^{2/2055}`). Single-orbit `C={e}` gives `D=-15\log|G|`.
2. **`(H2)` and `BP_loc`.** Every `µ_C` is a Haar refinement of its coarse flat law, so dyadic `(H2)` holds with `(C_{A,j},C_{B,j},Γ)=(1,1,1)`; the outside-cube holonomy computation gives `BP_loc(n_k,1)` with `ε=(n_0/L_0)^4`.
3. **`(H1)` classification.** For a coarse flat law `ρ` supported on `F`, `BP(n_0,ϖ_0)` for some `ϖ_0>0` holds iff the simultaneous-conjugacy-class label `[h(V)]` is `ρ`-a.s. constant: if nonconstant, a bounded gauge-invariant `f([h])` is measurable from links outside every cube, so `P_x f=f`, `E_{n_0}(f)=0<ϖ_0 Var(f)`. If constant, every coarse gauge-invariant function is constant, so BP holds for every `ϖ_0>0`. Hence **every** member `µ_C` satisfies full `BP(n_k,1)` (not only `BP_loc`) and `(H1)`, `(H2)`, `BP_loc`, with `D≤0<2/137`; **uniform `µ_C` over at least two classes fails `(H1)` and full `BP`**. In particular no member of this flat family refutes `(H1)+(H2)+BP_loc⇒E`; the obstruction to reversing report's separator is exactly non-singleton holonomy character space.
4. **Exact counts (`checks.py` §C).**

| `G` | `|G|` | `N_G=|Hom(Z⁴,G)|` | `N_G/|G|` | `D=15\log(N_G/|G|)` | `#`classes of `Hom` | max `|C|` | max `D_C=15\log(|C|/|G|)` |
|---|---:|---:|---:|---:|---:|---:|---:|
| `Z_2` | 2 | 16 | 8 | `45\log2=31.191623` | 16 | 1 | `-15\log2=-10.397208` |
| `Z_3` | 3 | 81 | 27 | `45\log3=49.437553` | 81 | 1 | `-15\log3=-16.479184` |
| `Z_4` | 4 | 256 | 64 | `45\log4=62.383246` | 256 | 1 | `-15\log4=-20.794415` |
| `Z_5` | 5 | 625 | 125 | `45\log5=72.412725` | 625 | 1 | `-15\log5=-24.141575` |
| `Z_8` | 8 | 4096 | 512 | `45\log8=93.574869` | 4096 | 1 | `-15\log8=-31.191623` |
| `Q_8` | 8 | 736 | 92 | `67.826829` | 376 | 2 | `-20.794415` |
| `2T` | 24 | 5856 | 244 | `82.457523` | 1416 | 6 | `-20.794415` |
| `S_3` | 6 | 126 | 21 | `45.667837` | 56 | 3 | `-10.397208` |
| `D_8` | 8 | 736 | 92 | `67.826829` | 376 | 2 | `-20.794415` |

(`N_{Z_N}=N⁴`, `D=45\log N`; `Q_8,2T` as quaternion subgroups of `SU(2)`; `S_3` permutations; `D_8` pairs. New relative to report: `S_3`, `D_8`, conjugacy-class counts and the exact `D_C≤0` bound.)

**Cohen consistency (interpretation only, `PROVED` finite algebra).** report records Cohen's Lean-checked equivalence chain "one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point" (external `CLAIMED`, not replayed). In this finite flat family the coarse gauge-invariant algebra has character space exactly the set of holonomy conjugacy classes in the support; `(H1)` BP holds iff this character space is a singleton. This is a finite-dimensional consistency check with Cohen's vocabulary, not a statement about 4D Wilson phases or a gap.

---

## 5. Theorem 3 - repaired total-trace/FVC budget with multiplicity

**Pinned input.** On transverse torus `i` (`w=(8,4,2,1)`), transfer eigenvalues `λ_j∈[0,1]` in the centre-flux decomposition, simple vacuum `1`, excited energies `E_j≥m_i` (full gap `Δ_i=min(Δ_{0,i},Δ_{flux,i})≥m_i`), total excited trace `θ_i(t)=Σ_j e^{-tE_j}`. `b_i=2\log(1+θ_i(ℓ_0))-\log(1+θ_i(2ℓ_0))`, `D=Σ_iw_ib_i`.

**Lemma 3.1 (`PROVED`).** `E` forces `θ_i(ℓ_0)<1` and `b_i≥f(θ_i(ℓ_0))` with `f(θ)=2\log(1+θ)-\log(1+θ²)`, strictly increasing on `[0,1]`.

*Proof.* For excited `λ_j∈[0,1]` and `S=ℓ_0/a`, `θ(2S)=Σλ_j^{2S}≤Σλ_j^S=θ(S)` (since `λ^{2S}≤λ^S`), and `θ(2S)≤θ(S)²`; so `b≥2\log(1+θ)-\log(1+θ)=log(1+θ)` if `θ≥1`, which is `≥log2>2/137`. For `θ≤1`, `θ(2S)≤θ(S)²` gives `b≥f(θ)`, and `f'(θ)=2(1-θ)/((1+θ)(1+θ²))>0` on `[0,1)`. ∎

**Theorem 3.2 (`PROVED` upper bound; sharp in the saturated equal-gap class).** Suppose additionally `θ_i(t_*)≤Θ_i` at `t_*<ℓ_0`, put `k=ℓ_0/t_*>1`, `u_i=e^{-m_i t_*}`, and let `M_i∈{1,2,…,∞}` be a ceiling on the number of excited states on torus `i` (counted with multiplicity, all centre sectors). Then `D≤Σ_i w_i β_{M_i}(A_i)` with
\[
A_i=A^*_{M_i}(Θ_i,u_i,k):=
\begin{cases}
M_i u_i^k,& M_i u_i\le Θ_i,\\[1mm]
\lfloorΘ_i/u_i\rfloor u_i^k+r_i^k,\quad r_i=Θ_i-\lfloorΘ_i/u_i\rfloor u_i,&M_i u_i>Θ_i\ (\text{with }\lceilΘ_i/u_i\rceil\le M_i),
\end{cases}
\]
and `β_M(A)=2\log(1+A)-\log(1+A²/M)` for finite `M`, `β_∞(A)=2\log(1+A)`.

*Proof.* Put `x_j=e^{-E_jt_*}∈[0,u_i]`. Then `θ_i(t_*)=Σx_j≤Θ_i`, `θ_i(ℓ_0)=Σx_j^k`, `θ_i(2ℓ_0)=Σx_j^{2k}`. The maximum of the convex function `Σx_j^k` over the polytope `{0≤x_j≤u_i, Σx_j≤Θ_i, ≤M_i terms}` is at an extreme point: fill `⌊Θ_i/u_i⌋` coordinates to `u_i`, one to `r_i`, rest `0` (all `M_i` at `u_i` if saturation hits first), giving `θ_i(ℓ_0)≤A_i`. By Cauchy-Schwarz `θ_i(2ℓ_0)=Σx_j^{2k}≥(Σx_j^k)²/M_i=θ_i(ℓ_0)²/M_i` (trivial `≥0` for `M_i=∞`). Since `b_i=2\log(1+θ_i(ℓ_0))-\log(1+θ_i(2ℓ_0))` is increasing in `θ_i(ℓ_0)` on `[0,M_i]` and `θ_i(ℓ_0)≤A_i≤M_i`, `b_i≤2\log(1+θ_i(ℓ_0))-\log(1+θ_i(ℓ_0)²/M_i)≤β_{M_i}(A_i)`. Summing with `w_i` gives the bound. ∎

**Sharpness (`PROVED` subset).** If `M_i u_i≤Θ_i` and all `M_i` states sit exactly at energy `m_i`, then `x_j=u_i` for all `j`, `θ_i(t_*)=M_iu_i≤Θ_i`, `θ_i(ℓ_0)=M_iu_i^k=A_i`, `θ_i(2ℓ_0)=M_iu_i^{2k}=A_i²/M_i`, so `b_i=β_{M_i}(A_i)` with equality: the bound is exact and tight on the saturated equal-gap multiplicity class. For `M=1` it is `f(θ)`; for `M→∞` it is the weighted staircase bound (strictly sharper than report's `Θe^{-m(ℓ_0-t_*)}` when `Θ/u` is non-integer, and than report's `30\log(1+A^*)` because per-torus weights are kept).

**Consequences and exact thresholds (`checks.py` §A, §D).**
- With four identical tori, `M` equal-gap states and `y=M e^{-mℓ_0}`, `D=15β_M(y)`; the exact roots `θ_c(M)` and required `ΔS=log(M/θ_c(M))` are:

| `M` | 1 | 2 | 4 | 8 | 16 | 64 | 1000 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `θ_c(M)` | 0.000486854994 | 0.000486795694 | 0.000486766055 | 0.000486751238 | 0.000486743830 | 0.000486738274 | 0.000486736541 |
| `ΔS` needed | 7.627544 | 8.320813 | 9.014021 | 9.707199 | 10.400361 | 11.786667 | 14.535543 |

(All rows verified in `checks.py` §D against report's table to `<2e-4` relative; `checks.log` prints the `M=1,2,16,1000` representatives.)
- `t_i=f^{-1}(2/(137w_i))` are exact `M=1` per-torus two-time thresholds: `t=(0.00091324251,0.00182815764,0.00366303648,0.00735320719)`. `s_i` with `2\log(1+s_i)=2/(137w_i)` are `M=∞` one-time thresholds: `s=(0.00091282513,0.00182648351,0.00365630306,0.00732597467)`; as expected `s_i<t_i` (the two-time term `-log(1+x²/M)` relaxes the root). `η_*=e^{1/2055}-1=0.0004867364226`, `30\log(1+η_*)=2/137`, `C_opt=1/η_*=2054.50004055`, `s_m=η_*^{1/2^m}` (e.g., `s_5=0.7879123951`, `s_m^{2^m}=η_*`).
- Staircase sample `(m,t_*,ℓ_0,k)=(0.2,5,10,2)`: `u=e^{-1}`, linearised `Θ_lin=η_*/u=0.00132308`; exact staircase `Θ_*=0.022062` (`16.68×` larger), and `M=1,2,4` thresholds `0.022065,0.022063,0.022063` (multiplicity effect here is negligible because `Θ/u<1`; the gain is from the exact staircase `A^*=Θ^k` vs `Θu^{k-1}`). Safe sufficient criterion: `Σ_i w_i β_{M_i}(A_i)≤2/137`; for uniform data this implies `E`.
- Repaired `FT-W*` ledger: the total-trace budget `Σ_iw_i2\log(1+Θ_ie^{-m_i(ℓ_0-t_*)})≤2/137` is recovered as `M_i=∞` with the larger linearised `A_i=Θ_i e^{-m_i(ℓ_0-t_*)}`; `FT-W*⇒E` is `PROVED` from FVC Theorem 2.1(b)/Cor. 2.3 (earlier working reports), and literal `FT-W` remains refuted (`COUNTEREXAMPLE` abstract spectra: `D=3.5356`, `7.4939`, `28.223`, `10.360`, and flux-multiplicity `15\log(81/11)=29.948`; `checks.py` §E). No actual-Wilson spectrum is claimed.

---

## 6. Bridge and splice ledger after report

| Statement | Status | Witness/reason |
|---|---|---|
| Actual finite-β 4D SU(2) Wilson: `E/FVC ⇒ (H2)` (`SC-W*`) | **OPEN** | no theorem; all separators constrained; no external input (report) |
| Actual finite-β 4D SU(2) Wilson: `(H2)+BP_loc + Wilson dynamics ⇒ E/FVC` (`FT-W*`) | **OPEN** | needs quantitative total-trace/flux-multiplicity/gap control (`β_M` target); earlier working reports repairs |
| Literal `FT-W` (`z_i`, no budget) | `COUNTEREXAMPLE` (abstract positive-transfer class) | report/285/287; rechecked §5 |
| `FT-W*` (total trace + full gap + weighted budget) ⇒ `E`; `β_M` bound ⇒ `E` | `PROVED` from FVC | §5; `PROVED-CONDITIONAL` on spectral data |
| `E+FVC+(H1)+RP/rank-one ⇒ (H2)_diag`, compact `G` singular | `COUNTEREXAMPLE` (constrained) | report; exact `E'=0`, `C_A=∞` report |
| `E+FVC+(H1)+RP/rank-one ⇒ (H2)_diag`, **every finite `G`, full-support positive density** | `COUNTEREXAMPLE` (constrained, `PROVED` Thm 1) | latent tilted class-function mixture; `C_A≥(9/64)(v/G_max²)L_0/n_0→∞` |
| `(H2)+BP_loc ⇒ E`, arbitrary finite `G` flat family | `COUNTEREXAMPLE` (constrained) | report; `D=15\log(N_G/|G|)`; new values `S_3:126`, `D_8:736` |
| `(H1)+(H2)+BP_loc ⇒ E` in flat-constraint family | **not refuted; impossible in family** (`PROVED` Thm 2) | `(H1)` forces single conjugacy class ⇒ `D=15\log(|C|/|G|)≤0` |
| `SC-W` SDPI-rate rep do `(H2)_diag` | `PROVED-CONDITIONAL` on level-uniform rates | uniform constants + earlier working reports; boundary erratum repaired §2 |
| Actual Clay mass gap | **OPEN** | no actual-Wilson input closed |

---

## 7. Reproducibility, files, and limitations

- `checks.py` - pure Python 3 stdlib (`decimal`, `fractions`, `itertools`, `math`); deterministic; **181 PASS / 0 FAIL** (output `checks.log`). Sections: A constants/erratum/optimizer/cubic thresholds; B full-support finite-group separator moments and density; C finite-group `Hom(Z⁴,G)` enumeration, conjugacy classes, `D_C≤0`; D staircase/`β_M` sharp bounds and root tables; E FT-W counterexamples/repair/sharpness.
- Re-run: `cd the working archive && python3 checks.py > checks.log` (exit 0).

**Limitations / non-claims.**
1. Theorems 1-2 are constrained-class pure-link results (layered latent-mixture measure with no temporal plaquettes; flat-coarse constraint) and finite-group algebra; none is a finite-β 4D SU(2) Wilson Gibbs counterexample or proof.
2. Theorem 3 is an exact upper bound/sharp sufficient criterion for abstract positive transfer spectra; for non-saturated `M_i>1` equal-energy data the `β_M(A_i)` bound is conservative (staircase and Cauchy equality need not coincide); actual-Wilson `θ_i(t_*)≤Θ_i`, gap, or multiplicity ceilings are `OPEN`.
3. The optimizer repair and `n_0^*=2K` are algebraic statements about the quoted Gram closure; `(M1)-(M2)`, `(H1)` Cor.166, `(H2)_diag`, tuning matching (`PROOF SKETCH WITH GAPS`), and the full-range UV no-go conditional on `(GC*)` are unchanged/open.
4. External report items are cited at their verified scope; none closes `E/FVC/(H1)/(H2)/P`. Cohen consistency is finite-toy vocabulary only.

**Public submission.** Prepared via `the release process/submit_public.py --wave report --slot report --theme block --src the working archive --dest research/W37_340_WALL_BRIDGES_BUDGETS_SEPARATORS.md` (private inbox only; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review and push; `the public repository` untouched).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
