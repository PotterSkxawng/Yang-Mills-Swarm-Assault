# Weighted Coherence `(W)`: Independent Diagonal-Incidence Proof of `L <= 2/(n'+3)`, Sharp Constant `K_W^* = 2`, Common-Mode and Seam Verdicts

## Summary card

- **Scope:** exact finite-dimensional theorems and exact rational arithmetic for the non-gauge 4D straight-path product-Gaussian coherence testbed, plus non-Wilson model-class obstructions. Nothing here is an actual 4D SU(2) Wilson theorem; actual-Wilson weighted coherence, common-mode elimination, seam decay, uniform fibre margin and mass gap remain open.
- **Main result:** for every mean-zero coarse function `g` in the product-Gaussian testbed and every legal even cube side `n' >= 2`,
  `L(g) <= 2/(n' + 3) < 2/n'` and
  `R_w(g) = R_coh(g) L(g) / n'^2 <= 2 n'/(n' + 3) < 2`.
  The 8-edge two-shell star has `R_coh = n'^3`, `L = 2/(n'+8)`, `R_w = 2n'/(n'+8) -> 2`, so the sharp weighted-coherence constant is
  `K_W^* = sup_{n', g} R_w(g) = 2` (a supremum, not attained at finite `n'`).
- **What is corrected:** an earlier numerator proof of `R_w <= 2n'/(n'+3)` wrote the weighted numerator using only diagonal cut-set contributions and omitted cross-cut-set Gram terms. Exact counterexamples are the 2-star and 4-star at `n' = 4` (`N_full = 1584` vs diagonal-only `2096`; `N_full = 1044495/256` vs `1048591/256`). The final upper bound is true, and the diagonal-incidence proof below establishes it without any full-numerator estimate.
- **Other verdicts:** the dense reflection-positive common-mode Gaussian defeats both `R_coh = O(n'^3)` and weighted coherence (`W^lin = (675/69184) n'^2 -> infinity`); seam row sums are exact testbed identities (`T_full`, `D_BASE`) but not Wilson theorems.

## 1. Setting and exact identities

A finite set `S` of coarse paths `e=(mu,z)` has fine endpoints `p_0 = 2z` and `p_1 = p_0 + e_mu`. A Hermite multi-index attaches degrees `m_e >= 1`; put `p_e = 2^{-m_e} <= 1/2` and `p_A = prod_{e in A} p_e <= 1/2` for nonempty `A`.

For a cube anchor `x in Z^4` of side `n'`: `N_I` counts anchors containing both endpoints of at least one path (anchors with an inside path); for nonempty `A`, `N(A, sigma)` counts anchors with no inside path whose cut set is exactly `A` with signs `sigma`; `N_A = sum_sigma N(A,sigma)` and `C = sum_A N_A` is the number of cut anchors.

For a monomial `He_alpha` (and by orthogonality of Hermite multi-index sectors for every mean-zero `g`),
\[
D_\alpha/\alpha! = \sum_{A\ne\emptyset} p_A(1-p_A) N_A,\qquad
T_{0,\alpha} = N_I + \sum_{A\ne\emptyset}(1-p_A)N_A,
\]
\[
L(He_\alpha) = \frac{D_\alpha/\alpha!}{T_{0,\alpha}},\qquad
R_w(He_\alpha) = \frac{R_{\rm coh}(He_\alpha)L(He_\alpha)}{n'^2}.
\]
The product-Gaussian coherence theorem gives `R_coh(g) <= n'^3` for all mean-zero coarse `g` (with the full cross-`A` Gram `p_{A u B} 1{agree on A cap B} - p_A p_B` included).

## 2. Incidence and diagonal bound

**Incidence lemma.** For every finite `S` and `n' >= 2` on a legal no-wrap torus,
\[
C(n'-1) \le 8 N_I.
\]
Proof sketch: a cut anchor `x` cutting an edge along axis `mu` shifts inward by `s = 1,...,n'-1` steps along `mu` to `n'-1` distinct anchors `y` containing that edge fully (hence counted in `N_I`). Fix `y in N_I` and one of the eight oriented axis rays. Two cut anchors on the same ray that both charge `y` would have their cut edges at start coordinates separated along the ray; the outer anchor would contain the inner cut edge fully, contradicting that it is a cut anchor with no inside edge. Hence each `y` receives at most one charge per oriented ray, giving at most `8` charges, and `C(n'-1) <= 8N_I`.

**Diagonal bound.** Since `p_A <= 1/2` on nonempty cut sets,
\[
D_\alpha/\alpha! \le C/4,\qquad T_{0,\alpha} \ge N_I + C/2,
\]
so
\[
L(He_\alpha) \le \frac{C}{4N_I+2C}.
\]
Using `C/N_I <= 8/(n'-1)` and monotonicity of `u -> u/(4+2u)`,
\[
L(He_\alpha) \le \frac{8/(n'-1)}{4+16/(n'-1)} = \frac{2}{n'+3} < \frac{2}{n'}.
\]
This uses only the diagonal expression for `D` and `T_0` and the incidence lemma-no full numerator or cross-`A` estimate.

## 3. Sharp constant and earlier-proof audit

Combining the diagonal bound with the accepted `R_coh <= n'^3` gives, for every mean-zero coarse `g`,
\[
R_w(g) = \frac{R_{\rm coh}(g)L(g)}{n'^2} \le \frac{2n'}{n'+3} < 2.
\]
The 8-edge two-shell star `S = {(mu,0),(mu,-e_mu): mu=0..3}` with all `m_e = 1` has eight single-cut states of `n'^3` anchors each, pairwise disjoint cut sets, `N_I = n'^3(n'+4)`, `D/alpha! = 2n'^3`, `T_0 = n'^3(n'+8)`, hence
\[
R_{\rm coh} = n'^3,\qquad L = \frac{2}{n'+8},\qquad R_w = \frac{2n'}{n'+8} \xrightarrow[n'\to\infty]{} 2,
\]
with values `2/3, 6/7, 1, 10/9, 6/5` at `n' = 4,6,8,10,12`. Thus `K_W^* = 2` exactly; the earlier weaker upper bound `12/5` (from `L <= 2/(n'-1)`) is superseded.

**Correction to the earlier numerator proof.** Writing the numerator `S` as a sum of same-cut-set terms `p_A sum_sigma c_{A,sigma}^2 - p_A^2 N_A^2` omits cross-`A` Gram entries. Exact enumeration at `n' = 4` gives:

| configuration | full `N/alpha!` | diagonal-only `N/alpha!` | exact `R_w` | diagonal-only prediction |
|---|---:|---:|---:|---:|
| 2-star | `1584` | `2096` | `99/316` | `131/316` |
| 4-star | `1044495/256` | `1048591/256` | `1044495/1572608` | `1048591/1572608` |

The star-8 law is unaffected because its cut sets are pairwise disjoint. The corrected 4-star at `n' = 4` has `R_coh = 1044495/16399` and `R_w = 1044495/1572608 < 2/3`, with gap `2/3 - 1044495/1572608 = 11731/4717824 > 0`; the old diagonal-only value exceeds `2/3` by `557/4717824`. Its diagonal ratio is `L = 16399/98288`, so `n'L = 16399/24572 > 2/3 = n'L(star8)` at `n' = 4`: fixed-`n'` maximizers of `L` and `R_w` differ. The exact fixed-`n'` maximum `K_W(n')` remains open in `[2n'/(n'+8), 2n'/(n'+3)]`.

Lemma L (`L <= 1/n'` for all mean-zero `g`) remains false for `n' > 8`: the star-8 gives `L = 1/9 > 1/10` and `R_w = 10/9 > 1` at `n' = 10`.

## 4. Common-mode elimination

The dense reflection-positive all-to-all Gaussian model (`N` blocks, covariance `I_{2N}+N^{-1}J_{2N}`, cube touching `V` blocks, `M` translated cubes, constant coarse mode) obeys exactly
\[
R_{\rm coh} = \frac{3M(N-V)}{3N-V},
\]
equal to `720/47` at `(N,V,M)=(16,1,16)`. On the fixed-aspect tower `L = 2n`, `N = 16n^4`, `V = n^4`, `M = N`, `n' = 2n`, this is `R_coh = (45/47)n'^4`, so `R_coh/n'^3 -> infinity`. Its first-chaos weighted value also diverges: with constant-sector blocks `A_0 = 47/1472`, `D_0 = 77/1472`, `C_0^2 = 675/1472^2`, `Lambda = C_0^2/A_0 = 675/69184`, `alpha_D = 1/D_0 = 1472/77` and `kappa = alpha_D Lambda = 675/3619`, one has
\[
W^{\rm lin} = n'^2 \Lambda = \frac{675}{69184} n'^2 \to \infty.
\]
Thus positivity, reflection positivity, bounded covariance and first-chaos fibre margin alone do not imply either `R_coh <= C n'^3` or weighted `(W)`. Common-mode elimination is load-bearing for weighted coherence as well. This is a nonlocal, non-Wilson model; actual-Wilson common-mode elimination remains open.

## 5. Seam terms

Exact testbed arithmetic, with SITE and BASE conventions kept separate:

- SITE closed-link row sum: `T_full(n') = 64n'^3 - 216n'^2 + 248n' - 97`, values `47, 1535, 7439, 20831, 44783` at `n' = 2,4,6,8,10`.
- Per-offset weighted seam row: `R_w^seam(n') = (n'-1)^4 - (n'-2)^4 = 4n'^3 - 18n'^2 + 28n' - 15`, values `1, 65, 369, 1105, 2465`.
- Slack identity: `T_full - 16 R_w^seam = 72n'^2 - 200n' + 143 > 0` for all real `n'` (discriminant `-1184`).
- BASE row sum: `D_BASE(n') = 96n'^3 - 312n'^2 + 344n' - 129` (`79, 2399, 11439, 31807` at `n' = 2,4,6,8`), with `D_BASE - T_full = 32(n'-1)^3`.

Row-sum routes give at best constants `64` (SITE) / `96` (BASE) and require seam-support orthogonality or decay; actual-Wilson seam Gram estimates at nonzero coupling remain open.

## 6. Actual 4D SU(2) Wilson scope

Actual 4D SU(2) Wilson all-`g`/all-order coherence `R_coh <= C n'^3`, weighted coherence `(W)`, common-mode elimination `(CM)` and seam control `(SO)` remain open. The product-Gaussian sharp constant `K_W^* = 2` is a testbed result: Wilson block averages depend on shared Haar links and plaquettes, replacing scalar edge weights by an infinite SU(2) character sum with overlapping support, so the diagonal-incidence mechanism does not transfer as written. The Wilson `V_2` channel gives `R_coh^(2)/n'^3 = 1 - (n'-1)/[n'(2n'-1)] -> 1^-` and weighted quotient `q_2 = (2n'^2-2n'+1)/[128(n'+1)(n'+3)] < 1/64 -> 1/64`; these are lower-bound compatibility checks (`C_R >= 1`, `K_W >= 1/64` on that channel), not upper bounds for all coarse `g`. The conditional transport algebra `kappa <= alpha_D K_W/n'^2` is unchanged; the testbed values `K_W = 2`, `alpha_D = 1` give only the benchmark `kappa <= 2/n'^2`.

## 7. Verification

All identities and bounds above are checked by a pure-Python standard-library exact-rational script in the analysis directory: `TOTAL PASS=329 FAIL=0`. It covers the star-8 law, corrected 4-star and 2-star cross-check values, incidence and `L <= 2/(n'+3)`/`R_w <= 2n'/(n'+3)` on structured and deterministic random configurations at `n' = 2,4,6`, dense common-mode constants, SITE/BASE seam polynomials, and the Wilson `V_2` arithmetic.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
