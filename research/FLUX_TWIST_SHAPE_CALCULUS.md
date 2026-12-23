# Shape-resolved flux/twist sector calculus, sharp covering thresholds, switching obstruction, and consumer budgets

**Scope:** C04 flux/twist sector thermodynamics and twisted-ratio constraints · **Files:** this report; `FLUX_TWIST_SHAPE_CHECKS.py` (pure Python 3 stdlib, deterministic, reads no files); `FLUX_TWIST_SHAPE_CHECKS.log` (41 PASS / 0 FAIL).
**Labels:** `PROVED` = exact finite-`N`/finite-algebra statement under displayed hypotheses (not a 4D Wilson continuum theorem unless explicitly stated); `PROVED-CONDITIONAL` = conditional on the named convergence input; `NUMERICAL` = reproducible double-precision exact-matrix computation; `COUNTEREXAMPLE` = explicit failure in the stated finite spectral class (never an actual-4D-Wilson counterexample); `OPEN` = actual 4D SU(2) Wilson dynamics.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`.** Nothing here supplies actual Wilson values of the neutral trace `z`, flux probabilities, twist ratios `r_k`, sector-resolved continuum convergence `(P_sec)`, `(B_tun)`, Smith `E`, or a mass gap. Clay remains unsolved; no top-tier/a breakthrough is claimed.
2. **New shape-resolved orbit calculus (`PROVED` finite `N` actual Wilson; `PROVED-CONDITIONAL` continuum under `(P_sec)`).** For rectangular spatial tori the exact symmetry strata are cubic `S_3`, tetragonal `S_2` (two equal sides), and scalene trivial. The cubic dictionary is known; **the tetragonal dictionary and its exact inverse are new** (§1): five independent twist classes `(r_z,r_{xy},r_{xyz},r_{pl},r_{zf})` and six flux orbits determine each other by an explicit invertible rational map; scalene leaves seven independent twist values. In particular on the mixed Smith tori `T_1=(2S,S,S)`, `T_2=(2S,2S,S)` only `S_2` acts, so cubic-only statements must not be transported there.
3. **Sharp shape-resolved partial-twist covering theorem (`PROVED` finite algebra; exact rational LP).** For any spanning twist subset `S⊂F_2^3\{0}` with covering number `τ_S`, the sharp threshold is
   \[
   z\le A,\quad r_k\ge r_S(A):=1-\frac{2(\delta-A)}{(1+\delta)\tau_S}\ (\forall k\in S)
   \quad\Longrightarrow\quad X\le c,
   \qquad c=\frac1{8192},\ \delta=e^c-1,
   \]
   and no larger `r_S(A)` works in the positive-sector class. Exact orbit-union `τ_S` values are tabulated for cubic and tetragonal shapes (§2). **New shape facts:** cubic needs only one orbit representative (`O_1`, `τ=3`); **tetragonal has no single spanning twist orbit** (every single orbit is blind to at least one nonzero flux sector), and the minimum is two orbit representatives with exact spanning pairs `{z or xyz}+{plane or zface}`, `τ=3`; scalene needs three twists for `τ=3` (or four for `τ=2` when the omitted complement is a plane).
4. **Flux-vacuum dominance and switching obstruction (`PROVED`; `COUNTEREXAMPLE` in the stated spectral class).** The exact identity `p_0-p_e=\frac14\sum_{k:e\cdot k=1}r_k` gives cubic class formulas and, under `X≤c`, `p_0-p_e≥r_min=(1-\delta)/(1+\delta)`. Flux-vacuum switching in a continuous symmetry-preserving path requires a zero crossing of some twist ratio. An explicit cubic-symmetric positive-sector path `p_0=1-t`, `p_{111}=t` has `r_{wt1}=r_{wt3}=1-2t`, `r_{wt2}=1`, switching at `t=1/2`; it is **not** an actual Wilson path (finite-`N` Wilson has strict twist positivity, quoted Smith Lemma 4.39).
5. **Anisotropy (`PROVED` 2D area theorem; `NUMERICAL` exact 2+1D Z2 transfer table).** Pure 2D `Z_2` gauge on `L_x×L_t` is area-only (`r=(1-\tanh^{L_xL_t}\beta)/(1+\tanh^{L_xL_t}\beta)>0`), so no anisotropy switching. An exact anisotropic 2+1D `Z_2` transfer computation (`β_s` spatial, `β_t` temporal) reproduces the report isotropic regression and shows spatial `2×3` anisotropy splits `r_{10}≠r_{01}` and `p_{10}≠p_{01}` while zero flux remains strictly heaviest and all twists stay positive on the tested grid (§3).
6. **Consumer bridge to mass-gap route (`PROVED` finite-`N` identities; conditional continuum).** Exact sector budgets let a one-box trace bound be certified by separating neutral and flux parts or by twist ratios on any spanning shape-orbit set. The four Smith/FVC tori have shapes `T_0` cubic, `T_1,T_2` tetragonal, `T_3` cubic with weights `(8,4,2,1)`; a uniform one-box bound `X_i≤c` gives `30 log(1+c)=0.0036619<2/137=0.0145985`, and the maximal equal-budget allocation is `χ_*=e^{1/2055}-1=4.867364×10^{-4}` with a certified threshold table (§4). For `T_1,T_2` the cubic one-axial-twist rule fails; two tetragonal orbit representatives are necessary.
7. **mass-gap routeI is not directly closed.** Flux/twist sector labels are discrete/exterior-visible; exact sector algebra feeds C15/C22 as a finite checker/polytope, but does not supply SDPI/coherence or a mass-gap routeI mass-gap input. Named missing lemmas are collected in §5. No overclaim from toys to 4D SU(2) Wilson is made.

---

## 1. Setup and shape orbit dictionaries

At finite `N` (or at a fixed continuum box under sector-resolved convergence `(P_sec)`), let `K=F_2^3` be the centre-flux/twist group labels `k,e∈K`, with
\[
Z_e=\operatorname{Tr}(\Pi_e A)\ge0,\quad Z=\sum_e Z_e=(1+z)(1+q),\quad
p_e=\frac{Z_e}{Z},\quad r_k=\sum_e(-1)^{k\cdot e}p_e=\frac{\operatorname{Tr}(C_kA)}{Z},
\]
\[
z=Z_0-1,\quad \varphi=\sum_{e\ne0}Z_e,\quad q=\frac{\varphi}{1+z},\quad
X=\log Z=\log(1+z)+\log(1+q)=\log\frac{8}{\sum_k r_k}.
\]
Put `c=1/8192=1.220703125e-4`, `δ=e^c−1=1.22077763383771076e-4`, `L=log(1/δ)=9.010852311502157…`. These are the inherited finite-`N` identities of earlier working reports/earlier working reports, re-checked here in exact rational arithmetic.

### 1.1 Shape symmetry strata (`PROVED` finite `N`; `PROVED-CONDITIONAL` continuum)

A rectangular spatial torus with lattice side lengths `(L_1,L_2,L_3)` admits coordinate permutations only among equal side lengths (translations/parity/reflection act within `K`-orbits). The exact strata are:
- **cubic** (`L_1=L_2=L_3`, `H=S_3`): flux orbits by Hamming weight `1,2,3`; twist classes `r_1,r_2,r_3` with multiplicities `(3,3,1)`;
- **tetragonal** (exactly two equal sides, `H=S_2` swapping `x↔y`): flux orbits `{000}`, `{001}`, `{110}`, `{111}`, `{100,010}`, `{101,011}`; twist orbits `{001}`, `{110}`, `{111}`, `{100,010}`, `{101,011}`;
- **scalene** (all distinct, `H=1`): all seven nonzero flux sectors and all seven nonzero twists independent.

Cubic formulas (inherited, re-verified): with orbit probabilities `A=3p_{wt1}`, `B=3p_{wt2}`, `C=p_{wt3}` and deficits `d_i=1-r_i`,
\[
d_1=\tfrac23A+\tfrac43B+2C,\quad d_2=\tfrac43(A+B),\quad d_3=2(A+C),
\]
\[
A=\tfrac38(d_2+d_3-d_1),\quad B=\tfrac38(d_1+d_2-d_3),\quad C=\tfrac18(3d_1-3d_2+d_3).
\]

### 1.2 Tetragonal dictionary (`PROVED`, new exact formulas)

Write `P_0=p_{000}=1/8(1+\sum_{k\ne0}r_k)`, and let the orbit probabilities be
\[
U=p_{001},\quad V=p_{110},\quad W=p_{111},\quad A=2p_{100}=p_{100}+p_{010},\quad B=2p_{101}=p_{101}+p_{011},
\]
so `P_0+U+V+W+A+B=1`. Define deficits `d_z=1-r_{001}`, `d_{xy}=1-r_{110}`, `d_{xyz}=1-r_{111}`, `d_{pl}=1-r_{100}` (`=1-r_{010}`), `d_{zf}=1-r_{101}` (`=1-r_{011}`). Exact Walsh evaluation gives
\[
\begin{aligned}
d_z&=2(U+W+B),& d_{xy}&=2(A+B),& d_{xyz}&=2(U+W+A),\\
d_{pl}&=2V+2W+A+B,& d_{zf}&=2U+2V+A+B.
\end{aligned}
\]
The inverse map is
\[
A=\frac{d_{xy}+d_{xyz}-d_z}{4},\qquad B=\frac{d_{xy}-d_{xyz}+d_z}{4},
\]
\[
U=\frac{d_{xyz}+d_z-d_{xy}+2(d_{zf}-d_{pl})}{8},\qquad
W=\frac{d_{xyz}+d_z-d_{xy}-2(d_{zf}-d_{pl})}{8},\qquad
V=\frac{d_{pl}}2-W-\frac{d_{xy}}4,
\]
and `P_0=1-(d_z+d_{xy}+d_{xyz}+2d_{pl}+2d_{zf})/8`. The tetragonal twist polytope is exactly the image of the nonnegative orbit simplex: the five inverse numerators and `P_0` are `≥0`. `FLUX_TWIST_SHAPE_CHECKS.py` verifies the map and inverse to zero rational error on 30 random rational tetragonal spectra, and the cubic map on 20 random cubic spectra.

**Blind kernels of single tetragonal twist orbits.** A single nonzero orbit never has rank 3 over `F_2`:
- `{z=001}`: kernel `e_z=0`, four sectors `{000,100,010,110}`;
- `{xy=110}`: kernel `e_x=e_y`, four sectors `{000,001,110,111}`;
- `{xyz=111}`: kernel even-weight sectors `{000,110,101,011}`;
- `{plane=100,010}`: kernel `{000,001}` (nonzero `001` invisible);
- `{zface=101,011}`: kernel `{000,111}` (nonzero `111` invisible).

Thus no single tetragonal twist orbit controls all flux. Cubic single-orbit kernels are: `O_1` (weight-1 axial) rank 3 (controls all); `O_2` (weight-2 face) kernel `{000,111}`; `O_3` (weight-3 body) kernel `{000,110,101,011}`. This sharpens the parenthetical warnings of report.

---

## 2. Shape-resolved sharp partial-twist covering theorem

For `S⊂K\{0}`, define the exact LP covering number
\[
\tau_S:=\min\Bigl\{\sum_{k\in S}y_k:\ y_k\ge0,\ \sum_{k\in S:k\cdot e=1}y_k\ge1\ \ \forall e\ne0\Bigr\}
\]
with `τ_S=∞` if `S` does not span `K` (equivalently `S^⊥` contains a nonzero flux sector invisible to all measured twists). Duality gives `τ_S=max{∑_{e≠0}p_e: p_e≥0, ∑_{e:k·e=1}p_e≤1 ∀k∈S}`.

**Theorem 1 (shape-resolved covering theorem; `PROVED` finite `N`; `PROVED-CONDITIONAL` continuum under `(P_sec)`).**
Assume `S` spans `K`. For finite-`N` Wilson transfer data at any fixed rectangular shape and any `d∈[0,2/τ_S]`,
\[
r_k\ge 1-d\quad(\forall k\in S),\quad z\le A,\quad A<\delta,\quad
d\le\frac{2(\delta-A)}{(1+\delta)\tau_S}
\quad\Longrightarrow\quad X\le c.
\]
Equivalently the sharp uniform twist threshold is `r_S(A)=1-2(δ-A)/[(1+δ)τ_S]`. Equality is attained in the positive-sector spectral class at `z=A`, `τ_S d/2=(δ-A)/(1+δ)`, with `X=c`. If `S` does not span `K`, no bound follows (arbitrary flux in `S^⊥` leaves all measured `r_k=1`).
*Proof.* With `d_k=1-r_k=2\sum_{e:k·e=1}p_e`, the constraints are `\sum_{e:k·e=1}p_e≤d/2` for `k∈S`; LP duality yields `\varphi/Z=\sum_{e≠0}p_e≤τ_S d/2`, so `q=φ/(1+z)≤\frac{τ_Sd/2}{1-τ_Sd/2}`. Then
\[
(1+z)(1+q)\le(1+A)\frac{1}{1-τ_Sd/2}\le(1+A)\frac{1+\delta}{1+A}=1+\delta=e^c.
\]
Sharpness is LP complementary slackness plus a positive centre-graded spectrum realizing the dual optimal flux allocation and neutral trace `A`. ∎

**Exact `τ_S` table for symmetry orbit unions (rational simplex, reproducible).**

| shape | measured twist orbits | `|S|` | `τ_S` | sharp threshold `r_S(0)` | `r_S(δ/2)` | `−log r_S(0)` |
|---|---|---:|---:|---:|---:|---:|
| cubic | `O_1` (weight-1 axial) | 3 | `3` | 0.999918624758518 | 0.999959312379259 | `8.137855e-5` |
| cubic | `O_2` alone | 3 | `∞` | - | - | - |
| cubic | `O_3` alone | 1 | `∞` | - | - | - |
| cubic | `O_1∪O_2` | 6 | `2` | 0.999877937137777 | 0.999938968568889 | `1.220703e-4` |
| cubic | `O_1∪O_3` | 4 | `2` | 0.999877937137777 | 0.999938968568889 | `1.220703e-4` |
| cubic | `O_2∪O_3` | 4 | `5/2` | 0.999902349710222 | 0.999951174855111 | `9.765506e-5` |
| cubic | all three | 7 | `7/4` | 0.999860499586031 | 0.999930249793016 | `1.395101e-4` |
| tetragonal | any single orbit | 1-2 | `∞` | - | - | - |
| tetragonal | `{z or xyz}∪{plane or zface}` (4 pairs) | 3 | `3` | 0.999918624758518 | 0.999959312379259 | `8.137855e-5` |
| tetragonal | `{z or xy or xyz}∪{plane or zface}` (non-spanning pairs) | 2-3 | `∞` | - | - | - |
| tetragonal | `{plane,zface}` | 4 | `2` | 0.999877937137777 | 0.999938968568889 | `1.220703e-4` |
| tetragonal | 3 orbits with exact spanning cover | 4 | `2` or `5/2` | table in `FLUX_TWIST_SHAPE_CHECKS.log` | | |
| tetragonal | all five | 7 | `7/4` | 0.999860499586031 | 0.999930249793016 | `1.395101e-4` |
| scalene | 3-twist basis | 3 | `3` | 0.999918624758518 | 0.999959312379259 | `8.137855e-5` |
| scalene | 4 twists, complement a plane | 4 | `2` | 0.999877937137777 | 0.999938968568889 | `1.220703e-4` |
| scalene | 4 twists, complement a basis | 4 | `5/2` | 0.999902349710222 | 0.999951174855111 | `9.765506e-5` |
| scalene | any 5 or 6 twists | 5-6 | `2` | 0.999877937137777 | 0.999938968568889 | `1.220703e-4` |
| scalene | all 7 | 7 | `7/4` | 0.999860499586031 | 0.999930249793016 | `1.395101e-4` |

Scalene subset counts (all 127 subsets, exact classification): size 1-2 all `τ=∞`; size 3: 28 bases `τ=3`, 7 rank-≤2 `τ=∞`; size 4: 7 complement-plane `τ=2`, 28 complement-basis `τ=5/2`; size 5-6: all `τ=2`; size 7: `τ=7/4`. These reproduce report's six `GL(3,2)` orbits. Tetragonal exact `τ` for all 31 orbit unions are in `FLUX_TWIST_SHAPE_CHECKS.log`; every single orbit and the pair `{plane,zface}`? Note `{plane,zface}` has `|S|=4` and `τ=2`; the non-spanning pairs include `{z,xy}`, `{z,xyz}`, `{xy,xyz}`, `{xy,plane}`, `{xy,zface}`, `{z,plane}` (spanning `τ=3`), `{z,zface}` (spanning `τ=3`), etc. The four minimal 2-orbit spanning pairs are exactly those listed.

**Shape corollary.** If a measurement apparatus can resolve only symmetry-orbit representatives, the minimal sufficient shape budgets are: cubic - one orbit (`O_1`, `τ=3`); tetragonal - two orbits from the four spanning pairs (`τ=3`); scalene - three individual twists forming a basis (`τ=3`). Using more twists improves `τ` only at sizes `≥4` (`τ=2`) or all seven (`τ=7/4`). This is the exact shape-resolved version of the report partial-twist budget, and it corrects any attempt to apply the cubic single-axial-twist rule to tetragonal `T_1,T_2` tori.

---

## 3. Flux-vacuum dominance, switching, and anisotropy

### 3.1 Exact Walsh difference and dominance (`PROVED`)

For every `e≠0`, `p_0-p_e=\frac14\sum_{k:k·e=1}r_k` (four twists satisfy `k·e=1`). Under cubic symmetry this specializes to
\[
p_0-p_{wt1}=\frac{r_1+2r_2+r_3}{4},\qquad
p_0-p_{wt2}=\frac{r_1+r_2}{2},\qquad
p_0-p_{wt3}=\frac{3r_1+r_3}{4},
\]
verified exactly on rational cubic spectra. If all `r_k>0` then `p_0>p_e` for all `e≠0` (no flux-vacuum splitting). This is quoted for actual finite-`N` Wilson from Smith Lemma 4.39 (`r_k>0` at every finite torus and coupling; also `r_k≤1` since `d_k=2\sum_{k·e=1}p_e≥0`). Under `X≤c`, every `r_k≥r_min`, hence `p_0-p_e≥r_min` for every `e≠0` (sharp at `e=111` by the pure weight-3 orbit kernel). The positive-sector class alone does not force this: report's explicit negative-twist example remains valid.

### 3.2 Switching criterion and explicit cubic-symmetric path (`PROVED` algebra; `COUNTEREXAMPLE` in the positive-sector spectral class)

**Proposition 2.** Along a continuous path of `H`-symmetric positive-sector spectral data, a change of the heaviest sector between `e=0` and some `e≠0` forces some twist ratio `r_k` to cross zero. Conversely, at a zero of `r_k` the sign of `p_0-p_e` for any `e` with `k·e=1` can flip.

Explicit cubic-symmetric switching path (respecting full `S_3`):
\[
p_0(t)=1-t,\qquad p_{111}(t)=t,\qquad p_e(t)=0\quad(e\notin\{0,111\}),\qquad t\in[0,1).
\]
Then `r_k(t)=1-2t` for `k` of weight 1 and for `k=111`, and `r_k(t)=1` for the three weight-2 twists. For `0≤t<1/2`, all twists are positive and `p_0>p_{111}`; at `t=1/2`, four twists vanish; for `t>1/2`, `p_{111}=t>1-t=p_0` - flux-vacuum switching. This is a cubic-invariant positive-sector path (realizable by the cubic pure weight-3 spectral kernel class of report) but is **not** an actual finite-`N` Wilson path, where strict twist positivity excludes any zero crossing. Thus anisotropy or shape variation alone cannot produce switching in actual finite-`N` Wilson; it requires a zero/negative twist ratio or a non-Wilson spectral class.

### 3.3 Anisotropy in tractable truncations

- **Exact 2D pure `Z_2` gauge (`PROVED`):** on an `L_x×L_t` torus with `t=tanh β`,
  \[
  Z_{\rm tw}/Z=\frac{1-t^{L_xL_t}}{1+t^{L_xL_t}}>0
  \]
  depends only on the area `L_xL_t`. At fixed area, spatial/temporal anisotropy changes nothing; no switching or orientation splitting is possible (`FLUX_TWIST_SHAPE_CHECKS.py` checks `2×3,3×2,1×6,6×1` at equal area).
- **Exact anisotropic 2+1D `Z_2` transfer (`NUMERICAL`, exact finite matrices, double Jacobi eigen):** spatial torus `L_x×L_y`, spatial coupling `β_s` on space-space plaquettes, temporal coupling `β_t` on space-time plaquettes; transfer `K=D_{β_s}H_{β_t}D_{β_s}` projected to the four Gauss-law/centre sectors `(e_x,e_y)∈F_2^2`; sector traces `Z_e=Σ_j λ_{e,j}^n/λ_max^n`. The isotropic regression matches report's `2×2, β=0.6, n=16` row (`X=1.052564e-4`, twists `0.999895, 0.999895, 0.999790`). Selected anisotropic rows:

| `L_x×L_y` | `β_s` | `β_t` | `n` | `X` | `p_0` | `p_{10}` | `p_{01}` | `p_{11}` | `r_{10}` | `r_{01}` | `r_{11}` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2×2 | 0.6 | 0.6 | 16 | `1.052564e-4` | 0.999895 | `5.3e-5` | `5.3e-5` | `~0` | 0.999895 | 0.999895 | 0.999790 |
| 2×2 | 0.6 | 2.0 | 16 | 1.360645 | 0.256495 | 0.249953 | 0.249953 | 0.243599 | 0.012896 | 0.012896 | 0.000188 |
| 2×3 | 0.6 | 0.6 | 16 | `7.166108e-4` | 0.999284 | `7.16e-4` | `~0` | `~0` | 0.998568 | 1.000000 | 0.998567 |
| 2×3 | 0.6 | 1.0 | 16 | 0.601243 | 0.548130 | 0.361128 | 0.051237 | 0.039505 | 0.198734 | 0.818516 | 0.175269 |

In every row `p_0>max_{e≠0}p_e`, all twists are positive, and the Walsh/trace identities hold to `<1e-15`. Spatial `2×3` anisotropy splits `r_{10}≠r_{01}` and `p_{10}≠p_{01}` (flux along the short cycle is heavier), while temporal anisotropy drives sector weights toward equipartition without ever overtaking neutral on the tested grid. This is a toy/reduced-model observation, not a 4D Wilson theorem.

---

## 4. Consumer bridge: sector budgets, four-torus FVC/E, C02/C03

### 4.1 Exact sector-budget form (`PROVED` finite `N`; conditional continuum)

Given neutral allowance `z≤A` and any spanning `S` with uniform twist lower bound `r_k≥r_S(A)=1-2(δ-A)/[(1+δ)τ_S]`, one obtains
\[
q=\frac{\varphi}{1+z}\le\frac{\delta-A}{1+A},\qquad
\frac{\varphi}{Z}=1-p_0\le\frac{\delta-A}{1+\delta},\qquad
X\le c,
\]
with all three bounds simultaneously sharp at `X=c`. Conversely under `X≤c`, `z≤δ`, `q≤(δ-z)/(1+z)`, `1-p_0≤(δ-z)/(1+δ)`. This is the exact sector budget split: neutral trace uses at most `A`, flux ratio uses at most `(δ−A)/(1+A)`, and twist implementation uses `S` via `τ_S`. The budget is independent of shape once a spanning `S` is chosen; shape enters only through which twist measurements are symmetry-equivalent/visible.

### 4.2 Smith/FVC four-torus budgets and shape assignment (`PROVED` arithmetic + finite-`N` transfer)

The four transverse tori have shapes `T_0=(S,S,S)` cubic, `T_1=(2S,S,S)` tetragonal, `T_2=(2S,2S,S)` tetragonal, `T_3=(2S,2S,2S)` cubic with FVC weights `w=(8,4,2,1)`. The twist-version FVC sufficient condition is
\[
\sum_{i=0}^3 2w_i\log(1+X_i)\le\frac2{137}.
\]
Certified budget facts:
- Uniform one-box `X_i≤c` gives `30 log(1+c)=0.0036618859 < 2/137=0.0145985401` (factor `3.99` margin), so a uniform fixed-box trace bound supplies E/FVC's twist-event budget with room to spare.
- Equal-budget saturation: `log(1+χ_*)=1/2055` gives `χ_*=e^{1/2055}−1=4.867364226e-4`, and `30 log(1+χ_*)=2/137` exactly. At `χ_*`, the sharp twist thresholds are `r_3=0.999675666916315`, `r_{5/2}=0.999610800299578`, `r_2=0.999513500374473`, `r_{7/4}=0.999444000427969` (using `δ_*=χ_*` in `r_S(0)`).
- Shape assignment: `T_0,T_3` (cubic) may use one measured cubic orbit `O_1` for `τ=3`; **`T_1,T_2` (tetragonal) cannot use a single orbit** (all are blind) and require two orbit representatives from the four spanning pairs (`τ=3`), or four individual twists for `τ=2`, or all seven for `τ=7/4`. This confirms and sharpens report's mixed-aspect warning; the uniform factor-3 orbit-multiplicity claim on `T_1,T_2` is not valid.

### 4.3 Consumer map

| Consumer | What it consumes from C04 | Explicit transfer / constant | Missing lemma (named) |
|---|---|---|---|
| C02 fixed-box transfer spectrum/trace | exact split `X=log(1+z)+log(1+q)`; shape orbit dictionary; sharp budget `z≤A` plus spanning twist/orbit bound gives `X≤c` iff threshold | `r_S(A)=1−2(δ−A)/[(1+δ)τ_S]`; sector budgets `q≤(δ−A)/(1+A)`, `1−p_0≤(δ−A)/(1+δ)` | actual Wilson `z_N(s)`, sector traces or twist values at the chosen shape; uniform tail/troncature bound |
| C03 principal-box limit `(CTL)_s,(P),(FV-LIM)` | same identities carry to continuum under `(P_sec)`; straight-path block twist lift is exact for all integer `L≥2` (quoted report), preserving shape strata along compatible blocks | transfer constants unchanged; `c=1/8192`, `δ`, `L` unchanged | `(P_sec)` sector-resolved spectral/trace convergence and uniform tail domination; total trace `(CTL)_s` alone does not control individual `r_k` |
| C01 toron/principal holonomy | shape orbits identify which twists probe nonconstant holonomy directions; switching theorem pins any flux-vacuum crossing to `r_k=0` | exact Walsh dictionary; tetragonal inversion; blind kernels | actual nonperturbative holonomy potential/spectrum; sign of twist ratios |
| C05 zero-free/tuned `B°` | exact shape thresholds + sector budget split for the tuned-box criterion; no zero-free strip input fabricated | `τ` table; `r_S(A)` | actual tuned-box `z`, `q`, or twist bounds; entropy-criterion multiplicity input |
| C06 adaptive truncation | finite-`N` exact identities and rational LP certificates provide target/checker for truncation tail majorants on `z`, sector traces and `r_k` | exact Fraction/Decimal checks; `FLUX_TWIST_SHAPE_CHECKS.py` | uniform-in-`N` additive truncation constants on the actual Wilson transfer operator |
| C15 gauge compression / C22 finite-group bridges | exact polytope image of positive sector weights; `GL(3,2)`/tetragonal orbit `τ_S` table; blind sectors; finite checker for separators | exact LP values `3,5/2,2,7/4,∞`; exact orbit maps | linkage from sector algebra to physical covariance/compression or group separator defect; no automatic mass-gap routeI implication |
| mass-gap routeI (C10-C12/C14/C22) | sector labels are discrete/exterior-visible; exact sector decomposition can serve as toy/checker for sector-diagonal SDPI constants | finite-sector polytope and orbit counts | sector-diagonal SDPI/coherence/leakage bound; flux labels do not kill `(H2)` (quoted earlier working reports), so no mass-gap routeI closure |

**Named global missing lemmas for actual Wilson (unchanged, exact):** (M1) actual finite-`N` sector traces `Z_{e,N}(s)` and twist ratios `r_{N,k}(s)` at a principal box of the required shape; (M2) uniform-in-`N` bounds `z_N(s)≤A`, `r_{N,k}(s)≥r_S(A)` on a spanning orbit set (or flux trace/gap control); (M3) sector-resolved principal convergence `(P_sec)` and uniform tail domination to pass finite-`N` thresholds to the continuum; (M4) no-toy-to-Wilson positivity upgrade: finite-`N` strict twist positivity is quoted from Smith Lemma 4.39 but does not by itself yield quantitative bounds; (M5) mass-gap routeI sector-diagonal SDPI/coherence estimate (not supplied by C04).

---

## 5. Audit, reproducibility, and final labels

- **Inherited constants/errata checked.** `c=1/8192`, `δ=e^c−1=1.22077763383771076e-4`, `L=9.010852311502157`, `r_min=0.999755874275555` reproduced to 80-digit Decimal; report's six `GL(3,2)` covering values and report's 2+1D isotropic `2×2,β=0.6,n=16` row reproduced. The report mixed-aspect correction is confirmed and strengthened: on tetragonal `T_1,T_2` no single twist orbit spans and two orbit representatives are required. No inherited constant is changed; the new content is the exact tetragonal dictionary, shape orbit-union `τ` table, switching obstruction/budget bridge, and anisotropic 2+1D table.
- **Reproducibility.** `python3 FLUX_TWIST_SHAPE_CHECKS.py > FLUX_TWIST_SHAPE_CHECKS.log` (pure Python 3 stdlib, deterministic, reads no files, ~2 s; log records **41 PASS / 0 FAIL**). Exact rational orbit maps/inverses, LP `τ_S` by exact `Fraction` simplex, switching path, sector budgets and FVC arithmetic are exact; the anisotropic 2+1D `Z_2` transfer rows are double-precision dense eigensolves labelled `NUMERICAL` with trace/Walsh identities checked to `<1e-15`.
- **Credit.** Internal inputs: report `PRINCIPAL_FLUX`, report `TRACE_TWIST`, earlier working reports/earlier working reports/earlier working reports, prior-wave block-twist lift. No external code or unlicensed material was copied; no external theorem is used as an actual-Wilson input.
- **Final labels.** `PROVED`: exact finite-`N` shape orbit dictionaries (cubic/tetragonal), sharp partial-twist covering theorem and exact `τ_S` table, sector-budget identities, Walsh dominance formulas, cubic-symmetric switching path algebra, 2D `Z_2` area-only formula, four-torus budget arithmetic. `PROVED-CONDITIONAL`: continuum transfer under `(P_sec)` and uniform sector tail control. `NUMERICAL`: anisotropic 2+1D `Z_2` transfer tables. `COUNTEREXAMPLE` (positive-sector spectral class only, not actual Wilson): cubic-symmetric switching path at `t=1/2`. `OPEN`: actual 4D SU(2) Wilson sector values, uniform twist/flux bounds, `(P_sec)`, `(B_tun)`, Smith `E`, mass-gap routeI inputs, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
