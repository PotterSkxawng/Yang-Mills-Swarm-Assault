# report - B2 Breach-Independent: Opening 22 (Seam/offset weighted Gram and boundary layers)

**Slot:** report (B2 Breach-Independent) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `ERRATUM`.

---

## 0. Verdict at a glance

1. **16 offset classes and exact seam counts - independently re-enumerated and `PROVED`.** Exhaustive 4D link-cube enumeration on legal tori (`n=2`: `L=4,5`; `n=3`: `L=4`; all 16 offsets; exact integer arithmetic in `src/geometry.py`, `logs/geometry.log`) confirms:
   \[
   |T_w(y)|=4n^4=\frac{n'^4}{4},\quad |C_w(y)|=4n^3=\frac{n'^3}{2},\quad |I_w(y)|=4n^3(n-1)=\frac{n'^3(n'-2)}{4},
   \]
   for every offset `w∈{0,1}^4` and every anchor `y∈Λ_L`, with per-path coverages `(n^4,n^3,n^3(n-1))`, seam fraction `2/n'`, and the exact active-face parity rule: `w_μ=0` ⇒ all `n^3` cut paths in direction μ have the first path link inside (`+` face); `w_μ=1` ⇒ all `n^3` have the second link inside (`−` face); the opposite face contributes zero. Orientation counts summed over all cubes of an offset are exactly `L^4 n^3` on the active face and `0` on the opposite face (`logs/geometry.log`).

2. **Exact overlap counts, two definitions reconciled, and an `ERRATUM` to report.** Per-offset cut-path overlap (same offset `w`, anchors `y,z∈Λ_L`):
   \[
   R_w(n)=(2n-1)^4-(2n-2)^4=(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15 ,
   \]
   verified for all 16 offsets and `n=2,3,4` (`65,369,1105`). **report eq. (1.4) prints the wrong polynomial `4n'^3-6n'^2+4n'-1`** (at `n'=4` this gives 175, not 65); its closed form `(n'-1)^4-(n'-2)^4` and all downstream numerical values are correct. All-offset active-cut overlap (unions over the 16 offsets, i.e. all fine cube starts cutting a fixed path at parity classes) is the distinct count
   \[
   W(n')=(2n'-1)^4-(2n'-4)^4=96n'^3-360n'^2+504n'-255,
   \]
   verified `W(4)=2145, W(6)=10545, W(8)=29889` by explicit set union, matching report. The two counts differ because they answer different questions (same-offset `R_w≈4n'^3` vs all-offset `W≈96n'^3`; `16 R_w` and `W` do not coincide). Full 16×16×3×3 nonempty-overlap shift tables and exact intersection sums were computed for `n=2,L=6` and `n=3,L=8` (`src/geometry.py`; `sum_z|C_0(0)∩C_0(z)|=4n^6`, exact).

3. **L-aspect legality and overlap thresholds settled (`PROVED`).** All per-path coverage counts hold on every legal torus with `L≥n` (used `L≥2n-1` for no-wrap difference intervals); the per-offset cut-overlap formula `R_w=(2n-1)^4-(2n-2)^4` holds mod `L` whenever `L≥2n-1` (checked at boundary `n=2,L=3` and standard `L=2n+4`); the all-offset formula `W(n')` requires `2L≥2n'-3`, i.e. `L≥n'-1=2n-1`, automatically satisfied on legal v7 tori `L≥n'+2=2n+2` and on the standard tower `L=2n+4`. On `L<2n-1` shifts wrap and the difference-set formulas overcount; the exact modular enumeration should then be used (`L^4` ceiling). Quantifier for the weighted Gram target: `||S_w||≤C∂ n'^3` with `C∂=C∂(β,L/n')`; an `L`-independent `C∂` is impossible in general (`L`-aspect weight `(L/n')^4` below).

4. **Independent second derivation of the exact Gaussian seam families (`PROVED` identities, exact rational replication).** Instead of path-by-path conditioning, I use the nested-projection identity `⟨F,D_xF⟩=||P'_x(F∘c)||²−||P_TF||²` and an exact 4-group exchangeable Gaussian covariance solve (`c_O,d_O,U^+_{C+},U^-_{C-}`), validated against dense `Fraction` matrices (3/3 exact matches). For every exchangeable fine model `(c,d)` with `Cov(c,c)=Cov(d,d)=a_dI+(a_d−a_o)(J−I)` and `Cov(c,d)=bJ`, the projection blocks are exact rational functions of `(M,o,|C^+|,|C^-|)`. This independently reproduces every reported exact finite value of report (`s=0,1,2` and `s=0,10` values at `n=2,4,8,12`: e.g. `Ray(0,2)=21.4273985`, `Ray(1,8)=1432.204867`, matching report's table) and the report family (`Ray/n'^4/16=4.0007e-3` at `n'=8`, approaching `15/45632=3.287167e-4`). No discrepancy was found in either family's numerical claims.

5. **New exact quantifiers for the report asymmetric-fibre family (`PROVED` asymptotics + `NUMERICAL` finite convergence).** For the family `A=1/2 I+1/M J`, `B=−s/(2M)J` on the standard torus `L=2n+4`:
   - The `s=0` value converges as `Ray(0,n)/n'^3 → 192/529 = 0.36294896…` (proved by asymptotic expansion; exact rational finite values approach it from below: `0.34454` at `n=8`, `0.35101` at `n=16`, `0.35601` at `n=32`, `0.35919` at `n=64`).
   - For every fixed `s>0`, `Ray(s,n)/n'^3 ~ (20/12167) s² n → ∞` (reproducing report's fixed-`s` counterexample).
   - **Uniform quantifier across `s`:** the `O(n'^3)` bound fails uniformly for fixed `s>0`, holds uniformly for `s=o(n^{-1/2})`, and at the critical window `s=t/√n` has the exact finite limit
     \[
     \lim_{n\to\infty}\frac{\mathrm{Ray}(t/\sqrt n,n)}{n'^3}=\frac{4416+20t^2}{12167}
     \qquad\left(\frac{192}{529}=\frac{4416}{12167}\right).
     \]
     Exact Fraction evaluations for `t=2`: `0.354872` (`n=16`), `0.364904` (`n=64`), `0.368293` (`n=256`), increasing to `4496/12167=0.369524`; error decays like `O(1/n)`. Hence report's "for every fixed `s∈(0,2]`" is sharp: one cannot replace it by a uniform-in-`s` constant; the transition occurs in the window `s≍n^{-1/2}`.

6. **Boundary-only `O(n'^4)` counterexample and L-aspect theorem for the product-Gaussian class (`PROVED`).** Extending report/158/162 to general fibre-noise variance `σ²>0`: let coarse links `c_e` be iid `N(0,1)`, independent fibre `d_e` iid `N(0,σ²)`, and fine halves `X_e^0=c_e+d_e`, `X_e^1=c_e−d_e`. Put `r=(1+σ²)^{-1}∈(0,1]`. Then:
   - (Exact full-chaos diagonalization, `PROVED`.) Every product Hermite monomial `∏He_{k_e}(c_e)` is an exact eigenvector of every `D_x` and `S_w`, with
     \[
     \|S_w\|=\max_{\varnothing\ne A\subseteq E}\sum_{y\in\Lambda_L:\ A\cap I_w(y)=\varnothing,\ A\cap C_w(y)\ne\varnothing} r^{|A\cap C_w(y)|},
     \qquad
     \|S\|=\sum_{w\in\{0,1\}^4}\|S_w\|
     \]
     (maximizer has `k_e=1`). This verifies and generalizes the `r_k=2^{-k}` (σ²=1) diagonalization of report/158; exact one-link Hermite moment checks pass for `σ²=1,2,1/4,0`, `k=1..4`.
   - (Exact boundary support `(Loc)`, `PROVED`.) `D_x=Q_xD_xQ_x` with `Q_x=P_{O∪C(x)}−P_O`, the cut-path boundary space; the fine Gaussian law is product across paths, strictly positive definite, reflection-positive and translation-covariant with covariance spectrum `{2,2σ²}` uniformly bounded above (and below for any fixed `σ²∈(0,1]`).
   - (Isoperimetric upper bound, `PROVED`.) For every `A`, the qualifying anchors lie on the vertex boundary of `U_A=∪_{e∈A}I_w(e)`; every axis-line intersection of `U_A` is a union of intervals of length `≥n−1`, giving, for `L≥2n−2`,
     \[
     \|S_w\|\le \frac{8\,r\,L^4}{n-1},\qquad
     \|S\|\le \frac{128\,r\,L^4}{n-1}.
     \]
   - (Packing lower bound, `PROVED`.) With `k=⌊L/n⌋` and a spacing-`n` grid of `k^4` parallel links of one orientation,
     \[
     \|S_w\|\ge k^4n^3r,\qquad \|S\|\ge16k^4n^3r .
     \]
   - (Sharp L-aspect phase, `PROVED`.) On bounded aspect `L=Λ n'`: `Θ_r(Λ^4 n'^3)` (precisely `2r k^4 n'^3 ≤||S||≤128r Λ^4 n'^4/(n-1)`; at fixed aspect the target exponent holds). On the standard minimal torus `L=2n+4`: `16r(1+o(1)) ≤||S||/n'^3≤O_r(1)`, i.e. `Θ_r(n'^3)`. On the growing-aspect sequence `L=n k` with `k=⌈(n/r)^{1/4}⌉` (`L≍r^{-1/4}n'^{5/4}`):
     \[
     n'^4\le\|S\|\le 20\,n'^4\quad\text{for }n'\ge 256
     \]
     (and in fact `≤(8+o(1))n'^4`), so the **boundary-only product-Gaussian family is `Θ_r(n'^4)`**. This is a `COUNTEREXAMPLE` to any `L`-independent weighted `O(n'^3)` bound that assumes only exact `(Loc)` boundary support, translation covariance, reflection positivity, uniform elliptic covariance, and the exact 16-offset seam counts; it is **not** a counterexample to actual 4D SU(2) Wilson (the product Gaussian is not Wilson, and on bounded aspect the boundary-only class remains `O(Λ⁴ n'^3)`).
   - **Contrast with report/157.** Those nonlocal Gaussian families violate `O(n'^3)` already on the fixed-aspect standard torus `L=2n+4`, but their `D_x` does **not** satisfy `(Loc)` (the exterior fibre `d_O` is correlated with bulk coarse variables `c_T` through a global cross-mode); report's covariance spectrum is bounded above but its cross-covariance `Cov(c,d)=−(s/2M)J` is nonlocal. The present family shows that exact `(Loc)` plus uniformly elliptic local covariance *does* give the bounded-aspect `O(n'^3)` theorem with explicit constant, while `L`-uniformity still fails with exact aspect weight `(L/n')^4`; diluting to a boundary-only `Θ(n'^4)` counterexample requires aspect `L≍n'^{5/4}`.

7. **Actual 4D SU(2) Wilson status: `OPEN`; no breakthrough claim is made.** Nothing here proves or refutes actual Wilson weighted cross-seam `O(n'^3)` on bounded-aspect tori at any `β_W>0`, or Wilson `(BL)`/`(X_avg)`/H2. At `β_W=0`, `D_x=0`. What is new is exact boundary-only/L-aspect geometry and Gaussian-class theorems; the remaining Wilson input is a genuine finite-range strong-coupling cross-seam Gram/decay estimate (as in `SEAM_TERMS` §5.2, an earlier working report, an earlier working report) not implied by `(Loc)`/geometry/RP/bounded covariance. External survey an earlier working report found no verified external input closing it either; external credits remain as listed in §7.

---

## 1. Exact 16-offset seam geometry (`PROVED`; `src/geometry.py`, `logs/geometry.log`)

### 1.1 Definitions (matching earlier working reports)

Fine torus `Λ_{2L}=(Z/2LZ)^4`, coarse `Λ_L`; straight-path `b=2` map `c_{y,μ}=U_{2y,μ}U_{2y+\hat μ,μ}`, path links at bases `p0=2z` and `p1=2z+\hat μ` for coarse link `e=(z,μ)`. Cube `V'_x` is the set of fine links with both endpoints in `{x,…,x+n'-1}^4`, `n'=2n`. `T(x)` = paths meeting `V'_x`, `C(x)` = cut paths (one link inside), `I(x)=T\C`; offsets `x=2y−w`, `w∈{0,1}^4` (unique bijection `Λ_L×{0,1}^4→Λ_{2L}`).

### 1.2 Exact counts and parity

For a path `(z,μ)`, a fine link at base `p` in direction μ is inside `V'_x` iff `p_μ∈[x_μ,x_μ+n'-2]` and `p_ν∈[x_ν,x_ν+n'-1]` for ν≠μ. Since `n'=2n`:
- transverse coordinates: exactly `n` admissible `2z_ν` per axis, giving `n^3`;
- longitudinal: if `x_μ` is even (`w_μ=0`), `p0=2z_μ` has `n` values and `p1=2z_μ+1` has `n−1`; hence `C_μ` consists of the one top slice of `z_μ` (`n^3` paths, `p0` in, `p1` out); if `x_μ` is odd (`w_μ=1`), roles swap (one bottom slice `n^3`, `p1` in, `p0` out).

Therefore per direction: `|T_μ|=n^4`, `|C_μ|=n^3`, `|I_μ|=n^3(n−1)`; summing 4 directions gives `|T|=4n^4=n'^4/4`, `|C|=4n^3=n'^3/2`, `|I|=4n^3(n−1)`. Per path and offset: `T=n^4`, `C=n^3`, `I=n^3(n−1)`. All are proved analytically above and confirmed by exhaustive enumeration (`n=2, L=4,5`; `n=3,L=4`; all 16 offsets; `logs/geometry.log` lines 1-7), including the orientation signature:
`w_μ=0 ⇒ plus-face count = L^4 n^3, minus = 0`; `w_μ=1 ⇒ minus-face count = L^4 n^3, plus = 0`.

### 1.3 Overlap counts

**Per-offset cut overlap.** Fix offset `w`, anchor `y=0`, path direction μ. `C_w(0)` and `C_w(z)` share a μ-path iff `z_μ=0` and `|z_ν|≤n−1` for ν≠μ (no wrap when `L≥2n−1`). By inclusion-exclusion over μ=0..3, the number of shifts `z∈Λ_L` with nonempty overlap is
\[
\sum_{k=1}^4(-1)^{k+1}\binom4k(2n-1)^{4-k}=(2n-1)^4-(2n-2)^4.
\]
Expanded in `n'=2n`: `4n'^3−18n'^2+28n'−15` (values `65,369,1105` at `n'=4,6,8`; exact check all 16 offsets `n=2,3,4`). `ERRATUM`: report eq. (1.4) prints `4n'^3−6n'^2+4n'−1`; that polynomial is wrong (gives 175 at `n'=4`). The correct expansion is `4n'^3−18n'^2+28n'−15` (equivalently `(2n−1)^4−(2n−2)^4` in `n`, verified in `logs/checks.log` C1).

**All-offset cut overlap.** A fixed coarse path `(z=0,μ=0)` is cut by cube starts `D_{e0}={−(n'−2),1}×{−(n'−1),…,0}^3` (`|D|=2n'^3`); two cubes (of any offset) share a cut path iff their fine-start difference lies in `∪_{μ=0}^3 R_μ(D−D)`. Explicit union size is `(2n'−1)^4−(2n'−4)^4=96n'^3−360n'^2+504n'−255`, checked `n'=4,6,8` (`2145,10545,29889`; `src/geometry.py`, log lines 32-37). This reproduces report. Relation: per-offset `R_w` applies inside one parity class; `W` includes cross-offset pairs and is larger by a factor ≈24 asymptotically.

**Full overlap table (exact, `n=2,L=6` and `n=3,L=8`).** `src/geometry.py` computes nonempty-overlap shifts for all `16×16` offset pairs and `A,B∈{T,C,I}`, plus total intersection sums. Summary (`diag` = same offset `w=w'`; `min/max` over all 256 pairs):

| `n` | `T-T` diag | `C-C` diag | `I-I` diag | `C-I` diag | `T-I` diag | `C-C` distinct values (min,max) | `T-T` distinct values (min,max) |
|---:|---:|---:|---:|---:|---:|---|---|
| 2 (`L=6`) | 81 | 65 | 65 | 65 | 80 | 4 (`65,108`) | 5 (`81,188`) |
| 3 (`L=8`) | 625 | 369 | 609 | 544 | 624 | 4 (`369,500`) | 5 (`625,1124`) |

Exact total overlap sum `Σ_z |C_0(0)∩C_0(z)|=4n^6` (`256` at `n=2`, `2916` at `n=3`), matching `|C|·n^3`. The `I-I`/`C-I`/`T-I` values show pairwise offset geometry is not determined by sizes alone; full table is in `tables/overlap_summary.txt` (generated by `src/geometry.py` output).

### 1.4 Legality, wrap, and L-quantifier thresholds

- Counts `(n^4,n^3,n^3(n−1))` use interval wraparound only when `L<n`; legal v7 tori `L≥n'+2=2n+2` satisfy `L>n` for all `n≥1`.
- The non-wrapped per-offset overlap formula holds iff `L≥2n−1`; at `n=2,L=3` the modular count still equals 65 because `2n−1=3`; below it differences collide mod `L`. The all-offset `W(n')` formula holds for `2L≥2n'−3`, i.e. `L≥n'−1=2n−1`; legal tori satisfy it. On short tori use modular enumeration; no formula is asserted there.
- Consumer quantifier: `(BL)` is `||S||≤C∂n'^3`; since `S=Σ_w S_w≥0`, equivalent to `||S_w||≤C∂n'^3` for all 16 offsets up to factor 16. `C∂` can depend on aspect `Λ=L/n'`; it cannot be `L`-independent in the Gaussian boundary-only class or in actual Wilson at small β for the stronger `(BC_K)` route (`BL_BCK`), while bounded-aspect `Λ` is the honest uniform regime.

---

## 2. Unified Gaussian block-projection formula (`PROVED`; `src/families.py`, `logs/families.log`)

### 2.1 Exact identity

For any fine law `μ'`, coarse map `c`, `Q=UU^*`, `P'_x` fine exterior, `P_T` coarse exterior, and coarse `F`:
\[
\langle F,D_xF\rangle_{\mu^c}
=\langle (I-P_T)F,\,(M_x-P_T)(I-P_T)F\rangle
=\|P'_x((I-P_T)F\circ c)\|^2_{\mu'}
=\|P'_xF\|^2-\|P_TF\|^2,
\]
because `σ(c_{E\T})⊂F'_x` and `P_TF` is measurable w.r.t. fine exterior. This avoids the `(c,d)` half-link bookkeeping and is the alternative second method used here.

For an exchangeable centred Gaussian with `Cov(c_e,c_f)=a_d` if `e=f` else `a_o`, `Cov(d_e,d_f)` same, `Cov(c_e,d_f)=b` for all `e,f`, fine halves `U^±=c±d`, cube groups `O` (`o`), `C^+` (`c_p`), `C^-` (`c_m`; observed half sign), `I` (`i`), and `F=Σ_E c_e`:
- `Cov(F,c_f)=Δ_A=M a_o+(a_d−a_o)`, `Cov(F,d_f)=Δ_B=Mb`;
- `||P_TF||²=oΔ_A²/[a_d+(o−1)a_o]`;
- `||P'_xF||²` is the explained variance of `F` by the four observation groups `c_O,d_O,U^+_{C^+},U^-_{C^-}`, obtained by solving the `4×4` (or fewer nonzero groups) linear system `Cov(s_i,s_j)a_j=Cov(s_i,F)` with `s_i` group sums. Exact rational formula `E_w=||P'_xF||²−||P_TF||²`; total Rayleigh `Ray=L^4Σ_wE_w/Var(F)`, `Var(F)=M a_d+M(M−1)a_o`.

### 2.2 Dense validation and family replication

- `src/families.py` §M2a validates the 4-group formula against dense `(2M)×(2M)` `Fraction` covariance/projection solves for three synthetic models: all exact matches (`logs/checks.log` C2).
- **report family:** `a_d=1/2+1/M, a_o=1/M, b=−s/(2M)`; exact finite values for `s=0,1,2,1/10,−1` at `n=2,4,8,12` match every reported table value to the printed precision (e.g. `s=0,n=2: 21.4273985`; `s=1,n=8: 1432.204867`; `s=2,n=12: 5744.823027`). Symmetry `Ray(−s,n)=Ray(s,n)` verified (`s=±1` identical).
- **report family:** `a_d=1+1/M, a_o=1/M, b=1/M`; independent exact finite computations give per-offset `Ray/(16 n'^4)` values `7.85e−3, 4.0007e−3, 2.1199e−3, 1.2070e−3, 7.623e−4, 4.359e−4` at `n'=4,8,16,32,64,256` (the average over `k=0..4` lies between report's `k_+` values; at `n'=32,64,256` matches their `k_+=2` column `4.001175e−3, 7.623464e−4, 4.359172e−4`), converging to `15/45632=3.287167e−4`. This independently confirms the `15/45632` limit.

### 2.3 New exact asymptotics and `s`-quantifier for report

Let `Ray(s,n)` be the exact rational total-scale Rayleigh from §2.1 on `L=2n+4`. `src/asymptotics2.py` and `src/window_check.py` compute exact `Fraction` values and extrapolations.

- **`s=0` limit `PROVED`.** At `s=0`, `B=0`; coarse and fibre decouple with `A=1/2 I+1/M J`. The leading `O(n^3)` coefficient of `Ray(0,n)` expands to `1536/529 n^3`, hence `Ray(0,n)/n'^3→(1536/529)/8=192/529=0.362948961…`. Exact values approach from below: `0.344541865 (n=8), 0.351009616 (16), 0.356012081 (32), 0.359187073 (64)`; Richardson extrapolation of the exact fractions is `0.36294…`.
- **Fixed `s≠0` `PROVED` (report).** `Ray(s,n)=(2B(s)/3)n^4+O_s(n^3)`, `B(s)=960s^2/[23(2116−225s^2)]`, so `Ray(s,n)/n'^3=(20/12167)s^2 n+O_s(1)→∞`. Exact values confirm (`s=1`: `0.3395,0.3497,0.3679,0.4002,0.4777` at `n=4,8,16,32,64` extrapolating linearly).
- **Critical window `s=t/√n` (`PROVED` limit; table `NUMERICAL` exact-Fraction).** Expanding the exact rational `Ray(s,n)` for small `s`: `Ray(s,n)=Ray(0,n)+s^2R_2(n)+O(s^4n^4)` with `R_2(n)=160/12167 n^4+O(n^3)`. With `s=t/√n`, `s^2R_2= (160/12167)t^2 n^3+O(t^2n^2)` and `Ray(0,n)= (1536/529)n^3+O(n^2)`, giving
  \[
  \lim_{n\to\infty}\frac{\mathrm{Ray}(t/\sqrt n,n)}{n'^3}
  =\frac{1}{8}\left(\frac{1536}{529}+\frac{160}{12167}t^2\right)
  =\frac{4416+20t^2}{12167}.
  \]
  Exact fractions at `t=2`: `n=16 (s=1/2): 0.354872`; `n=64 (s=1/4): 0.364904`; `n=256 (s=1/8): 0.368293`; predicted `4496/12167=0.369524`. Consequences: the counterexample is non-uniform in `s`; any claimed uniform-in-`s` `O(n'^3)` is false for fixed `s>0`, while `s=O(n^{-1/2})` transitions sharply at `t`.

---

## 3. Product-Gaussian general-noise theorem and boundary-only `Θ(n'^4)` family (`PROVED`; `src/product_gaussian.py`, `logs/product_gaussian.log`)

### 3.1 Model and exact full-chaos diagonalization

Let `M=4L^4` coarse paths (`n'=2n`), `c_e` iid `N(0,1)`, `d_e` iid `N(0,σ²)` independent, fine halves `X_e^0=c_e+d_e`, `X_e^1=c_e−d_e` (so `c=(X^0+X^1)/2`, `d=(X^0−X^1)/2`); `σ²>0`, `r=(1+σ²)^{-1}∈(0,1)`.

- Fine covariance per path has eigenvalues `2` and `2σ²`; product across paths. It is strictly positive definite, all entries nonnegative for `σ²≤1`, reflection-positive under a fixed-point-free torus reflection (product blocks independent across distinct paths; cross-block covariance zero/PSD), and invariant under coarse translations. Covariance operator norm `=2` uniformly in `n` (and `λ_min=2σ²>0` fixed).
- **One-link Hermite identity (`PROVED`; exact `Fraction` check `k=1..4`, `σ²=1,2,1/4,0`).** With `Y=c+z`, `z~N(0,σ²)`, `He_k` probabilists' Hermite, `E[He_k(c)\mid Y]` is the orthogonal projection of `He_k(c)` onto `σ(Y)` and
  \[
  \frac{\|E[He_k(c)\mid Y]\|^2}{\|He_k(c)\|^2}=\Big(\frac1{1+\sigma^2}\Big)^k=r^k.
  \]
  Averaging over `z` given `c` (`U^*`) scales the coarse monomial `He_k(c)` by `r^k`, since `E_z[E[He_k(c)\mid c+z]\mid c]=r^kHe_k(c)` (verified directly for `k=1,2`: `r_k=(1+σ²)^{-k}`).
- **Exact diagonalization (`PROVED`).** For a product Hermite monomial `F_{A,k}=∏_{e∈A}He_{k_e}(c_e)` (`A≠∅`, `k_e≥1`):
  - factors in `O` are observed exactly → identity;
  - any `e∈I∩A` gives zero conditional projection and zero `P_T` → eigenvalue `0`;
  - if `A∩T≠∅`, `P_TF=0`; if `A∩I=∅` and `A∩C(y)≠∅`, `M_xF=(∏_{e∈A∩C(y)}r^{k_e})F` up to factors outside `T` (which factor out identically), so `D_yF=(∏_{e∈A∩C(y)}r^{k_e})F`;
  - if `A⊆O`, `M_xF=P_TF=F` → eigenvalue `0`.
  Hence exactly
  \[
  \lambda_{w}(A,k)=\sum_{y\in\Lambda_L:\ A\cap I_w(y)=\varnothing,\ A\cap C_w(y)\ne\varnothing}\ \prod_{e\in A\cap C_w(y)}r^{k_e},
  \]
  and `||S_w||=max_{A,k}λ_w(A,k)`. Since `0<r≤1`, `r^{k}≤r` with equality at `k=1`, so the supremum is attained with `k_e=1` (`λ_w(A)=Σ_y r^{|A∩C_w(y)|}1_{A∩I_w(y)=∅,A∩C_w(y)≠∅}`). For `σ²=1` (`r=1/2`) this recovers report/158's `2^{-|A∩C(y)|}` exactly; for `σ²>0` it is new.

### 3.2 Boundary support `(Loc)`

Fine exterior `F'_x` is generated by `(c_O, {Y_e=c_e±z_e}_{e∈C})` (`±` sign selected by active face; noise iid N(0,σ²)). `P'_x(F∘c)` is a function of `(c_O,Y_C)`. Since `d` is independent of `c` and `Y_e=c_e+z_e`, `U^*` averaging over `z` makes `M_x=U^*P'_xU` measurable w.r.t. `σ(c_{O∪C(x)})` and identity on `c_O`; hence `M_x=P_{O∪C}M_xP_{O∪C}` and
\[
D_x=(I-P_T)M_x(I-P_T)=Q_xD_xQ_x,\qquad Q_x:=P_{c_{O∪C(x)}}-P_{c_O}.
\]
Thus exact boundary-layer locality `(Loc)` holds with boundary set `B(x)=C(x)` of size `|C|=4n^3=n'^3/2` (cut paths only; no one-interior-layer collar). This is the exact condition report/`BL_BCK` showed can fail for general finite-range Gibbs (their counterexamples); here it holds exactly yet doesn't rescue an `L`-independent `O(n'^3)`.

### 3.3 Upper bound by discrete isoperimetry (`PROVED`)

Fix offset `w` and nonempty `A⊆E`. Define the interior-anchor set of `e`: `I_w(e)={y∈Λ_L:e∈I_w(y)}`; it is a box with `n` values in the three transverse coordinates and `n−1` in the path's longitudinal coordinate (`|I_w(e)|=n^3(n−1)`). Put `U_A=∪_{e∈A}I_w(e)`.

If `y` contributes (`A∩I_w(y)=∅`, `A∩C_w(y)≠∅`), pick `e∈A∩C_w(y)`. The cut slice `y` is adjacent (one coarse step in the path direction μ(e)) to the first interior slice of `I_w(e)`, so `y∉U_A` but some neighbor lies in `U_A`; thus contributing `y∈∂⁺U_A`. Also `|A∩C_w(y)|≥1` gives `r^{|A∩C_w(y)|}≤r`. Therefore `λ_w(A)≤r|∂⁺U_A|`.

For each of the 4 coordinate directions μ and each line parallel to μ, `U_A` intersects the cyclic line `Z_L` in a union of intervals (from the boxes `I_w(e)`), each of length `n` or `n−1`, hence `≥n−1`. For `L≥2n−2`, a union of `m` disjoint cyclic intervals of length `≥n−1` has at most `2m` outside vertices adjacent along the line, and `m≤|U_A∩line|/(n−1)`. Summing lines and 4 directions:
\[
|\partial^+U_A|\le\sum_{\mu=1}^4\sum_{\ell\parallel\mu}\frac{2|U_A\cap\ell|}{n-1}=\frac{8|U_A|}{n-1}\le\frac{8L^4}{n-1}.
\]
Hence `||S_w||≤8rL^4/(n−1)` and `||S||≤Σ_w||S_w||≤128rL^4/(n−1)`.

### 3.4 Lower bound by packing (`PROVED`)

Let `k=⌊L/n⌋`. Choose the `k^4` parallel coarse links of one orientation based at sites `n a` (`a∈{0,…,k−1}^4`). Their longitudinal/transverse anchor boxes of size `n` are disjoint (spacing `n` coarse units; `L≥kn` avoids wrap), so no cube cuts two of them: for `A` this grid, every qualifying anchor has `|A∩C_w(y)|=1`, `A∩I_w(y)=∅`, weight `r`. Each link `e∈A` is cut by exactly `n^3` anchors in every offset `w`; these anchor sets are disjoint across `e`. Therefore
\[
\lambda_w(A)=k^4n^3r,\quad \|S_w\|\ge k^4n^3r,\quad \|S\|\ge16k^4n^3r.
\]
For `σ²=1` (`r=1/2`) this is `8k^4n^3` per offset and `16k^4n^3=k^4n'^3` total (matching the exact standard-table values); in general `||S||≥16k^4n^3r=2rk^4n'^3`.

### 3.5 L-aspect phase diagram and boundary-only `Θ(n'^4)` (`PROVED`)

Combining §3.3-3.4 with `k=⌊L/n⌋=⌊2L/n'⌋=⌊2Λ⌋`:
\[
2r\Big\lfloor\frac{L}{n}\Big\rfloor^4 n'^3\ \le\ \|S\|\ \le\ \frac{128\,r\,L^4}{n-1}
=\frac{128\,r\,(\Lambda n')^4}{n' n/2?}\quad\text{(explicit, valid for }L\ge2n-2).
\]
- **Bounded aspect** `L≤Λ n'`: `||S||=Θ_r(Λ^4 n'^3)`: lower `≥2r(2Λ−1)^4n'^3`, upper `≤256rΛ^4(1+O(1/n))n'^3`. Target `O(n'^3)` holds with constant `C∂=CΛ` (explicit `≤256rΛ^4(1+...)); exponent `Λ^4` is exact.
- **Standard minimal torus** `L=2n+4`: `Λ→1`, `k=2` for `n≥5`; lower `=32r n'^3` (for `r=1/2`: `16n'^3`); upper `≤128r(1+4/n)^4(2n/(n−1))n'^3→256r n'^3`. Thus `Θ_r(n'^3)` and no `n'^4` failure at bounded aspect, consistent with report's upper bound (different constant).
- **Growing aspect:** choose `k=⌈(n/r)^{1/4}⌉`, `L=nk` (`L≍r^{-1/4}n'^{5/4}`, i.e. `Λ≍r^{-1/4}(n')^{1/4}/2`). Then `k^4r≥n`, so `||S||≥16k^4n^3r≥16n^4=n'^4`; and `||S||≤128rL^4/(n−1)=128r n^4k^4/(n−1)`. Since `k^4 < ((n/r)^{1/4}+1)^4`, for `n≥128` (`n'≥256`) this is `≤20n'^4` (checked exact; asymptotically `→8n'^4`). Hence `n'^4≤||S||≤20n'^4` (and `≤(8+o(1))n'^4`).
- **Interpretation.** This is a boundary-only (`D_x=Q_xD_xQ_x` with cut boundary `|B|=n'^3/2`) `Θ(n'^4)` counterexample on `L≍n'^{5/4}` tori with exact `O(Λ^4 n'^3)` two-sided bounds on bounded aspect, in a uniformly elliptic, reflection-positive, translation-covariant product Gaussian with the exact 16-offset seam incidence. It shows (i) `(Loc)` + geometry + RP + bounded covariance cannot give an `L`-independent `O(n'^3)`, and (ii) bounded-aspect `(Loc)` boundary-only models do give `O(n'^3)`, separated from report/157's fixed-aspect `Θ(n'^4)` families whose `D_x` violates `(Loc)`.

---

## 4. Comparison table of seam-dominant families

| Family | Exact `(Loc)` boundary support? | Covariance bound | Standard torus `L=2n+4` | General aspect | Source |
|---|---|---|---|---|---|
| Actual 4D SU(2) Wilson `β_W>0` | `OPEN` (expected false at high order) | plaquette Gibbs | `OPEN` | `OPEN`; `L`-independent `(BC_K)` false `β≤1/300` | `SEAM_TERMS`, `BL_BCK` |
| Product Gaussian general `σ²>0` (`r=1/(1+σ²)`) | **Yes** `D_x=Q_xD_xQ_x`, `B=C` cut paths | `λ∈{2,2σ²}` uniform, elliptic | `Θ_r(n'^3)`; lower `32r n'^3`, upper `~256r n'^3` | `Θ_r(Λ^4 n'^3)` bounded aspect; `Θ_r(n'^4)` at `L≍r^{-1/4}n'^{5/4}` | this report §3 |
| report asymmetric-fibre `C_±=I+(2∓s)J/M` (`0<|s|≤2`) | No (`Cov(c,d)=−sJ/(2M)≠0`; exterior fibre `d_O` carries bulk mode) | eigen `1,3±s` uniform | `Ray=(2B(s)/3)n^4+O(n^3)`, `B(s)>0`; `Θ_s(n'^4)` | `s=t/√n`: limit `(4416+20t^2)/12167`; `s=0`: `192/529` | report + this report §2 |
| report latent-`Z` additive halves | No (global coarse-fibre mode) | eigen `[2,6]` uniform | per-offset `→15/45632 n'^4` (`Θ(n'^4)`) | same | report + this report §2 |
| Hidden-fibre constrained / RP all-to-all | No | nonlocal | `Θ(n'^4)` lower `~15/272 n'^4` | - | report/XAVG_CLASSIFY |
| Abstract all-ones Gram / common-vector | abstract only | - | `L^4=Θ(n'^4)` | - | report/159 |

---

## 5. What this changes for the route map / downstream chain

1. **Opening 22 target split sharply by hypothesis.** With exact boundary-layer support `(Loc)` and uniformly elliptic local covariance, bounded-aspect `O(Λ^4 n'^3)` is provable in the Gaussian class with explicit constants (new), but no `L`-independent `O(n'^3)`; without `(Loc)` (report/157), fixed-aspect failure `Θ(n'^4)` is possible already at `L=2n+4`. Any actual-Wilson proof must therefore prove a quantitative cross-seam Gram/decay estimate that excludes both the nonlocal cross-mode at bounded aspect and the `L`-growing boundary coherence; merely proving `(Loc)` (even if true) only leaves the aspect-weighted `Λ^4 n'^3` bound, which is not enough for `L`-uniform `(BL)`.
2. **Consumer chain unchanged** (`PROVED-CONDITIONAL`): `(BL)` with bounded-aspect `C∂(β,Λ)` gives `(X_avg)` `p=1` with `ε_X≤C∂/(ϖ n')`, then `C_A≤C_F^0/(1−η)`, `C_B≤1+K/√n'`; `(BL)` needs `L`-uniformity or the bounded-aspect tower (`L_j=2^jL_0`, `n'_j=2^{j+1}n_0`, `Λ=L_0/(2n_0)`), and literal `1+K/n'` still needs `p=2` or `R=O(n'^3)` (`XAVG_RP`, `SEAM_TERMS`, `report/160`).
3. **No bypass of actual Wilson.** Our theorems are exact Gaussian-class/geometry statements. Actual Wilson `(BL)`, weighted cross-seam Gram, `(X_avg)`, M2 remain `OPEN` at every `β_W>0`; at `β_W=0`, `D_x=0`.
4. **Errata/actions:** (a) correct report eq. (1.4) polynomial to `4n'^3−18n'^2+28n'−15`; (b) ensure public text distinguishes same-offset `R_w` vs all-offset `W(n')` (report) and factor `16` in per-offset vs total packing constants; (c) record the `(Loc)`-satisfying general-noise product Gaussian family and its `Θ(n'^4)` growing-aspect sequence as the sharp boundary-only counterexample; (d) preserve report/157 `15/45632`, `B(s)` values (independently replicated here), and the new `192/529`, `(4416+20t^2)/12167` quantifier results.

---

## 6. Reproducibility

All files in `[redacted]/yang-mills/internal-notes/report/`; pure Python 3 stdlib.

- `src/geometry.py` → `logs/geometry.log` - exhaustive 4D link-cube enumeration (`n=2,L=4,5`; `n=3,L=4`), orientation signature, cut-overlap checks all 16 offsets `n=2,3,4`, full 16×16×3×3 overlap summary `n=2,L=6` and `n=3,L=8`, all-offset `W(n')` set-union checks `n'=4,6,8`. (~100 s)
- `src/families.py` → `logs/families.log` - exact `Fraction` solve for 4-group Gaussian projection, dense matrix validation (3 cases), report exact finite table (`s=0,±1,1/10,2`), report finite table. (~1 s)
- `src/product_gaussian.py` → `logs/product_gaussian.log` - exact Hermite projection identities (`σ²=1,2,1/4,0`; `k=1..4`), standard-torus packing/upper table, growing-aspect `Θ(n'^4)` table, aspect threshold. (<1 s)
- `src/checks.py` → `logs/checks.log` - consolidated checks C1-C5 (geometry polynomials/erratum, dense validation, report table/limit, critical window/report, product Gaussian identities and two-sided bounds). (<5 s; **87 PASS / 0 FAIL**)
- `src/asymptotics.py`, `src/asymptotics2.py`, `src/window_check.py` - exact-Fraction convergence/limit diagnostics (kept for provenance; `window_check.py` output in report; superseded by `checks.py` for assertions).
- `REPORT.md` - this report.

Run:
```
cd [redacted]/yang-mills/internal-notes/report
python3 src/checks.py
python3 src/families.py
python3 src/product_gaussian.py
python3 src/geometry.py      # ~100 s
```

---

## 7. External context / credits

Per `internal-notes/report/REPORT.md` (snapshot 2026-12-23 04:20Z): no verified external result closes 4D SU(2) Wilson weighted seam/Gram, `(BL)`, `(X_avg)`, or mass gap; Clay status remains unsolved. External inputs used in this report are internal `research/`/`internal-notes/` documents only; no external code or text was copied. Required external-credit baseline (for public export): Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); an external public claim October Yang-Mills Lean package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment`, <https://github.com/ethanwsussman/Yang--Mills--LLM-experiment> (cite only; unlicensed, no files copied); KITP statements 3-4; Goldstein-Guevara `qed3-mass-gap` (Apache-2.0) and companion Hexagon papers CC-BY-4.0; rStation AI preprints (unrefereed, cite only); Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; da Silva Jr Zenodo 25508176 (MIT); Maloney Zenodo 24628312; George Zenodo 23227070; Rémondière Zenodo 24287758 (CC-BY-4.0); SYLforge; Agience/Sessford; `arhancanli/yang-mills-mass-gap` (no licence; cite only); Yi Yu Zenodo 25530047 (cite only); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0); `scottnarmstrong/balaban-lean` (Apache-2.0); and full sources in report §8. No external result is overclaimed as actual 4D Wilson proof.

---

## 8. Bottom line

- **Exact geometry/overlaps:** 16 offsets, exact `T/C/I` counts and active-face parity, per-offset `R_w=(2n-1)^4-(2n-2)^4=4n'^3−18n'^2+28n'−15` (erratum to report's polynomial), all-offset `W(n')=96n'^3−360n'^2+504n'−255`, full overlap tables, legality/no-wrap thresholds - all independently `PROVED`/enumerated.
- **Independent Gaussian replication:** unified nested-projection formula reproduces report table, report limit `15/45632`, and establishes `192/529` and the critical window `(4416+20t^2)/12167`.
- **Boundary-only counterexample + L-aspect theorem:** general-noise product Gaussian satisfies exact `(Loc)` boundary support with uniformly elliptic bounded RP covariance; exact full-chaos diagonalization, isoperimetric upper and packing lower bounds give `Θ_r(Λ^4 n'^3)` on bounded aspect and an explicit boundary-only `Θ_r(n'^4)` family on `L≍r^{-1/4}n'^{5/4}` (`n'^4≤||S||≤20n'^4`, asymptotically `8n'^4`).
- **Actual Wilson remains `OPEN`**; no breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
