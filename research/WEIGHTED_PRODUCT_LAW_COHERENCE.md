# Weighted Product-Law Coherence: sharp `K_W = 8 mu_* (1 - mu_*)`, the Gaussian value `2`, and the weighted-numerator erratum

## Integrator card

- **Named ledger items:** weighted coherence `(W)`, common-mode elimination, and seam terms; sharp weighted constant or counterexample (primary); non-Gaussian/SU(2) character-chaos coherence; Wilson-specific proof or obstruction (secondary).
- **Exact claims and labels:**
  1. **Weighted Product-Law Coherence Theorem (`PROVED`; symmetric iid two-half finite-alphabet or compact pure-point product laws, 4D straight-path no-wrap testbed).** Let `mu_*` be the top eigenvalue of the single-edge canonical operator `A_e = (T_e^+)^* T_e^+` on mean-zero coarse functions (`0 <= mu_* <= 1/2`). Then for every cube side `n' >= 2`, every finite support, every mean-zero coarse `g`, and all superpositions,
     \[
     R_w(g) \le \frac{8\mu_*(1-\mu_*)\,n'}{n' + 7 - 8\mu_*} < 8\mu_*(1-\mu_*), \qquad
     K_W(\text{model}) := \sup_{n',g} R_w(g) = 8\mu_*(1-\mu_*).
     \]
     The bound is sharp as `n' -> infinity` via the 8-edge vertex star with a top eigenmode on every edge: `R_coh = n'^3`, `L = 8 mu_*(1-mu_*)/(n' + 12 - 8 mu_*)`, `R_w = 8 mu_*(1-mu_*) n'/(n' + 12 - 8 mu_*) -> 8 mu_*(1-mu_*)`; no finite `(n', g)` attains `K_W`.
  2. **Universal symmetric-product class and Gaussian specialization (`PROVED`; testbed only).** Since `mu_* <= 1/2`, every symmetric iid two-half product law in the class obeys `R_w(g) <= 2 n'/(n'+3) < 2` and the sharp class constant is `K_W = 2`. For the product-Gaussian testbed `mu_* = 1/2` (Hermite modes `mu_m = 2^{-m}`), so `K_W = 2` exactly; this resolves the prior conflict between the valid but non-sharp interval `2 <= K_W <= 12/5` and the sharp-value claim `K_W = 2`.
  3. **Exact non-Gaussian model constants (`PROVED`/exact rational arithmetic).** Certified top eigenvalues and sharp constants: `fair2_sum`, `unif3_sum`, `unif4_sum`: `mu_* = 1/2`, `K_W = 2`; `bias23_or`: `mu_* = 1/4`, `K_W = 3/2`; `bias23_xor`: `mu_* = 1/10`, `K_W = 18/25`; `S3_comm`: `mu_* = 2/9`, `K_W = 112/81`; `Q8_comm`: `mu_* = 1/5`, `K_W = 32/25`. Product-Haar group-product maps have `A_e = 0`, `mu_* = 0`, `w_x(g) = 0` (`R_coh` and `R_w` are `0/0`, vacuous).
  4. **Weighted-numerator erratum (`COUNTEREXAMPLE` to the diagonal-only weighted formula; exact).** Prior formulas written as `||sum_x w_x||^2 / alpha! = sum_A [p_A sum_sigma N_{A,sigma}^2 - p_A^2 N_A^2]` omit the cross-`A` Gram terms. For the 4-star at `n' = 4` they give `N/alpha! = n'^6 + 15/256 = 1048591/256`, `R_w = 1048591/1572608`; the correct full cross-`A` value is `N/alpha! = n'^6 - n'^3/4 + 15/256 = 1044495/256`, `R_w = 1044495/1572608`. The prior sharp-`K_W=2` conclusion nevertheless survives because its upper-bound proof uses only the diagonal counts `D` and `A` plus the diagonal coherence theorem `R_coh <= n'^3`; it is re-proved here in the strictly larger product-law class without using the erroneous numerator formula.
  5. **Asymmetric coarse-map boundary (exact single-edge calculation).** For the rational asymmetric two-half witness (`p=(2/3,1/3)`, coarse map `c=0` on `(0,0),(1,1)`, `c=1` on `(0,1)`, `c=3` on `(1,0)`, `f(0)=-4/9`, `f(1)=f(3)=5/9`), `R_coh/n'^3 = 2` exactly (diagonal ceiling attained), while the exact weighted value is `R_w = 4n'/[5(5n'+4)] -> 4/25 < 1`. Thus symmetry is essential for the diagonal `C=1` theorem; the weighted constant for asymmetric maps is left `OPEN` (this witness does not violate `K_W=2`).
  6. **Actual 4D SU(2) Wilson coherence, weighted `(W)`, seams, common-mode elimination, M2 transport and mass gap remain `OPEN`.** No actual-Wilson theorem or counterexample is claimed. The product-law results are non-gauge testbed theorems; at `beta_W=0` product-Haar is degenerate (`T=0`), and at `beta_W>0` Wilson plaquette coupling violates the product-law independence hypothesis.
- **Scope:** exact finite-dimensional theorems for independent-product two-half fine laws with symmetric coarse map in the 4D straight-path `b=2` no-wrap testbed; exact finite arithmetic for the listed models; no Wilson/SDPI/mass-gap/Clay claim.
- **Constants:** model sharp constant `K_W = 8 mu_*(1-mu_*)`; finite upper `8 mu_*(1-mu_*) n'/(n'+7-8mu_*)`; star lower `8 mu_*(1-mu_*) n'/(n'+12-8mu_*)`; class/Gaussian `2`, upper `2n'/(n'+3)`, star `2n'/(n'+8)`; non-Gaussian values `2, 3/2, 18/25, 112/81, 32/25`; 4-star corrected `R_w=1044495/1572608` at `n'=4`; asymmetric witness `R_coh=2n'^3`, `R_w=4n'/[5(5n'+4)]`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`TOTAL PASS=423 FAIL=0`, pure Python 3 stdlib, exact `Fraction`, deterministic, reads no files), exploratory `explore_asym.py`.
- **One-line public summary:** The sharp weighted coherence constant for every symmetric iid two-half product law is exactly `8 mu_*(1-mu_*)` (`=2` in the Gaussian and full class), proved by a cut-to-inside incidence bound plus the 8-edge star, with exact non-Gaussian model constants and a correction to prior diagonal-only weighted numerators.
- **Opening exploited -> result -> ledger change:** opened the unresolved weighted-coherence sharp constant (`K_W` in `[2, infty)` in the launch ledger, with incompatible late reports giving `2 <= K_W <= 12/5` vs `K_W = 2` and a numerator error), the product-law diagonal lift, and the symmetry boundary -> proved the Weighted Product-Law Coherence Theorem with exact model constant `8 mu_*(1-mu_*)` and sharp class/Gaussian value `2`; certified the 4-star numerator erratum; computed the asymmetric weighted witness -> **ledger change:** weighted coherence `(W)` moves from `OPEN` above `2` / range `[2,12/5]` to `PROVED` sharp `K_W=2` in the product-Gaussian testbed and `PROVED` exact `8 mu_*(1-mu_*)` in the symmetric product-law class; non-Gaussian/SU(2) character-chaos item gains weighted theorem + exact model table + product-Haar degeneracy + asymmetric boundary witness; actual-Wilson items remain `OPEN`.

---

## 1. Setting and exact weighted identities

Consider a finite set `S` of coarse straight paths `e=(z, mu)` on a 4D no-wrap legal torus with cube side `n' >= 2` (fine torus side `M > 2n'`). Each coarse path has two half-sites; let `Phi_{e,0}, Phi_{e,1}` be **iid** draws from a probability law `rho_e` on a finite alphabet (or compact space with pure-point single-edge operator below), and let `c_e = m_e(Phi_{e,0}, Phi_{e,1})` be a **symmetric** coarse map, `m_e(x,y) = m_e(y,x)`. The coarse variables `c_e` are independent across `e`, with laws `nu_e`; write `H_e = L^2_0(nu_e)` for mean-zero coarse functions.

For `h in H_e`, define
\[
(T_e^+ h)(\Phi_{e,0}) = E[h(c_e) \mid \Phi_{e,0}], \qquad
(T_e^- h)(\Phi_{e,1}) = E[h(c_e) \mid \Phi_{e,1}], \qquad
A_e := (T_e^+)^* T_e^+ = (T_e^-)^* T_e^- .
\]
For a product eigenfunction `v = tensor_{e in S} v_e` with `A_e v_e = mu_e v_e`, `0 <= mu_e <= 1/2`, put
`z_e^+ = T_e^+ v_e`, `z_e^- = T_e^- v_e`, `r_e = v_e - z_e^+ - z_e^-`,
`P_T v = tensor_e z_e^{T_e}` for `T_e in {+,-,M}` with `z_e^M = r_e`.
The products `P_T v` form an orthogonal basis with `||P_T v||^2 = ||v||^2 Pr(T)` where
`Pr(T_e = +) = Pr(T_e = -) = mu_e`, `Pr(T_e = M) = 1 - 2 mu_e >= 0`.

For a cube anchor `x`, let `I(x)` be the set of support edges with both half-sites inside the cube, `A_x` the set of cut edges (exactly one half-site inside), and `sigma_x in {+,-}^{A_x}` the cut signs. Anchors with `I(x) != empty` satisfy `P'_x Jv = 0` (mean-zero factor); anchors with `A_x = empty, I(x) = empty` contribute zero. For every cut-only anchor (`I(x)=empty`, `A_x != empty`),
\[
w_x(v) = P P'_x Jv = \sum_T \Big( \mathbf 1\{T_e = (\sigma_x)_e\ \forall e\in A_x\} - p_{A_x} \Big) P_T v,
\qquad p_A := \prod_{e\in A} \mu_e . \tag{1.1}
\]
Since the `T_e` are independent with `Pr(T_e = sigma_e) = mu_e`, the indicator in (1.1) has mean `p_A` and variance `p_A(1-p_A)`. Put
`N_I = #{x : I(x) != empty}`, `N_A = #{x : I(x)=empty, A_x=A}`, `N_{A,\sigma} = #{x : (A_x,\sigma_x)=(A,\sigma)}`, `C = sum_{A != empty} N_A`, and
`D(v) = sum_x ||w_x(v)||^2`, `A(v) = n'^{-4} sum_x ||R_x Jv||^2` with `R_x = I - P'_x`. Directly from (1.1) and the decomposition:

\[
D(v) = ||v||^2 \sum_{A\ne\emptyset} p_A(1-p_A) N_A, \qquad
T_0(v) := \frac{n'^4 A(v)}{||v||^2} = N_I + \sum_{A\ne\emptyset} (1-p_A) N_A. \tag{1.2}
\]
Indeed for cut-only `x`, `R_x Jv = Jv - P'_x Jv = sum_T (1 - \mathbf 1\{T_e=\sigma_e\ \forall e\in A_x\}) P_T v`, whose squared norm is `||v||^2 (1-p_A)`; inside anchors contribute `||v||^2`; untouched anchors contribute `0`.

Define
\[
R_{\rm coh}(g) = \frac{||\sum_x w_x(g)||^2}{D(g)},\qquad
L(g) = \frac{D(g)}{n'^4 A(g)},\qquad
R_w(g) = \frac{||\sum_x w_x(g)||^2}{n'^6 A(g)}
= \frac{R_{\rm coh}(g) L(g)}{n'^2}
= \frac{R_{\rm coh}(g)}{n'^3}\cdot n' L(g). \tag{1.3}
\]
The diagonal product-law theorem (proved independently by the single-edge canonical-operator/BOCV argument) gives `R_coh(g) <= n'^3` for every mean-zero coarse `g`, all support, all `n'`, with `C=1` sharp for symmetric maps. We use that theorem as the diagonal input and prove the weighted bound below.

For the full cross-`A` Gram formula (used only to diagnose the erratum in §3), the same expansion yields
\[
\frac{\langle w_{A,\sigma}(v), w_{B,\tau}(v)\rangle}{||v||^2}
= p_{A\cup B}\,\mathbf 1\{\sigma=\tau\text{ on }A\cap B\} - p_A p_B, \tag{1.4}
\]
so that
\[
\frac{||\sum_x w_x(v)||^2}{||v||^2}
= \sum_{(A,\sigma),(B,\tau)} N_{A,\sigma} N_{B,\tau}
\big[p_{A\cup B}\mathbf 1_{\rm agree} - p_A p_B\big]. \tag{1.5}
\]
Formula (1.5) reduces to the diagonal-only expression `sum_A [p_A sum_sigma N_{A,sigma}^2 - p_A^2 N_A^2]` only when cut sets are pairwise disjoint or signs never overlap; in general the cross terms are nonzero.

## 2. Cut-to-inside incidence lemma and the Weighted Product-Law Coherence Theorem

**Lemma 2.1 (cut-to-inside incidence; `PROVED`).** On any legal no-wrap torus with `n' >= 2`,
\[
C (n'-1) \le 8 N_I. \tag{2.1}
\]
*Proof.* For each cut-only anchor `x`, choose one cut edge `e = e(x) in A_x` and one direction `mu` along which `e` is cut. Moving the cube inward across that cut boundary by `k = 1, ..., n'-1` unit steps along `mu` produces `n'-1` distinct cube anchors `y_k` that contain both half-sites of `e`, hence belong to the inside set counted by `N_I`. This gives `C(n'-1)` pairs `(x, y)`.

Fix an inside anchor `y` and one of the eight oriented axis rays `(mu, sign)`. Suppose two distinct cut anchors `x_s = y - s e_mu` and `x_t = y - t e_mu` on the same ray with `1 <= s < t <= n'-1` both charge `y` along this ray, choosing cut edges `e_s, e_t` in direction `mu` with the same cut orientation. The inside interval of `e_t` along that line has longitudinal length `n'-1` and starts immediately inward from `x_t`; since `y` is one of its inside anchors, the whole segment from `x_t + e_mu` to `y` consists of inside anchors of `e_t`. Because `s < t`, `x_s` lies strictly between `x_t` and `y`, so `x_s` contains both half-sites of `e_t` fully inside. This contradicts admissibility of the cut-only anchor `x_s` (which by definition has `I(x_s) = empty`). The opposite orientation is identical. Hence at most one cut anchor charges `y` per oriented ray; with eight rays, at most eight pairs charge `y`. Summing over `y in N_I` gives `C(n'-1) <= 8 N_I`. QED.

**Theorem 2.2 (Weighted Product-Law Coherence; `PROVED`).** Let `mu_* := max spec(A_e|_{H_e}) in [0, 1/2]` (attained; automatic for finite alphabets). Then for every finite support `S`, every cube side `n' >= 2`, and every mean-zero coarse `g`,
\[
L(g) \le \frac{8\mu_*(1-\mu_*)}{n' + 7 - 8\mu_*}, \qquad
R_w(g) \le \frac{8\mu_*(1-\mu_*)\,n'}{n' + 7 - 8\mu_*} < 8\mu_*(1-\mu_*). \tag{2.2}
\]
In particular, if `mu_* <= 1/2` then `R_w(g) <= 2n'/(n'+3) < 2`.

*Proof.* First take a product eigenmode `v = tensor_e v_e` with eigenvalues `mu_e in [0, mu_*]`. For nonempty `A`, `p_A = prod_{e in A} mu_e <= mu_* <= 1/2`. Hence
`p_A(1-p_A) <= mu_*(1-mu_*)` (the function `p -> p(1-p)` is increasing on `[0,1/2]`), and `1-p_A >= 1-mu_*`. From (1.2),
\[
D(v) \le ||v||^2 \mu_*(1-\mu_*) C, \qquad
T_0(v) \ge N_I + (1-\mu_*) C.
\]
Therefore
\[
L(v) = \frac{D(v)}{||v||^2 T_0(v)}
\le \frac{\mu_*(1-\mu_*) C}{N_I + (1-\mu_*) C}. \tag{2.3}
\]
The right side is nondecreasing in `C >= 0`; inserting (2.1), `C <= 8 N_I/(n'-1)`,
\[
L(v) \le \frac{\mu_*(1-\mu_*)\frac{8N_I}{n'-1}}{N_I + (1-\mu_*)\frac{8N_I}{n'-1}}
= \frac{8\mu_*(1-\mu_*)}{n' - 1 + 8(1-\mu_*)}
= \frac{8\mu_*(1-\mu_*)}{n' + 7 - 8\mu_*}. \tag{2.4}
\]
Since `R_coh(v) <= n'^3` (diagonal product-law theorem) and `R_w(v) = (R_coh(v)/n'^3)(n' L(v))`,
\[
R_w(v) \le 1 \cdot n' \cdot \frac{8\mu_*(1-\mu_*)}{n' + 7 - 8\mu_*}
= \frac{8\mu_*(1-\mu_*)\,n'}{n' + 7 - 8\mu_*} < 8\mu_*(1-\mu_*),
\]
because `n' + 7 - 8 mu_* > n'` as `mu_* <= 1/2` (`7 - 8 mu_* >= 3 > 0`).

For an arbitrary mean-zero coarse `g`, expand in the product eigenbasis (ANOVA reduction): distinct multi-indices have mutually orthogonal `V_{e,k}` spaces, so `w_x(v^{(k)})`, `R_x Jv^{(k)}`, and the products `P_T v^{(k)}` are orthogonal across `k`. Consequently `N(g)`, `D(g)` and `A(g)` split as sums over modes, and `R_w(g)` is the `A`-weighted average of the mode values `R_w(v^{(k)})`. The bound (2.2) passes to all mean-zero `g` by density/finite sums. QED.

**Sharpness of the model constant (`PROVED`).** Take the 8-edge vertex star: four outgoing coarse paths from the origin in directions `mu=0,1,2,3` (fine endpoints `0, e_mu`) and four incoming paths ending at the origin (fine endpoints `-2e_mu, -e_mu`), and put a top eigenfunction `v_*` (`A_e v_* = mu_* v_*`) on every edge. Exact geometry for `n' >= 3` gives `N_I = n'^3(n'+4)`, exactly eight singleton cut states each with `N_{e,\sigma}=n'^3`, and no larger cut set. With `p_A = mu_*^{|A|}`:
\[
D = 8\mu_*(1-\mu_*) n'^3,\quad
T_0 = n'^3(n'+12-8\mu_*),\quad
||\sum w||^2 = 8\mu_*(1-\mu_*) n'^6,
\]
so
\[
R_{\rm coh}=n'^3,\qquad L=\frac{8\mu_*(1-\mu_*)}{n'+12-8\mu_*},\qquad
R_w=\frac{8\mu_*(1-\mu_*)\,n'}{n'+12-8\mu_*} \xrightarrow[n'\to\infty]{} 8\mu_*(1-\mu_*). \tag{2.5}
\]
Combining (2.2) and (2.5): `K_W(model) = sup_{n',g} R_w(g) = 8 mu_*(1-mu_*)`, not attained at finite `n'`. For `mu_* = 1/2`, the upper is `2n'/(n'+3)` and the star lower is `2n'/(n'+8) -> 2`, giving the sharp universal class/Gaussian constant `K_W = 2`. QED.

**Boundary checks.** The incidence lemma and the upper bound are checked directly on single edges (`n'=2..5`), 4-stars (`n'=3..6`), 8-stars (`n'=2..6` brute enumeration plus closed form `n'=4..20`), and 18 deterministic random local supports (`n'=3,4`). At `n'=2` the 8-star has the documented special geometry (`N_I=47`, eight singleton states of count `8`, one all-8 corner state of count `1`, `C=65`), and the weighted bound still holds: `R_w = 8372479/20970496 < 4/5`. For `n' >= 3` the star8 closed law is exact.

## 3. Gaussian specialization, resolution of the prior conflict, and erratum

For the product-Gaussian testbed, `Phi_{e,0},Phi_{e,1} ~ N(0,1)`, `c_e=(Phi_0+Phi_1)/sqrt2`; Hermite modes satisfy `A_e He_m = 2^{-m} He_m`, so `mu_* = 1/2` (the supremum over `m >= 1`, not attained by a single mode but approached). Theorem 2.2 gives the explicit finite-`n'` bound
\[
R_w(g) \le \frac{2n'}{n'+3} < 2 \qquad (n' \ge 2),
\]
and the 8-star gives `R_w = 2n'/(n'+8) -> 2`, hence `K_W = 2` sharp.

- **Prior interval `2 <= K_W <= 12/5`:** valid but non-sharp; its ray-charging proof gave only `L <= 2/(n'-1)` (load `2/(n'-1)` per inside anchor), while the cut-count algebra `D <= C/4`, `T_0 >= N_I + C/2` with `C <= 8N_I/(n'-1)` gives the sharp `L <= 2/(n'+3)` and `K_W = 2`. Theorem 2.2 specializes to the same constants and extends them to every symmetric product law.
- **Erratum to diagonal-only weighted numerators.** The formula
  `||sum_x w_x||^2 / alpha! = sum_A [p_A sum_sigma N_{A,sigma}^2 - p_A^2 N_A^2]`
  is missing the cross-`A` terms in (1.5). Exact 4-star enumeration (`n'=4,6,8`) gives:
  - diagonal-only: `N/alpha! = n'^6 + 15/256`, `R_w(n'=4) = 1048591/1572608`;
  - full cross-`A`: `N/alpha! = n'^6 - n'^3/4 + 15/256`, `R_w(n'=4) = 1044495/1572608`, `R_w(n'=6) = 3976709/5308224`, `R_coh(n'=4) = 1044495/16399`.
  The difference is exactly the negative singleton/all-four cross term `-n'^3/4 = -16` at `n'=4`. The corrected 4-star values (previously obtained from the full cross-`A` Gram) are confirmed here; the earlier diagonal-only weighted table and any conclusion drawn from its numerator are superseded.
- **Why the sharp weighted theorem survives the erratum.** The proof of Theorem 2.2 uses only the diagonal identities (1.2) for `D` and `T_0` and the diagonal coherence theorem `R_coh <= n'^3`; it never uses the erroneous diagonal-only formula for the numerator. Thus `K_W=2` in the product-Gaussian testbed is independently re-proved and generalized.

## 4. Non-Gaussian product-law models: certified top eigenvalues and sharp constants

For each finite model below (half alphabet and law, coarse map) we constructed the exact rational operator `A_e` on mean-zero coarse functions, verified an exact top eigenvector `A_e h = mu_* h`, and certified `mu_* I - A_e` is positive semidefinite on the mean-zero subspace by exact rational determinants of all principal minors (`checks.py` Section C). Exact direct fine-space single-edge computations confirm `R_coh`, `L`, `R_w` against the eigenmode formulas; a two-mode superposition in `unif3_sum` verifies orthogonality/additivity of `N`, `D`, `A` and the `A`-weighted average for `R_w`.

| model (half law, coarse map) | mean-zero spectrum of `A_e` (known/certified top) | `mu_*` | sharp `K_W = 8 mu_*(1-mu_*)` | star8 `R_w(n'=4,6,8)` |
|---|---|---:|---:|---|
| `fair2_sum` (fair bits, `x+y`) | `{1/2, 0}` | `1/2` | `2` | `2/3, 6/7, 1` |
| `unif3_sum` (uniform 3, `x+y`) | `{1/2, 1/6, 0, 0}` | `1/2` | `2` | `2/3, 6/7, 1` |
| `unif4_sum` (uniform 4, `x+y`) | `{1/2, 1/6, 1/12, 0,0,0}` | `1/2` | `2` | `2/3, 6/7, 1` |
| `bias23_or` (`p=(1/3,2/3)`, OR) | `{1/4}` | `1/4` | `3/2` | `3/7, 9/16, 2/3` |
| `bias23_xor` (`p=(1/3,2/3)`, XOR) | `{1/10}` | `1/10` | `18/25` | `18/95, 54/215, 3/10` |
| `S3_comm` (uniform `S_3`, commutator class) | `{2/9}` | `2/9` | `112/81` | `7/18, 112/219, 224/369` |
| `Q8_comm` (uniform `Q_8`, commutator class) | `{1/5}` | `1/5` | `32/25` | `16/45, 96/205, 64/115` |
| product-Haar group product `c=U_0 U_1` | `{0}` | `0` | degenerate (`0/0`) | vacuous |

For every model the check `8 mu_*(1-mu_*) n'/(n'+12-8mu_*) < 8 mu_*(1-mu_*)` and the finite upper bracket `lower <= upper < K_W` hold at `n'=4,6,8,10,12,20`; the direct single-edge values equal `R_coh = n'^3 (1-2mu_*)/(1-mu_*)`, `L = 2mu_*(1-mu_*)/(n'+1-2mu_*)`, `R_w = n' * 2mu_*(1-2mu_*)/(n'+1-2mu_*)` on the top eigenfunction. Thus the weighted sharp constant genuinely varies with the model (`3/2, 18/25, 112/81, 32/25`), and `2` is the universal maximum over the symmetric class, attained by models with a `mu=1/2` mode (including Gaussian, `fair2_sum`, `unif3_sum`, `unif4_sum`).

## 5. Asymmetric coarse-map boundary

Drop symmetry of the coarse map. The rational witness above has coarse law `(5/9,2/9,2/9)` and mean-zero `f`; exact fine-space evaluation gives `w_+ = w_- != 0`, `R_coh/n'^3 = 2` exactly for every `n' >= 2`, so the diagonal `C=1` product-law theorem fails without symmetry (confirming the asymmetric single-edge ceiling 2). Its weighted values are nevertheless small: direct exact computation at `n'=2,3,4,6,8,16` gives
\[
L = \frac{2}{5(5n'+4)}, \qquad R_w = \frac{4n'}{5(5n'+4)} \xrightarrow[n'\to\infty]{} \frac{4}{25} < 1.
\]
Therefore this witness does not refute any weighted constant `>=1`; the exact weighted constant for asymmetric maps is left `OPEN` and no symmetry-necessity claim is made for the weighted bound.

## 6. Actual 4D SU(2) Wilson scope verdict

- **Actual-Wilson diagonal coherence `R_coh <= C n'^3`:** `OPEN`; neither proved nor refuted. Product-Haar at `beta_W=0` is exactly degenerate (`T_e=0`, `w_x(g)=0`, `R_coh=0/0`) and has `mu_*=0`; at `beta_W>0` the Wilson plaquette density couples coarse and fibre variables across distinct paths, so the independent two-half product-law hypotheses fail. Wilson `V_2` coefficient arithmetic still forces `C >= 1` but proves no upper bound.
- **Actual-Wilson weighted coherence `(W)`, common-mode elimination, seams:** `OPEN`. The theorem `K_W=2` and the exact model constants are product-law statements; the dense reflection-positive common-mode Gaussian remains a non-Wilson `Theta(n'^4)` obstruction to proofs using only positivity/RP/bounded covariance. No actual-Wilson weighted constant is claimed.
- **Transport consumers:** in the product-Gaussian testbed the weighted fibre input is now the proved sharp constant `K_W=2` (so `kappa <= 2 alpha_D/n'^2` with `alpha_D=1`), and in a symmetric product-law model it is `8 mu_*(1-mu_*)`; actual-Wilson `(W)` and `alpha_D=O(1)` remain open. No mass-gap or Clay claim.

## 7. Certification and reproducibility

All checks are in `checks.py`, pure Python 3 standard library (`fractions`, `itertools`, `random`), exact `Fraction` arithmetic, deterministic, reads no files. Run from the report directory:
```
python3 checks.py > checks.log
```
Result: **`TOTAL PASS=423 FAIL=0`**, `ALL CHECKS PASSED`, elapsed ~1 s. Sections:

- **A. Geometry / star8 law / incidence:** exact anchor enumeration for star8 `n'=2..6` (special `n'=2` recorded, `n'>=3` `N_I=n'^3(n'+4)`, eight singleton states `n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)`, `R_coh=n'^3`), star8 closed form at `n'=4,6,8,10,12,16,20`, star4 counts `N_I=n'^4-1` and `C(n'-1)<=8N_I`, single-edge counts, 18 random local supports incidence checks.
- **B. 4-star weighted numerator erratum:** full cross-`A` vs diagonal-only `N`, `-n'^3/4` cross term, corrected `R_coh` and `R_w` at `n'=4,6,8`, old `1048591/1572608` vs correct `1044495/1572608`.
- **C. Product-law models and weighted theorem:** exact `A_e` matrices for seven finite models; eigenvector check and PSD certificate for `mu_* I - A_e` on mean-zero space; `8mu_*(1-mu_*)` bracket checks; direct exact single-edge engine for eigenfunctions (all models, `n'=3,4,5`) and two-mode superposition (`unif3_sum`, `n'=3,4,5`); star8 model constants; class constants `2, 3/2, 18/25, 112/81, 32/25`.
- **D. Asymmetric boundary:** exact witness `N`-counts, `R_coh=2n'^3`, `L=2/[5(5n'+4)]`, `R_w=4n'/[5(5n'+4)]` at `n'=2,3,4,6,8,16`.
- **E. Corruption sensitivity:** diagonal-only vs full numerator at star4 detected (`difference 16`); tampering star8 `N_I` changes `L` and is detected.

## 8. Credits, scope guard, final labels

- **Internal read-only inputs:** prior-wave product-Gaussian coherence and weighted-coherence proofs and checks (exact cross-`A` Gram, 8-star witness, incidence/charging bounds, 4-star corrected values), the product-law diagonal coherence theorem (single-edge canonical operator, BOCV), and the asymmetric single-edge ceiling witness. No external material copied; all code here is pure Python stdlib written for this report.
- **Final labels:** Weighted Product-Law Coherence Theorem, exact model constant `K_W=8mu_*(1-mu_*)`, Gaussian/class `K_W=2`, model table, star8 law, incidence lemma, asymmetric exact witness = `PROVED` / exact finite arithmetic (non-gauge product-law testbed). Diagonal-only weighted numerator formula = `COUNTEREXAMPLE`/`ERRATUM` (exact 4-star). Actual 4D SU(2) Wilson `R_coh<=C n'^3`, weighted `(W)`, seams/common-mode, M2, mass gap, Clay = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
