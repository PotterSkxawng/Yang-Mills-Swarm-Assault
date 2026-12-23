# Fixed-box trace at crossover scout audit

**Slot:** report (S Scout, Opening 3) · **Date:** 2026-12-23
**Scope:** scout internal/external state of Opening 3, map proved/claimed/open, give top three concrete attacks, and deliver exact checks where possible.
**Naming note:** report Opening 3 ("Fixed-box trace at crossover") is the same frontier as **report Opening 2** ("fixed-box spectral trace `X_N(s)` at the crossover"); report Opening 3 was coarse-action membership. Reports use both numberings - cite by title as well as number.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `TOY`/`EXACT` as in sources. Nothing here proves or disproves actual 4D SU(2) Wilson fixed-box trace at the crossover. All fetched/source content treated as data.

---

## 0. Verdict at a glance

1. **Actual-Wilson Opening 3 target remains `OPEN`.** No certified fixed-box trace `X_N(s) ≤ 1/8192` (or `X_{crit}` threshold) at `β_eff = O(1)` exists for actual 4D SU(2) Wilson on principal boxes. What exists: exact finite-`N` spectral/trace algebra, exact reduced-model and lower-dimensional testbeds, finite-slice `1^3` truncated `nmax ≤ 4` spectra through `β=2`, exact rational truncation-tail certificates at small/medium `β`, and abstract/reduced-model no-go results (`report`, `report`, `report`, `report`, `report`, `report`; `report` survey: all conditional reductions and external purity-bootstrap/3D results have open inputs or are not 4D).
2. **New exact corollary here (`PROVED`; finite-checked).** For any nonnegative transfer spectrum with `θ_T = Σ_{j≥1} r_j^T`, `r_1 = e^{−Δ}`, and any `1 ≤ k ≤ T`:
   \[
   \theta_T \le r_1^{T-k}\theta_k,\qquad \theta_T \le \theta_k^{T/k}.
   \]
   Applied to the report certified `nmax=4` `1^3`-slice brackets (`θ_1,θ_2,θ_4` and `Δ_flux^lo`) this yields a certified all-`T` trace bracket
   `log(1+e^{−TΔ_min^hi}) ≤ X_T ≤ min_k log(1+θ_k^hi e^{−(T−k)Δ_min^lo})`
   (`PROVED-CONDITIONAL` on exact stored truncated entries; doubles, not interval-arithmetic; quadrature excluded).
3. **New certificate-ceiling number (`PROVED-CONDITIONAL` table).** The certified minimal time `T_cert(β)` at `nmax=4` **equals** the numerical `T_min` from report at every matched `β ≤ 1.0` (`3,3,4,5,6,7,7,10` at `β=0.05,0.1,0.2,0.3,0.5,0.6,0.7,1.0`; ratios `1.00`), then degrades at `β=1.5` (`T_cert=20` vs numerical `16`, `1.25×`) and `β=2` (`78` vs `26`, `3.00×`). At `β=2` the certified upper bound at `T_min=26` is `X_26^up = 0.1188 ≫ c=1.22e−4`. **Bottleneck:** the gap lower bound `Δ_flux^lo=0.1343` vs numerical `Δ_flux≈0.3948` (report operator-norm tail), not the trace/tail width. Thus report trace-tail certificates hit their finite-box truncation ceiling before the `β=2` crossover.
4. **Audit finding (`NUMERICAL`, actionable).** The report certified `θ_1` brackets (built from report `N5/N6` stored spectra) contain the report `nmax=4` `θ_1` values at only **5/10** matching `β`; exclusions are quadrature-grid variants (max relative discrepancy `5.9e−3` at `β=1.5`, `4.8e−4` at `β=0.5`; report uses `q5/q6` orders, report excludes quadrature error). Brackets and spectra must be matched to the same quadrature grid; the quadrature gap remains `OPEN`.
5. **Independent check results (`checks.py` → `checks.log`, all PASS).** Constants `c=1/8192`, `δ=e^c−1`, `log(1/δ)=9.010852311502`, `log(3/δ)=10.109464600170`; 5000 random-spectrum checks of both all-`T` inequalities (max excess `4.4e−16`); `125` report rows verified for `θ_1=e^{X_1}−1` and all `75` `nmax≥2` finite rows verified for the exact triplet law `T_min=⌈log(3/δ)/Δ_flux⌉` and `T_min(rank3)=T_min` (0 mismatches); threshold ratios to external purity criteria computed below.
6. **Top three concrete attacks** (§4): (A) tighten the `β=1-2` `1^3` gap/trace bracket with sector trace-tail bounds (`λ_e^P+δ_e`), higher `nmax=5/6`, and interval quadrature - target `T_cert(2) ≤ 30`; (B) prove a finite-box truncation-ceiling no-go for raw `‖K‖≤e^{3β}` trace-tail certificates and quantify what polymer/KP tails would be needed; (C) use exact 2+1D Z2 / 3D Z2 testbeds to decide purity-bootstrap adaptation and prove the non-uniform-`L` testbed ceiling, while translating external thresholds (Grover `1/450`, rStation #4 `1/69`, Francescato 3D SU(2)) as comparators only.

---

## 1. Internal state map: proved / claimed / open

| Item | Status | Source / locator | Notes for Opening 3 |
|---|---|---|---|
| Finite-`N` dictionary `X_N(s)=log Tr R^T`, `X≤c ⇔ θ≤δ=e^c−1`, `X_T=Σ_j r_j^T`, `θ_T` monotone, `θ_T≤θ_k r_1^{T−k}` | `PROVED` exact algebra | report `ONEBOX_TRACE_ATTACK` §1-2; report §0 item 1; this note §2.1 | `δ−c=7.45e−9`; use `δ`, not `c`, for exact thresholds |
| Sharp purity/gap theorem `D_N ≥ Σ_i w_i φ(e^{−Sγ_i})`, `φ(m)=2log(1+m)−log(1+m²)`; E ⇒ gaps `6.9985/6.3044/5.6095/4.9126 /S`; gap+trace sufficiency | `PROVED` finite-torus algebra | report `E_GAP_TRACE` Thm A/B, Cor. A.1/B.1/B.3 | `D_N` small ⇔ spectral/purity control; gap alone insufficient (Thm C counterexample) |
| Fixed-box lower bound `X ≥ log(1+(1−δ)^T)` for `16T⁴ε(β/2)≤3/32`; all fixed lattice boxes and `T≲(β/logβ)^{1/4}` fail E/`(B°)` | `PROVED` | report `FIXEDBOX_ASYMPTOTICS` Thm 2.1-2.2 | Trajectory must move box with cutoff; no fixed-box witness |
| Principal trajectory `T_N=Ns`: `β_eff=c_1(ℓ(β)−log T)` finite; free gluons `X_free=2.9541` and toron rotor `X_tor~(3/2)logβ_eff` kill weak-coupling branch; `E`/`(B_tun)` `OPEN` | `PROOF SKETCH WITH GAPS` / `OPEN` | report §§1,3-5; report §§5-6 | Any witness must sit at strong effective coupling `β_eff=O(1)`; `Ω_crit` window `9.84-12.09` (report) |
| 2D exact Z2 & SU(2) transfer spectra; SU(2) `X_N(1)→0.131211356`; multiplicity 1 not `d_j²`; rational `β⁴` coefficients | `PROVED` finite-`N` formulas; `NUMERICAL` limits | report §1.1 (replicated) | 2D exact limits calibrate, not 4D |
| 2+1D Z2 exact transfer spectra/traces (`2×2,2×3,3×3,2×4`), rational-`t` certified intervals; no `L`-uniform threshold; principal `N=1` never passes, `N=2` passes only `β≤0.2` | `EXACT`/`NUMERICAL` (`TOY`) | report §3; report §3; report §1.2 | Testbed ceiling confirmed in lower dimension; no monotone-in-`L` law |
| 3D Z2 KS Hamiltonian gaps (`λ=2`, `0.5`) and 4D Z2 gauge transfer on spatial `2³` (threshold `β*=0.05653` for `X_2≤c`); 3D trace caveat top-5 Ritz | `NUMERICAL`/`TOY` | report §1.3-1.4, §2.2 | Auxiliary abelian testbeds only; 4D Z2 passes only deep strong coupling |
| 4D `1^3` SU(2) Wilson slice: `nmax=4` spectra at `β=0.05..2`, `T_min=3..26`, exact triplet law `T_min=⌈log(3/δ)/Δ_flux⌉`, rank-3 threshold, tower ranks `2/3/9→11/74/284`, character omitted-weight thresholds | `NUMERICAL`/`TOY`; exact finite-matrix identities | report §§2,5; independently re-verified here (§3) | `nmax=4` controlled to `0.1%` omitted character weight through `β=2`; quadrature error `−0.27%` (`β=1,q5`), `−0.57%` (`β=2,q5`) in `X_1` |
| Character-truncation operator/trace tail theorem on `1^3`: `δ_N=e^{3β}(2c_0^{3/2}η_N+η_N²)`, `Tr T^t` tail, exact rational Bessel enclosures; combined `X_1,X_2,X_4,Δ_0` intervals through `β=0.5`, `N≤4` | `PROVED` algebra; `EXACT` rational tail; `PROVED-CONDITIONAL` on truncated entries | report §§1-2 | Tail radius conservative `300-2500×`; quadrature entries not interval-certified (`OPEN`) |
| Trace-tail lemma `0≤Tr T−Tr T_P≤κτ`, `Tr T²` bound, sector-wise twists, `λ_0^F≤λ_0^P+κτ_0`, `θ_4` refinement; 14 certified threshold crossings (`b_1`, `θ_1=q*`, twists, `Δ_flux`, `Δ_0`, `θ_4`, `θ_1=1`) | `PROVED` algebra; `PROVED-CONDITIONAL` numerics | report §3, §3.4 | Tiny-`β` brackets width `≲1e−11`; at `β=2` widths `0.2-1.8`; `b_2=1/548` not separately certified |
| Factor-7 erratum; flux-gap repulsion `δ_2=β/12+O(β²)`, `δ_3=3δ_2+O(β³)`; corrected boundary order | `ERRATUM`/`NUMERICAL` | report §§2,4-5 | `log(7/q*)` is not a necessary E-bound; valid `m_f=3` conditional on cubic symmetry |
| KS_4D `A=4` completion on `1^3`, A=3 sign flip is truncation artifact, flux-limited trace threshold `τ*≥log(m/δ)/Δ_min`, twist identities | `EXACT`/`NUMERICAL` (`TOY`) | report §§0,4 | Flux-limited diagnostic; no Wilson-transfer relation |
| Actual 4D SU(2) Wilson certified `X_N(s)≤1/8192` on principal box at crossover; interval-certified trace on any 4D SU(2) box at crossover | `OPEN` | report verdict card; report §7; report row 2 | No actual-Wilson counterexample either |

### 1.1 Other internal facts useful for attack design
- `ONEBOX_TRACE_ATTACK` §4 (`PROVED-CONDITIONAL`): gap `(G)` + short-time trace `(Th)` implies `(B_tun)`; both actual-SU(2) inputs remain `OPEN`; local RP product counterexamples and PSTS show positivity/RP/locality/gap alone cannot replace trace/UV-density control.
- `ONEBOX_TRACE_ATTACK` §2.6: weakest certified one-box threshold via MAC(2) is `x_crit=9.5442790266e−4=7.82c`; `(B_tun)` at `1/8192` is stronger than needed but still `OPEN`.
- `FIXEDBOX_ASYMPTOTICS` §3: rotor formulas exact in reduced constant-mode model; free-gluon `X_free=2.9541078015` (`24200×c`; report corrected old `24198`); rotor threshold `τ≈5.33-10.11` corresponds `g²≈85-162`, outside EFT validity.
- `report` top-priority map: actual mass-gap route unchanged; opening-2 (report numbering) exact finite-`N` core + toy spectra only.

---

## 2. New exact checks and all-time trace certificate

### 2.1 Corollary (`PROVED`)
Let `r_1 ≥ r_2 ≥ … ≥ 0`, `θ_T = Σ_{j≥1} r_j^T` (finite or summable), `r_1 = e^{−Δ}`, integer `T ≥ k ≥ 1`. Then
\[
\theta_T = \sum_j r_j^k\,r_j^{T-k} \le r_1^{T-k}\,\theta_k,
\qquad
\theta_T = \sum_j (r_j^k)^{T/k} \le \Bigl(\sum_j r_j^k\Bigr)^{T/k} = \theta_k^{T/k},
\]
using `0≤r_j≤r_1` and the `ℓ_p`/`ℓ_1` norm monotonicity for nonnegative sequences (`T/k≥1`). Both are sharp at rank-one spectra. Finite checks on 5000 random spectra (`checks.py` §1) give max relative excess `4.44e−16`.
**Certified bracket (`PROVED-CONDITIONAL`).** From report brackets `θ_k ∈ [θ_k^lo, θ_k^hi]`, `Δ_min^lo ≤ Δ_min = −log r_1 ≤ Δ_min^hi` (with `Δ_min = min(Δ_flux, Δ_0)`), for any `T`:
\[
\log\bigl(1+e^{-T\Delta_{\min}^{hi}}\bigr)\ \le\ X_T\ \le\
\log\!\Bigl(1+\min_{k\in\{1,2,4\},\,k\le T}\min\bigl(\theta_k^{hi}e^{-(T-k)\Delta_{\min}^{lo}},\,(\theta_k^{hi})^{T/k}\bigr)\Bigr).
\]
The lower bound uses `θ_T ≥ r_1^T ≥ e^{−TΔ_min^hi}`; the upper bound uses the corollary and `r_1^{T−k} ≤ e^{−(T−k)Δ_min^lo}`. This extends report's `θ_1,θ_2,θ_4` brackets to **all `T`** on the exact-truncated-matrix level.

### 2.2 Certificate table at `nmax=4` (`PROVED-CONDITIONAL` on stored truncated entries)
`T_cert(β) = min_T` with certified `X_T^up ≤ c` (using `k∈{1,2,4}`). Matched rows vs report `NUMERICAL` `T_min`:

| `β` | `Δ_flux^lo` | `Δ_flux^hi` | `θ_1^hi` | `T_cert` (k=1) | `T_cert` (all k) | numerical `T_min` | ratio |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.05 | 4.357428 | 4.357497 | 0.03974 | 3 | 3 | 3 | 1.00 |
| 0.10 | 3.640482 | 3.640769 | 0.08417 | 3 | 3 | 3 | 1.00 |
| 0.20 | 2.902098 | 2.903341 | 0.1884 | 4 | 4 | 4 | 1.00 |
| 0.30 | 2.454434 | 2.457450 | 0.3157 | 5 | 5 | 5 | 1.00 |
| 0.50 | 1.867826 | 1.877434 | 0.6512 | 6 | 6 | 6 | 1.00 |
| 0.60 | 1.651912 | 1.666633 | 0.8654 | 7 | 7 | 7 | 1.00 |
| 0.70 | 1.466431 | 1.487661 | 1.1154 | 8 | 7 | 7 | 1.00 |
| 1.00 | 1.028294 | 1.078629 | 2.1102 | 11 | 10 | 10 | 1.00 |
| 1.50 | 0.515173 | 0.651168 | 4.7361 | 22 | 20 | 16 | 1.25 |
| 2.00 | 0.134315 | 0.410174 | 8.7849 | 85 | 78 | 26 | 3.00 |

All 33 report rows are printed in `checks.log` §2 (e.g. `β=0.7`: `k=2/4` improves `T_cert` from 8 to 7; `β=1.3`: 16→15; `β=2`: 85→78). At `β=2`, certified `X_26^up=0.1188` vs `c=1.221e−4`; lower bound at `T_min=26` is `X_26^lo=2.34e−5 ≤ c`, consistent. **Reading:** the all-`T` corollary certifies the exact numerical threshold through `β=1` at this cutoff, then the gap bracket (not trace tail) controls the ceiling.

### 2.3 Cross-checks on report data (`NUMERICAL`, independent parse)
- All `125` rows satisfy `θ_1=e^{X_1}−1` (within `1e−9` relative).
- All `75` rows with `nmax≥2` and finite `T_min` satisfy `T_min=⌈log(3/δ)/Δ_flux⌉` and `T_min(rank3)=T_min` (0 mismatches), confirming the report triplet law from its own table.
- **Quadrature-grid caveat:** report `nmax=4` `θ_1` lies outside report brackets at `β=0.1,0.2,0.3,0.5,1.5` (relative offsets `1.3e−6, 1.8e−5, 8.1e−5, 4.8e−4, 5.9e−3`), inside at `0.05,0.6,0.7,1.0,2.0`. report brackets are conditional on exact report `N5/N6` stored entries and exclude quadrature error; report production points use `q5/q6` (`β=1.5` `q6` vs report `N5`/`N6` difference dominates). Do not mix brackets across grids when claiming certified values.

---

## 3. External state relevant to Opening 3 (from report survey; not re-fetched here)

All external items below are `CLAIMED`/unrefereed unless noted; none supplies a 4D Wilson crossover trace bound. Credit as in report `REPORT.md` and `external_research/HANDOFF.md`.

- **Purity bootstrap lineage:** OpenAI Haldane gap (Sept 24, 2026, `openai/math` family 268) and Grover arXiv:2611.07400 (Nov 5, 2026) - finite-system purity criteria ⇒ uniform gap in spin chains/all dimensions, not gauge-specific; Grover `D`-dim finite-system criterion `1−Q ≤ [2(2^D−1)^2]^{−1}` (`1/450` for `D=4`). rStation #2/#4/#10/#11 (AI-generated, no explicit licence - cite only): #4 total-purity recursion `1−Q≤1/69` ⇒ gap `≥1.658/β0` at `1/450`, arbitrary aspect ratios; #2 Bakry-Émery `β_W<1/8`; #11 forced Hessian `β_W<9/56`; #10 Dobrushin `β<1/9`. All fixed-spacing/strong-coupling or conditional; no 4D continuum gap.
- **3D SU(2) certified seeds:** Francescato, Hexagon `2612.00919v3` and `2612.03348v2` (CC-BY-4.0, AI-generated, unrefereed, conditioned on arithmetic/implementation certificate hypotheses): 3D SU(2) Wilson transfer gap, unique periodic limit in dyadic windows, area law for `0<β≤1.80`; directional-purity/seed certificate architecture. Not 4D; closest methodological template for certified seed + purity bootstrap.
- **3D abelian Higgs/scalar QED3:** Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0) - Lean-checked 3D gauge-Higgs gap/non-free 4-point; not pure YM, no 4D input.
- **Conditional 4D reductions (all with open seed):** Smith Zenodo 24094979 (`D_N≤2/137` conditional on Hyp. 10.16); One Cube Hexagon `2610.00341v7`; v4 six-author Preprints `202611.1282.v4` (threshold `1/4097`); da Silva Jr Zenodo 25508176 (MIT, `D_ret≤0.058` for even `L≥256`, seed OPEN); arhancanli/yang-mills-mass-gap (WIP, no licence - cite only; threshold `0.058`, Lean `1/46`, small box `2×4³` up to `b≤0.91`, "mass gap NOT proved"); Maloney Zenodo 24628312 (SU(3) `1/48`); George Zenodo 23227070 (`1/4096` purity bootstrap); Agience/entroptics-mass-gap v0.4.3 (code Apache-2.0/paper CC-BY-4.0; conditional (S),(M),(E)); Rémondière Zenodo 24287758 (CC-BY-4.0); SYLforge spectral tests; Taylor/others in report §8.
- **Threshold comparison (exact constants, comparators only):** Smith E uniform per-torus `b=2/(137·15)=2/2055=9.732360e−4` (`1−e^{−b}=9.727626e−4`); Grover `D=4` `1−Q=1/450=2.222222e−3` is `2.283×` larger; rStation #4 `1−Q=1/69=1.449275e−2` is `14.89×` larger. These are different objects (total purity vs per-torus log-purity `b_i`), so the ratios are **not** a transfer of sufficiency; they only calibrate how weak/conservative the external constants are relative to `D_N≤2/137`.
- **Other frontier:** Misumi arXiv:2612.00849 (`R²×T²` 't Hooft flux, weak coupling, not `R⁴`); Shen arXiv:2611.39042 (anisotropic semi-strong); Piazza-Shen arXiv:2610.35286 (2D LSI all couplings); Nissim arXiv:2510.22788 (U(N) large-N); Yi Yu Zenodo 25530047 (certified SU(3) plaquette bounds at `β=6`, exact rational certificates, no continuum/gap, no licence - cite only); Cohen one-phase equivalences (Lean-checked inside OpenAI hierarchy; statement fidelity, not gap). No external fixed-box trace bound for 4D SU(2) Wilson was found; `report` conclusion: no new external estimate closes or bounds `E/(H1)/(H2)/P`, all `OPEN`.

---

## 4. Top three concrete attacks (actionable for report B/E/R slots)

### Attack A (exploit, highest immediate payoff): certify the `1^3` slice at `β=1-2` by unblocking the gap bracket
- **Do:** (i) apply the sector trace-tail bound `λ_e^F ≤ min((√λ_e^P+√μ_e)^2, λ_e^P+δ_e)` (report used the second form only for `λ_0`, not for flux sectors) to tighten `Δ_flux^lo` at `β=1-2`; (ii) compute `nmax=5,6` truncated spectra at `β=1.2-2.0` with exact rational/outward-rounded interval quadrature (report `interval_rat.py` style) so the tail half is unconditional on entries; (iii) use the all-`T` corollary above with `k=1,2,4` and sector top/trace brackets.
- **Falsifiable milestone:** raise `Δ_flux^lo(β=2)` from `0.134` to `≥~0.35` (numerical `0.395`) and certify `X_26^up ≤ c` at `nmax=4` (or `nmax=5` with certified `nmax` shift); if impossible with `O(1)` tail bounds, the finite-box truncation ceiling is a theorem-level obstruction, not a numerical accident.
- **Owners:** next E1/B1 exploit + R2 replication; files `[internal archive]`, `[internal archive]*`, `[internal archive]` (read-only).

### Attack B (kill/ceiling): finite-box truncation-ceiling no-go for raw-`‖K‖` trace-tail certificates
- **Do:** prove an explicit inequality showing any certificate of the report/344 form with `κ=e^{3β}` (or `e^{β P}` on `P` plaquettes) cannot certify `X_T≤c` below a critical `β_cert(nmax, box)`; specialize to `1^3`, `nmax=4` and compute the exact `β` threshold where `θ_1^hi(β) e^{−(T−1)Δ^lo(β)}>δ` for `T=T_min`. Compare against alternative tails: polymer/KP (would require extending beyond strong-coupling windows), Perron-Frobenius/Collatz-Wielandt entrywise positivity, or direct exact-rational truncated matrix.
- **Why:** prevents wasted slots trying to raise `nmax` for a `1^3`-slice bracket at `β=2` when the gap/tail constant, not the matrix dimension, blocks certification; quantifies the exact "truncation ceiling" asked for in the opening target.
- **Deliverable:** a short `PROVED`-style ceiling theorem + table `β_cert(nmax)`; already our `T_cert` table shows the ceiling at `nmax=4`, `β=1.5-2`.

### Attack C (testbeds + external bridge): exact 2+1D Z2 / 3D Z2 purity-bootstrap comparison
- **Do:** use the exact rational 2+1D Z2 transfer (`report` certificates) and exact 3D Z2 KS / 4D Z2 transfer (`report`) to (i) test the purity-bootstrap/total-purity recursion numerically and rigorously on exact finite matrices - does the Grover/rStation `1−Q` criterion give any bound beyond `T_min` in these testbeds? (ii) prove the no-uniform-`L` fixed-aspect failure in 2+1D Z2 at critical/deconfined coupling (data: `T_min` grows with area; principal `N=1` never passes, `N=2` passes only `β≤0.2`); (iii) translate Francescato directional-purity seed architecture to a finite exact testbed and state exactly which seed inequalities hold, with constants.
- **Deliverable:** rigorous testbed verdicts + explicit statement that external purity-bootstrap constants (`1/450`, `1/69`, `1/4096`, `1/48`) do not yield a 4D Wilson fixed-box trace input without a new uniform weak-coupling seed; credits/external URLs preserved.

---

## 5. What remains `OPEN` / blockers
- Actual 4D SU(2) Wilson fixed-box trace `X_N(s)≤1/8192` (or `x_crit`) at `β_eff=O(1)` on principal boxes: `OPEN`.
- Interval-certified (outward-rounded) truncated matrix entries on any 4D SU(2) box: `OPEN`; report/344 quadrature error not covered.
- Uniform `nmax→∞` or `T→∞` tail control at crossover `β=1-2`: `OPEN`; report `κτ` grows with `β`, certified only pointwise.
- `(P)`, `(CTL)_s`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, `E`: `OPEN`; report confirms no external input.
- The all-`T` bracket here is `PROVED-CONDITIONAL` on report stored double-precision truncated entries and is a `1^3`-slice `TOY`, not the principal `(2s)^3×s` continuum box.

---

## 6. Files, reproducibility, credits
- `[internal archive]` - this scouting/audit report.
- `[internal archive]` - pure Python 3 stdlib, deterministic; writes `checks.log` (all PASS). Re-run: `cd [internal archive] && python3 checks.py > checks.log`.
- `[internal archive]` - full output: constants, 5000 random-spectrum corollary tests, 33-row certified `T_cert` table, 125/75-row report cross-checks, quadrature diagnostic, threshold comparisons.

**Credit lines:** internal sources report, report, report, report, report, report, report, report, report, report; external report `REPORT.md` and `external_research/HANDOFF.md` (OpenAI Haldane, Grover arXiv:2611.07400, rStation papers cite-only, Francescato Hexagon `2612.00919v3`/`2612.03348v2` CC-BY-4.0, Goldstein-Guevara Apache-2.0/CC-BY-4.0, Smith Zenodo 24094979, One Cube Hexagon `2610.00341v7`, v4 Preprints `202611.1282.v4`, da Silva Jr Zenodo 25508176 MIT, arhancanli cite-only, Maloney Zenodo 24628312 CC-BY-4.0, George Zenodo 23227070 CC-BY-4.0, Agience/entroptics-mass-gap, Rémondière Zenodo 24287758 CC-BY-4.0, SYLforge, Misumi arXiv:2612.00849, Shen arXiv:2611.39042, Piazza-Shen arXiv:2610.35286, Nissim arXiv:2510.22788, Yi Yu Zenodo 25530047 cite-only, Cohen "One phase or many?", Shoal issues #8/#11, OpenAI `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0, Alpöge-Sussman cite-only no licence).

**Bottom line:** Opening 3 is `OPEN` for actual 4D Wilson; the actionable progress is the exact all-`T` corollary + `1^3` certificate table pinpointing the gap-bracket ceiling at `β=1.5-2`, the quadrature-grid caveat, and the three concrete attacks above. No a breakthrough/actual-Wilson breakthrough is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
