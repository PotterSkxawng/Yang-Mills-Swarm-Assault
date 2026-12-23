# report - R1 Red-Team: Opening 22 (Seam/offset weighted Gram and boundary layers)

**Slot:** report (R1 Red-Team, Opening 22) · **Date:** 2026-12-23
**Inputs audited (read-only):** `report/README.md`, `report.md`, `NEXTGEN_SWARM_W37.md`, `research/SEAM_TERMS.md`, `research/SEAM_ENUMERATION.md`, `research/report.md`, `the working archive`, `the working archive`, and peer skeletons `the working archive`.
**Labels:** `PROVED` (exact derivation/enumeration here), `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `ERRATUM`, `OPEN`.
**Scope:** no actual 4D SU(2) Wilson proof or refutation is claimed; all Wilson status remains `OPEN`.

---

## 0. Verdict card

1. **Actual-Wilson target status unchanged: `OPEN`.** No weighted `O(n'^3)` cross-seam Gram theorem or counterexample for actual 4D SU(2) Wilson at any `β_W>0` is obtained in the audited corpus or here. The consumer chain `(BL) ⇒ p=1 (X_avg) ⇒ C_B≤1+K/√n'` is conditional and survives only with explicit aspect-ratio constants.

2. **MAJOR CONVENTION ERRATUM (`PROVED`/`ERRATUM`).** The "exact 16-offset seam geometry" of `SEAM_TERMS` and report/156/157/160/161/162/163 is computed in the **closed-link** cube convention (`V'_x={links with both endpoints in x+[0,n'-1]^4}`), not in the actual v7 **base-in-cube** convention (`V'_x={links base(e)∈x+[0,n'-1]^4}`; `research/TRIAGE_A.md`, `BL_COVARIANCE` §3.1, earlier working reports/report). Those reports label the closed-link numbers "v7/report"; report §1.1 is the only one that honestly names its convention "closed-link". The two conventions have **different exact 16-offset seam counts**, although both have total cut count `2n'^3` per path and average seam fraction `2/n'` (closed) or `2/(n'+1)` (base):
   - *Closed-link (all 16 offsets identical):* `|T|=4n^4=n'^4/4`, `|C|=4n^3=n'^3/2`, `|I|=4n^3(n-1)=n'^3(n'-2)/4`; per path per offset `(T,C,I)=(n^4,n^3,n^3(n-1))`; every offset has one active cut face per direction.
   - *v7 base-in-cube (offsets not equivalent):* for offset `w∈{0,1}^4`, `k=|w|`:
     \[
     |T_w|=4n^4+k n^3,\qquad |C_w|=2k n^3,\qquad |I_w|=4n^4-k n^3.
     \]
     The aligned offset `w=0000` has **zero cut paths** (`|C|=0`, `|T|=|I|=4n^4`). For a fixed path of orientation `μ`, cut coverage per offset is `2n^3` if `w_μ=1` and `0` if `w_μ=0` (8 offsets nonzero); total over all 16 offsets is `16n^3=2n'^3`. Averaging over the 16 offsets gives the v7 single-link counts `T=(n'+1)n'^3`, `C=2n'^3`, `I=(n'-1)n'^3` of report/100. Exact enumeration for `n=1,2` (`n'=2,4`, `L=5,8`) verifies every entry in `src/audit.py` §1 (`logs/audit.log`).

3. **Row-sum erratum in report (`COUNTEREXAMPLE` to the stated "exact row sum", `PROVED` replacement).** report (0.2)/(1.2) claims `W(n')=(2n'-1)^4-(2n'-4)^4=96n'^3-360n'^2+504n'-255` is the exact row sum of the cut-overlap weight `w(x,x')=1[C(x)∩C(x')≠∅]`. It is not: it is the union over all path translates (`|∪_μ R_μ(D-D)|`), which omits the constraint that the base cube fixes one of the two path parities and therefore overcounts. In the same closed-link convention, the exact fixed-cube row sum (including the self term) depends only on `s=#` matching coordinates between the two offsets:
   \[
   R_{\rm closed}(s)=4(2n-1)^3-\binom{s}{2}(2n-1)^2+\binom{s}{3}(2n-1)-\binom{s}{4}.
   \]
   For `k=|w'-w|` Hamming distance (`s=4-k`): `R=(65,84,99,108,108)` at `n'=4` and `(1,2,3,4,4)` at `n'=2`. Summing over the 16 offsets gives row sums (incl. self) `47` at `n'=2` and `1535` at `n'=4`, independent of the base offset, versus report's `81` and `2145` (overcounts `34` and `610`). Direct enumeration at `n'=4` by offset confirms `(65,4·84,6·99,4·108,108)` (an earlier working report `geom_audit.py` printed `1535` total and by-offset `65,84,99,108`; our `audit.py` re-verifies `1535` and `n'=2` `47`).
   In **v7 base-in-cube** the row sum depends on `k0=|w_0|`: for support intersection `a=|supp(w)∩supp(w')|`,
   \[
   R_{\rm base}(a)=3a(2n-1)^3-\binom{a}{2}(2n-1)^2+\binom{a}{3}(2n-1)-\binom{a}{4},
   \]
   and summing over all 16 shifts gives (incl. self) `k0=0,1,2,3,4`: `0, 24, 44, 62, 79` at `n=1` (exhaustive) and predicted `0, 648, 1260, 1842, 2399` at `n=2`; base offset `0000` has row sum `0` identically because `C=∅`. Both conventions remain `O(n'^3)` (closed total leading `64n'^3`; base max leading `96n'^3`), so this erratum changes constants and the "uniform across 16 offsets" claim, not the exponent.

4. **Algebra erratum in report (1.4) (`PROVED`).** `(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15`, not the printed `4n'^3-6n'^2+4n'-1` (which equals `n'^4-(n'-1)^4`). The numeric values `R_w=65,369,1105` for `n=2,3,4` and the inequalities `R_w<4n'^3`, total `≤64n'^3` are unaffected.

5. **Linear-chaos constants (`PROVED`, confirms report/157/160/162/163 and `||S_lin||=n'^3`, `C_partial=1`).** In the additive iid Gaussian model, `c_e=(X^0_e+X^1_e)/2`, `Var(c_e)=1/2`, each cut path contributes Rayleigh eigenvalue `1/2`, and the total cut coverage is `2n'^3`:
   \[
   \|S_{\rm lin}\|_{L^2(\mu^c)}=n'^3,\qquad C_{\partial}^{\rm lin}=1,\qquad \varepsilon_X^{\rm lin}=1/n'.
   \]
   The per-offset decomposition depends on convention:
   - closed-link: all 16 offsets have `||S_{w,lin}||=n'^3/16=n^3/2`, summing exactly to `n'^3`;
   - v7 base-in-cube: offset `0000` has `S_w=0` on linear chaos (indeed `D_x` diagonal-zero on the product Gaussian because `C(x)=∅`); each of the other 15 offsets has norm `n^3=n'^3/8`; for a fixed path orientation `μ`, 8 offsets cut it with eigenvalue `n^3`, summing to `n'^3`. Hence `∑_w||S_w||=15n^3=1.875n'^3>||S||` and the per-offset claim "every offset has eigenvalue `n'^3/16`" is closed-link-only.

6. **report asymmetric-fibre model replicated exactly; bounded-aspect `n'^4` is bulk-exterior-driven, not boundary-cut-driven (`PROVED` exact identity; `NUMERICAL` scaling).** Our independent rank-one conditional-expectation derivation reproduces report eq. (2.8) `Q_w=|C|/4+T^2/(3M-2T)-β_+ n_+^2/4-β_- n_-^2/4` as exact `Fraction`s for synthetic and actual-geometry cases, and reproduces its `Ray(s,n)` table (`Ray(s=1)/n'^3=0.57973065...` at `n=128`, matching `0.579731`). We then computed the variant `Q_ext` in which the fine exterior observes only the exterior paths `O` (both halves), dropping cut-path outside half-links: `Ray_ext/n'^3` also grows linearly (larger than full, ≈1.3-2× over the tested range) and `Ray_full-Ray_ext=O(n'^3)` (`(full-ext)/n'^3=-0.3344,-0.3376,-0.3432,-0.3491,-0.3537,-0.3565,-0.3581,-0.3590,-0.3594` for `n=2..512`; full `Ray_full/n'^3=0.3349..1.2869`, exterior-only `0.6693..1.6464`). Thus the `Θ(n'^4)` leakage in this family comes from the global coarse-fibre cross-mode visible through the volume exterior fibre `O` (`~M` paths), while the boundary cut half-link observations reduce it by an `O(n'^3)` term. report's phrase "peer ... reach `Θ(n'^4)` ... using cut-half-link observations only" is imprecise/incorrect; its own §4 boundary-vs-volume fibre conclusion is the correct one. report/155 are **not** boundary-only counterexamples.

7. **Boundary-only `O(n'^4)` counterexample status: `OPEN` at bounded aspect; only growing-aspect / abstract support-only `n'^4` exist (`PROVED` for audited models / `OPEN` general).**
   - report's all-ones Gram `J_N` (`N=L^4`) has spectral radius `N=L^4=Θ(n'^4)` at `L=Θ(n')`, but it is an incidence-relaxation object (`||A_x||≤1`, boundary support, translation covariance) not realized by a local product Gaussian or any audited positive Gibbs measure.
   - report's boundary-support-only sparse-monomial family in the local product Gaussian gives `Ω((L/n')^4 n'^3)`: at bounded aspect `Θ(n'^3)` (constant `~1/e`), reaching `Θ(n'^4)` only when `Λ=L/n'≳n'^{1/4}` (growing aspect). The `d=2` matching-upper-bound remains `OPEN`.
   - report's uniform boundary vector has row sum `Θ(n'^3)` (`16,73,202` at `n=2,3,4`), while the boundary-collar overlap *pair count* `(2n-1)^4=Θ(n'^4)` only makes naive pair-norm Schur `O(n'^4)`; it does not furnish an `n'^4` operator.
   - Every bounded-aspect `n'^4` counterexample in the corpus (report latent-`Z`, report asymmetric-fibre, report RP block/fibre) has a volume/global cross-mode or volume-fibre observation; cutting to boundary fibre size drops the RP model to `Θ(n'^3)` (an earlier working report §4).

8. **L-aspect quantifiers settled (`PROVED` for model bounds; consumer chain conditional).**
   - In the closed-link local product Gaussian (report), for `n'=2n≥4`, any `L`, `||S||≤64·(n/(n-1))·(L/n')^4·n'^3` and `||S||≥⌊L/n⌋^4 n'^3`. For fixed aspect `Λ=L/n'`, this is `Θ(Λ^4 n'^3)`; for growing `L/n'`, `||S||/n'^3≥(L/n)^4→∞`, so **no `L`-uniform `O(n'^3)` constant exists even in the local product Gaussian**. Only bounded aspect `L≤Λ_0 n'` gives `C(Λ_0)n'^3` (`C(Λ_0)~64Λ_0^4`), and the lower bound shows the `Λ^4` dependence is sharp there.
   - report's `L^4≤O(n'^4)` is a quantifier error: `L^4=O(L^4)`; it is `O(n'^4)` only when `L=O(n')`, and on `L≫n'` the translation/support ceiling is worse than `n'^4`. Conversely its `(BC_K)` lower-bound obstruction `K≥(c_1(β_W)/2)(L/D_0)^4` (quoted from `BL_BCK`) also degenerates on growing aspect.
   - Consumer chain: any `C_∂=C(β_W,Λ_0)` gives `ε_X≤C_∂/(ϖ n')` and `C_B≤1+K/√n'` uniformly along dyadic towers at fixed aspect; a constant depending on `L` as `L^4/n'^3` or growing aspect breaks uniformity (`PROVED-CONDITIONAL`, report/162/160; literal `1+K/n'` still needs `p=2` or shell `R=O(n'^3)`, both blocked).
   - report's asymmetric-fibre `Θ(n'^4)` obstruction already occurs on the standard torus `L=2n+4` (`Λ→1`), so bounded-aspect restrictions do **not** rescue an `O(n'^3)` claim that omits coarse-fibre locality/decay.

9. **What survives as rigorous positive content.** Exact geometry (both conventions), exact row-sum formulas, exact linear constants, report `Q_w`/`Ray(s,n)` formulas, report product-Gaussian `Λ^4 n'^3` upper/lower bounds, and report's RP replication/boundary-vs-volume scaling (not re-run here; consistent) all survive with corrected labels/constants. Actual Wilson `(BL)`/`(X_avg)`/`(H2)` remain `OPEN`.

---

## 1. Exact 16-offset geometry comparison (`PROVED`)

For `n'=2n`, `M=2L`, `x=2y-w` (`w∈{0,1}^4` is the cube start parity, 16 classes of `L^4` translates each):

| quantity | closed-link (SEAM_TERMS/report..163) | v7 base-in-cube (actual v7; report/100/119) |
|---|---|---|
| cube `V'_x` | both link endpoints in `{x..x+n'-1}^4` | link base in `{x..x+n'-1}^4` |
| per cube `|C(x)|` | `4n^3=n'^3/2` all offsets | `2k n^3`, `k=|w|` (`0` for `w=0000`) |
| per cube `|T(x)|` | `4n^4=n'^4/4` all offsets | `4n^4+k n^3` |
| per cube `|I(x)|` | `4n^3(n-1)` all offsets | `4n^4-k n^3` |
| per path per offset `C` (orientation `μ`) | `n^3` all offsets | `2n^3` if `w_μ=1`, else `0` |
| per path per offset `T` | `n^4` all offsets | `n^4` if `w_μ=0`; `n^3(n+1)` if `w_μ=1` |
| total per-path cut coverage | `2n'^3` | `2n'^3` (same) |
| average per-cube `|T|,|C|,|I|` | `4n^4, 4n^3, 4n^3(n-1)` | `(n'+1)n'^3/4, n'^3/2, (n'-1)n'^3/4` |

Exact enumeration `logs/audit.log` §1 for `n=1,2` matches every formula.

## 2. Row-sum formulas and errata (`PROVED`)

- Closed-link exact row (incl. self) by agreement `s`: `R_closed(s)=4(2n-1)^3 - C(s,2)(2n-1)^2 + C(s,3)(2n-1) - C(s,4)`. Proof: for each orientation `μ`, two cubes with offsets `w,w'` agree longitudinally iff `w_μ=w'_μ`; single-direction overlaps always contribute `(2n-1)^3`; intersections of `j≥2` directions require those `j` coordinates to agree, giving inclusion-exclusion `-C(s,2)(2n-1)^2+...`. Verified exhaustively `n=1` all 16 base offsets (row `47`) and directly at `n=2` base `0000` (row `1535`, by `|w|`: `65,336,594,432,108`).
- Base-in-cube exact row: for direction `μ`, both offsets must have `w_μ=w'_μ=1`; longitudinal cut sets have two faces, so a single active direction gives `3` longitudinal placements (`0,±n`) times `(2n-1)^3`; `j≥2` intersections force longitudinal placement `0`, giving `R_base(a)=3a(2n-1)^3-C(a,2)(2n-1)^2+C(a,3)(2n-1)-C(a,4)` where `a=|supp(w)∩supp(w')|`. Summing over all 16 `w'` gives base-`k0` totals `0,24,44,62,79` at `n=1` (exhaustive; excluding self `0,23,43,61,78`) and predicts `0,648,1260,1842,2399` at `n=2`. Verified directly at `n=2` for `w0=1000` and `w0=1111` in `audit.py`.
- report `W(n')` vs direct row: `n'=2`: `81` vs `47`; `n'=4`: `2145` vs `1535`. `W(n')` is not a row sum.
- report (1.4) expansion corrected: `(n'-1)^4-(n'-2)^4=4n'^3-18n'^2+28n'-15`; printed `4n'^3-6n'^2+4n'-1` is wrong at every `n'`.

## 3. Linear-chaos constants (`PROVED`)

- All conventions: each path has total cut coverage `2n'^3`; product Gaussian coarse variance `1/2`; per cut `D_x` Rayleigh eigenvalue `1/2`; hence `||S_lin||=n'^3`, `C_partial^{lin}=1`, `ε_X^{lin}=1/n'`.
- Closed-link: per-offset `n'^3/16=n^3/2` for all 16 offsets; sum `n'^3`.
- Base-in-cube: offset `0000` gives `0` (empty `C`); each of 15 other offsets gives `n^3=n'^3/8` on the orientation channels with `w_μ=1`; per fixed path, 8 offsets cut it summing to `8n^3=n'^3`; `∑_w||S_w||=15n^3=1.875n'^3`.

## 4. report exact replication and bulk-vs-boundary decomposition (`PROVED` identity / `NUMERICAL` asymptotics)

Independent rank-one Gaussian derivation: with `r=a/M` (where `a=2∓s` for `±` signs), `o=M-T`, `α=2/(3M-2T)`, `γ=Tα`, `g=(I-P_T)F=Σ_T c_e - Tα Σ_{e∈O}c_e` has sign-`σ` coefficient vector `w=1/2` on `T`, `-γ/2` on `O`; conditioned on observed sign-`σ` coordinates `A` of size `n_A=M-n_{σ,\rm inside}`, the conditional variance is
`q_σ = Σ_A w_j² + 2c S_A + n_A c² - [r/(1+r n_A)](S_A+n_A c)^2`, `c=rΣ_j w_j`.
Summing `q_++q_-` equals report (2.8) exactly as `Fraction`s for all tested `(M,T,C,k,s)` (including actual `n=2` geometry), and the resulting table matches report §2.4 (e.g. `n=128, n'=256: Ray(s=1)/n'^3=0.57973065`).

Boundary variant `Q_ext`: observe only exterior paths `O` (drop cut outside half-links). At `s=1`, `Ray_ext/n'^3` grows at least as fast (`n=2..512`, `Ray_ext/n'^3=0.6693,0.6771,0.6928,0.7170,0.7538,0.8175,0.9379,1.1748,1.6464`; full `0.3349,0.3395,0.3497,0.3679,0.4002,0.4609,0.5797,0.8158,1.2869`), while `(Ray_full-Ray_ext)/n'^3=-0.3344,-0.3376,-0.3432,-0.3491,-0.3537,-0.3565,-0.3581,-0.3590,-0.3594` approaches a constant: the cut half-link observations contribute only a lower-order `O(n'^3)` reduction, not the `n'^4` leading term. Exact `Fraction` values at `n=2`: `Ray_full=21.435451`, `Ray_ext=42.837253`; at `n=4`: `173.832308` vs `346.690022` (`logs/audit.log`). Hence report's bounded-aspect `n'^4` is driven by the bulk exterior fibre; it is not a boundary-only phenomenon.

## 5. Boundary-only and L-aspect status (`PROVED`/`OPEN`)

- No bounded-aspect boundary-only `Θ(n'^4)` counterexample exists in the audited models: abstract `J_N` is not a measure; product-Gaussian sparse boundary monomials need `Λ=L/n'≳n'^{1/4}`; uniform boundary vectors row-sum `Θ(n'^3)`; report/157/162 bounded-aspect `n'^4` mechanisms are volume/global cross-modes (our `Q_ext` check). Whether some other local positive measure can achieve boundary-only `Θ(n'^4)` at bounded aspect remains `OPEN`; actual Wilson is `OPEN`.
- L-aspect: product-Gaussian closed-link `||S||≤64(n/(n-1))(L/n')^4 n'^3`, `||S||≥⌊L/n⌋^4 n'^3`; fixed aspect `C(Λ_0)n'^3`, growing aspect unbounded ratio (`COUNTEREXAMPLE` to L-uniform `O(n'^3)` in local model). report's `L^4=O(n'^4)` is `O(L^4)`; translate-cube ceiling is only `O(n'^4)` when `L=O(n')`. report's `n'^4` already at `L=2n+4`, so bounded aspect does not rescue an `O(n'^3)` statement lacking locality.

## 6. Files, logs, reproduction

- `src/audit.py` - all sections above, pure Python 3 stdlib (`fractions`, `itertools`, `collections`): exact geometry both conventions (`n=1,2`), exhaustive row sums `n=1` + direct `n=2` spot checks, formula/errata checks, linear constants, exact `Fraction` replication of report `Q_w` and `Q_ext` scaling table, L-aspect checks. Run `python3 src/audit.py`; log `logs/audit.log`.
- `src/explore.py`, `src/explore2.py` - exploratory bitmask/set geometry and row enumeration; logs `explore2.log` (background run output captured; geometry/row tables).
- `src/check_model.py` - preliminary exact/Fraction replication scaffold for report `Q_w`.
- `REPORT.md` - this red-team report.

## 7. Recommended integrator actions

1. Propagate the convention erratum: either relabel the report Opening-18/`SEAM_TERMS` 16-offset tables as **closed-link** (not v7) and add the base-in-cube table above, or recompute all finite constants in base-in-cube. Both conventions share total cut `2n'^3` and exponents; exact per-offset constants and aligned-offset behavior differ.
2. Patch report: replace the claimed exact row sum `W(n')` by `R_closed(s)` (or the base-in-cube `R_base(a)`); keep the `O(n'^3)` purpose with corrected constants (`≤64n'^3` closed; base max row `≤` about `96n'^3` at `n'=...`; exact sums above). Keep `||S_lin||=n'^3, C_∂=1` (confirmed) but qualify per-offset `n'^3/16` as closed-link-only.
3. Patch report eq (1.4) expansion; keep numeric values and `≤4n'^3`/`≤64n'^3` bounds (correct polynomial is smaller for `n'≥2`).
4. Qualify report §0 item 6 wording: the `n'^4` term is bulk-exterior-driven; it does not furnish a cut-half-link-only counterexample. Cite our `Q_full-Q_ext=O(n'^3)` check as consistent with its §4 boundary-vs-volume result.
5. Do not publish any "boundary-only `O(n'^4)` counterexample at bounded aspect" as proved; retain `OPEN`. Publish the exact geometry/row-sum/linear-constant corrections as a red-team note if useful (public-safe, no external copied files).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
