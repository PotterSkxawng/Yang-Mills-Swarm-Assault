# H2_LINKED_CLUSTER - Linked-cluster/polymer expansion of the SU(2) block-averaged coarse law, averaged split theorem, exact coefficients, and ceilings

**Work dir (all writes):** `[internal archive]`
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Exact coarse linked-cluster activities through order β¹² - `PROVED` (corrects report's β⁸/β¹⁰/β¹² coarse series).** For the straight-path `b=2` block map, the first non-product coarse observable is `E_{μ'}[χ_{1/2}(V_P)]` on one coarse plaquette. Enumerating all connected-to-boundary fine-plaquette supports of area ≤12 on an 8⁴ torus (no wrapping; checked L=6,8,10), summing **all** spin labels, and evaluating exact SU(2) spin networks gives
   \[
   \mathbb E_{\mu'}[\chi_{1/2}(V_P)]
   =\frac{\beta_W^4}{128}-\frac{\beta_W^6}{768}
   +\frac{5\beta_W^8}{12288}
   -\frac{17\beta_W^{10}}{983040}
   +\frac{74663\beta_W^{12}}{5096079360}+O(\beta_W^{14}).
   \tag{1}
   \]
   The pure-spin-1/2 part is `\tfrac18 t_{1/2}^4+\tfrac1{16}t_{1/2}^8+\tfrac3{64}t_{1/2}^{10}+\cdots` (`t_j=(2j+1)I_{2j+1}/I_1`), not report's `\tfrac18 t^4+\tfrac18 t^8-\tfrac3{32}t^{10}`. Eight of the 16 area-8 supports have exact spin-network amplitude `0` (their pairs share a boundary link only through a cancelling loop) and all 36 area-10 supports sum to `3/64`, positive; report's `-3/32` came from subtracting 16 factorized closed cubes although the overlapping ones do not factorize. The leading connected nearest-neighbour coarse-pair activity `\tfrac1{288}t_{1/2}^8=\beta_W^8/73728` is independently confirmed (`11/576-1/64=1/288`); diagonal/separated pairs vanish at order β⁸. Exact values (`NUMERICAL`, truncated cost≤12) are in §2.3.
2. **Exact shell geometry and new unconditional H2 window - `PROVED`.** For the cut-link shells `B(x)=E'_0∩∂V'_x` of fine `n'`-cubes, the exact number of shifts with `B(x)∩B(x')≠∅` is
   \[
   N_{\rm ov}(n')=12(2n'-1)^3-6(2n'-1)^2+4(2n'-1)-1
   =96n'^3-168n'^2+104n'-23,
   \tag{2}
   \]
   versus v7's crude `(2n'+3)^4` near count. Replacing v7's `r=1` for all `s≤n'+1` by `r=1` for true shell overlap and `r=\xi/(1-\xi)<1` for disjoint near shells gives a **rigorous** improved (D) constant `R_{\rm shell}` (§1.3). This improves the fully unconditional H2 bound of v7 Thm. 120 and of the refined report partner-graph theorem:
   | H2 certificate | uniform tower (`n'≥4`, worst `n'=4`) | asymptotic `n'→∞` |
   |---|---:|---:|
   | v7 Thm. 120, old R | 0.023319 | 0.0424407 |
   | v7 Thm. 120 + exact `R_{\rm shell}` (`PROVED` here) | **0.029683** | **0.059001** |
   | refined partner graph (report) + old R | 0.039973 | 0.074151 |
   | refined partner graph + exact `R_{\rm shell}` (`PROVED` here, using report partner counts) | **0.045019** | **0.084846** |
   All are below `2/9=0.222222` and far below the crossover `\simeq2.2`. Exact rational certificates: v7+shell passes `β=29/1000` and fails `3/100`; refined+shell passes `9/200` and fails `23/500` at `n'=4`; asymptotic roots are the algebraic values in §1.4.
3. **Averaged split theorem - `PROVED` algebra; one missing analytic input.** Replacing v7's uniform exterior-information bound (X) by the averaged form
   \[
   \sum_x \|P'_x(g_x\circ c)\|^2\le \varepsilon_X\sum_x\|g_x\|^2,
   \qquad g_x=F-P^{\mu^c}_{T(x)}F,
   \tag{X_avg}
   \]
   and keeping v7's (F),(D), the split inequality holds with
   \[
   \eta=\frac{\sqrt{\varepsilon_X R C_F}}{n'^2},\qquad
   C_A=\frac{C_F}{1-\eta},\qquad C_B=\frac{1}{1-\varepsilon_X-\eta}.
   \tag{3}
   \]
   (F) is already `PROVED` by v7 Thm. 118 for `\xi=18c=4.5\beta_W<1` and `\alpha_{n'}<1`; (D) is `PROVED` with v7 `R_{n'}` or `R_{\rm shell}`. The missing input is only (X_avg), with a boundary-layer estimate `\varepsilon_X\le B/n'^p`. Under the natural boundary count `p=1` and v7 `R=O(n'^4)`, (3) gives `C_B≤1+K/\sqrt n` (summable along dyadic towers; sufficient for Cor. 102), **not** the literal `1+K/n`. Literal `1+K/n` follows from `p=2`, or from `p=1` together with `R=O(n'^3)`. Conditionally on `(X_avg)` with `p=1`, the fibre ceiling is `\beta_W<\beta_\alpha(n_0)` (`64/357=0.17927` for `n_0=2`, increasing to `2/9` as `n_0→∞`); with `p=2` and `B=1` literal `1+K/n` holds conditionally for `\beta_W<0.0646` already at `n_0=4` and for every fixed `\beta_W<2/9` at sufficiently large `n_0`.
4. **Ceilings - `PROVED`/`QUOTE`.** (i) A scale-independent uniform (X) constant `\rho>0` can never give `C_B→1`: the F-X-D bound has `C_B\ge1/(1-\rho^2)>1`. (ii) The coarse law alone cannot imply H2 (`QUOTE` v7 Prop. 132(iv): coarse product Haar yet `\max(C_A,C_B)\gtrsim(bL/n')^2\to\infty`). (iii) Any (D) proof using only v7 Lemma 117(ii) cannot improve `R` below `Θ(n'^4)`: we exhibit `\Theta(n'^4)` disjoint near shell pairs at partner distance `1` (namely all shifts `\Delta\in[1,n'-2]^4`, which give base `L_\infty` distance `0` and partner distance `\ge1`; there are `(n'-2)^4`), so `R=O(n'^3)` is false for this kernel without a finer orthogonality argument. (iv) For the coarse polymer gas a single-plaquette Kotecký-Preiss majorant on 4D plaquettes (degree 20, activity `w_1=E_{c1}`) has threshold `w_1\le1/(20e)=0.018394`, i.e. `\beta_W\lesssim1.2824` using the corrected (1); larger coarse polymers add positive terms and can only lower the positive-majorant threshold. (v) Under the quoted (unaudited) fine amplitude/surface inputs (G1),(G2) of `SC_SERIES`, the fine character majorant converges only for `\beta_W<0.374902` (report arithmetic). (vi) **Tuning ceiling:** every fixed strong-coupling window covers only finitely many scales of a tuning `\beta_k\simeq s k` (`s=0.2575` one-loop: even `\beta<2/9` ends at `k<0.86`; `\beta<1.282` ends at `k\le4`). Intermediate tower laws `\mu^{(j)}` are non-Wilson (`QUOTE` v7 Remark 123). No finite-\beta polymer expansion can prove H2 along the full tuning.
5. **Bottom line for One Cube (H2).** With exact coefficients/constraints computed and no fabricated BAE proof, the strongest **fully unconditional** H2 windows from this work are `\beta_W<0.029683` (v7-only, all tower sides `n'≥4`) and `\beta_W<0.045019` (using report's refined partner counts); asymptotic `n'→∞` values `0.059001` and `0.084846`. Conditional on the single boundary-averaged estimate `(X_avg)` with `\varepsilon_X\le B/n'`, the averaged theorem gives `C_A≤C_A^0`, `C_B≤1+K/\sqrt n` (hence a bounded tower product and Cor. 102 BP/gap) for every `\beta_W<\beta_\alpha(n_0)`, approaching `2/9` as `n_0\to\infty`; the literal `C_B≤1+K/n` needs the stronger `p=2` estimate (or a non-shell proof of `R=O(n'^3)`), which remains **OPEN**.

---

## 1. Geometry, shells, and an improved rigorous (D) constant

### 1.1 Pinned objects - `QUOTE`/`PROVED` restatement

For `(μ',c)`, `μ^c=c_*μ'`, `b=2`, `n'=2n`, v7 Def. 99 is
\[
\frac{\mu'(\operatorname{Var}(f\mid c))}{C_A}+\frac{E_n^c(F_f)}{C_B}\le E'_{n'}(f)
\quad(\text{all real gauge-invariant }f),
\tag{4}
\]
with `E[f|c]=F_f\circ c`, `E'_{n'}(f)=n'^{-4}\sum_{x}\mu'((f-P'_x f)^2)`, `E_n^c(F)=n^{-4}\sum_y\mu^c((F-Q_yF)^2)`. Cor. 102 requires `S(n_j,n_{j-1};C_{A,j},C_{B,j})` with `C_{A,j}≤C_A` and `\prod_{i=j}^k C_{B,i}≤\Gamma`.

With `H_x=F_x∨σ(c)`, `\Phi(f)=n'^{-4}\sum_x\mu'(\operatorname{Var}(f|H_x))`, `T(x)` the set of coarse links whose straight paths meet fine cube `V'_x`, `g_x=F-P^{\mu^c}_{T(x)}F`, `w_x(g)=(I-Q)P'_x(g\circ c)`, v7 Thm. 114 uses:
\[
\begin{aligned}
{\rm (F)}\quad&\mu'(\operatorname{Var}(f|c))\le C_F\Phi(f),\\
{\rm (X)}\quad&\|P'_x(g\circ c)\|\le\rho\|g\|\ \ (P^{\mu^c}_Tg=0),\\
{\rm (D)}\quad&\Big\|\sum_x w_x(g_x)\Big\|^2\le R\sum_x\|w_x(g_x)\|^2.
\end{aligned}
\tag{5}
\]
`PROVED` (v7 Thm. 118, quoted and rechecked): under `\xi=18c= \tfrac92|\beta_W|<1`, `c=|\beta_W|/4`,
\[
\alpha_{n'}=\frac{c(18n'-3)}{(1-18c)n'^2},\qquad
{\rm (F)}\ \text{holds with }C_F=\frac{1}{1-\alpha_{n'}}\quad(\alpha_{n'}<1).
\tag{6}
\]
`PROVED` (v7 Thm. 119/120): with `R_{n'}=(2n'+3)^4+10(n'+2)^3\xi(8-5\xi+4\xi^2-\xi^3)/(1-\xi)^5`, (D) holds with `R=R_{n'}`; with `q=\xi/(1-\xi)` and `\eta=q\sqrt{R_{n'}/((1-\alpha_{n'})n'^4)}`, `S` holds with `C_A=1/((1-\eta)(1-\alpha_{n'}))`, `C_B=1/(1-q^2-\eta)`.

### 1.2 Cut-link shell geometry - `PROVED` exact counts

Represent a fine cut link (edge with one endpoint in `V_x=x+[0,n')^4` and one outside) by its lower base `b\in\mathbb Z^4` and direction `\mu`: `b_\mu=-1` or `n'-1`, `b_j\in[0,n'-1]` for `j\ne\mu`. For a shift `\Delta\in\mathbb Z^4`, the cut-link sets of cubes `0` and `\Delta` intersect iff the same link is cut by both, i.e. for some `\mu`,
\[
\Delta_\mu\in\{-n',0,n'\},\qquad |\Delta_j|\le n'-1\quad(j\ne\mu).
\tag{7}
\]
Inclusion-exclusion over the four coordinates gives (2):
\[
N_{\rm ov}(n')=4\cdot3(2n'-1)^3-\binom42(2n'-1)^2+\binom43(2n'-1)-\binom44
=96n'^3-168n'^2+104n'-23.
\]
`PROVED` (exact subset enumeration checked for `n'=2,…,6`: 281, 1369, 3849, 8297, 15289; `src/shell_geometry.py`). The fibre shell `B(x)=E'_0∩∂V'_x` is a subset of the cut-link set (path links are excluded), so its overlap count is at most `N_{\rm ov}(n')`.

**Near-disjoint partner pairs - `PROVED` lower bound on the shell kernel.** For every `\Delta\in[1,n'-2]^4` the shells are disjoint (`\Delta_\mu\notin\{-n',0,n'\}`), yet there are perpendicular base faces of cubes `0` and `\Delta` at base `L_\infty` distance `0` (a face of cube 0 at coordinate `n'-1` meets the range `[\Delta_j,\Delta_j+n'-1]` of a perpendicular face of cube `\Delta`). The corresponding cut links are distinct links at partner distance `1` (they share a plaquette/site, so Lemma 117(ii) gives only the constant factor `\min(1,\xi/(1-\xi))`). Hence there are `(n'-2)^4=\Theta(n'^4)` disjoint near shell pairs with partner distance `O(1)`. This is why the v7 shell kernel cannot have `R=o(n'^4)` without a finer cancellation/orthogonality argument (§4 item 3).

### 1.3 Improved rigorous (D) constant `R_{\rm shell}` - `PROVED` for `\xi<1/2`

In the proof of v7 Thm. 119/120, `w_x(g_x)=\tilde w_x(c,M)` is a function of the fibre cut links `B(x)` with conditional mean zero under `\varsigma_V` (v7 Lemma 116(ii)). Lemma 117(ii) gives
\[
|\langle w_x,w_{x'}\rangle|\le r_{xx'}\|w_x\|\,\|w_{x'}\|,\qquad
r_{xx'}=\begin{cases}1,&B(x)\cap B(x')\ne\emptyset,\\
\min\!\big(1,\xi^{d(B(x),B(x'))}/(1-\xi)\big),&B(x)\cap B(x')=\emptyset.\end{cases}
\tag{8}
\]
v7 bounds the number of `x'` with `|x-x'|_\infty\le n'+1` by `(2n'+3)^4` and sets `r=1` for all of them. For `\xi<1/2` we set `r=1` only on true overlaps (`\le N_{\rm ov}(n')` shifts) and `r\le f_1:=\xi/(1-\xi)<1` on disjoint near shifts; far shifts `s\ge n'+2` retain v7's `80s^3` count and decay. This yields the rigorous Schur bound
\[
R_{\rm shell}(n',\xi)
:=N_{\rm ov}(n')+f_1\big((2n'+3)^4-N_{\rm ov}(n')\big)
+\frac{10(n'+2)^3\xi(8-5\xi+4\xi^2-\xi^3)}{(1-\xi)^5}
\le R_{n'}.
\tag{9}
\]
`PROVED` (Schur test + (2) + v7 Lemma 117(ii)); `R_{\rm shell}` is used only for `\xi<1/2` (`\beta_W<1/9`), which covers all new thresholds below.

### 1.4 Unconditional H2 windows from `R_{\rm shell}` - `PROVED` arithmetic

Insert `R_{\rm shell}` instead of `R_{n'}` into v7 Thm. 120 (`v7 mode`) and into report's refined partner-graph theorem (`refined mode`, `q_1=12c/(1-18c)`, `q_2=6c/(1-18c)`, `\rho_{\rm ref}^2=q_1q_2=72c^2/(1-18c)^2`; partner counts `12/6/18` independently re-enumerated here in §1.5). Since `\rho^2+\eta<1` with `\eta=\rho\sqrt{R/((1-\alpha)n'^4)}` is equivalent (for `\rho^2<1`) to the rational inequality
\[
\rho^2 R < (1-\rho^2)^2(1-\alpha)n'^4,
\tag{10}
\]
all endpoint checks below are exact `Fraction` decisions (`src/refined_shell_window.py`).

| mode / `R` | uniform `n'≥4` threshold | rational certificate at `n'=4` | asymptotic `n'→∞` threshold |
|---|---:|---|---:|
| v7, old `R_{n'}` | 0.023319328… | - | 0.0424407… (`\beta_*=(3-\sqrt5)/18`) |
| v7, `R_{\rm shell}` | **0.029683005…** | `29/1000` passes, `3/100` fails | **0.059001117…** |
| refined, old `R_{n'}` | 0.039972820… | - | 0.074150657… (report 0.073785 at `n'=1024`) |
| refined, `R_{\rm shell}` | **0.045018840…** | `9/200` passes, `23/500` fails | **0.084845871…** |

`NUMERICAL`/`PROVED` algebraic definitions of the asymptotic limits: let `f_1=\xi/(1-\xi)`, `y=\sqrt{f_1}`, `\beta=2\xi/9`.
- v7 mode: `\rho=f_1`, `R_{\rm shell}/n'^4\to16f_1`, condition `f_1^2+4f_1^{3/2}<1`, i.e.
  `y^4+4y^3=1` at the root, giving `y=0.6012318…`, `\beta_\infty=0.059001117…`.
- refined mode: `\rho^2=\tfrac29 f_1^2`, condition `\tfrac29 f_1^2+4(\sqrt2/3)f_1^{3/2}<1`, i.e.
  `\tfrac29 y^4+\tfrac{4\sqrt2}{3}y^3=1`, giving `y=0.7858857…`, `\beta_\infty=0.084845871…`.

At `\beta=9/200,n'=4`, the refined+shell certificate gives finite `C_A≈70.1`, `C_B≈1164` (near the endpoint `\eta≈0.985`); at `n'=4096`, `\beta=0.0846` passes and `0.0847` fails, and at `n'=65536`, `\beta=0.0848` passes and `0.0849` fails. The v7+shell endpoint at `\beta=29/1000,n'=4` gives `C_A≈17.2`, `C_B≈26.4`. These are admissibility windows for fixed-excess bounds, not small constants; at `\beta=0.045` for larger `n'` the constants approach `1/(1-\rho^2-4\rho\sqrt{f_1})`, which is still `>1` (and diverges at the endpoint).

### 1.5 Refined partner counts - `QUOTE`/checked here

Independent mod-2 enumeration (`src` quick check, not saved; matches report §5.1): every link has 18 distinct partners sharing a plaquette; path links (`all transverse base coordinates even`, 8/64 residue classes) have 6 path partners and 12 fibre partners; fibre links split 24/64 with 4 path/14 fibre partners and 32/64 with 18 fibre partners. An exterior link has at most 6 partners inside a cube `n'≥2` (report). The refined response constants are `q_1=12c/(1-18c)` (path boundary link → fibre) and `q_2=6c/(1-18c)` (exterior link → interior cube), giving `\rho_{\rm ref}^2=q_1q_2`. We use this only for the refined-mode rows; the v7-mode rows use only v7's `\rho=q`.

---

## 2. Exact linked-cluster/polymer expansion of the SU(2) coarse law

### 2.1 Character expansion and support enumeration - `PROVED` method

For SU(2), writing `w_\beta(U)=e^{(\beta_W/2)\mathrm{ReTr}U}=\sum_{j\ge0}c_j(\beta_W)\chi_j(U)` with `\chi_j=\chi_{2j}`,
\[
t_j(\beta_W)=\frac{c_j}{c_0}=\frac{(2j+1)I_{2j+1}(\beta_W)}{I_1(\beta_W)}
=\frac{\beta_W^{2j}}{(2j)!}+O(\beta_W^{2j+2}),
\tag{11}
\]
so `c_0^{-1}w_\beta=1+\sum_{j>0}t_j\chi_j`. For `t_{1/2}=2I_2/I_1=\beta_W/2-\beta_W^3/48+\beta_W^5/768-\cdots`, `t_{1}=3I_3/I_1=\beta_W^2/8-\beta_W^4/128+\cdots`.

On the fine torus `\Lambda_{2L}` the unnormalized fine density is `\prod_p(1+\sum_{j>0}t_j\chi_j(U_p))`. For a fixed coarse plaquette loop `V_P` (8 fine links: four straight paths of length 2), the coarse expectation is
\[
\mathbb E_{\mu'}[\chi_{1/2}(V_P)]
=\frac{N(V_P)}{Z},\qquad
N(V_P)=\int\chi_{1/2}(V_P)\prod_p\Big(1+\sum_{j>0}t_j\chi_j(U_p)\Big)d\mathrm{Haar}.
\]
Expand the product over subsets `S` of fine plaquettes and spin labels `j_p`. A subset contributes only if every fibre link (non-path link) has even incidence; components disconnected from the boundary factor as `Z` and cancel in `N/Z`; hence `\mathbb E_{\mu'}[\chi_{1/2}(V_P)]` equals the sum over fine-plaquette supports `S` meeting the coarse boundary loop and carrying boundary `V_P` mod 2, with each connected component of `S` link-connected to the boundary. We enumerate these supports by DFS adding plaquettes containing a current boundary link, through area 12 (`src/coarse_enum_check.py`, `src/coarse_series.py`, `src/coarse_series12.py`), and evaluate every spin assignment by exact `S^3` moment/Chebyshev spin-network integrals (`src/spinint_exact.py`, independent implementation; every amplitude checked against teammate `spinint.py`).

**No wrapping:** smallest wrapping closed support on `(Z/8Z)^4` has area ≥16 in the three transverse directions; supports of diameter ≤4 in each direction fit. Counts and coefficients agree for `L=6,8,10` through β¹⁰.

### 2.2 Corrected exact coarse activity through β¹² - `PROVED`

The exact enumeration gives:
- area 4: one 2×2 flat patch, amplitude `I_{2×2}=1/8`; contributes `\tfrac18 t_{1/2}^4`.
- area 8: 16 supports; 8 have amplitude `0` (spin-network zero/twisted boundary contraction), 8 have amplitude `1/128`; sum `1/16`; contributes `\tfrac1{16}t_{1/2}^8`. There are also area-8 assignments with one interior face raised to spin 3/2 (cost 10) summing to coefficient `2/9` of `t_{3/2}t_{1/2}^7`.
- area 10: 36 supports; 24 amplitude 0, 4 amplitude `1/128`, 8 amplitude `1/512`; sum `3/64`; all-half contributes `\tfrac3{64}t_{1/2}^{10}`. Eight of these supports have a boundary link incident to three plaquettes; at cost 12, six spin-3/2 assignments on them give a new positive contribution `1/442368` to β¹² (all-half part is `63143/5096079360`, plus `1/442368`).
- area 12: 308 supports; all-half cost 12 plus spin-3/2 and interior higher-spin assignments up to cost 12 included; total gives the β¹² coefficient in (1).

Final exact β-series:
\[
\boxed{\ \mathbb E_{\mu'}[\chi_{1/2}(V_P)]
=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{5\beta^8}{12288}
-\frac{17\beta^{10}}{983040}+\frac{74663\beta^{12}}{5096079360}+O(\beta^{14})\ }
\tag{1 again}
\]
with `O(\beta^{14})` meaning cost ≥14 (area ≥14 or higher spin labels of cost ≥14); all decisions exact `Fraction`.

**Correction to report (`QUOTE` of their output and `PROVED` counter-computation).**
| coefficient | report `activities.py` | corrected here | reason for difference |
|---|---:|---:|---|
| `\beta^8` | `1/1536` | **`5/12288`** | report counted 16 area-8 supports at `1/128`; 8 have exact amplitude 0; t^4 expansion contributes `1/6144`, area-8 contributes `1/4096`. |
| `\beta^{10}` | `-301/1105920` | **`-17/983040`** | report subtracted `16\cdot(1/8)(1/16)` as factorized closed cubes, invalid when the cube shares a link with the patch; exact sum of 36 connected-to-boundary supports is `4/128+8/512=3/64` (all-half). |
| `\beta^{12}` | `31369/424673280` | **`74663/5096079360`** | follows from corrected t^8,t^10 plus exact area-12/higher-spin enumeration. |

Their leading `t^4` coefficient `1/8`, the area-8/10 support counts (`1,16,36,308`), and the pair amplitude `11/576` are confirmed. Label: `PROVED` exact enumeration; all amplitudes cross-checked with two independent evaluators.

### 2.3 Leading connected pair and coarse density polymer form - `PROVED` leading order

For two adjacent coarse plaquettes `P,Q` (sharing a coarse edge), the 8 fine faces of the union give joint amplitude `11/576` at cost `t^8`, while the product of marginals is `(1/8)^2=9/576`; hence
\[
\operatorname{Cov}_{\mu^c}\big(\chi_{1/2}(V_P),\chi_{1/2}(V_Q)\big)
=\frac{1}{288}t_{1/2}^8+O(t_{1/2}^{10})
=\frac{\beta_W^8}{73728}+O(\beta_W^{10})\quad(P,Q\text{ adjacent}),
\tag{12}
\]
and it vanishes at order `t^8` for corner/diagonal/separated coarse plaquettes (`PROVED` enumeration; report same leading value). Writing the coarse density `D(V)=d\mu^c/d\lambda_E` relative to product Haar on coarse links, its linked-cluster expansion is
\[
D(V)=\exp\Big(\sum_{\gamma\in\mathcal G_c}\phi_\gamma(V)\Big)
=\sum_{\substack{\text{sets of pairwise}\\ \text{compatible polymers}}}\prod_{\gamma}w_\gamma(V),
\tag{13}
\]
where `\mathcal G_c` are connected coarse polymers (finite link-connected sets of coarse plaquettes and winding coarse loops), `\phi_\gamma` are connected cluster functions supported on `\gamma` with zero Haar mean. The first terms are `\phi_P=E_{c1}(\beta)\chi_{1/2}(V_P)+` higher reps/multi-loop terms, and `\phi_{PQ}` has leading `\tfrac1{288}t_{1/2}^8\chi_{1/2}(V_P)\chi_{1/2}(V_Q)`. Labels: `PROVED` exact first cumulants; `PROOF SKETCH WITH GAPS` for the all-order convergence.

Truncated activity values from (1) (`NUMERICAL`; exact Bessel series truncated at cost 12; at β≥1.8 the omitted cost≥14 terms are not negligible, so treat as scale only):
```
beta_W    0.2       0.4       0.5       0.8       1.0       1.2       1.5       1.8       2.0
E_c1      1.242e-5  1.949e-4  4.695e-4  2.926e-3  6.915e-3  1.409e-2  3.605e-2  9.334e-2  1.881e-1
```
For comparison, leading `t_{1/2}^4/8` alone at β=1 is `0.00666` (with `t_{1/2}=0.4804`), so the higher-support corrections at β≤1 are small (`\sim4\%`); at β=2.0 the corrected truncated series gives 0.188 vs report 0.232, both order `10^{-1}` and not reliable without cost≥14 terms.

### 2.4 Polymer convergence criterion and honest ceilings - `PROVED-CONDITIONAL` / `NUMERICAL`

For a translation-invariant polymer gas of coarse plaquettes with single-plaquette activity `w_1` and incompatibility by shared coarse links, each coarse plaquette has 4 edges and 20 distinct neighbouring coarse plaquettes sharing an edge. With KP weight `a(\gamma)=\lambda|\gamma|` (`|\gamma|=` number of coarse plaquettes), the single-polymer condition is `20 w_1 e^\lambda\le\lambda`. Optimizing `\lambda e^{-\lambda}` gives the optimistic threshold
\[
w_1\le\frac{1}{20e}=0.018393972\ldots,\qquad
w_1=E_{c1}(\beta_W)=\frac{1}{20e}\iff \beta_W=1.282365110\ldots
\tag{14}
\]
(using corrected (1); `NUMERICAL` root, exact Bessel/interval check available). Larger connected coarse polymers (pairs at `t^8/288`, winding loops) add nonnegative terms to the positive majorant and can only lower the threshold; conversely a sign-resummed/refined majorant could differ. We therefore call (14) an **optimistic single-polymer KP ceiling**, not convergence of the full coarse gas. Under the quoted (unaudited) fine inputs (G1),(G2) of `SC_SERIES` (all closed connected SU(2) spin-network amplitudes ≤1; surface count ≤`C·4.88^{k-1}`), the fine character majorant `4.88\sum_{j>0}t_j(\beta)<1` gives only `\beta_W<0.374902` (report §4.1; `PROVED-CONDITIONAL` on (G1),(G2)). We did not prove an all-order coarse tail bound (A),(S) or the polymer-to-H2 coupling lemma (P); this is the main gap of the linked-cluster route.

---

## 3. Averaged split theorem and exact constraints for `C_A,C_B`

### 3.1 Theorem 3.1 (averaged split) - `PROVED`

Let `(μ',c)` satisfy (F) with `C_F` and (D) with `R`, and let (X_avg) hold with constant `\varepsilon_X`:
\[
\sum_x\|P'_x(g_x\circ c)\|^2\le\varepsilon_X\sum_x\|g_x\|^2,\qquad
g_x=F_f-P^{\mu^c}_{T(x)}F_f.
\tag{15}
\]
Put `\eta=\sqrt{\varepsilon_X R C_F}/n'^2`. If `\varepsilon_X+\eta<1`, then for every real `f`,
\[
E'_{n'}(f)\ge(1-\eta)\Phi(f)+(1-\varepsilon_X-\eta)\sum_x\frac{\|g_x\|^2}{n'^4},
\tag{16}
\]
and since `\sum_x n'^{-4}\|g_x\|^2\ge(bn/n')^4 E_n^c(F_f)` (v7 Thm. 110 step; equality for `n'=2n`),
\[
S\big(n',n;\,C_A,C_B\big)\ \text{holds with}\quad
C_A=\frac{C_F}{1-\eta},\qquad
C_B=\frac{1}{1-\varepsilon_X-\eta}.
\tag{17}
\]

**Proof (`PROVED`, same Hilbert-space algebra as v7 Thm. 114).** Write `a=μ'(\operatorname{Var}(f|c))=\|k\|²`, `k=(I-Q)f`; `\Sigma_0=\sum_x\|g_x\|²`; `W=\sum_x w_x(g_x)`. The Pythagorean decomposition of `n'^4 E'_{n'}(f)` in v7 gives
\[
n'^4E'_{n'}(f)\ge n'^4\Phi(f)+(1-\varepsilon_X)\Sigma_0-2\langle W,k\rangle,
\]
because `\langle w_x,k\rangle` are the cross terms and `P'_x(g_x\circ c)` is the orthogonal projection. By (D), `\|W\|^2\le R\sum_x\|w_x(g_x)\|^2\le R\sum_x\|P'_x(g_x\circ c)\|^2\le R\varepsilon_X\Sigma_0`. With `k=(I-Q)f`, `\|k\|^2=a\le C_F\Phi(f)`, hence
\[
2|\langle W,k\rangle|
\le2\sqrt{R\varepsilon_X\Sigma_0\,C_F\Phi(f)}
=2\eta\sqrt{\Sigma_0}\,\big(n'^2\sqrt{\Phi(f)}\big)
\le\eta\Sigma_0+\eta n'^4\Phi(f),
\]
using `2uv\le\eta u^2+\eta v^2` with `u=\sqrt{\Sigma_0}`, `v=n'^2\sqrt{\Phi(f)}` and `\eta=\sqrt{R\varepsilon_X C_F}/n'^2`. Substituting gives `n'^4E'_{n'}(f)\ge(1-\eta)n'^4\Phi(f)+(1-\varepsilon_X-\eta)\Sigma_0`, i.e. (16). (For the original uniform (X), one uses `\varepsilon_X=\rho^2` and `\Sigma_0` on the coarse term.) `(F)` gives `a\le C_F\Phi`, so `\Phi\ge a/C_F`, and (16) rearranges to `a/C_A+B/C_B\le E'_{n'}`. ∎

### 3.2 Corollary (target shapes and exact K) - `PROVED` conditional on (X_avg)

Assume `C_F(n')\le C_F^0` and `R\le C_R(n')`.
- If (X_avg) holds with `\varepsilon_X\le B/n'` (`p=1`), then
  \[
  \eta_{n'}\le\frac{\sqrt{B\,R_{n'}\,C_F(n')}}{n'^2}\le\frac{\sqrt{B\,C_R(n')\,C_F^0}}{n'^{3/2}}.
  \tag{18}
  \]
  For v7 `R_{n'}\sim16n'^4`, `\eta_{n'}\le4\sqrt{B C_F^0/n'}`, so
  \[
  C_A\le\frac{C_F^0}{1-\eta},\qquad
  C_B\le\frac{1}{1-B/n'-\eta}\le1+\frac{K_1}{\sqrt{n'}}\quad(n'\ge N_0(B,C_F^0))
  \tag{19}
  \]
  with `K_1=2(B+4\sqrt{B C_F^0})` for `B/n'+4\sqrt{B C_F^0/n'}\le1/2`. Along `n_j=2^{j-1}n_1`, `\prod_jC_{B,j}\le\exp\big((2+\sqrt2)K_1/\sqrt{n_1}\big)<\infty`: **summable and sufficient for Cor. 102**, but not the literal `1+K/n`.
- If `\varepsilon_X\le B/n'^2` (`p=2`), then `\eta\le4\sqrt{B C_F^0}/n'`, hence for `n'\ge N_0`,
  \[
  C_A\le\frac{C_F^0}{1-\eta},\qquad C_B\le1+\frac{K_2}{n'},\qquad
  K_2=2\bigl(4\sqrt{B C_F^0}+B\bigr)\quad\text{(literal target)},
  \tag{20}
  \]
  for `n'\ge1`, and `\prod_{j=i}^k C_{B,j}\le\exp(2K_2/n_{i-1})` (sharper `B/n'^2` term).
- If `(F)` fails or `R` is not `o(n'^4)`, replace `R_{n'}` by an explicit `R_{\rm shell}` or a sharper D-bound; the formulas (17) are exact.

### 3.3 What is proved, what is missing - status of (X_avg)

- **(F) is `PROVED` unconditionally** by v7 Thm. 118 for `\xi=18c<1` and `\alpha_{n'}<1`. Since `\alpha_{n'}` decreases in `n'` for `n'>1/3`, for a tower starting `n_0` (`n_1=2n_0`) the exact condition is `\alpha_{n_1}<1`:
  | `n_0` | `n_1=2n_0` | exact `\beta_W` fibre ceiling `4c_{\max}` |
  |---:|---:|---:|
  | 2 | 4 | `64/357=0.17927171` |
  | 4 | 8 | `256/1293=0.19798917` |
  | 8 | 16 | `1024/4893=0.20927856` |
  | 16 | 32 | `4096/19005=0.21552223` |
  | 32 | 64 | `16384/74877=0.21881219` |
  | 64 | 128 | `65536/297213=0.22050180` |
  | 1024 | 2048 | `16777216/75534333=0.22211378` |
  | `→∞` | `→∞` | **`2/9=0.22222222`** |
  `PROVED` (just `\xi<1` and `\alpha_{n_1}<1`; `PROVED` for all levels since `\alpha_{n'}` is decreasing).
- **(D) is `PROVED` unconditionally** by v7 Thm. 119/120 with `R_{n'}` for `\xi<1`, and with `R_{\rm shell}` for `\xi<1/2` (§1.3).
- **(X_avg) is NOT proved here for SU(2) at any β_W>0.** It is the sole named missing input. Its natural boundary-layer scaling is `p=1` (`\varepsilon_X\lesssim q_{\rm bd}^2/n'` from the fraction of cube positions with a fixed link on the boundary), so (19) naturally yields `C_B≤1+K/\sqrt n`; reaching `p=2` requires a cancellation or orthogonality not supplied by the present shell/decay estimates. This is similar to the gap flagged for Ising `(X^*_{\rm avg})` in `H2_ISING_THEOREM.md` §5.3, transferred to the actual 4D SU(2) fibre.
- **Route to (X_avg) from the linked-cluster expansion - `PROOF SKETCH WITH GAPS`.** Expanding `D(V)=E_{\rm fibre}[\prod_p(1+\psi_p)]` in fine polymers, changing a fine boundary/path link at distance `d` from the cube boundary changes the conditional fibre law by a polymer sum of size `~w_\gamma e^{-m d}` (v7 Lemma 117 gives the crude version `\xi^d`). Hence a coarse function `g_x` supported deep in the cube has `\|P'_x(g_x\circ c)\|\lesssim e^{-m\,{\rm depth}}\|g_x\|`; a boundary-layer (martingale) sum over cube positions would then give `\rho_{\rm avg}^2\le B/n'` (i.e. `p=1`) with `B` proportional to the square of the boundary polymer activity and a convergent geometric series. No all-order bound on `B` (nor the required amplitude/surface tail) is proved; under the single-polymer majorant (14), `B` would be finite for `\beta<1.282`, but the coupling lemma (P) and tail bound (A),(S) are open.

### 3.4 Conditional numerical windows from Theorem 3.1 - `NUMERICAL`/`PROVED-CONDITIONAL`

Using v7 `(F)` and `R_{n'}` (or `R_{\rm shell}`; the values below use v7 `R`, conservative), the maximum `\beta_W` at which (17) is feasible at the first tower scale `n_1=2n_0` is (`src/h2_conditional2.py`, `logs/h2_conditional2.log`):

| `(X_avg)` hypothesis | `n_0=4` | `n_0=8` | `n_0=16` | `n_0=32` | `n_0=64` | `n_0=128` | `n_0=256` | `n_0=1024` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `p=1, B=0.25` | 0 | 0.0929 | 0.1285 | 0.1520 | 0.1690 | 0.1818 | 0.1914 | 0.2044 |
| `p=1, B=1.0` | 0 | 0 | 0.0843 | 0.1273 | 0.1518 | 0.1690 | 0.1818 | 0.1988 |
| `p=2, B=0.25` | 0.1063 | 0.1479 | 0.1738 | 0.1905 | 0.2013 | 0.2085 | 0.2131 | 0.2183 |
| `p=2, B=1.0` | 0.0646 | 0.1262 | 0.1596 | 0.1809 | 0.1949 | 0.2042 | 0.2103 | 0.2170 |
| `p=1, B(\beta)=\rho_{\rm ref}^2(\beta)` | 0.0826 | 0.1041 | 0.1224 | 0.1381 | 0.1515 | 0.1630 | 0.1727 | 0.1880 |

For every fixed `\beta_W<\beta_\alpha(n_0)` (and in particular every fixed `\beta_W<2/9`), choosing `n_0` sufficiently large makes `\eta+B/n_0^p<1`; thus the **largest asymptotic conditional β window is the whole interval `0≤\beta_W<2/9`**, with constants depending on `\beta_W` and `n_0`. At `p=2,B=1` and `n_0=32` (`n_1=64`), e.g. `C_A/C_B` at `\beta=0.04,0.08,0.12,0.16` are `1.075/1.072`, `1.088/1.079`, `1.141/1.120`, `1.579/1.516`; at `n_0=256`, `\beta=0.18` gives `1.050/1.041`. These are upper bounds for the *conditional* theorem, not estimates of the true optimal constants (the trial ratios of report remain `<1` at small β, while Prop. 103 gives the universal lower bound `C_B\ge1`; the upper bounds here exceed 1).

**Exact constraint summary:** for any chosen `\beta_W,C_A^0,K,n_0`, Theorem 3.1 is satisfied iff there is `B` (and `p`) with `(X_avg)`, plus (6) and (10), such that
\[
C_A^0\ge\frac{C_F(n_1)}{1-\eta_{n_1}},\qquad
1+\frac{K}{n_1}\ge C_B(n_1)=\frac{1}{1-B/n_1^p-\eta_{n_1}}
\quad\Longleftrightarrow\quad
\frac{B}{n_1^p}+\eta_{n_1}\le\frac{K}{n_1+K},
\tag{20b}
\]
at the worst scale `n_1=2n_0` (both `\varepsilon_X` and `\eta` decrease with `n_j`). For the `1+K/\sqrt n` fallback replace `n_1` by `\sqrt{n_1}` in the right-hand inequality. This is the exact set of constraints a linked-cluster proof must meet.

---

## 4. Ceilings / obstructions for the routes considered

1. **Uniform exterior-information ceiling (`PROVED`).** If (X) holds with a scale-independent `\rho` and (D) with any `R`, Theorem 3.1/v7 gives `C_B\ge1/(1-\rho^2)` (as `\eta\ge0`). `\rho=0` only for a Haar refinement; for actual Wilson `\beta_W>0` the boundary-localized test function gives `\rho>0`. Thus no uniform-`\rho` F-X-D proof can yield `C_B\le1+K/n` for all large `n`; an averaged/inhomogeneous estimate `\varepsilon_X\to0` is necessary. `PROVED`.
2. **Coarse-law-only ceiling (`QUOTE`, v7 Prop. 132(iv)).** There is a gauge-invariant positive-density `\mu'` with `c_*\mu'=` product Haar on coarse links and finite-range local covariances, yet every `S(n',n;C_A,C_B)` obeys `\max(C_A,C_B)\ge(49/64)(bL)^2/n'^2\to\infty`. Thus convergence of the coarse-law polymer expansion (13) alone, no matter how strong, cannot imply uniform H2; the fibre/path coupling must enter. This is why §2.4's polymer convergence is not an H2 proof.
3. **Shell-kernel `R=O(n'^4)` ceiling (`PROVED` geometry).** The exact overlap count (2) is `O(n'^3)`, but §1.2 exhibits `(n'-2)^4` disjoint near shell pairs at partner distance 1; Lemma 117(ii) contributes `c(\xi)(n'-2)^4` with `c(\xi)=\min(1,\xi/(1-\xi))>0`. Hence any Schur bound built from the v7 zero-mean shell representation and Lemma 117(ii) has `R=\Theta(n'^4)`. With the natural `p=1` average `(X_avg)`, (17) then gives only `C_B−1=O(n'^{-1/2})`. The literal `1+K/n` target requires either `p=2` in `(X_avg)` (not proved) or a new cancellation/orthogonality bound on the `\Theta(n'^4)` intersecting boundary links (not proved).
4. **Polymer majorant ceilings.** (a) Single coarse-plaquette KP: `\beta_W\le1.2824` from `w_1\le1/(20e)` using corrected (1); adding multi-plaquette coarse polymers can only tighten a positive majorant; the true convergence radius may be larger only via sign/cancellation resummation. (b) Fine character majorant under quoted (G1),(G2): `\beta_W<0.374902`. (c) Exact Taylor series of `E_{c1}` is only known through β¹²; no radius/singularity estimate is claimed from five coefficients. (d) report's refined bound poles: finite-`n'` poles at `\rho_{\rm ref}^2+\eta=1`; best uniform/asymptotic thresholds `0.039973/0.074151` before our shell improvement and `0.045019/0.084846` after it.
5. **Finite-window/tuning ceiling (`PROVED` arithmetic + `QUOTE`).** Cor. 102 requires H2 at **every** tower level `1≤j≤k` for arbitrarily large `k`. Along the one-loop dyadic tuning `\beta_k\simeq s k`, `s=(11/(3\pi^2))\log2=0.2575` (`H2_HT_ROUND2` §6.2), any fixed window `\beta_W<\beta_c` covers only `k<\beta_c/s`: `\beta_c=2/9` covers `k<0.863`; `\beta_c=0.3749` covers `k<1.456`; `\beta_c=1.282` covers `k<4.98`; v7's fastest `\beta_k\le k+2` has `\beta_1\ge3` already beyond all these windows. Moreover intermediate tower laws `\mu^{(j)}` are non-Wilson (`QUOTE` v7 Remark 123); a top-step Wilson H2 theorem, even improved to β~1, gives no all-scale `(H2)`. This is a ceiling for every finite-β linked-cluster/polymer approach, independent of constants.
6. **What is not a ceiling.** None of these results refutes the actual SU(2) H2 inequality at any β or along tuning; they only bound the architecture. Proving `(X_avg)` with `p=2`, or a sharper `(D)` using cancellations, plus an all-order coarse tail, would break ceilings 1/3/4.

---

## 5. Implications for One Cube (H2) along the tuning

- **One-step H2 to One Cube (`PROVED`, Cor. 102/Thm. 101).** If `S(n_j,n_{j-1};C_{A,j},C_{B,j})` holds for all `j` of a tower with `C_{A,j}\le C_A^0` and `C_{B,j}\le1+K/n_{j-1}` (or `C_{B,j}\le1+K/\sqrt{n_{j-1}}`), then
  \[
  \Gamma_j=\prod_{i=j}^k C_{B,i}\le
  \begin{cases}
  \exp(2K/n_{j-1}) & (1+K/n),\\
  \exp((2+\sqrt2)K/\sqrt{n_{j-1}}) & (1+K/\sqrt n),
  \end{cases}
  \tag{21}
  \]
  and `(H1)` + `(H2)` gives `BP(n_k,\varpi)` with `\varpi=\min(\varpi_0,1/C_A^0)/\Gamma_1` and continuum gap `m_*=16\varpi/(625e^2\ell)`, `\ell=n_0a_0` (`QUOTE`/`PROVED` CORE Cor. 102/Thm. 321). The `1/\sqrt n` fallback is weaker than the target but **still summable** along the dyadic tower, so it suffices for the logical implication; the literal `1+K/n` gives a sharper `\Gamma`.
- **What our results actually supply.** Unconditionally, only top-step Wilson `S(n',n;C_A,C_B)` with fixed constants and `\beta_W` in the windows of §1.4 (`<0.0297` v7-only, `<0.0450` refined), not of the form `1+K/n`. Under the single named hypothesis `(X_avg)` with exponent `p=1` (natural), the averaged theorem supplies `C_A≤C_A^0`, `C_B≤1+K/\sqrt n` for all `\beta_W<\beta_\alpha(n_0)` (any fixed `\beta_W<2/9` at large `n_0`); under `p=2` it supplies the literal `C_A≤C_A^0`, `C_B≤1+K/n`. None of these is proved unconditionally, and all are **top-step Wilson** statements unless extended to the intermediate blocked laws.
- **Tuning.** The continuum tuning sends `\beta_W\to\infty` (`\beta_k\simeq0.2575k` or v7 `\beta_k\le k+2`), so the finite strong-coupling windows of §§1.4,2.4,3.4 cover only finitely many scales and cannot be applied at the top of the tower for all `k`; the intermediate laws are non-Wilson and not covered by v7's single-link Wilson bounds. Thus the linked-cluster/polymer route, as built here, gives **no a candidate result H2 proof along tuning**; the missing steps are exactly `(X_avg)`/polymer-to-H2 coupling and an RG/analytic continuation across the crossover or a weak-coupling bound.

---

## 6. Status table and files

| Item | Result | Label |
|---|---|---|
| Exact `E_{c1}(\beta)` through β¹² (all spin labels, connected-to-boundary) | Eq. (1); corrects report β⁸,β¹⁰,β¹² | `PROVED` exact enumeration |
| Leading connected coarse pair | `\tfrac1{288}t_{1/2}^8=\beta^8/73728` (adjacent); zero corner/separated at t⁸ | `PROVED` |
| Exact shell overlap count | `N_{\rm ov}=96n'^3-168n'^2+104n'-23` | `PROVED` |
| Improved (D) constant `R_{\rm shell}` | Eq. (9), `\xi<1/2` | `PROVED` |
| New unconditional H2 windows | 0.029683 uniform / 0.059001 asymptotic (v7+shell); 0.045019 / 0.084846 (refined+shell) | `PROVED` |
| Averaged split theorem | `(F)+(X_avg)+(D)⇒S` with (17) | `PROVED` |
| (F) fibre constant and exact β ceilings per `n_0` | Table §3.3; asymptotic `2/9` | `PROVED` |
| Conditional target shapes | `p=1` ⇒ `1+K/\sqrt n`; `p=2` ⇒ `1+K/n` | `PROVED-CONDITIONAL` on (X_avg) |
| `(X_avg)` for actual SU(2) | boundary-layer/polymer route sketched; `p=2` missing | `PROOF SKETCH WITH GAPS` / `OPEN` |
| Uniform (X) route to `1/n` | impossible: `C_B≥1/(1-\rho^2)` | `PROVED` ceiling |
| Coarse-law-only H2 | impossible: v7 Prop. 132(iv) | `QUOTE` ceiling |
| Shell-kernel `R=O(n'^3)` | false: `(n'-2)^4` near partner-distance-1 pairs | `PROVED` ceiling |
| Single-plaquette KP ceiling | `w_1≤1/(20e)`, `β_W≤1.2824` (optimistic) | `NUMERICAL`/`PROVED-CONDITIONAL` on full majorant |
| Fine character majorant under (G1),(G2) | `β_W<0.374902` | `PROVED-CONDITIONAL` (quoted inputs) |
| Finite-window vs tuning | covers only finitely many scales; intermediate laws non-Wilson | `PROVED` arithmetic + `QUOTE` |
| Actual unconditional H2 along tuning | open; no new a candidate result claim | `OPEN` |

**Files (all in this directory, pure Python stdlib):**
- `src/shell_geometry.py`, `src/shell_R.py`, `src/shell_bound.py` - shell geometry and bounds; logs in `logs/shell_geometry.log`, `logs/shell_R.log`, `logs/shell_bound.log`.
- `src/refined_shell_window.py` - exact Fraction certificates for new windows; `logs/refined_shell_window.log`.
- `src/spinint_exact.py`, `src/coarse_integral.py`, `src/su2_series_local.py`, `src/coarse_enum_check.py`, `src/coarse_series.py`, `src/coarse_series12.py` - exact SU(2) spin networks, support enumeration, corrected β-series; logs `logs/coarse_series_8.log`, `logs/coarse_series_10.log`, `logs/coarse_series_12.log`, `logs/coarse_series_12_corrected.log`, `logs/coarse_enum_check*.log`; CSV `tables/corrected_coarse_activity.csv`, `tables/windows_summary.csv`.
- `src/h2_conditional.py`, `src/h2_conditional2.py` - averaged-theorem conditional tables; logs `logs/h2_conditional.log`, `logs/h2_conditional2.log`.

---

## 7. Bottom line

The linked-cluster/polymer expansion of the actual SU(2) block-averaged coarse law is now explicit through order β¹², with a corrected exact coarse activity, first connected nearest-neighbour coupling, and a rigorous new shell constant that improves the unconditional H2 window to `\beta_W<0.029683` (v7-only) / `0.045019` (refined partner counts). The averaged split theorem gives the exact `(X_avg)`-conditional route to `C_A≤C_A^0`, `C_B≤1+K/\sqrt n` up to the exact fibre ceiling `\beta_W<2/9` for large `n_0`, and `C_B≤1+K/n` only under the stronger `p=2` averaged estimate (not proved). Ceilings show why uniform-(X), coarse-law-only, shell-kernel `O(n'^3)`, and any fixed-β strong-coupling window cannot prove H2 along the full tuning; no proof of the actual tuning H2 is fabricated here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
