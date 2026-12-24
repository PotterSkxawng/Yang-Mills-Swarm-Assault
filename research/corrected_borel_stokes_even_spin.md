# Corrected Borel-Stokes jet, H2-type descendants, and Stokes jump after the missing even-spin sector

## Integrator card

- **Exact claims/labels:** `PROVED` (exact rational formal algebra + computer-assisted finite evaluation): independent confirmation of the 16-configuration cost-10 missing even-spin sector (amplitude `1/128` each, total `1/8`), and exact corrected cost≤16 and partial cost≤18 Borel-Stokes jets `(Q0,Q1,Q2)`, large-`β` `(G0,G1)`, H2-type rational descendants and lateral Stokes ratios. `COUNTEREXAMPLE`/`ERRATUM`: all published numerical Borel-Stokes and H2-descendant constants through cost 16/18 (earlier report/147/149/456) and the claimed full `E_c1` cost-20 mixed classification/`β²⁰` partial decomposition (earlier report/491) are computed from the refuted boundary-support series. `OPEN`: full corrected cost≤18 (missing cost-18 even-spin insertions), full all-order Borel cancellation, and every actual 4D SU(2) Wilson H2/O4c/mass-gap routeI/mass-gap target.
- **Scope:** finite exact strong-coupling spin-network series on the `8^4` torus; no actual 4D continuum or Wilson theorem is claimed.
- **Constants:** corrected cost≤16 `Q=(-10477264, -457158936, -4768567617)`, `G0=342938`, `G1=-8234652`; corrected partial cost≤18 `Q=(-34139920, -1628460408, -18677772597)`, `G0=1000234`, `G1=-25981644`; corrected `β¹⁶=51396613/11415217766400`; corrected partial `β¹⁸=-8580682517/547930452787200`; Stokes ratio cost≤16 `57144867/2619316`, partial cost≤18 `203557551/8534980`.
- **Files:** `CLAIM.md`, `REPORT.md`, `corrected_borel.py`, `logs/corrected_borel.log`, `corrected_jet_table.csv`, `corrected_jet_summary.json`.
- **One-line public summary:** The 2026 strong-coupling Borel-Stokes and H2-descendant constants were built on an incomplete spin-network expansion; after adding the missing even-spin faces, all numerical values change, while the `t=2` non-cancellation obstruction survives through the known orders.
- **Opening exploited:** earlier report's `COUNTEREXAMPLE` (even-spin faces with nonzero mod-2 boundary, first at cost 10) versus the old-support Borel jet chain earlier report/149/456/489/491, which was never reconciled in report.
- **Ledger item moved:** C17-L7 primary (Borel/legal-torus consequences for actual-Wilson H2/O4c/mass-gap routeI), C17-L2 and C17-L6 secondary (audit and replacement of cost≤18 Borel-Stokes constants).

---

## 1. Verdict at a glance

1. **`PROVED` / independent verification of the earlier report counterexample.** The configuration consisting of the 8-face odd support `O=(0,384,3072,3457,3459,3504,3841,6531)` labelled `twoj=1` plus the single even-spin face `Q=3456` labelled `twoj=2`, with the coarse `b=2` boundary loop, has exact amplitude `1/128` in two independent evaluators (oriented-epsilon DSU and Gram; neither is the earlier report evaluator). Sixteen symmetry images sum to `1/8`, the coefficient of `ρ_{1/2}^8 ρ_1` at cost 10, omitted by the old boundary-support (`∂S=B0`) expansion. Hence the old `E_c1` series and everything derived from it is not the true connected activity.
2. **`PROVED` exact corrected Borel-Stokes jet.** Extending the product-rule jet of earlier report to the earlier report corrected monomial list gives, at `t=2` with `u=1−t/2` and `Q_N=πA_N`:
   - cost≤16: `Q0=-10,477,264`, `Q1=-457,158,936`, `Q2=-4,768,567,617` (`G0=342,938`, `G1=-8,234,652`);
   - partial cost≤18 (all 17 corrected cost≤16 monomials plus the area-18 `ρ_{1/2}^{18}` term `41081/16384`; missing cost-18 even-face insertions excluded): `Q0=-34,139,920`, `Q1=-1,628,460,408`, `Q2=-18,677,772,597` (`G0=1,000,234`, `G1=-25,981,644`).
   Old earlier report totals were `(-32,035,216,-1,531,579,704,-17,612,915,901)`; all nine old rows were reproduced exactly by the same independent code before applying the correction.
3. **`COUNTEREXAMPLE`/`ERRATUM` to the H2-ready constants.** Every rational descendant and Stokes ratio through cost 16/18 in earlier report/456 is wrong for `E_c1`: e.g. cost≤16 `πC_{log(1+G)}=-10,477,264/342,939` (was `-8,372,560/266,043`), and the cost≤18 Stokes ratio `E_u/(2C_log)` becomes `203,557,551/8,534,980=23.8498…` (was `191,447,463/8,008,804=23.9046…`); leading jump magnitude becomes `68,279,840 e^{-2β}` (was `64,070,432 e^{-2β}`). earlier report/491's cost-20 mixed-spin completeness and `β²⁰` partial decomposition were also restricted to supports `∂S=B0`, so they omit cost-10 even-spin monomials such as `ρ_{1/2}^8ρ_1` and are not complete for `E_c1`.
4. **What survives (`PROVED` finite).** All 17 corrected cost≤16 monomial amplitudes are strictly positive with positive `K=2C∏d·N_odd`, total `K=10,477,264`; adding the positive area-18 term gives partial `K=34,139,920`. Thus the nearest finite-term Borel singularity remains exactly `t=2<c_*=3π²/11`, the leading log remains strictly negative, and no finite-order leading-log cancellation occurs through cost≤16 or known partial cost≤18. The termwise `c_r>c_*` disk obstruction and the qualitative Wall-II conclusion (only a resummed/non-termwise transform cancelling `t=2` could pass) survive; the old quantitative H2 inputs do not.
5. **Exact corrected series fragments.** `β¹⁶=51,396,613/11,415,217,766,400` (was `−3,427,667/11,415,217,766,400`, sign flip); corrected partial `β¹⁸=−8,580,682,517/547,930,452,787,200` (was `−5,694,677,477/547,930,452,787,200`); subtracting the area-18 leading term gives `−3,455,397,773/136,982,613,196,800`, matching earlier report's connected-odd partial. Full corrected `β¹⁸` remains `OPEN` pending cost-18 even-face insertions.

---

## 2. Independent verification of the missing even-spin term

The old expansion sums connected supports `S` with `∂S=B0` and assigns higher spins only inside `S`. The exact SU(2) spin-network integral only forces the mod-2 boundary of the *odd-spin* faces to equal `B0`; integer-spin faces are unconstrained mod 2. earlier report's minimal counterexample uses eight `twoj=1` faces `O` bounding `B0` plus one `twoj=2` face `Q=3456`. Evaluating the nine plaquette loops plus the coarse boundary with the independent earlier report evaluator gives `1/128` by DSU and `1/128` by Gram (the earlier report evaluator also gives `1/128`); the 16 symmetry copies in the certified table sum to `1/8` for `ρ_{1/2}^8ρ_1`. A direct rerun of the earlier report cost≤10 exhaustive log confirms 16 valid configurations and no others at cost≤10.

*Scope caveat carried from earlier report:* the cost≤16 missing-monomial list is exhaustive over connected odd-face configurations; disconnected closed odd components of area≥8 remain a residual caveat. Our independent contribution is the evaluator check, the exact formal jet/descendant/Stokes recomputation, and the erratum adjudication; the monomial amplitudes are inherited from earlier report and cross-checked through the `β`-series engine (reproducing `β¹⁶` and the `β¹⁸` partial exactly).

---

## 3. Exact jet method

With `z=1/β`, the unnormalized Bessel asymptotic series `S_m(z)` has coefficients `b_k=(1/2)^k(1/2−m)_k(1/2+m)_k/k!` and Borel transform `_2F1(m+1/2,1/2−m;1;t/2)`. At `t=2` (`u=1−t/2`), its log coefficients are
`Q_N(S_m)=(-1)^{m+1}(a)_N(b)_N/(N!)²`, `a=m+1/2`, `b=1/2−m`.
Writing `ρ_{n/2}=(n+1)S_{n+1}/S_1` and solving in the product-rule algebra
`Q_N^{fg}=(1/N!)Σ_{m=0}^N (-1)^m 2^m (N-m)![Q_{N-m}^f a_m^g + Q_{N-m}^g a_m^f]`
determines `Q_N(ρ_{n/2})` for `N=0,1,2`. Feeding the old monomials first reproduces every entry `(Q0,Q1,Q2,G0,G1)` of all nine earlier report rows and all earlier report cost≤16 descendant fractions exactly, validating the engine before the corrected input is applied. The `β`-series check uses an independent exact Bessel power-series implementation.

Missing monomial jets (total `Q=(-2,104,704,-96,880,704,-1,064,856,696)`, `G0=76,896`, `G1=-1,918,368`, `K=2,104,704`): largest term `ρ_{1/2}^{14}ρ_1` at `Q=(-1,876,224,-86,440,320,-950,089,680)`; next `ρ_{1/2}^{12}ρ_1^2` at `(-129,024,-6,300,672,-73,368,960)` and `ρ_{1/2}^{12}ρ_1` at `(-82,944,-3,331,584,-31,669,056)`. Full per-row table is in `corrected_jet_table.csv`.

---

## 4. Corrected descendants and Stokes jump

For `Φ` analytic at `G0`, `πC_Φ=Φ'(G0)Q0` and `πE_{u,Φ}=Φ'(G0)Q1−2Q0G1Φ''(G0)`.

| `Φ(G)` | old cost≤18 `πC_Φ` | corrected cost≤16 `πC_Φ` | corrected partial cost≤18 `πC_Φ` |
|---|---:|---:|---:|
| `log(1+G)` | `-32035216/923339` | `-10477264/342939` | `-6827984/200047` |
| `G/(1+G)` | `-32035216/852554908921` | `-10477264/117607157721` | `-6827984/200094011045` |
| `2G/(1+G)^2` | `59158600471584/787197197048207219` | `7186082968736/40332081061682019` | `13659149840544/200141033137595575` |

| `Φ(G)` | corrected cost≤16 `πE_u` | corrected partial cost≤18 `πE_u` |
|---|---:|---:|
| `log(1+G)` | `5258539183784/39202385907` | `29035879812216/200094011045` |
| `G/(1+G)` | `62776287818536/13444027020560673` | `383840378863608/200141033137595575` |
| `2G/(1+G)^2` | `-14352131186752007152/1536827060801352212649` | `-153571641625154047152/40037613256076581992025` |

The variance model `2G/(1+G)^2` still has `πC>0` and `πE_u<0`; the sign pattern of all three descendants is unchanged. The lateral jump `ΔG(β)=2πi e^{-2β}[C_log−E_u/(2β)+…]` has corrected leading magnitudes `2|Q0|=20,954,528` (cost≤16) and `68,279,840` (partial cost≤18), with ratios `E_u/(2C_log)=Q1/(2Q0)=57,144,867/2,619,316=21.8167…` and `203,557,551/8,534,980=23.8498…` (old: `16,745,120`, `64,070,432`, `21.5154…`, `23.9046…`).

---

## 5. Ledger status change and consequences

- **C17-L7 (primary):** the qualitative consequence "the termwise graph Borel transform has nearest singularity `t=2<c_*` and cannot supply a `c_r>c_*` Wall-II/H2 disk; only a resummed non-termwise transform cancelling `t=2` could pass" **survives** after correction with stronger residues (`K=10,477,264` at cost≤16; `≥34,139,920` partial cost≤18). Every published quantitative H2/Stokes input from earlier report/456 and the cost-20 partial decomposition from earlier report/491 is **refuted for `E_c1`** and replaced above for cost≤16 and known partial cost≤18.
- **C17-L2 (secondary):** cost≤16 corrected Borel-Stokes jet `(Q0,Q1,Q2)` and partial cost≤18 jet delivered exactly; the missing cost-18 even-spin insertions are isolated as the single arithmetic gap blocking a full corrected cost≤18 jet.
- **C17-L6 (secondary):** independent exact engine reproduces the old table before correction and the earlier report `β¹⁶`/`β¹⁸` partial after correction; all assertions pass.
- **Actual 4D SU(2) Wilson H2/O4c/mass-gap routeI:** unchanged, `OPEN`. No finite-series result is promoted to an actual Wilson theorem.

---

## 6. Files and reproducibility

- `corrected_borel.py` → `logs/corrected_borel.log`: pure Python 3 stdlib, exact `Fraction`; validates all 9 old earlier report rows, evaluates the cost-10 counterexample by two earlier report evaluators, computes corrected jets/descendants/Stokes ratios, asserts all identities and writes `corrected_jet_table.csv`, `corrected_jet_summary.json`.

**Final labels:** `PROVED` exact rational corrected jets, descendants, Stokes ratios, and `β`-series checks; `PROVED` finite independent counterexample evaluation; `COUNTEREXAMPLE`/`ERRATUM` old-support Borel-Stokes/H2/cost-20 constants; `OPEN` full corrected cost≤18 (cost-18 even-spin insertions), all-order Borel cancellation, legal-torus `2∈V_crit`, and actual 4D SU(2) Wilson H2/O4c/mass-gap routeI/mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
