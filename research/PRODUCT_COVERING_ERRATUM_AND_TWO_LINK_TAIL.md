# report - B2 Bridge/Consumer 2: erratum to the all-d product-measure sector-covering proof, exact two-link tail dominance, and mass-gap routeI consumer bridge

**Slot:** report (Campaign C13, Bridge/Consumer 2) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `COUNTEREXAMPLE`, `PROOF SKETCH WITH GAPS`, `OPEN`. All statements below are finite geometry / exact algebra or non-Wilson model-class statements. Actual 4D SU(2) Wilson `(SC)`, `(X_avg)`, `(BL)`, `(H2)` remain `OPEN`.

---

## 0. Bottom line

1. **`COUNTEREXAMPLE` to report Lemma D (set-union step).** report's proof of the all-`d` product-measure sector-covering / singleton-max theorem uses Lemma D: if `V_j⊆U_j`, `|V_j|≥ε|U_j|`, then `|∪_jV_j|≥ε|∪_jU_j|`. This is **false**. Exact counterexample: `U_1={1,...,10}`, `U_2={5,...,14}`, `ε=1/2`, `V_1=V_2={5,6,7,8,9}`. Then `|V_1|=|V_2|=5≥(1/2)·10`, but `|V_1∪V_2|=5 < 7=(1/2)·14=(1/2)|U_1∪U_2|`. The defective induction line is `|X'∪W'|≥|X'|+|W'|-|X'∩W'|≥ε|X|+ε|W|-|X∩W|`, which does **not** imply `ε(|X|+|W|-|X∩W|)` for `ε<1`.
2. **Consequence for the literature/consumer chain (`PROVED` audit).** report's headline "all-`d` product-measure sector-covering theorem (`PROVED`)" is **not proved by that argument**; Lemma C (same-orientation box families) and Lemma B (1D interval erosion) are sound, but Lemma D is the sole step combining different link orientations. The issue is already visible in report/141, which left general `d≥2` singleton-max `OPEN`; report did not close it. No claim is made that the all-`d` inequality is false (exhaustive checks `d=1,2` support it), only that its claimed proof is invalid and its status reverts to `OPEN`/`PROOF SKETCH WITH GAPS`.
3. **New `PROVED` partial repair - all-`d` two-link tail dominance.** For every `d≥2`, every nonempty `A` of at most two coarse links (any orientations), every `r≥1`, in the v7 base-in-cube product-measure geometry,
   \[
   \frac{G_A(r)}{N_A}\ge\frac{G_r}{T},\qquad
   G_r=(n'-2r-1)(n'-2r)^{d-1},\quad T=(n'+1)n'^{d-1}.
   \]
   Proof: same-orientation pairs are covered by report Lemma C; for two links in distinct directions `μ≠ν`, let `dx_j∈[0,N]` (`N=n'`) be the coordinate overlaps of the two full boxes. Then
   \[
   \frac{|U_r|}{|U|}=\frac{2G_r-X_\mu X_\nu\prod_{j\ne\mu,\nu}(dx_j-2r)_+}
   {2T-dx_\mu dx_\nu\prod_{j\ne\mu,\nu}dx_j}\ \ge\ \frac{G_r}{T},
   \]
   with `X_\mu=(dx_\mu-(2r+1))_+`, `X_\nu=(dx_\nu-(2r+1))_+`. After cancelling `2G_r T`, this is equivalent to
   \[
   \prod_j\frac{(dx_j-c_j)_+}{dx_j}\ \le\ \frac{G_r}{T}
   =\frac{N-2r-1}{N+1}\Big(\frac{N-2r}{N}\Big)^{d-1},\qquad c_\mu=c_\nu=2r+1,\ c_j=2r\ (j\ne\mu,\nu),
   \]
   and each factor is bounded by its maximum over `dx_j≤N`: coordinate `μ,ν` factors `≤(N-2r-1)/N`, other coordinates `≤(N-2r)/N`; the product ratio to `G_r/T` is
   `[(N-2r-1)/(N+1)]·[N/(N-2r)]<1` (since `N(N-2r-1)<(N+1)(N-2r)`). Thus PD and single-link extremality hold for every `|A|≤2`, all `d`.
4. **Consumer bridge (`PROVED` algebra + `OPEN` inputs).** `(LD)+(SC)⇒(X_avg)` uses `B_dir=C_L^2q^2C_sec/(1-ρ)` (an earlier working report, `report §1`). Consumers must cite only the single-link constant `C_sec^(1)(n',d,ρ)=n'M_e/T→2(d+1-ρ)/(1-ρ)` and the proved special cases (`d=1` all subsets; all-`d` collinear chains; all-`d` `|A|≤2`), not a proved all-`d` singleton-max theorem. The all-`d` `(SC)` finite-geometry lemma remains `OPEN`; actual Wilson `(SC)`, all-layer `(LD)`, `(X_avg)`, `(BL)`, `(H2)` remain `OPEN`. No toy-to-Wilson or a Clay-level result/a breakthrough claim.

---

## 1. Exact audit of report proof

- report §2.2 proves Lemma B (1D interval erosion) and Lemma C (same-orientation boxes) correctly; the final union step uses Lemma D across orientations.
- Counterexample to Lemma D (above): verify counts `|U_1|=10`, `|U_2|=10`, `|U_1∩U_2|=6`, `|U_1∪U_2|=14`; `|V_1|=|V_2|=5`, `|V_1∪V_2|=5`, `ε|U_1∪U_2|=7`.
- The induction proof of Lemma D is the only place where `V_1∩V_2` is lost; when both deep unions lie in the same half of `U_1∩U_2`, the overlap subtraction is too large.
- In the actual box geometry single-orientation groups satisfy Lemma C, and our two-link proposition shows no failure for pairs; whether the all-`d` singleton-max inequality survives for `≥3` mixed-orientation links is `OPEN` (exhaustive `d=1,2` small tori found no violation, consistent with report/141; report's exhaustive data do not constitute a proof).

## 2. Exact check artifact

`checks.py` (pure Python 3 stdlib, exact `Fraction`/integer set arithmetic) verifies: (i) the Lemma D counterexample counts; (ii) same-orientation Lemma C formulas; (iii) the two-link perpendicular algebra bound for all `N=4,6,8,16`, `r=1..`, and rational sample overlaps `dx_j`; (iv) single-link `G_r/T` and `C_sec^(1)` values. `checks.log` records the run (`ALL CHECKS PASS`).

## 3. Status/consumer table

| Item | Label | Consumer note |
|---|---|---|
| report Lemma D and all-`d` singleton-max proof | `COUNTEREXAMPLE` to Lemma D | downgrade report headline to proof gap; do not export as PROVED |
| All-`d` `|A|≤2` tail dominance (PD) | `PROVED` | extends d=1/collinear cases; all orientations |
| All-`d` product-measure `(SC)` singleton-max | `OPEN` | only single-link constant and special cases usable |
| Single-link `C_sec^(1)(n',d,ρ)` | `PROVED` | exact finite constant for product-ANOVA testbed |
| Actual 4D SU(2) Wilson `(SC)`, all-layer `(LD)`, `(X_avg)`, `(BL)`, `(H2)` | `OPEN` | no a Clay-level result/a breakthrough claim |

## 4. Files and reproduction

- `REPORT.md` - this report.
- `checks.py` → `checks.log` - exact `Fraction`/integer checks (run `python3 checks.py`).
- Workdir `the working archive`; public candidate submitted via `submit_public.py --wave report --slot report --theme block` (integrator owns review/commit/push; `the public repository` untouched).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
