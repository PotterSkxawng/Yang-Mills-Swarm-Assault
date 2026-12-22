# Weighted coherence red-team: implication gaps and sharp n'^3 alternative

**Slot:** report (`R1 Red-Team`) · **Opening 10:** Dressed Schur/capacity criterion with weighted coherence
**Date:** 2026-12-22
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Raw diagonal coherence `R_coh ≤ C n'^2` is confirmed dead (`COUNTEREXAMPLE`, independently rechecked).** In the exact product-Gaussian testbed of `M2_SHELL` (§1), `R_coh = (2/3) n'^3` for every `n'`; in the exact Wilson `V_2` flat-face channel (`M2_SHELL` §2.2, `M2_RP` §3), `R_coh^{(2)} = n'^3 - (1/2)n'^2 + O(n')`. Both were re-verified in exact `Fraction` arithmetic (`src/checks.py` §B-C; §C reproduces the an earlier working report graded table including `R_gr/n'^2 = 22.1176` at `n'=2048, β_W=1/100`). No survival of the raw target.

2. **The proposed weighted replacement `||Σ_x w_x(g)||² = R_coh D_coh(g) ≤ K n'^6 A(g)` is not equivalent to M2/Schur (`PROVED` correction).** Using `w_x=P P'_x Jg`, `C^*g = -n'^{-4}Σ_x w_x`, `A(g)=<g,Ag>`, and the **block** operator `D_block=P L'P|_{\perp}`, this inequality is exactly the *undressed* leakage bound
   \[
   A^{-1/2} C^* C A^{-1/2}\ \preceq\ \frac{K}{n'^2}I ,
   \tag{W-undressed}
   \]
   whereas the Schur/capacity leakage is the *dressed* norm
   \[
   \kappa=\|A^{-1/2}C^* D_{\rm block}^{-1} C A^{-1/2}\|.
   \]
   One has `κ ≤ ||D_block^{-1}|| · ||A^{-1/2}C^*CA^{-1/2}||`; hence (W-undressed) controls `κ` only with an extra **uniform fibre gap** `λ_min(D_block) ≥ c > 0`. `M2_SHELL` §4's phrase “(4.1) is essentially M2 itself up to normalizations” is therefore too strong: the two differ by `D_block^{-1}` and by the fibre-gap hypothesis.

3. **Two explicit exact block counterexamples delimit the logical status (`COUNTEREXAMPLE`, `src/checks.py` §A).**
   - **Weighted holds, M2/Schur fails:** scalar block family `A=1, C=1/n', D_block=1/n'^2`. Then `n'^2||A^{-1/2}C^*CA^{-1/2}||=1` (weighted `n'^6 A` holds with `K=1`), but `κ=1` for every `n'` and `λ_min(D_block)=1/n'^2→0`. Thus (W-undressed) does **not** imply `κ≤K_0/n'^2` (or even `κ≤K_0/n'` or `κ=o(1)`) without the separate uniform fibre margin `C_A^{min}≤(1-δ)C_A^0`.
   - **M2/Schur holds, weighted fails:** `A=1, C=1, D_block=n'^2`. Then `κ=1/n'^2` and `S_c(1/2)=1-1/(n'^2-1/2)>0`, but the weighted quotient `n'^2 C^2/A=n'^2` is unbounded. Weighted `n'^6 A` is therefore a strictly stronger sufficient condition, not necessary for M2/Schur, unless `D_block` is also bounded above (e.g. two-sided `cI≤D_block≤CI`).

4. **Notational/type hazard (`PROVED`).** In `M2_SHELL` §4, `D(g)=Σ_x||w_x(g)||²` is a scalar quadratic functional of `g`, while in `SCHUR_CAPACITY_H2`/`M2_COHERENCE` the same letter `D` denotes the vertical block operator `PL'P|_{\perp}` on fine functions. Read with the block-operator meaning, `R_coh D ≤ c n'^6 A` is not even type-consistent (scalar times operator on `H_v` vs operator `A` on `H_c`); the scalar-`D_coh(g)` reading is the only meaningful one and gives (W-undressed), not `κ`.

5. **The Gaussian `R_coh~n'^3` obstruction does *not* refute the weighted `n'^6 A` target - exact positive testbed (`PROVED` exact Fractions, `src/checks.py` §B).** For the `M2_SHELL` product-Gaussian model with `g(c)=c²-1`:
   \[
   \|w_++w_-\|^2=\tfrac12,\quad D_{\rm coh}=\tfrac34 n'^3,\quad R_{\rm coh}=\tfrac23 n'^3,
   \]
   while (adding the bulk inside-cube contribution to `A(g)`)
   \[
   A(g)=\frac{(n'-1)n'^3\cdot2+2n'^3\cdot(3/2)}{n'^4}=2+\frac1{n'}.
   \]
   Therefore the weighted quotient is exactly
   \[
   \frac{\|Σ_xw_x\|^2}{n'^6 A(g)}
   =\frac{n'^6/2}{n'^6(2+1/n')}
   =\frac{n'}{4n'+2}\ \nearrow\ \frac14,
   \qquad
   \kappa=\frac{1}{4n'^2+2n'}\le\frac{1}{4n'^2}.
   \]
   So the model simultaneously **refutes raw `R_coh≤C n'^2`** and **satisfies weighted `n'^6 A` with sharp constant `K_w=1/4` and M2 with `K=1/4`**. Higher even Hermite modes `g=He_m(c)` (`m=2,4,6,8`) give exact leading weighted constants `K_m=(2^{m-1}-1)/2^{2m-2}` (`1/4, 7/64, 31/1024, 127/16384`), maximized at `m=2`. The weighted target survives the exact Gaussian obstruction; the Wilson `V_2` single-plaquette channel also satisfies it (`N_2/n'^6→1/64`, with `A→1/4`, quotient limit `1/16`). Neither fact proves the all-`g` Wilson inequality.

6. **Sharp weakening overlooked: uniform `R_coh≤C n'^3` already suffices for dyadic summability / fixed-margin SDPI (`PROVED` algebra + `QUOTE` earlier report/SDPI_GRAM_CLOSE).** Since `||w_x||≤||(I-P'_x)Jg||`,
   \[
   D_{\rm coh}(g)=\sum_x\|w_x(g)\|^2\le \sum_x\|(I-P'_x)Jg\|^2=n'^4 A(g),
   \]
   hence
   \[
   \kappa=\frac{R_{\rm coh}D_{\rm coh}}{n'^8 A(g)}\le\frac{R_{\rm coh}}{n'^4}.
   \]
   Thus **uniform `R_coh≤C n'^3` implies `κ≤C/n'=C/(2n_{j-1})`**, which is exactly condition (c) `κ_j≤K_2/n_{j-1}` of the report dyadic corollary (with `K_2=C/2`), and also suffices for `SDPI_GRAM_CLOSE` Proposition 3 (fixed margin `m>0`, needs only `κ≤K_1/n`). `n'^6 A` gives `κ≤K/(c n'^2)`, one power stronger than needed for Proposition 3/summability; `κ≤K_1/n'^2` is needed only for the no-margin `C_A^0=1` Proposition 4. Equivalently, `R_coh≤C n'^3` is the weighted inequality with `n'^7 A` (not `n'^6 A`) via the trivial denominator bound. The exponent `n'^3` is sharp (Gaussian/Wilson `V_2`), so `R_coh≤C n'^3` is the natural sharp diagonal target for the weaker consumer; whether it holds for all `g`, all orders and every intermediate tower law is `OPEN`.

7. **Hidden quantifier/input gap in the proposed “two-scale split” (`PROOF SKETCH WITH GAPS`).** `M2_SHELL` §4 suggests proving `||Σw||²` from `R_coh≤C n'^3` plus `D_coh(g)≲(β_W²n'^2+β_W⁴n'^3)||g||^2`. Two unproved steps remain: (i) the `D_coh(g)` two-scale operator inequality for **all** mean-zero coarse gauge-invariant `g` (single-plaquette data do not establish it; no all-`g` proof is in the corpus); (ii) converting `||g||²` to `A(g)` requires a uniform coarse gap `A(g)≥c||g||²` (`ε_parallel=λ_min(A)>0`). At product Haar `A≥I` holds, but no uniform lower bound along general intermediate tower laws is proved; report's hypotheses are on `D_block`/`β`/`κ`, not an explicit `ε_parallel≥c` assumption. Without it, modes with `A(g)≪||g||²` can fail weighted `n'^6 A` even if the `||g||²` split holds.

8. **Bottom line for the opening.** As a *logical replacement* for raw `R_coh≤C n'^2`, the weighted target is **not equivalent to M2** and its implication to Schur/capacity **fails without a uniform fibre gap** (`COUNTEREXAMPLE` S1); it is also **not necessary** for M2/Schur (`COUNTEREXAMPLE` S2). As a *sufficient testbed inequality* it **survives** exact Gaussian and Wilson `V_2` checks (with constants `1/4`, `1/16`) and exact 2D Z2 gauge data (where raw `R_coh=4` already holds uniformly; 2D cannot see the 4D `n'^3` obstruction). For actual 4D SU(2) Wilson at weak coupling and along intermediate non-Wilson tower laws, the weighted all-`g`/all-order bound (and even the weaker sharp `R_coh≤C n'^3` bound) remains `OPEN`; no a candidate result/top-tier claim is made.

---

## 1. Exact algebra: what the weighted bound does and does not control

Let `Q=UU^*`, `P=I-Q`, `Jg=g∘c`, `L'=n'^{-4}Σ_x(I-P'_x)`, `A=U^*L'U`, `C=PL'U`, `D_block=PL'P|_{\perp}`.
From `M2_SHELL`/`M2_COHERENCE` (`QUOTE`/rechecked algebra):
\[
w_x(g)=P P'_x Jg,\qquad
C^*g=P L'Ug=-\frac1{n'^4}\sum_x w_x(g),
\qquad
A(g)=\langle g,Ag\rangle=E'_{n'}(g\circ c).
\]
Put
\[
D_{\rm coh}(g):=\sum_x\|w_x(g)\|^2,\qquad
R_{\rm coh}:=\sup_{g\ne0}\frac{\|\sum_x w_x(g)\|^2}{D_{\rm coh}(g)}.
\]
Then, with `g` in coarse mean-zero gauge-invariant space,
\[
\|C^*g\|^2=\frac{\|\sum_x w_x(g)\|^2}{n'^8}
=\frac{R_{\rm coh}(g)D_{\rm coh}(g)}{n'^8}.
\tag{1.1}
\]
Since `A` is positive definite on this space in the interesting regime,
\[
\|A^{-1/2}C^*g\|^2=\frac{\|\sum_x w_x(g)\|^2}{n'^8 A(g)}
\le \frac{K}{n'^2}
\quad\Longleftrightarrow\quad
\boxed{\ \|\sum_x w_x(g)\|^2\le K n'^6 A(g)\ }\tag{1.2}
\]
for all `g`. Thus the weighted target with `n'^6` is *exactly*
\[
A^{-1/2}C^*CA^{-1/2}\preceq \frac{K}{n'^2}I .
\tag{1.3}
\]
The Schur block parameter is instead
\[
\kappa=\|A^{-1/2}C^*D_{\rm block}^{-1}CA^{-1/2}\|,
\tag{1.4}
\]
which contains `D_block^{-1}` between `C^*` and `C`. The only general comparison is
\[
\kappa\le \|D_{\rm block}^{-1}\|\,\|A^{-1/2}C^*CA^{-1/2}\|
=\frac{1}{\lambda_{\min}(D_{\rm block})}\,\|A^{-1/2}C^*CA^{-1/2}\|.
\tag{1.5}
\]
So (1.2) with `K` implies the dyadic condition `κ_j≤K_2/n_{j-1}` only if one also has a uniform fibre lower bound `λ_min(D_block)≥c>0` (or the Schur parameter `α` margin `C_A^{min}≤(1-δ)C_A^0` of report). The reverse implication `κ≤K/n'^2 ⇒` (1.2) fails when `D_block` has large eigenvalues along the range of `C`; it holds up to constants under two-sided `cI≤D_block≤CI`.

`src/checks.py` §A checks both directions with exact rational families:

| family | `A` | `C` | `D_block` | weighted metric `n'^2 C²/A` | `κ` | verdict |
|---|---:|---:|---:|---:|---:|---|
| S1 | `1` | `1/n'` | `1/n'^2` | `1` (holds `K=1`) | `1` (fails all `K_0/n'^2`) | weighted ⇏ M2; fibre gap fails |
| S2 | `1` | `1` | `n'^2` | `n'^2` (unbounded) | `1/n'^2` (M2 holds) | M2 ⇏ weighted |

For S1 every `n'` gives weighted constant `1` but `κ=1`; for S2 `S_c(1/2)=1-1/(n'^2-1/2)` stays positive while weighted quotient grows like `n'^2`. These are abstract block instances (not SU(2) Wilson); they isolate precisely the missing `D_block^{-1}` quantifier.

---

## 2. Product-Gaussian testbed: exact weighted constant `1/4`

Take the `M2_SHELL` §1 local product-Gaussian model: two iid `N(0,1)` fine variables `φ_0,φ_1` on one coarse edge, `c=(φ_0+φ_1)/√2`, `d=(φ_1-φ_0)/√2`, coarse algebra generated by `c`, `g(c)=c²-1`. A cube of side `n'` splits the pair for exactly `2n'^3` cube starts in 4D (`n'^3` shifts for each of two normal cuts): `w_+` on `n'^3` starts, `w_-` on `n'^3`. Exact Gaussian calculation (`src/checks.py` §B) gives
\[
w_+=\frac{2cd+d^2-1}{4},\qquad
w_-=\frac{-2cd+d^2-1}{4},
\]
\[
\|w_+\|^2=\|w_-\|^2=\frac38,\qquad
w_++w_-=\frac{d^2-1}{2},\qquad
\|w_++w_-\|^2=\frac12.
\]
Hence
\[
\|\sum_xw_x\|^2=n'^6\cdot\frac12,\qquad
D_{\rm coh}=2n'^3\cdot\frac38=\frac34n'^3,\qquad
R_{\rm coh}=\frac{2}{3}n'^3.
\tag{2.1}
\]
For `A(g)`, cube starts fall into three types: both fine sites inside (`(n'-1)n'^3` starts, `P'_xg=E g=0`, so `E[(I-P'_x)g]^2=||g||^2=2`), split (`2n'^3` starts, `E[(I-P')g]^2=||g||²-||P'g||²=2-1/2=3/2`), and both outside (`(I-P')g=0`). Therefore
\[
A(g)=\frac{(n'-1)n'^3\cdot2+2n'^3\cdot(3/2)}{n'^4}
=2+\frac{1}{n'}.
\tag{2.2}
\]
(On a torus large enough to avoid wrapped double-counting; the formula is exact for `M>n'+1`.) Consequently:
\[
\frac{\|\sum_xw_x\|^2}{n'^6 A(g)}
=\frac{n'}{4n'+2}\in\left[\frac29,\frac14\right)\quad(n'\ge4),
\qquad
\kappa=\frac{\|\sum_xw_x\|^2}{n'^8 A(g)}
=\frac{1}{4n'^2+2n'}.
\tag{2.3}
\]
So this Gaussian model is a *counterexample* to raw `R_coh≤C n'^2` (since `R_coh/n'^2=(2/3)n'→∞`) but a *positive testbed* for weighted `n'^6 A` (sharp constant `K_w=1/4`) and for M2 (`κ≤1/(4n'^2)`). For the first chaos `g=c`, `w_+=d/2`, `w_-=-d/2`, so `R_coh=0`; quadratic is the first non-cancelling channel.

Higher even Hermite modes `g=He_m(c)` (`m=2,4,6,8`) were also computed exactly in `src/checks.py` §B using `P'_+He_m(c)=2^{-m/2}He_m((c+d)/√2)` and `Q P'_+He_m(c)=2^{-m}He_m(c)`:
\[
\|w_++w_-\|^2\ (\text{numerator}),\quad
K_m=\frac{\|w_++w_-\|^2}{m!}
=\frac{2^{m-1}-1}{2^{2m-2}}
\]
with values `1/4, 7/64, 31/1024, 127/16384`; the leading weighted quotient is `K_m`, maximized at `m=2` and exponentially decreasing. (This exact finite-mode formula is `PROVED` for `m=2,4,6,8` in `checks.py`; no claim about all odd/higher modes beyond the pattern.) The model is non-gauge scalar, so it does not establish the Wilson inequality; it shows the weighted target is precisely adapted to kill the `R_coh~n'^3` Gaussian obstruction.

---

## 3. Wilson `V_2` channel and sharp exponent hierarchy

Rechecking the exact multiplicities of the four 6-link residual loops in `M2_SHELL` §2.2/`M2_RP` §3 (`m_L=m_B=n'^2(n'-1)`, `m_R=m_T=n'^3`, coefficient `1/16`):
\[
N_2=\frac1{256}\sum_i m_i^2
=\frac{n'^4(2n'^2-2n'+1)}{128},
\qquad
D_2=\frac{4n'^3-2n'^2}{256}=\frac{n'^2(2n'-1)}{128},
\]
\[
R_{\rm coh}^{(2)}=\frac{N_2}{D_2}
=\frac{n'^2(2n'^2-2n'+1)}{2n'-1}
=n'^3-\frac12n'^2+\frac14n'+O(1).
\tag{3.1}
\]
`src/checks.py` §C confirms `N_2/n'^6→1/64`, `D_2/n'^3→1/64`, `R_2/n'^3→1`, and the graded ratio table at `β_W=1/100` (`R_gr/n'^2=1.2794` at `n'=16` through `22.1176` at `n'=2048`). The weighted numerator `N_2∼n'^6/64` exactly matches the `n'^6 A` target when `A=Θ(1)` (with `A→||g||²=1/4` the quotient tends to `(1/64)/(1/4)=1/16`). Thus the Wilson `V_2` channel refutes raw `n'^2` but is compatible with both weighted `n'^6 A` and `κ=O(1/n'^2)` - consistent with `M2_SHELL` §4 and `M2_RP` §0.3.

The resulting exponent hierarchy (4D, `n'` fine cube, `n=n'/2` coarse):

| statement | exponent / consequence | status |
|---|---|---|
| raw `R_coh≤C n'^2` | refuted by Gaussian (`2/3 n'^3`) and Wilson `V_2` (`n'^3`) | `COUNTEREXAMPLE` in testbeds / leading Wilson channel; not full nonperturbative Wilson |
| uniform `R_coh≤C n'^3` | via `D_coh≤n'^4A`: `κ≤C/n'=O(1/n_{j-1})`; suffices for report dyadic (c) and SDPI Prop. 3 | `OPEN` for all `g`/all orders; sharp exponent |
| weighted `R_coh D_coh≤K n'^7 A` | equivalent to `κ≤K/n'` via trivial `D_coh≤n'^4A` | sufficient for Prop. 3/summability; not refuted by Gaussian (`K_w≤1/4` even for `n'^6`) |
| weighted `R_coh D_coh≤K n'^6 A` (`W-undressed`) | `κ≤K/(c n'^2)` if `λ_min(D_block)≥c`; needed for Prop. 4 `C_A^0=1` | survives Gaussian/Wilson `V_2`; `OPEN` all-`g`; not equivalent to M2 without fibre gap |
| direct Schur `S_c(α)⪰C_B^{-1}L_c` via report Thm 2.1 | uses actual dressed `κ` and fibre margin `α<λ_min(D_block)` | relative criterion `PROVED`; inputs `OPEN` for Wilson |

The `n'^3` versus weighted `n'^6` distinction matters for target statements: proving weighted `n'^6 A` for all intermediate laws is stronger than required for the report dyadic summability corollary (which only asks `κ_j≤K_2/n_{j-1}`) and for `SDPI_GRAM_CLOSE` Proposition 3 (fixed margin); it is required only for the no-margin `C_A^0=1` Proposition 4 (where `κ≤K_1/n'^2`) and for matching the exact `δ²=O(β_W²/n^4+β_W⁴/n²)` leading trial scale. Conversely, `R_coh≤C n'^3` gives the sharp exponent seen in the two exact obstructions, and the trivial denominator loss is only one power (`n'^7 A`).

---

## 4. Quantifier audit and missing estimates

The following quantifiers are needed for the actual consumer chain `H2`/SDPI/dyadic summability; each is a place where a weaker testbed statement must not be substituted:

1. **All coarse test functions `g`**: `g` mean-zero, smooth/measurable, gauge-invariant on the coarse torus; all products, superpositions, long/winding loops. `M2_SHELL`/`M2_RP` exact constants are for one coarse plaquette trial (`V_1,V_2`); `M2_COHERENCE` §4 `(P2-orth)` all-`g`/all-order patch factorization is `OPEN`.
2. **All orders in `β_W` / nonperturbative window**: `V_2` is the leading order-`β_W²` channel; the uniform strong-coupling remainder hypothesis `(U)` of `M2_SHELL` §3 (sums `≤C^k n'^3`, coherent sums `≤C^k n'^6`) is unproved (`PROOF SKETCH WITH GAPS`). No finite-order coefficientwise claim is a nonperturbative Wilson counterexample.
3. **All legal tori / `L`**: constants `K,C` must be uniform in torus size `L` and aspect ratio in the legal window; the scalar local Gaussian model has torus-uniform `WQ≤1/4` because its support is one edge, but the non-gauge 2D massive scalar of `M2_COHERENCE` §5.2 violates torus-uniform `R_coh≤C n'^2`; gauge invariance/absence of a constant linear coarse mode is essential.
4. **All `n'` and both parities/conventions**: factor-of-2/geometry convention (`site-cube` vs base-link cube) changes exact constants (`LOWDIM_SCALING` §2-3: `7/5` vs `2` in 4D/2D leading plaquette; `n'=2n` dyadic). The exponent statements are convention-robust; constants are not.
5. **Uniform fibre margin**: `C_A^{min}=1/λ_min(D_block)≤(1-δ)C_A^0` (report condition (a)); this is the exact missing hypothesis in Family S1. It is available at product baseline and top Wilson strong coupling (`C_A=1+O(β_W)`) but not proved for all intermediate non-Wilson tower laws (v7 Remark 123; `SCHUR_CAPACITY_H2` §7).
6. **Coarse defect bound**: `β_j≤1+K_1/n_{j-1}` (report (b)); `M2_COHERENCE`/`SDPI_GRAM_CLOSE` show all-`f` `(B1)` is open; dense-cover trial gives positive `O(β_W²/n²)` excess but not an upper bound.
7. **All intermediate tower laws `μ^{(j)}`**: even a top-step Wilson proof of weighted coherence/`R_coh≤C n'^3` would not automatically give non-Wilson intermediate laws (`QUOTE` v7 Remark 123); `M4` is open.
8. **Hidden coarse gap in the two-scale split**: the `D_coh(g)≲(β²n'^2+β⁴n'^3)||g||²` proposal bounds in terms of `||g||²`, whereas weighted coherence needs `A(g)`. At product Haar `A(g)≥||g||²` (spectral gap 1 of `L'`/coarse Walsh); at finite coupling/intermediate laws one needs `ε_parallel:=λ_min(A)≥c>0` to compare. Without it the split can hold on a mode with `A(g)≪||g||²` and still fail `n'^6 A`. Also the `D_coh` two-scale bound itself is unproved for all `g` (only single-plaquette graded terms checked).

No circularity was found in the report relative Schur-capacity theorem itself: its algebra is `PROVED` and exact (`SCHUR_CAPACITY_H2` Thm. 2.1, Cor. 2.2); the circularity risk is only in treating the weighted coherence inequality as a *new* independent input while it is exactly `A^{-1/2}C^*CA^{-1/2}≤K/n'^2` (up to the separate `D_block^{-1}`/fibre-gap factor).

---

## 5. Low-dimensional / exact-gauge testbed audit

- **1D:** no local gauge curvature; pure-gauge elimination makes gauge-invariant functions trivial, so 1D gauge cannot test coherence. The scalar product-Gaussian pair model in `d=1` has `R_coh=O(1)` (no `n'^3` growth; only `2` cut cube starts), confirming that `n'^3` is a genuine `d=4` codimension-1/flat-face volume effect (`n'^{d-1}`).
- **2D Z2 gauge exact (`QUOTE` `LOWDIM_SCALING` §3):** on the `8×2` tube (coarse `4×1`), full-sup `R_coh=4.000` for all tested `β` and both `n'=2,4` (raw target exponent `n'^{d-2}=n'^0=1`, so `R_coh≤4` holds; weighted trivially holds via `D_coh≤n'^2A`). Leading single-plaquette `R_coh^{(1)}` is `2` (site-cube) or `7/5` (base-link cube), while the full `4×4` toy sup is `2` (site-cube) or `5/3` (base-link cube), all `O(n'^0)` (`QUOTE`). 2D therefore gives no obstruction to the weighted target and cannot distinguish `n'^2`, `n'^3`, and weighted `n'^6` in 4D; it does confirm that codim-2 gauge-invariant coherence has the dimension-universal `n'^{d-2}` scale and that the 4D problem is precisely the extra transverse volume factor.
- **Gaussian weighted checks above** provide the exact 4D local testbed where raw `n'^2` fails and weighted `n'^6` holds with explicit constant `1/4`; the Wilson `V_2` arithmetic provides the exact leading strong-coupling testbed with quotient `~1/16`. Neither is a proof of the all-`g` nonperturbative weighted inequality.

---

## 6. Reproducibility and files

Checks use pure Python 3 stdlib (`fractions`, `math`), no third-party packages; shared files untouched.

- `REPORT.md` - this red-team audit.
- `src/checks.py` - exact `Fraction` checks; run `python3 src/checks.py > logs/checks.log` (exit 0, `ALL CHECKS PASS`):
  - §A weighted/undressed vs `κ` block families S1/S2, Schur/capacity sanity;
  - §B product-Gaussian exact polynomials, `R_coh=(2/3)n'^3`, exact `A(g)=2+1/n'`, weighted quotient `n'/(4n'+2)→1/4`, `κ=1/(4n'^2+2n')`, higher even Hermite constants `K_m`;
  - §C Wilson `V_2` exact multiplicities/formulas, `N_2/n'^6→1/64`, `D_2/n'^3→1/64`, graded `R_gr` table at `β_W=1/100`;
  - §D dyadic summability arithmetic: `D_coh≤n'^4A` ⇒ `R_coh≤Cn'^3` gives `κ≤C/n'=C/(2n_{j-1})`; sample product bound;
  - §E quantifier/consumer checklist.
- `logs/checks.log` - captured output of the above (all assertions pass).

**Limitations.** (i) `Fraction` computations are exact but apply to finite-mode Gaussian polynomials and abstract block families, not to 4D SU(2) Wilson. (ii) The `A(g)→1/4` quotient for the Wilson single-plaquette `V_2` channel uses the product-Haar asymptotic `A=||g||²+O(1/n')` (`QUOTE`/`PROOF SKETCH`; not needed for the exponent claims). (iii) The 2D Z2 gauge numbers are `QUOTE` from `LOWDIM_SCALING`/report tables, not re-enumerated here. (iv) The no-go conclusions about logical implication are exact statements about block operators/weighted inequalities, not counterexamples to actual SU(2) Wilson `(H2)`; the weighted target's validity for actual Wilson remains `OPEN`.

**Bottom line.** Raw `R_coh≤C n'^2` is dead, but the naive weighted replacement is not a drop-in Schur/M2 criterion: it is the undressed norm `A^{-1/2}C^*CA^{-1/2}` and needs a uniform fibre gap to imply the dressed `κ` (Family S1), and it is strictly stronger than M2/Schur when `D_block` has large modes (Family S2). The exact Gaussian and Wilson `V_2` channels both satisfy weighted `n'^6 A` (constants `1/4` and `1/16`), so the weighted target survives those obstructions as a sufficient testbed inequality; the sharp sufficient diagonal replacement for the weaker dyadic/fixed-margin consumers is uniform `R_coh≤C n'^3` (`n'^7 A`), which implies `κ≤C/n'`. All-`g`, all-order, all-tower proofs of either target for actual SU(2) Wilson remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
