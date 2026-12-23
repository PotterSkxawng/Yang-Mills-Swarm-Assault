# report - R2 Referee/Replication: Opening 27 (Intermediate-law classification and Wilson rigidity)

**Slot:** report · **Role:** R2 Referee/Replication · **Opening 27** · **Date:** 2026-12-23
**Read-only inputs:** `report/README.md`, `earlier working reports.md`, `the working archive`, `external_research/HANDOFF.md`, `research/HOW_THEY_SOLVED_IT.md`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, and opening-27 sibling skeletons (an earlier working report, an earlier working report, an earlier working report; all still skeletons at snapshot ~10:07, so no substantive report platoon result was available to audit - the strongest current packaged results are the report opening-17 results above).

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` for un-replayed external/sibling statements; `ERRATUM` for corrections. Every finite/algebra/testbed result is kept separate from actual 4D SU(2) Wilson claims.

**Deliverables:** this `REPORT.md`; `checks.py` → `checks.log` (**41 PASS / 0 FAIL**, pure Python 3 stdlib, no candidate code imported; runtime ≈ 20 s).

---

## 0. Verdict card

1. **Actual-Wilson status: `OPEN`.** No actual 4D SU(2) Wilson intermediate-law theorem or counterexample is proved or refuted here. Opening 27's target `(H2)_diag` for all intermediate blocked laws `μ^{(j)}` (uniform `sup_j C_{A,j}<∞`, summable `C_B,j−1`, pinning/no coherent hidden holonomy) remains `OPEN`; no top-tier/a breakthrough. Clay problem `OPEN`. (`ASSESSMENT`, consistent with report/150/154 and report/294/320.)
2. **Independent replication of the strongest current results (report/150/154/038/039): all core exact/numerical claims reproduce.**
   - `PROVED` exact: Wilson Bessel-recurrence identities `W_n=0` hold through `β²⁸` (report reported `β²⁰`); `W_1(r^{(1)})` for the 2D character-RG rung-1 law `r_n↦r_n^4` has exact coefficients `+19/1769472 β⁸ −7/1769472 β¹⁰ +373/424673280 β¹² −155/1019215872 β¹⁴ +…` (match report exactly; extended to `β²⁸`); 2D `β_eff` series matches through `β¹²` (`1/64, −1/384, 1/3072, −79/2211840, 3211/849346560`); mismatch ratios `8/27` (`χ₂`) and `1/27` (`χ₃`) exact; corrected 4D coarse activity `E_{c1}` through `β¹⁴` and stale-vs-corrected differences (`1/1572864` at `β¹²`, `43/18874368` at `β¹⁴`) reproduce report; `β_fail(N)` for `N=1,2,3,4,5,6,8,12,20` reproduces to four decimals; `α_*=2.233423063746…` root of `g(α)=−1` verified; U(1) Wilson recurrence `=0` to `10⁻⁵⁵` vs U(1) Villain residual `−0.348397` at `κ=1` verified.
   - `NUMERICAL` exact data added: `W_2(r^4)` first nonzero is `37/2348273369088 β¹⁶` (`W_3(r^4)` starts `61/57711166318706688000 β²⁴`); `W_1(r^4)/β⁸` coefficients through `β²⁸` are in `checks.log`.
3. **New math result - the answer to R11/Opening 27 rigidity is: `W_n=0` for all `n` alone does NOT force Wilson, even among positive SU(2) central measures; tail decay plus nonvanishing moments does.**
   - `PROVED` algebra (§2): for sequences with `r_n≠0`, `W_n=0` for all `n≥1` is equivalent to the three-term recurrence `r_{n−1}−r_{n+1}=(n+1)κ r_n` with `κ=(1−r_2)/(2r_1)`. Thus the algebraic solution set of `{W_n=0}_{n≥1}` is **2-dimensional** (parameters `r_1,κ`, or `A,B` in `A I_{n+1}(β)+B(−1)^n K_{n+1}(β)`, `β=2/κ`); the Wilson curve is a 1-dimensional subset `r_n=I_{n+1}(β)/I_1(β)`.
   - `COUNTEREXAMPLE` (positive measure, all `W_n=0`): for any `p∈[0,1]`, `μ_p=p δ_I+(1−p)δ_{−I}` has `r_{2k}=1`, `r_{2k+1}=2p−1` and satisfies `W_n=0` for all `n≥1` (checked `n=1..22` exact, `r_odd=3/10`), but is not a finite-`β` Wilson law (endpoints `p=0,1` are only `β→±∞` limits). Haar (`r_n=0`, `n≥1`) also satisfies every `W_n=0`.
   - `PROVED-CONDITIONAL` (tail rigidity, explicit hypothesis H1: `r_n≠0` for all `n≥1`): if `μ` is a central probability measure on SU(2), `W_n(r)=0` for all `n≥1`, `|r_n|≤1` (automatic) and `lim_{n→∞} r_n=0` (e.g. the law has an `L¹` density), then either `μ` is Haar, or `μ` is a Wilson law with some `β∈R\{0}` (so `β>0` if all `r_n>0`; `β<0` if signs alternate, by the `r_n↦(−1)^n r_n` symmetry of `W_n`). Proof: `q_n=(r_{n−1}−r_{n+1})/r_n=(n+1)κ`; `κ=0` forces `r_{even}=1`, contradicting tail; for `κ≠0`, boundedness+tail kill the factorial-growing second solution (`K` branch; exact recurrence second solution at `β=2` grows `1,157,5.2×10⁶,…` to `3.7×10¹⁸` by `n=20`, check C6), leaving `r_n=A I_{n+1}(β)`; `r_0=1` gives `A=1/I_1(β)`, hence the Wilson curve. **The zero-moment edge where some `r_m=0` is `OPEN`** (explicit algebraic non-Wilson branches exist, e.g. `r_0=1,r_1=a,r_2=0,r_3=a,r_even=0,r_odd=a` satisfies all `W_n=0` and fails tail positivity; no positive tail-decaying zero-moment example was found, and the classification of that edge is not claimed).
   - `COUNTEREXAMPLE` to finite-truncation rigidity: for any finite `N` the system `W_1=…=W_N=0` is far underdetermined; explicit positive finite-Fourier law `r_1=1/10, r_2=(1−√(1−8r_1²/3))/2≈0.006712, r_n=0 (n≥3)` has `q(θ)≥0.66>0` and satisfies `W_1=0` in the germ/limit sense (numerical residual `8.7×10⁻¹⁸`); and the truncated sequence `(1,3/10,1,3/10,1,0,…)` satisfies `W_1=W_2=0` but `W_3=9/25≠0` (`PROVED` exact). So finite truncations admit non-Wilson solutions; infinite order plus tail is essential.
   - Labels: bare identity `W_1=0` is `PROVED` and **separates Wilson from the tested violating families one-way** (U(1) Villain, cyclic heat kernels, 2D character-RG rung-1); it is **not** a characterization of Wilson (`COUNTEREXAMPLE`). report §6 and R11 wording should be read with this qualification.

### Errata / statement-fidelity ledger (against report, report, report, report/039, report)

| ID | Source claim | Finding (independently checked) | Action / effect |
|---|---|---|---|
| E1 | report §0(4)/§4.2 and report §0(6)/§2.3 quote `N_pos(β)=…36,56` at `β=20,50` and `β_fail(32)=17.09884` as positivity thresholds | `NUMERICAL` replicated with 60-digit Decimal near `θ=π`: `q_{36}(20)` has min `≈−1.36×10⁻¹¹` (matches report witness `≤−1.36×10⁻¹¹`), `q_{44}(20)` min `≈+4.0×10⁻¹⁶`; `q_{56}(50)` min `≈−1.73×10⁻¹¹`, `q_{112}(50)` min `≈+1.6×10⁻⁴¹`. So `36,56` are `−10⁻¹⁰` tolerance-level, not strict positivity; strict `N_pos(20)≥44`, `N_pos(50)≥112`; strict `β_fail(32)≈15.0929` (report/151), not `17.09884`. report's own N=32 note and report/039/149/151 already flag this; report §0(6) prints `17.09884` without caveat. | Relabel `N_pos` rows as tolerance-level; use strict `44,112` (and `15.0929` for `N=32`) in public text. Structural conclusion `N_pos(β)→∞` and every fixed `N` fails positivity survives unchanged. `ERRATUM` (minor scope/tolerance), not a mathematical refutation. |
| E2 | report §6(1) “Character/Bessel Wilson locus (`PROVED`). Wilson single-plaquette laws are a 1D Bessel curve satisfying `W_n=0`”; R11 wording “does `W_n=0` force Wilson?” | One-way identity is `PROVED`, but `W_n=0` all `n` does **not** characterize Wilson among positive central measures: `pδ_I+(1−p)δ_{−I}` (`r_even=1,r_odd=2p−1`) satisfies all `W_n=0` and is non-Wilson (`COUNTEREXAMPLE`); algebraic solution space is 2-parameter. Tail/boundedness + nonzero moments gives Wilson (`PROVED-CONDITIONAL`, §2). | Add qualification in report §6/R11/public text; do not call `W_n=0` a Wilson rigidity without the tail hypothesis. The use of `W_1≠0` to prove non-Wilsonness of rung-1/Villain/cyclic laws is unaffected (`PROVED`). |
| E3 | report §2.4 quotes `N_pos(36)` at `β=20` in its `β_0=20,N=12` tower check; report §4.2 also says `N_pos(20)=36` | `q_{12}(20)<0` at rung 0 and later rungs positive is unaffected by the strict/tolerance question; but strict `N_pos(20)≥44`, so the exact `N_pos(20)=36` statement is tolerance-level. | Prefer `N_pos(20)≥44` or label empirical `−10⁻¹⁰`; tower failure conclusion unaffected. |
| E4 | report R1/R2/R3/R4 errata (stale `E_{c1}`, evaluator `86/27`, geometry counts, pair covariance) | Independently confirmed only the exact `E_{c1}` corrected series and stale differences (`A11-A12`); the `86/27` evaluator and geometry counts were not re-run here (`QUOTE` report). | Public text should use corrected `E_{c1}`; keep report's warnings as `QUOTE`. |
| E5 | report §2.1/§2.2 exact series and U(1)/Villain table | Replicated exactly (A1-A12, B0-B1, B11-B12); `W_1` series extended to `β²⁸`; no discrepancy found. | No erratum; additional coefficients available. |

---

## 1. What was replicated, and how (`checks.py`, 41 PASS / 0 FAIL)

All arithmetic in `checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `math`); no sibling code is imported or executed.

- **A. Exact formal power series (`fractions.Fraction`):**
  - `A1-A2`: Wilson `W_n=0` for `n=1..4` exactly through `β²⁸` using `I_k(β)=(β/2)^k J_k(β²)` (`J_k(t)=Σ (t/4)^m/(m!(m+k)!)`). Independent of report's code.
  - `A3-A5`: `W_1(r^4)` coefficients at `β⁸, β¹⁰, β¹², β¹⁴` equal the reported rationals; `W_1(r^4)` starts `(19/27)(r_1^{(1)})²`; extended values through `β²⁸` (t^8..t^14) listed in `checks.log`; `W_2(r^4)=37/2348273369088 β¹⁶+O(β¹⁸)`, `W_3(r^4)=61/57711166318706688000 β²⁴+O(β²⁶)`; `W_1(r^4)>0` for `β∈[0.05,20]` (`min≈4.2×10⁻¹⁶` near `β=0.05`, `max≈3.38×10⁻²` near `β=8`).
  - `A6-A10`: 2D `β_eff` inversion by fixed-point FPS gives `β⁴/64−β⁶/384+β⁸/3072−79β¹⁰/2211840+3211β¹²/849346560+…` (matches report); `χ₂` mismatch `8/27`, `χ₃` mismatch `1/27` exact.
  - `A11-A12`: corrected `E_{c1}=β⁴/128−β⁶/768+β⁸/1536+509β¹⁰/1105920−165277β¹²/849346560+1515833β¹⁴/11890851840+O(β¹⁶)` from `A_p={1/8,1/8,21/32,77/512,89/64}`; stale-`A_{12,14}` differences exactly `1/1572864` at `β¹²` and `43/18874368` at `β¹⁴`.
- **B. UV positivity and U(1) separation (`decimal` 60-digit Bessel + float/Decimal scans):**
  - `B0-B1`: `|W_1(Wilson)|≤1.1×10⁻¹⁶` numeric; `W_1(r^4)>0`.
  - `B2-B3`: `D_N(π)=−m(2m+1)` for odd `N=2m−1` (`m=1..30`); `min_θ D_N(θ)<0` for every even `2≤N≤100` (grid min; `D_2(2π/3)=−1`, `D_N(6/N)<0` for even `N≥8`). Supports report Theorem 4.1 (`PROVED` odd; `NUMERICAL` witnesses even).
  - `B4`: `β_fail(N)` from bisection/grid: `1.0445, 2.4332, 1.8790, 3.0381, 2.7324, 3.8087, 4.6284, 6.3257, 9.8049` at `N=1,2,3,4,5,6,8,12,20`, matching earlier working reports to `<2×10⁻³`.
  - `B5`: strict `N_pos(β)` for `β=0.25,0.5,1,2,3,5,8,10` is `1,1,1,2,4,10,16,22` (matches earlier working reports table; note report table at these `β` is already strict, unlike `β≥20`).
  - `B6-B9`: Decimal near-`π` evaluation (`χ_k(π−δ)=(−1)^k sin((k+1)δ)/sinδ`) gives `q_{36}(20)≈−1.36×10⁻¹¹`, `q_{44}(20)≈+4.0×10⁻¹⁶`, `q_{56}(50)≈−1.73×10⁻¹¹`, `q_{112}(50)≈+1.6×10⁻⁴¹`; confirms E1 and report/039/149 strict-vs-tolerance distinction.
  - `B10`: `g(α)=√(1+α²)−α asinh α`, root `g(α_*)=−1` at `α_*=2.233423063746…` (verified; asymptotic linear positivity law remains `PROOF SKETCH WITH GAPS` per report/039, not a proved error-controlled theorem here).
  - `B11-B12`: U(1) Wilson `R_1=r_0−r_2−(2/κ)r_1=0` to `10⁻⁵⁵` at `κ=0.5,1,2,5`; U(1) Villain residual `−0.489833, −0.348397, −0.146680, −0.032255` matches report table.
- **C. Rigidity algebra:** exact checks C1-C7 (`κ=0` atom mixture `W_n=0` to `n=22`; finite-`κ` non-Wilson recurrence solution at `β=2`, `r_1=1/2, r_2=0` has `r_4=−2, r_5=21/2`, `max|r_n|=349454` for `n≤10`; second recurrence solution grows unbounded; random exact recurrence families satisfy `W_n=0`).
- **D. Finite truncation:** `D1` positive finite-Fourier law with `W_1=0` (`min q≈0.660` at `r_1=0.1`); `D2` exact truncated solution with `W_1=W_2=0`, `W_3=9/25≠0`.

**Caveats on labels.** The exact checks certify exact rational identities and finite-precision/numerical grid statements only; `B3-B9` are `NUMERICAL` (not interval-certified), despite 60-digit Decimal arithmetic. No check is an actual 4D SU(2) Wilson measure theorem. report's an earlier working report evaluator warning (`86/27`) and geometry-count erratum are `QUOTE` not re-run here.

---

## 2. Rigidity theorem and proof sketch (Opening 27 target)

Let `μ` be a central probability measure on SU(2), `χ_n` the integer-spin characters (`χ_n(1)=n+1`), and
`r_n = E_μ[χ_n]/(n+1)`, so `r_0=1`, `|r_n|≤1`; if `μ` has density `w/Z` w.r.t. Haar, `q(θ)=w(θ)/Z=Σ_{n≥0}(n+1)r_n χ_n(θ)≥0`.

1. **Linearization (`PROVED`).** With `D_n=r_{n−1}−r_{n+1}`,
   `W_n=(n+1)r_n D_{n+1}−(n+2)r_{n+1}D_n`.
   If `r_n r_{n+1}≠0`, `W_n=0 ⇔ D_{n+1}/r_{n+1}=((n+2)/(n+1)) D_n/r_n`, so `q_n:=D_n/r_n` obeys `q_n=(n+1)κ` and
   `r_{n−1}−r_{n+1}=(n+1)κ r_n`, `κ=q_1/2=(1−r_2)/(2r_1)`.
2. **General solution (`PROVED` standard Bessel recurrence).** For `β=2/κ≠0`, this second-order recurrence has solutions `I_{n+1}(β)` and `(−1)^n K_{n+1}(β)`; every solution is `A I_{n+1}(β)+B(−1)^n K_{n+1}(β)`. The `I` branch decays super-exponentially; any `B≠0` gives factorial growth (checked numerically at `β=2`, C6), violating `|r_n|≤1` or `r_n→0`. Thus bounded/tail solutions have `B=0`; `r_0=1` forces `A=1/I_1(β)`, i.e. the Wilson curve.
3. **Sharpness (`COUNTEREXAMPLE`).** Without tail/`r_n≠0`, the 2-parameter family and the `κ=0` atom mixtures `pδ_I+(1−p)δ_{−I}` show `W_n=0` is not a Wilson characterization. For finite truncation (`W_1=…=W_N=0` only), solutions are even less rigid (D1-D2). Hence the correct statement is: **Wilson rigidity = `W_n=0 ∀n` + boundedness + tail `r_n→0` + no zero moments**, not `W_n=0` alone.
4. **Zero-moment edge (`OPEN`).** If some `r_m=0`, the division defining `q_m` fails; explicit algebraic branches with periodic zeros exist (`r_0=1,r_1=a,r_2=0,r_3=a,r_even=0,r_odd=a`), and a zero-branch forward shooting search showed no positive tail-decaying non-Wilson candidate, but this is not a proof. Classifying positive central measures with `W_n=0` all `n`, tail, and an isolated `r_m=0` is `OPEN`.
5. **Consequence for Opening 27 / R11.** `W_n=0` (all `n`) is a genuine one-way Wilson-specific identity (`PROVED`), separating Wilson from U(1) Villain, cyclic heat-kernel and 2D character-RG rung-1 laws (`W_1≠0` there), but it is **not** an if-and-only-if separator unless the tail/nonvanishing hypotheses are added (`PROVED-CONDITIONAL`). Controlling `W_n` under blocking (R11(b)) and using it as a quantitative intermediate-law invariant remain `OPEN`.

---

## 3. External comparator statement fidelity (all `QUOTE` report / primary metadata; no new external fetch needed)

- **Francescato, 3D SU(2) Wilson** (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0; AI-generated, unrefereed, computer-certificate-assisted, conditional on arithmetic/implementation certificates): proves 3D SU(2) transfer-matrix gap/unique periodic limit in a finite window `0<β≤1.80` (thresholds, directional purity/seed criteria), not 4D, and does not classify single-plaquette character laws or test `W_n=0`. Cannot be cited for Opening 27 Wilson rigidity or 4D `(H2)_diag`. (`ASSESSMENT`.)
- **Misumi, arXiv:2612.00849**: SU(2) Wilson on `R²×T²` with unit 't Hooft flux, fixed compact `N`, weak coupling `g_0→0`; constructs vacuum, clustering, area-law upper bound, gap `→ω_0`, glueball bound state. Not `R⁴`, not intermediate-law classification; no bearing on `W_n` rigidity. (`QUOTE` report §0/§4.)
- **Shen, arXiv:2611.39042**: anisotropic lattice YM at semi-strong couplings (`3D+`, arbitrary `β_{12}`, small `β_{13},β_{23}`); uniqueness; not isotropic 4D crossover and not a `W_n=0`/intermediate blocked-law theorem. (`QUOTE` report §5.1.)
- **Nissim, arXiv:2510.22788**: `U(N)` lattice Yang-Mills in 't Hooft regime, mass gap, unique infinite-volume limit and large-`N` via U(1)×SU(N); not 4D SU(2) Wilson, not a single-plaquette Bessel-rigidity result. (`QUOTE` report §0/§5.1.)
- **report global survey verdict:** no external result closes 4D weak-coupling `E`, `(H1)`, `(H2)` or `P`; purity-bootstrap/one-box lineage and 2D/3D results are method/calibration only. This remains the correct statement fidelity; no external result modifies Opening 27.

**Required credits:** Shoal `shoal/yang-mills-mass-gap` (issues #8/#11); an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, no file copying); KITP statements 3/4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); Armstrong `balaban-lean` / `yang-mills-informalization` (Apache-2.0); Hairer `humanise-yang-mills` (CC-BY-4.0); Francescato Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); Grover arXiv:2611.07400; an external public claim Haldane gap note; rStation papers #2/#4/#10/#11/#20 (AI-generated, unrefereed, cite URLs only); Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; arhancanli/yang-mills-mass-gap (no licence, cite only); bharathsrivats/fisher-lorentz-formalization (Apache-2.0); ColinBundschu/mass-gap (Apache-2.0); AIdevsmartdata/yang-mills-lean-statement (Apache-2.0).

---

## 4. OPEN items / blockers

1. **Actual 4D SU(2) Wilson `(H2)_diag`** with intermediate blocked laws: uniform `sup_j C_{A,j}<∞`, summable `C_B,j−1≤K/n_{j−1}`, pinning/no coherent hidden holonomy; no theorem or counterexample here (`OPEN`; report/150/154/mass-gap routeI).
2. **All-`f` 2D character-toy bound** `C_{B,j}≤1+K/n_j`; existing `C_A,C_B` passes are single-plaquette trial-sector/model-level (`NUMERICAL`/`PROVED-CONDITIONAL`, not all-`f` `H2`); `OPEN`.
3. **Rigidity zero-moment edge H1** (some `r_m=0` with tail `r_n→0`, positive central measure, `W_n=0` all `n`): `OPEN`.
4. **Blocking transformation of `W_n`**: quantitative decay/localization under 2D/4D blocking and use of `W_n`/tail separation for intermediate laws: `OPEN`; only rung-1 formal germ/`NUMERICAL` positivity is known here.
5. **Rigorous error-controlled `N_pos(β)=α_*β+O(...)` and `N_tail` asymptotics**: `PROOF SKETCH WITH GAPS`/`NUMERICAL` per report/039; `α_*` root verified numerically only.
6. **4D blocked-law tail separation** beyond formal `β⁸/β¹²` mismatch and corrected `E_{c1}` series: cost-14 pair cumulant and higher characters `OPEN` (report).
7. Sibling Opening-27 report reports (`report/244/246`) were skeletons at snapshot; no report opening-27 breakthrough was available to adjudicate. No permanent blocker.

---

## 5. Reproduction

From `[redacted]/yang-mills/the working archive`:

```sh
python3 checks.py > checks.log 2>&1   # 41 PASS / 0 FAIL, pure stdlib
```

Files: `REPORT.md` (this verdict card and referee report), `checks.py`, `checks.log`. Public submission is routed only through `the release process/submit_public.py` to the private inbox; `the public repository` is not edited here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
