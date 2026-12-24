# Sharp Weighted Coherence in the Product-Gaussian Testbed: K_W = 2, Refutation of Lemma L, and C18-L1 Harvest Verdict

## Integrator card

- **Exact claims/labels:**
  1. `PROVED` (product-Gaussian 4D straight-path testbed): geometric cut-interior lemma `(n'-1) N_cut <= 8 N_I` for every finite coarse-edge support and every cube side `n'=2n>=2`.
  2. `PROVED` (same testbed, all monomials/g): `L(g) <= 2/(n'+3)`, hence `R_w(g) <= 2n'/(n'+3) < 2`.
  3. `PROVED` (same testbed): 8-star family has exact `R_coh = n'^3` and `R_w = 2n'/(n'+8) -> 2` as `n' -> infinity`; therefore the sharp weighted-coherence constant is `K_W = 2` (supremum, not attained at finite `n'`).
  4. `COUNTEREXAMPLE` / `ERRATUM`: earlier report Lemma L (`L <= 1/n'`) is false; the 8-star at `n'=10` gives `L = 1/9 > 1/10` and `R_w = 10/9 > 1`. earlier report's exact 4-star weighted-coherence values omit the cross-A Gram term `-n'^3/4` (correct numerator `n'^6 - n'^3/4 + 15/256`); its `K_W = 1` conditional claim is superseded by `K_W = 2`.
  5. `PROVED-CONDITIONAL` / `OPEN` verdict for ledger item C18-L1: no harvested report opening moves an actual 4D SU(2) Wilson target; the shortest coherence/M2 consumer chain still requires the actual-Wilson uniform fibre margin `alpha_D < infinity` and actual-Wilson coherence/weighted `(W)`.
- **Scope:** All positive theorems are exact finite/combinatorial/algebraic statements in the non-gauge 4D product-Gaussian straight-path testbed or in constrained model classes. No actual 4D SU(2) Wilson existence, uniqueness, mass-gap, `(W)`, `alpha_D`, `(H2)` or Clay claim is made; all these remain `OPEN`.
- **Constants:** `K_W = 2`; upper `R_w <= 2n'/(n'+3)`; 8-star `N_I = n'^3(n'+4)`, `N_cut = 8n'^3`, `L = 2/(n'+8)`, `R_w = 2n'/(n'+8)`; 4-star corrected numerator `n'^6 - n'^3/4 + 15/256`; 1027/1028 margins `D(1027)-2/137 > 1.152295e-9`, `D(1028)-2/137 < -1.419286e-5`.
- **Files:** `REPORT.md`; `checks.py` -> `checks.log` (pure Python 3 stdlib, deterministic, exact `Fraction`, 256 PASS / 0 FAIL); exploratory search scripts retained in the work directory.
- **One-line public summary:** The sharp weighted-coherence constant in the product-Gaussian testbed is exactly 2, refuting the claimed 1 via an explicit 8-star family, with the exact cut-interior inequality proving the matching upper bound.
- **Opening exploited:** weighted forcing: earlier report Lemma L and `K_W=1` (with earlier report `C=1` repair and the weighted fibre transport).
- **Ledger item moved:** C18-L1 weighted-forcing harvest: decision delivered in the product-Gaussian testbed; actual-Wilson leaf isolated precisely as uniform fibre margin plus Wilson coherence/weighted `(W)`.

---

## 1. Setting and exact formulas

This is the exact product-Gaussian 4D straight-path testbed of earlier report/165 and earlier report. Coarse paths are coordinate edges `e=(mu,z)`, `mu in {0,1,2,3}`, `z in Z^4`, with fine endpoints `p_e = 2z` and `q_e = p_e + e_mu`. The cube side is `n' = 2n`, even, `n' >= 2`. For a finite support `S` and Hermite multi-index `alpha=(m_e >= 1)`, define `m_A = sum_{e in A} m_e`, `p_A = 2^{-m_A}`.

For each cube anchor `x`, a path is `I` (interior) if both endpoints are in the cube, and cut with sign `sigma` if exactly one endpoint is inside. Let `N_I` be the number of anchors with some `I` path; let `N_{A,sigma}` count anchors with no `I` path, cut set `A`, and signs `sigma`; let `N_A = sum_sigma N_{A,sigma}`, and `N_cut = sum_{A != empty} N_A`. Then, on the monomial block,

```
D(He_alpha) = sum_A (p_A - p_A^2) N_A = sum_{admissible cut cubes x} p_{A_x}(1 - p_{A_x}),
A_den       = N_I + sum_A (1 - p_A) N_A,
L           = D / A_den,
R_coh       = ||sum_x w_x||^2 / D,
R_w         = ||sum_x w_x||^2 / (n'^2 A_den) = R_coh * L / n'^2.
```

The Gram identity is earlier report Lemma 1: `<W_{A,sigma},W_{A',sigma'}> = alpha! (p_{A union A'} 1[agree on A cap A'] - p_A p_{A'})`. Cross terms with `A != A'` are generally nonzero and must be kept in `||sum_x w_x||^2` (they vanish in the 8-star family below only because its cut sets are pairwise disjoint).

## 2. Geometric cut-interior lemma

**Lemma 1 (`PROVED`).** For every finite support `S` and every even `n' >= 2`,
```
(n' - 1) N_cut <= 8 N_I.
```

**Proof.** Every edge `e` of direction `mu`, with tail coordinate `p_mu`, cuts exactly the two anchor hyperplanes `x_mu = p_mu - n' + 1` and `x_mu = p_mu + 1` on the transverse window `x_nu in [p_nu - n' + 1, p_nu]` (`nu != mu`). The anchors whose cubes contain both endpoints of `e` form the interval slice `x_mu in [p_mu - n' + 2, p_mu]` of length `n' - 1` on each such transverse line; the two cut hyperplanes are the two boundary points immediately before and after this interval. Fix a direction `mu` and one anchor-space `mu`-line (fixed transverse anchor coordinates). The active direction-`mu` edges give a finite family of integer intervals of common length `n' - 1` on this line. Let `U` be the union of these intervals and `E_mu` the set of interval endpoints lying outside `U`. Each connected component of `U` is a union of intervals and therefore contains at least `n' - 1` points; it has at most two exterior endpoints in `E_mu`. Hence `|E_mu| <= 2 |U|/(n' - 1)`. Summing over all transverse anchor lines gives `|endpoints_mu \ A| <= 2 |A^{(mu)}|/(n' - 1)`, where `A^{(mu)}` is the union of the interior slices of direction-`mu` edges and `A` is the full interior-anchor union. Since an admissible cut anchor is an endpoint of some direction-`mu` interval that lies outside the interior union `A`, summing over `mu=0,1,2,3` gives
`N_cut <= sum_mu 2 |A^{(mu)}|/(n' - 1) <= 8 |A|/(n' - 1) = 8 N_I/(n' - 1)`. QED.

## 3. Sharp weighted-coherence upper bound

**Theorem 2 (`PROVED` in the product-Gaussian testbed).** For every mean-zero coarse `g`, every even `n' >= 2`,
```
L(g) <= 2/(n' + 3),      R_w(g) <= 2n'/(n' + 3) < 2.
```

**Proof.** For nonempty `A`, `m_A >= 1` so `p_A = 2^{-m_A} <= 1/2`. Hence `p_A(1 - p_A) <= 1/4` and `1 - p_A >= 1/2`. Therefore
```
D <= N_cut / 4,        A_den >= N_I + N_cut / 2.
```
By Lemma 1, `N_I >= (n' - 1) N_cut / 8`, so
```
A_den >= N_cut [ (n' - 1)/8 + 1/2 ] = N_cut (n' + 3)/8.
```
If `N_cut = 0` then `D = 0` and the statements are trivial; otherwise
`L = D/A_den <= (N_cut/4) / (N_cut (n' + 3)/8) = 2/(n' + 3)`.
Finally earlier report Theorem (`SIG-PACK`, `C=1`) gives `R_coh <= n'^3` for every monomial (and by Hermite orthogonality for every mean-zero `g`), so
`R_w = R_coh L / n'^2 <= n'^3 * 2/((n' + 3) n'^2) = 2n'/(n' + 3) < 2`. QED.

## 4. 8-star exact family and sharpness

Let `S_8 = { (mu,0), (mu,-e_mu) : mu=0,1,2,3 }` with `n' >= 4` even. This is the 8-edge in/out star of earlier report. Exact enumeration (checks.py section A) gives:
```
N_I = n'^3 (n' + 4),     N_cut = 8 n'^3,
```
with exactly eight admissible cut states, one per edge, each with `N_{A,sigma} = n'^3` and `p_A = 1/2`. Their cut sets are distinct singletons, hence pairwise disjoint; all cross-A Gram entries vanish. Thus
```
D = 8 n'^3 (1/4) = 2 n'^3,
A_den = n'^3 (n' + 4) + 8 n'^3 (1/2) = n'^3 (n' + 8),
L = 2/(n' + 8),
num = 8 * (1/2 - 1/4) n'^6 = 2 n'^6,    R_coh = num / D = n'^3,
R_w = R_coh L / n'^2 = 2n'/(n' + 8)  ->  2.
```
Consequences:
1. **Lemma L (`L <= 1/n'`) is false.** Already at `n'=10`: `L = 1/9 > 1/10` and `R_w = 10/9 > 1`; for every `n' > 8`, `L > 1/n'`.
2. **Sharp constant `K_W = 2`.** Theorem 2 gives `sup_{n',g} R_w <= 2`; the 8-star gives `lim_{n' -> infinity} R_w = 2`. Hence `K_W = sup_{n',g} R_w(g) = 2`. The supremum is not attained at any finite `n'` (Theorem 2 is strict). The exact 4-star, adjacent collinear pair, single-edge and two-star configurations all have strictly smaller limits (1, 1/2, 1/4, < 1).
3. **Equality in `C=1` is not unique to the adjacent collinear pair.** The 8-star also attains `R_coh = n'^3` exactly; earlier report's theorem `C=1` stands, but its wording "attained exactly by an adjacent collinear pair" should read "attained, e.g., by an adjacent collinear pair" (minor adjudication).

## 5. Erratum in the inherited weighted-coherence formula

earlier report's exact 4-star formulas omit the cross-A term in `||sum_x w_x||^2`. The correct values (verified against full-Gram enumeration and matching earlier report's `star_formula`, which includes `-2 N3 c T tS`) are
```
4-star: num = n'^6 - n'^3/4 + 15/256,
R_coh = (n'^6 - n'^3/4 + 15/256)/(n'^3 + 15/256),
R_w   = (n'^6 - n'^3/4 + 15/256)/(n'^6 + 2n'^5 - n'^2/16).
```
At `n'=4`: true `R_w = 1044495/1572608`, earlier report printed `1048591/1572608`; true `R_coh = 1044495/16399`, earlier report printed `1048591/16399`. The omitted term is lower order, so the 4-star limit `R_w -> 1` is unchanged. The main false inherited claim is Lemma L itself, and consequently the conditional `K_W=1` conclusion is replaced by the proved `K_W=2`.

## 6. Inherited-constant and harvest audit (C18-L1)

| Opening | Checked result | Label / scope | Actual-Wilson status |
|---|---|---|---|
| Coherence `C=1` repair (earlier report `SIG-PACK`) | Proof algebra re-verified on 30 random admissible weight systems: `D = sum c_T V`, `num <= sum c_T U^2 <= D`; exact Gram identities reproduce 4-star/collinear/single-edge. | `PROVED` product-Gaussian testbed | Actual-Wilson `R_coh <= C n'^3` and common-mode elimination `OPEN`. |
| Weighted forcing (earlier report Lemma L / `K_W`) | **This report:** Lemma L false (`n'=10`, 8-star), `K_W=2` sharp; 4-star formula erratum. | `PROVED` / `COUNTEREXAMPLE` product-Gaussian testbed | Actual-Wilson `(W)`, M2 and `alpha_D` remain `OPEN`; weighted branch benchmark constant doubles (`K_2 = u_0 K_W/4 = u_0/2` vs `u_0/4`). |
| Nonabelian separators and 1027/1028 (earlier report, earlier report) | Exact rational check: `e^{2/2055}-1 < 1/1027`, `> 1/1028`; `D(1027)-2/137 > 1.152295e-9`, `D(1028)-2/137 < -1.419286e-5`. Separator repair condition `d(G) <= 3 L0^4` noted. | `PROVED` constrained flat/pure-link classes | Actual-Wilson `(H1)`, `(H2)_diag`, `BP_loc`, `E` untouched and `OPEN`; flat/layered laws are not Wilson Gibbs measures. |
| Moving CFN (earlier report) | Exact scalar classification (`iff` bounded centered partial sums), normalization erratum `a_k(0)=0` dropped, Abel constant `2M` sharp. | `PROVED` scalar/model-class | Actual Wilson `(SI+)`, bounded moving coboundary, `B_eff <= B_L` remain `OPEN`. |
| K=210 Ritz (earlier report/470) | earlier report uses trial parameter `a=6/5` (`Omega_allow(210,1)>6.509`, K=238 `>6.528`); earlier report uses `a=1` (`B_lb/delta_ub=680.315562`, `Omega_allow(210)>6.5225`). Different variational parameters, not contradictory; both certified reduced-model bounds. | `PROVED` certified reduced constant-mode toron model | Actual-Wilson `(B°)`, `(B_tun)`, `E` remain `OPEN`; compact-quotient transfer below `0.0883` still open. |
| Exact engines (earlier report/393) | Soundness theorem and replication only; no new Wilson estimate; independent rerun owned by sibling computation lanes. | `PROVED` tool/finite replication | No actual-Wilson input. |

**Shortest complete chain for C18-L1 and precise failing lemma.** From the harvested openings the only route toward a block/coherence consumer is
`actual-Wilson R_coh <= C n'^3` + `actual-Wilson uniform alpha_D < infinity` -> `kappa <= alpha_D R_w/n'^2` -> weighted SDPI `C_B^W` -> `(H2)`.
On the product-Gaussian testbed the first coherence repair is proved (`C=1`), and this report proves the weighted transport benchmark `K_W=2`; consequently the weighted SDPI branch in the testbed uses `K_2 = u_0 K_W/4 = u_0/2` instead of `u_0/4`. Neither of the two actual-Wilson leaves is supplied by any harvested opening: the precise failing lemma is the uniform fibre margin `lambda_min(D_block) >= 1/(1+a)` along the actual Wilson dyadic tower (equivalently uniform `alpha_D`), together with actual-Wilson all-`g` coherence/weighted `(W)`. The existence-side openings (moving CFN, K=210 Ritz) are model-class/conditional and leave actual-Wilson `E`, `(SI+)`, `B_eff`, `(B_tun)` `OPEN`. Therefore C18-L1's weighted-forcing item is decided in its true testbed scope, and no actual 4D SU(2) Wilson target is closed.

## 7. Reproducibility and labels

- `checks.py` -> `checks.log`: **256 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction`, deterministic, reads no files. It verifies full-Gram enumeration for single-edge (m=1,2), adjacent collinear pair, 4-star corrected/erratum formulas, the 8-star exact family for `n'=4,6,8,10,12`, the Lemma L counterexample at `n'=10`, the cut-interior lemma and upper bound on scanned and random configurations, SIG-PACK algebra identities, and the exact 1027/1028 margins.
- Exploratory scripts `explore.py`, `search1.py` through `search5.py` retain the search trail; none is needed to reproduce the proofs.
- **Label ledger:** `PROVED` - Lemma 1 cut-interior inequality; Theorem 2 `L<=2/(n'+3)` and `R_w<=2n'/(n'+3)<2`; 8-star exact family; `K_W=2` sharp; 1027/1028 exact rational margins; SIG-PACK algebraic identities. `COUNTEREXAMPLE` - earlier report Lemma L at `n'=10` (8-star `L=1/9>1/10`). `ERRATUM` - earlier report 4-star/weighted-coherence formulas omit cross-A term; `K_W=1` superseded by `K_W=2`; minor "attained exactly" wording for `C=1` sharpness. `OPEN` - all actual 4D SU(2) Wilson targets: `R_coh`, `(W)`, `alpha_D`, M2, `(H2)`, `BP_loc`, `E`, `(B_tun)`, `(SI+)`, `B_eff`, mass gap and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
