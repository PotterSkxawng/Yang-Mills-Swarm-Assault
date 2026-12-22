# BL_SERIES - Exact SU(2) character/linked-cluster series beyond `β¹⁴`, and exact BL trial series under the v7 cube convention

**Work dir (all writes):** `[internal archive]`
**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Exact coarse linked-cluster/character series extended from `β¹⁴` to `β¹⁶` - `PROVED` (exact Fractions, odd spins included).**
   For the straight-path `b=2` map on an 8⁴ fine torus (no wrapping through area 16), enumerating all connected-to-boundary supports (including attached closed 3-cubes) and all fused SU(2) spin assignments of total cost `≤16` gives
   \[
   \mathbb E_{\mu'}[\chi_{1/2}(V_P)]
   =\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\,\beta^{10}}{1105920}
   -\frac{164737\,\beta^{12}}{849346560}
   +\frac{1542923\,\beta^{14}}{11890851840}
   \boxed{\,-\frac{10111943129\,\beta^{16}}{24965081255116800}\,}
   +O(\beta^{18}).
   \tag{0.1}
   \]
   New data: area-16 supports `16568` in `339` symmetry orbits, total all-half amplitude sum `137023/36864`; cost-16 higher-spin terms are a spin-1 cube type on area-10 supports (orbit-weighted sum `612010/531441` for `(t_1)^6(t_{1/2})^4`) and a spin-3/2 insertion on area-14 supports (`263/2304` for `t_{3/2}(t_{1/2})^{13}`). All coefficients through `β¹⁴` reproduce report exactly; all 433 orbit all-half amplitudes were independently re-evaluated by a second evaluator (0 mismatches). Tables `tables/series_full_16.csv`, `tables/series_amp_summary_16.csv`, `tables/series_16_terms.csv`, `tables/orbit_amps_16_py.csv`; logs `logs/series_full_16.log`, `logs/kp_and_terms_16.log`, `logs/verify_series16.log`.

2. **Optimistic KP scale updated; rigorous majorant window unchanged - `NUMERICAL` roots / `PROVED` arithmetic.**
   With (0.1), the truncated single-plaquette KP condition `20e E_{c1}(β)=1` gives `β_W=1.206276` using the `β`-Taylor truncation (vs `1.206176` at order 14), and `β_W=1.210242` when the truncated `t_j` series is evaluated with exact Bessel `t_j(β)` (order-14 truncation without cost-16 terms gives `1.216786`). These are **not** rigorous tails. The fine-plaquette rooted-animal majorant `20e w_P(β)<1`, `w_P=e^β/(1+β²/8)-1`, is re-certified in exact rational arithmetic at `β=91/5000=0.0182` (`20 e_rat w_up = 0.996228 < 1`), giving the same rigorous convergence window as report; see §3.

3. **Exact BL trial series (v7 base-in-cube cube convention) through the first physical `n'^3` coefficient - `PROVED` formal Taylor coefficients.**
   v7 (`CORE_REDERIVATION` line 166: `V'_x` = links with **base point** in `x+[0,n')^4`; every fine link lies in `n'^4` cubes) is used throughout. For `F=χ_{1/2}(V_P)` on one coarse plaquette and `n'=2n≥4`,
   \[
   \langle F,SF\rangle_{\mu^c}
   =\beta^2\!\left(\frac{23}{48}n'^2+\frac12 n'\right)
   +\beta^4\!\left(\frac{19}{432}n'^3+O(n'^2)\right)+O(\beta^6),
   \tag{0.2}
   \]
   with exact replica/cell enumeration (`Q2(n')=(23/48)n'^2+(1/2)n'`; the two-action `β⁴` coefficient of the leading `n'^3` term is `19/432`). Since `||F||²=1+O(β⁴)` and `⟨F,AF⟩=n'^2(n'^2+4n'+3)+O(β⁴ n'^4)`, this yields the exact trial lower bounds
   \[
   \boxed{\ C_\partial^{\rm trial}(n',\beta)
   =\beta^2\!\left(\frac{23}{48n'}+\frac{1}{2n'^2}\right)
   +\frac{19}{432}\beta^4+O(n'^{-1}\beta^4)+O(\beta^6), \qquad
   n'\varepsilon_X^{\rm trial}\xrightarrow[n'\to\infty]{}\frac{19}{432}\beta^4+O(\beta^6),\ }
   \tag{0.3}
   \]
   and finite-`n'` `p=2` coefficient `n'^2\varepsilon_X^{\rm trial}\to(23/48)\beta^2` (crossover `n'_*=(207/19)\beta^{-2}`). For the single coarse-link trial `F=χ_{1/2}(c_e)`, exact replica enumeration gives
   \[
   \langle F,SF\rangle_{\mu^c}=\frac38\,\beta^2 n'^2+O(\beta^4),\qquad
   \langle F,AF\rangle_{\mu^c}=n'^4+n'^3+O(\beta^4 n'^4),
   \tag{0.4}
   \]
   hence `ε_X ≥ (3/8)β²/n'^2+…` and `||S|| ≥ (3/8)β² n'^2+…`. All are **formal Taylor coefficients at fixed `n'`**; no uniform remainder is claimed.

4. **Cross-term/convention audit (changes two published coefficients) - `PROVED` exact replica checks.**
   - The squared conditional expectation is **not diagonal** in the fine action plaquette `p`: distinct `p` give overlapping exterior loops and nonzero inner products. Exact replica summation adds `+(1/6)n'^2 β^2` to the diagonal `(5/16)n'^2+(1/2)n'` coefficient of report, giving `23/48` in (0.2). report's `17/64 n'^2+1/2n'` also omits cross terms and assigns `1/64` instead of `1/16` to two-link corner patterns (two consecutive shared links contract through a single Haar product, amplitude `1/2`, norm² `1/16`).
   - report's `β²` values `(5/6 n'^2+2n')` (plaquette) and `(3/4)n'^2` (link) were computed with the alternative both-endpoints cube convention (`n'^3(n'-1)` cubes per link); in v7's base-point convention they become (0.2)/(0.4) (`(23/48)n'^2+(1/2)n'` and `3/8 n'^2`). The earlier `2n'^3` cut counts happen to agree in both conventions, but `T(x)` membership does not.

5. **Does `(BL)` hold with `C_∂~O(1)` and extend to larger `β`?** The exact leading trial coefficient is `C_∂^{trial}=19β⁴/432+O(β⁶)≈0.044β⁴` (asymptotically; plus positive `β²/n'` finite-size term), which is `O(1)` at `β=O(1)` and gives no `n'`-growth signal; (0.3) is compatible with `C_∂=O(1)` at moderate `β` and shows the first asymptotic `p=1` term is of order `β⁴`, not `β²`. However no all-order/higher-`β` control of the series or of the full operator is obtained; `(BL)` for actual SU(2) Wilson at any `β>0` remains `OPEN`, and no unconditional H2 window is claimed. The exact new series reaches `β¹⁶` for the coarse activity and `β⁴` (first `n'^3` term) for BL trials; **no exact BL operator series beyond `β⁴` was completed here** (`OPEN`).

---

## 1. Exact coarse activity through `β¹⁶` - `PROVED`

### 1.1 Support enumeration at area 16

The boundary-support DFS (`src/enum_supports.c`) enumerates fine-plaquette chains with mod-2 boundary equal to the 8-link coarse plaquette loop on `(Z/8Z)^4`, then closes under symmetric difference with closed 3-cubes sharing a link (`src/cube_closure.c`, area ≤16, link-connectivity to the target). Counts:
```
area     4    8   10    12     14      16
supports 1   16   96   308   3424   16568
orbits   1    1    4    12     76     339      (64-symmetry group)
```
The area-14 closure reproduces report's full counts `3845` exactly (`{4:1,8:16,10:96,12:308,14:3424}`). No wrapping: consistent with report's `(Z/8Z)^4` check that the smallest wrapping closed surface has area ≥16 (a boundary support at area 16 cannot contain such a closed component).

### 1.2 All-half amplitudes and spin pruning at cost 16

All 433 orbit representatives (area ≤16) were evaluated by exact `S^3` spin-network integration (`src/eval_area_orbits_py.py`), and independently re-evaluated by `eval_fundamental_loops` with 0 mismatches (`logs/verify_series16.log`). Area-16 amplitude distribution (exact `Fraction`s):
| area | supports | amplitude distribution | sum |
|---:|---:|---|---:|
| 4 | 1 | `1/8` ×1 | `1/8` |
| 8 | 16 | `1/128` ×16 | `1/8` |
| 10 | 96 | `1/512` ×16, `1/128` ×80 | `21/32` |
| 12 | 308 | `1/2048` ×300, `5/6144` ×8 | `235/1536` |
| 14 | 3424 | `1/8192` ×800, `1/2048` ×2336, `11/18432` ×264, `43/27648` ×24 | `1651/1152` |
| **16** | **16568** | `1/32768` ×6424, `5/98304` ×736, `1/8192` ×2624, `11/73728` ×320, `43/221184` ×192, `1/2048` ×5840, `29/55296` ×432 | **`137023/36864`** |

Fusion pruning (`Σ twoj` even and polygon inequality at every link including boundary spin `1`) leaves only all-half assignments at area 16, and at cost 16 exactly two higher-spin families:
- area 10, six spin-1 plaquettes + four half-integer plaquettes: orbit-weighted amplitude sum `612010/531441`;
- area 14, one spin-3/2 + thirteen half-integer plaquettes: orbit-weighted amplitude sum `263/2304`.
`src/spin_eval2.c` (fixed-sign, dynamic-matching exact SU(2) evaluator) reproduced the Python `spinint_exact` values on all-half orbits and on random higher-spin test jobs; Python `eval_loops_spins` was too slow for the spin-1 cube term, so that single higher-spin amplitude rests on `spin_eval2` plus the random cross-checks. Expanding `t_{1/2}` and `t_j` through `β¹⁶` gives (0.1). Serialized term table: `tables/series_16_terms.csv`.

### 1.3 Result and checks

\[
\boxed{\ E_{c1}(\beta)\big|_{\beta^{16}}=-\frac{10111943129}{24965081255116800}\approx-4.0504347\times10^{-7}\ }
\]
Checks: coefficients `β⁴…β¹⁴` equal report `tables/series_full_14.csv` exactly; support counts and amplitude distribution at area ≤14 equal report; 433/433 orbit all-half amplitudes match an independent evaluator; 8/8 random higher-spin networks match `spinint_exact`. Limit: the spin-1 cube amplitude was not independently recomputed by the slower Python evaluator (`NUMERICAL` cross-check only); all are exact Fractions otherwise.

---

## 2. Exact BL trial series and geometry - `PROVED` (formal Taylor coefficients)

### 2.1 Setup and cube convention

For a coarse function `F∈L²(μ^c)`, `S=Σ_x D_x`, `A=Σ_x(I-P_{T(x)})`:
\[
\langle F,SF\rangle_{\mu^c}=\sum_x\|P'_x(g_x\circ c)\|²_{\mu'},\qquad
\langle F,AF\rangle_{\mu^c}=\sum_x\|g_x\|²_{\mu^c},\quad g_x=F-P_TF.
\]
We use the v7 base-in-cube convention (`CORE_REDERIVATION` line 166): `V'_x` is the set of fine links with base point in `x+[0,n')^4`; each fine link lies in `n'^4` cubes. The coarse plaquette loop `V_P` has 8 fine links on the boundary of the 2×2 block.

### 2.2 `β²` coefficient: exact cell/replica enumeration

For `F=χ_{1/2}(V_P)`, expand the normalized Wilson weight `w_p=1+(β/2)χ_{1/2}(U_p)+O(β²)` and the conditional expectation around product Haar. At order `β`, `N_1(E)=Π_E(F W_1)` is nonzero only if the cube's inside loop-link set is contained in one fine plaquette `p` and `p`'s remaining links are outside; each admissible `(x,p)` contributes `(1/2)χ_{1/2}(V_P△p)` (amplitude `1/2` from the Haar contraction; two consecutive shared links also contract through one Haar variable with amplitude `1/2`, not `1/4`). Distinct `p` loops are **not orthogonal**; we summed all cross terms exactly by the replica link integral (exterior links shared, interior links split per replica; `eval_fund_multi`, pure `Fraction`).
Decomposing cube starts `x` into cells on which the inside/outside status of all links in the 44 candidate plaquettes is constant, for `n'=4,5,6,7,8`:
```
n'       4        5        6        7        8
Q2     29/3    695/48     81/4    1295/48   104/3
```
exact interpolation (degree 2) gives
\[
Q_2(n')=\sum_x\|N_1(x)\|²=\boxed{\frac{23}{48}n'^2+\frac12 n'}\qquad(n'\ge4).
\tag{2.1}
\]
The diagonal-only part is `(5/16)n'^2+(1/2)n'`; cross terms add `(1/6)n'^2`. For the single coarse-link trial `F=χ_{1/2}(c_e)` (two collinear fine links), the same enumeration gives
\[
Q_2^{\rm link}(n')=\frac38 n'^2\qquad(n'\ge4).
\tag{2.2}
\]
Because the coarse law has no gauge-invariant `O(β²)` term, `||F||²=1+O(β⁴)` and `⟨F,AF⟩=D_0(n')+O(β⁴)` with `D_0=n'^2(n'^2+4n'+3)`; replacing `F` by `g_x=F-P_TF` differs only at `O(β⁴)` and does not affect the `β²` coefficient of `⟨F,SF⟩`. Hence `⟨F,SF⟩=β² Q_2(n')+O(β⁴)`.

### 2.3 `β⁴` leading `n'^3` coefficient

At order `β⁴`, `N_2` receives `(1/8)χ_1(p)` single-plaquette spin-1 and `(1/4)χ_{1/2}(p)χ_{1/2}(q)` pair terms; the `β⁴` numerator is `||N_2||²` (for the `n'^3` patterns `N_1=0`; denominator/exterior-weight/`P_TF` corrections contribute only `O(n'^2)` or higher in `β`). Exact cell enumeration over all cube starts and all candidate plaquettes/terms, with exact replica norms, gives
\[
Q_4(n')=\sum_x\|N_2(x)\|²
=\boxed{\frac{19}{432}n'^3+\frac{40471}{10368}n'^2+\frac{5155}{1152}n'+\frac{13}{64}}\quad(n'\ge4).
\tag{2.3}
\]
The `n'^3` coefficient is `19/432`, independently confirming report's value; the `n'^2,n'` coefficients of (2.3) are the **bare** `||N_2||²` sum and are not claimed as the full physical `β⁴` coefficients of `⟨F,SF⟩` (those also receive `N_1 N_3`, exterior-weight, `B(E)` normalization, and coarse-weight contributions at `O(n'^2)`). The `n'^3` coefficient is unaffected by all such `O(n'^2)` or lower corrections.
Cell data for `Q_2,Q_2^{link},Q_4` at `n'=4…8`: `tables/bl_trial_exact.csv`, `logs/bl_trial_exact.log`.

### 2.4 Resulting trial bounds

With `D_0(n')=n'^2(n'^2+4n'+3)`:
\[
C_\partial^{\rm trial}(n',\beta)
:=\frac{\langle F,SF\rangle}{n'^3\|F\|²}
=\beta^2\!\left(\frac{23}{48n'}+\frac{1}{2n'^2}\right)
+\beta^4\!\left(\frac{19}{432}+O(n'^{-1})\right)
+O(\beta^6\ldots),
\]
\[
\varepsilon_X^{\rm trial}(n',\beta)
:=\frac{\langle F,SF\rangle}{\langle F,AF\rangle}
=\frac{\beta^2\big(\frac{23}{48}n'^2+\frac12 n'\big)
+\beta^4\big(\frac{19}{432}n'^3+O(n'^2)\big)+\ldots}
{n'^2(n'^2+4n'+3)+O(\beta^4 n'^4)}.
\]
Thus `n'→∞` at fixed small `β`: `C_∂^{trial}→(19/432)β⁴+O(β⁶)` and `n'ε_X^{trial}→(19/432)β⁴+O(β⁶)` (asymptotic `p=1`), while at finite `n'` the `β²` term gives an effective `p=2` piece with `n'^2ε_X→(23/48)β²` and crossover `n'_*=(207/19)β^{-2}` (`≈10.895/β²`). For `β≤2/9`, `n'_*≥220.6`, so practical cube sizes are dominated by the finite-`n'` `β²` piece, while the formal large-`n'` exponent is `p=1`. All formulas are lower bounds from one trial `F`; no matching upper bound for the full operator is proved.

### 2.5 Cross-term and convention audit (details)

- **Two shared adjacent links contract with factor `1/2`.** For a corner fine plaquette `p` sharing two consecutive links `U,V` with the coarse loop, `∫_{U,V}χ(UV A)χ(UV B)dUdV=∫_Xχ(XA)χ(XB)dX=\frac12χ(AB)`; the amplitude is `1/2`, norm² `1/16`, not `1/4`/`1/64`. This corrects the two-link weight in `BL_ENUM` and the diagonal sums of report.
- **Cross terms.** `||Σ_p Π_E(Fχ_p)||²` includes `⟨χ(γ△p),χ(γ△q)⟩`; in the replica computation these contribute `+(1/6)n'^2` to the `β²` coefficient (diagonal `5/16 → 23/48`). Dropping them is not valid.
- **Convention.** v7's `V'_x` is base-point based (`n'^4` cubes per link; `CORE_REDERIVATION` line 166). The alternative both-endpoint convention used by some earlier BL notes gives different `β²` coefficients (`5/6 n'^2+2n'` plaquette; `3/4 n'^2` link in report), and is **not** the v7 convention. Cut counts `2n'^3` coincide, so this is easy to miss.

---

## 3. Rigorous majorant/window and `C_∂~O(1)` test

### 3.1 Rigorous animal majorant (`PROVED` arithmetic)

Normalized Wilson activity `ψ=c_0^{-1}w_β-1` satisfies `||ψ||∞≤w_P(β):=e^β/(1+β²/8)-1`. Fine plaquettes have link-sharing degree `D=20`; the rooted-animal majorant `Σ_{k≥1} e^k D^{k-1} w_P^k = e w_P/(1-20e w_P)` converges for `20e w_P(β)<1`. Using exact rational bounds `e^β` Taylor (degree 14 + geometric tail) and `e<27183/10000`, at `β=91/5000=0.0182` one finds `20 e w_P≤0.996228<1` (`logs/kp_and_terms_16.log`). This is the same rigorous convergence window as report and does not rest on the truncated series. Extending this window to larger `β` needs a sharper surface-count/amplitude majorant; not done here.

### 3.2 Optimistic KP numbers with the new `β¹⁶` term (`NUMERICAL`)

`E_{c1}` truncated at cost 16 gives:
```
β       0.2        0.4        0.5        0.8        1.0        1.2        1.4        1.6        1.8        2.0
E_c1   1.242e-5   1.951e-4   4.709e-4   3.009e-3   7.544e-3   1.761e-2   4.277e-2   1.135e-1   3.163e-1   8.642e-1
```
(using exact Bessel `t_j(β)` in the cost≤16 polynomial). Root of `20e E_{c1}^{(16)}(β)=1`: `1.210242` (Bessel-evaluated truncated) or `1.206276` (β-Taylor truncation; order-14 was `1.206176`). These are single-polymer optimistic scales, **not** rigorous convergence thresholds (cost≥18 terms omitted; Taylor series at `β≈1.2` unreliable).

### 3.3 `C_∂~O(1)` and larger `β`

Exact leading trial terms:
- `C_∂^{trial}=β²(23/(48n')+1/(2n'^2))+(19/432)β⁴+…`. At fixed `β` and `n'→∞` the leading term is `0.04398 β⁴`: `0.044` at `β=1`, `0.70` at `β=2`, i.e. still `O(1)` in the leading-order approximation; there is no `n'`-growth (`C_∂` tends to a constant). At finite `n'` the positive `β²/n'` term decreases with `n'`.
- The link trial gives `||S||≥(3/8)β²n'^2` (so `C_∂` lower bound vanishes as `1/n'`) and `ε_X≥(3/8)β²/n'^2`; it does not threaten `n'^3`.
- Therefore the exact low-order series is **consistent with `(BL)` with `C_∂(β)=O(1)` for `β=O(1)`**, and `C_∂` grows like `β⁴` asymptotically at small `β` (not `β²`). No exact higher-order (`β⁶+`) BL trial series, no resummed large-`β` bound, and no full-operator upper bound were obtained; rigorous statement remains: `(BL)` for actual SU(2) Wilson is `OPEN`, with exact leading data above and the fine-animal window `β≤0.0182`.

---

## 4. Status table and files

| Item | Result | Label |
|---|---|---|
| Coarse activity `E_{c1}` through `β¹⁶`; supports `1,16,96,308,3424,16568`; 339 new orbits | (0.1), `tables/series_full_16.csv` | `PROVED` exact Fractions (one higher-spin amplitude only C-cross-checked) |
| Area-16 all-half amplitudes / independent check | `137023/36864` sum; 433/433 evaluator match | `PROVED` |
| KP truncated root / values | `1.210242` Bessel, `1.206276` β-Taylor | `NUMERICAL` |
| Rigorous fine-animal window | `β≤91/5000=0.0182` | `PROVED` arithmetic |
| Exact BL `β²` trial numerator `F=χ_P` | `(23/48)n'^2+(1/2)n'` | `PROVED` formal (cells n'=4..8 + replica) |
| Exact BL `β²` trial `F=χ_{link}` | `(3/8)n'^2` | `PROVED` formal |
| Exact `β⁴` leading `n'^3` term `F=χ_P` | `19/432` (bare `||N_2||²` polynomial (2.3)) | `PROVED` formal |
| `C_∂^{trial}`, `n'ε_X^{trial}` asymptotics | `(19/432)β⁴+O(β⁶)`; crossover `n'_*=207/(19β²)` | `PROVED` formal lower bound |
| Full `⟨F,SF⟩` `β⁴` `n'^2` coefficient; BL series beyond `β⁴` | not completed | `OPEN` |
| Actual Wilson `(BL)` at any `β>0` | not proved; leading `C_∂` `O(1)` consistent | `OPEN` |
| Unconditional H2 window from this work | none beyond conditional forms in `H2_LINKED_CLUSTER` | `OPEN` |

**Files (all under `[internal archive]`, pure Python stdlib + C):**
- `src/enum_supports.c`, `src/cube_closure.c` - C support enumerator/closure; `src/full_14.txt`, `src/full_16.txt`, `src/cores_16.txt`.
- `src/bl_common.py`, `src/eval_area_orbits_py.py`, `src/eval_area_orbits.py` - 64-symmetry orbit decomposition and exact all-half amplitudes; `tables/orbit_amps_16_py.csv`.
- `src/spin_eval2.c`, `src/spinint_exact.py`, `src/spinint_exact_w29.py`, `src/series_full_16_c.py`, `src/kp_and_terms_16.py`, `src/verify_series16.py` - higher-spin exact evaluator, series to `β¹⁶`, KP/majorant checks, verification.
- `src/bl_beta4_cells.py`, `src/bl_link_beta2_cells.py`, `src/bl_trial_exact.py` - exact replica/cell computation of BL `β²`/`β⁴` trial coefficients; `tables/bl_trial_exact.csv`, `tables/bl_series_summary.csv`, `tables/series_16_terms.csv`, `tables/series_amp_summary_16.csv`, `tables/ec1_values_16.csv`.
- Logs: `logs/series_full_16.log`, `logs/eval_area_16_py.log`, `logs/kp_and_terms_16.log`, `logs/bl_trial_exact.log`, `logs/verify_series16.log`.

---

## 5. Bottom line

1. **Exact SU(2) linked-cluster series now reaches `β¹⁶`** with full support/orbit/amplitude data (`β¹⁶` coefficient `-10111943129/24965081255116800`), and the optimistic truncated KP root moves only slightly (`1.21024` Bessel-evaluated, `1.20628` β-Taylor); the rigorous animal-majorant window remains `β≤0.0182` (`PROVED` arithmetic).
2. **Exact BL trial series in the v7 cube convention:** `⟨χ_P,Sχ_P⟩=β²[(23/48)n'^2+(1/2)n']+β⁴[(19/432)n'^3+O(n'^2)]+…`; `⟨χ_link,Sχ_link⟩=(3/8)β²n'^2+…`. Cross terms and the two-consecutive-link contraction (`1/2`, not `1/4`) are essential and change earlier β² coefficients; report's numbers use a different cube convention.
3. **Test:** leading exact terms give `C_∂^{trial}→(19/432)β⁴=O(1)` for `β=O(1)` with no `n'`-blowup (plus positive `β²/n'` finite-size term), so `(BL)` with `C_∂~O(1)` is consistent and survives to somewhat larger `β` at leading order; exact BL series stops at the first `n'^3` coefficient `β⁴`, higher-order/large-`β` control is not supplied, and actual Wilson `(BL)` remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
