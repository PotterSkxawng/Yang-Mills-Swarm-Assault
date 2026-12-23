# report (C07 F2) - Independent exact replay package and boundary-deduplication audit

**Scope.** Fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics and finite Certificates. No continuum, actual-Wilson weak-coupling, or Clay claim. All arithmetic decisions below are exact integers or `fractions.Fraction`; floats appear only as display/search aids.

## 1. Main certified results

### 1.1 Boundary-deduplicated support counts: report overcount corrected (`N_p=(4,60,80,1092,2728)`)

Independent enumeration of link-connected cube animals (`k=1..4`, 644,240 `k=4` states) and boundary-support translation classes gives:

| `n` | embedded classes | through fixed `(0,1)` plaquette `N_p` | seam classes | through fixed link (`embedded`) |
|---:|---:|---:|---:|---:|
| 6 | 4 | 4 | 0 | 12 |
| 10 | 36 | 60 | 0 | 180 |
| 12 | 40 | **80** | 120 | 240 |
| 14 | 468 | 1092 | 0 | 3276 |
| 16 | 831 (`k<=4`), **1023** (`+192 k=5`) | 2216 (`k<=4`), **2728** | 3096 | 6648 (`k<=4`), 8184 |

These are boundary-translation classes; the raw filling-normalised dedup used in report gives `n=12: 161` at `k<=4` (one extra duplicate) and, after adding all 5-cube completions, `45` embedded classes at `n=12` and `1041` at `n=16`, i.e. the inherited `N_p(12,16)=(90,2772)`. The correct values are the v4 values **`N_p(12)=80, N_p(16)=2728`** (embedded classes `40,1023`). report is confirmed; report/101/102 and inputs quoting `90/2772` inherit this overcount.

**Explicit missed duplicate witness (counterexample to report boundary dedup).** With cubes encoded `[x0,x1,x2,x3,missing_axis]`, the two distinct 4-cube fillings

- `C1 = [[0,0,0,0,0],[0,0,0,0,1],[0,0,0,0,2],[0,0,0,0,3]]`
- `C2 = [[1,0,0,0,0],[0,1,0,0,1],[0,0,1,0,2],[0,0,0,1,3]]`

have identical boundary supports after translation, but their report filling-normalised raw boundaries differ, so report's set dedup kept both. Full independent counts: `k<=4` boundary classes by size `{6:4,10:36,12:160,14:468,16:3927,18:15348,20:68142,22:249696}`; `k=5` new classes are exactly `192` at `n=16` (all embedded), and zero at `n=12`. Parents `n=20,22` cannot yield a new `n<=16` boundary: a new cube `q` outside a 4-cube filling `C` can cover at most `|C|=4` faces of `∂C`, so `|∂(C∪{q})| ≥ |∂C|+6-8 = |∂C|-2 ≥18`. The `k<=4` states match report's totals and settle the open audit flags in report row 6, report row 4 and the pending reconciliation in report §3.

**Impact on the hybrid margins.** Replacing `(90,2772)` by `(80,2728)` lowers the embedded `S_emb` term; the corrected exact `n=11,F=12` cap term raises it slightly. Exact checks: at the report `β=0.5402` point (`Fs=119/8000=0.014875`), corrected counts + exact cap give total `0.0148665640233 < 0.014875`, margin `8.4359767e-6` (still pass, `T0=52439`); at report `β=0.5398`, corrected + exact cap total `0.0148994087215 < 0.0149`, margin `5.9127848e-7` (still pass, `T0=11606`); at report `β=0.556`, corrected margin improves from `5.333738e-5` to `5.334773e-5` (`T0=11626`). No margin is endangered by the correction.

### 1.2 Cap census and exact cap weights: F=12 and F=16 shells

Independent enumeration on the cached exact `<=3`-cube animal boundaries (`n=10:36`, `n=12:32/40` embedded, `n=14:444/468` embedded) gives:

- every `n=10` sphere has exactly one cap; the 36 capped `n=11` supports have profile `16×deg2 + 4×deg3`, `plaq01=66`, `links_axis0=180`, `links_sum=720`. Each has exactly 32 `(pairing,monodromy)` states, connected weight `260/27` and total weight `12` in units of `a1*u^10` (stats `(ncomp,χ)={(2,4):2,(1,2):20,(1,0):10}`); through fixed link `36·5·260/27 = 5200/3`.
- `n=12` `<=3`-cube spheres have 0 caps. The 444 `n=14` `<=3`-cube spheres have **888** cap supports, each profile `24×deg2 + 4×deg3` with 32 states, connected weight `260/27`, total weight `12` in units of `a1*u^14`; aggregate through-link weight `888·(28/4)·260/27 = 538720/9`.

This independently confirms both the report `F=12` cap term `(5200/3)a1 u^10 q_eff^11 Ψ^20` (and refutes earlier working reports counts `T11=576u^12…`, which is smaller by factor `2.018` at `β=0.539`) and the report `F=16` cap term `(538720/9)a1 u^14 q_eff^15 Ψ^28`. Completeness of the cap census against the remaining 4-cube-only spheres (8 at `n=12`, 24 at `n=14`) remains open, as is the all-order multi-sheet tail.

### 1.3 Formal campaign-profile endpoint and ceilings (formal profile only)

With exact Bessel enclosures and the corrected embedded table through 22, the report formal parity profile `F4` at the first-strip endpoint `β=600203/1000000`, `Fs=1157/100000`, `qs=1000001/1000000`, including both cap shells (and `R_tail=(12/5)(5x)^24/(1-(5x)^2)`) has exact upper total `0.01156675469494 < 0.01157`, margin **`3.2453050596e-6`** (`R_caps12=1.91521379e-7`, `R_caps16=3.69023966e-9`). Exact infeasibility is certified at `F1@0.554070` (265 cells), `F3@0.556800` (271), `F4@0.600280` (229), `F5@0.587930` (235); the older hybrid profile is certified infeasible at `0.5404` (285 cells) and `0.5410` (83 cells), and the even-tail+caps embedded-through-22 profile at `0.557`/`0.558` (131/63 cells). These are ceilings for the named formal functionals, not universal non-KP no-gos.

### 1.4 Local cube graph, roots and thresholds

Independent Z4 enumeration reproduces 78 neighbours, 1062 edges, degrees `{22:12,24:48,34:6,42:12}`, independence polynomial `1+78w+1941w^2+19624w^3+88479w^4+183258w^5+170107w^6+62136w^7+7332w^8` (532,956 sets, α=8), exact rational Sturm proof of 8 simple negative roots, nearest modulus bracket `[0.02419025249351048, 0.02419025249351137]`, and certified brackets `β_KP=[1.4025955,1.4025956]`, `β_Shearer=[1.4043481,1.4043482]`, `β_FP=[1.4540861,1.4540862]` (neighbourhood independence polynomial), `β_localzero=[1.9616204,1.9616205]`, `β_tree=[2.1449402,2.1449403] < 2.2`. At `β=2.2`, `w_cube=0.040165819655… > r_min` (ratio `1.660413`).

## 2. Campaign arithmetic and counterexamples

- report Theorem 1 integer family `N_k=12(k!)^{12}((k-1)!)^6` is verified: `N_2=49152`, `N_3=1,671,768,834,048`, `N_4=20,446,719,959,719,867,318,272 > 3·5^23=35,762,786,865,234,375` (ratio `5.717×10^5`), `N_7 > 3·5^41` (ratio `3.29×10^33`); only `k>=4` exceeds the face-count bound. The unweighted divergence conclusion is unchanged.
- Multi-sheet counterexamples to `3·5^{F-1}` are re-verified: doubled cube `12·2^12=49,152 > 9,375`; tripled cube `12·(6·3·2^5)·6^12=15,045,919,506,432 > 2,288,818,359,375`.
- A valid all-order multi-sheet repair is still missing; the parity tail `1/(1-(5x)^2)` is proved only for the single-sheet formal profile. `β≈0.539-0.600203` certificates remain conditional on that tail and on finite support completeness; actual 4D SU(2) Wilson mass gap/crossover remain untouched.

## 3. Runnable reproducibility package (pure Python 3 stdlib)

No third-party packages, network, or private paths are used. Tested on CPython 3.9.6 and 3.12.15. `MANIFEST.json` lists SHA-256 hashes, commands, runtimes and flags.

| Script | Output | Purpose |
|---|---|---|
| `src/core_exact.py` | `tables/core_exact.json`, `logs/core_exact.log` | graph, polynomial, Sturm roots, Bessel thresholds, FP radius |
| `src/hybrid_exact.py` | `tables/hybrid_exact.json`, `logs/hybrid_exact.log` | exact old/new hybrid rows, T0, profile ceilings |
| `src/campaign_profiles.py points\|ceil0..3` | stdout / `logs/campaign_profiles.log` | F1/F3/F4/F5 endpoint + feasible points + exact ceilings |
| `src/recount_cache.py gen\|bound\|k5` | checkpoints, `tables/boundary_classes_k4.json`, `logs/recount_cache.log` | resumable cube-animal and boundary-class enumeration |
| `src/finalize_k5.py` | `tables/support_recount_final.json`, `logs/support_recount_final.log` | final `N_p` and class counts |
| `src/n11_caps_exact.py` | `tables/n11_caps_exact.json` | 36 F=12 caps, weights `260/27`, aggregate `5200/3` |
| `src/caps16_exact.py` | `tables/caps16_exact.json` | 888 F=16 caps, aggregate `538720/9` |
| `src/impact_corrections.py` | `tables/impact_corrections.json` | corrected-count margins + integer counterexamples |

Resumable commands: run `python3 src/recount_cache.py gen --budget 35` until DONE, then `bound --budget 60` until DONE (then `k5 --budget 12` or use the recorded `k5_ckpt.pkl`; the face-count lemma rules out `n=20,22` parents for `n<=16`), then `finalize_k5.py`. `caps16_exact.py` also checkpoints. All final tables/logs are present in this slot. Missing/omitted artifacts: the exact wrapping integer `T0` was not computed for the formal endpoint row with `qs=1.000001` (it is order `10^6`; feasibility `total<=Fs` is exact); checkpoint `.pkl` caches are regenerable and omitted from public extras; no non-stdlib dependency exists.

## 4. Errata / consumer bridge

1. Replace `N_p(12,16)=(90,2772)` by **`(80,2728)`** (embedded classes `40,1023`; total boundary classes at `n=12` is `160=40+120`). Cite this package and report; correct report/101/102 and any copied table. report §3 reconciliation is resolved.
2. Replace earlier working reports `T11=576u^12…` by exact `R_caps=(5200/3)a1 u^10 q_eff^11 Ψ^20` (and add `R_caps16=(538720/9)a1 u^14 q_eff^15 Ψ^28` on the `<=3`-cube census).
3. Keep the missing lemma explicit: a degree-aware, weighted all-order seam/mixed-`k` multi-sheet tail (or a proved support growth below the report threshold) plus `(FC<=16)`/`S24` completeness. No actual-Wilson consumer may cite the fixed-β certificates as a weak-coupling theorem.

**Labels:** PROVED (finite graph/Sturm/Bessel/count/cap/ceiling arithmetic and the duplicate-witness counterexample); PROOF SKETCH WITH GAPS (overall `(G2-rest)`/polymer window because the all-order multi-sheet tail and finite shell completeness are unproved); OPEN (all-order tail, `F<=24` completeness, support growth, crossover, actual 4D SU(2) Wilson mass gap/Clay).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
