# Kill/Retain Register and Constant-Quantifier Audit of the Previous-Wave Main Claims

## Integrator card

- **Exact claims / labels:**
  1. **`COUNTEREXAMPLE` + `ERRATUM` (exact, actual finite-torus Wilson at zero coupling):** the claimed sharp cube-resampling BP/BP_loc constant `(1+1/n)^2` at `beta_W=0` is false. A unit plaquette has three distinct link-base sites `{0,e_1,e_2}` (an L-shape), not four corners of a 2x2 block; its exact 4D anchor count is `N_true=(n^2+2n)n^2=n^4+2n^3`, not `(n+1)^2 n^2`. The explicit test function `f(U)=Re Tr U_p` has exact ratio `E_n(f)/Var_mu(f)=1+2/n`, violating the claimed lower bound `(1+1/n)^2` by the exact deficit `1/n^2` (at `n=2`: `2` versus `9/4`).
  2. **`PROVED` (repaired zero-coupling theorem):** for every even `n>=2`, every even torus `L>=2n+4`, and every real gauge-invariant `f`, `E_n(f) >= (1+2/n) Var_mu(f)`, with equality attained by `Re Tr U_p`. Hence the sharp `beta_W=0` constants are `varpi_BP(n;0)=varpi_{BP,loc}(n;0)=1+2/n` (coarse `(H1)` endpoint `1+2/n_0`, fine margin `1+2/n'`), and the `beta_W>0` problem remains `OPEN`.
  3. **`ERRATUM` / quantifier repair (`kappa_V` family):** the O4c finite-torus rate is achieved for every `eta < min(kappa_0,delta_0/4)` with finite constant `C_V(eta)`; the endpoint `min(kappa_0,delta_0/4)` is a supremum ceiling, not an attained fixed rate. Fixed conservative rates `min(kappa_0/2,3delta_0/16)` and `min(kappa_0/2,delta_0/16)` are valid; at `kappa_0=delta_0=1` they are `3/16` and `1/16`, strictly below the ceiling `1/4`. The previous register's wording that the fixed `3/16` rate is "unsupported" is repaired: it is valid but non-sharp; the weaker `1/16` is the safe rate for the old consumer.
  4. **`ERRATUM` (currency / polylog):** `M=20` is canonical only in the row-sum `a=3` branch (`M=4a+8`); `M=32` is the non-row-sum fallback and must be labelled. The averaged constant `C_avg=3C_a+2C_theta/A_L` is false for a general polylog remainder `|theta_j|<=C_theta u_j^{-1}(1+log u_j)^M` with `M>=1`; it must be replaced by `C_avg^corr=3C_a+C_theta(2/A_L+1/U_*) P_M(1+log U_*)`, with `P_M(t)=sum_{k=0}^M (M!/k!)t^k`. At `M=32`, `log10 U_*=29.793447`, the omitted half-factor `P_32(1+ln U_*)/2` is greater than `8e58` (about `8.3435e58`; `log10 P_32=59.222`). The original `C_avg` remains valid for the log-free/Lipschitz remainder (`M=0`) supplied by the automatic state coboundary, and the scalar-reduction "iff" requires its uniform-in-`u` quantifier.
  5. **`KILL` list for stale constants:** `m^4=1/16`, `varpi=15/16` (replaced by per-mode `m^2=1/4`, `BP_loc(n',1)` surviving); one-sided `D_inf<2/137` (replaced by two-sided `|D_inf|<2/137`, `eps<=2/2329`); old boundary-support spin-network series/jet and old complete cost-18 claim (replaced by corrected connected-odd cost-16, corrected-partial cost-18, `+1/16384` at `beta^10`); old weighted-coherence 4-star/perpendicular values (replaced by `1,044,495/1,572,608`, `1,044,495/16,399`, `99/316`, `1584/35`); old product-Haar fibre value `(1+1/n')^2` as exact `lambda_min(D_block^gi)` (count `n'^2+2n'`, bracket `[1,1+2/n']`, fibre equality separate and open); old `sigma=0,kappa<2` upgrade; old support count `6*5^{n-1}`; printed finite-depth estimator with prefactor `A_L` and dummy `max(E-j)=1`.
  6. **20-row kill/retain register:** all 20 main-claim rows of the previous global live ledger were audited for scope, quantifier, uniformity and constants; all actual-Wilson bottleneck rows remain `OPEN`. No toy-to-Wilson promotion was found in the board; the only actual-Wilson statements in scope are the repaired `beta_W=0` endpoint, a scope-limited raw-link chain obstruction, and a finite-torus no-go.
- **Scope:** finite-torus actual 4D SU(2) Wilson measure at `beta_W=0` (where it equals product Haar) for the repaired BP/BP_loc constant; exact algebra/combinatorics, conditional O4c/LOC2 rate algebra, abstract moving-CFN constants, finite-group/sequence testbeds, and line-locked source audits otherwise. No positive-coupling actual-Wilson theorem, mass-gap, continuum or Clay claim is made or promoted.
- **Constants:** corrected sharp `beta_W=0` BP/BP_loc margin `1+2/n` (old `(1+1/n)^2` killed; gap `1/n^2`; true count `n^2(n^2+2n)`, fake count `n^2(n+1)^2`, overcount `n^2`); `kappa_V` chain `min(k0/2,d0/16) <= min(k0/2,3d0/16) < min(k0,d0/4)`, sample `1/16<3/32<1/8<3/16<1/4`; `M(3)=20`, `M(6)=32`, `P_32(1+ln U_*)/2>8e58`, `P_2(1+ln100)/100=0.446283`; `17` valid iff `e^{-can0}<=1/16`, `32` supremum not attained, `n_crit(17)=19`, `n_crit(32)=20`; `C_opt` bracket `681822091741/10^10<C_opt<681822091742/10^10<426149/6250`, `q_opt=0.995360717870137...`, `-log q_opt>93/20000`; `N_P=6n'^2(n'+1)^2`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log`, `KILL_RETAIN_REGISTER.md` (companion line-locked register).
- **One-line public summary:** Exact enumeration shows the claimed sharp zero-coupling BP constant `(1+1/n)^2` is false (true sharp constant `1+2/n`), and a 20-row constant/quantifier/scope audit repairs the `kappa_V`, `M=20/32` and `C_avg` polylog conflicts while killing stale constants.
- **Opening exploited:** previous-wave global live ledger G1-G20 scoped moves and cross-campaign constant/currency flags; the zero-coupling BP/BP_loc theorem and its anchor-count certificate; the O4c torus-rate reports; the M=20/M=32 moving-CFN and averaged-bound reports; wrapping/n_crit and fixed-box optimal-constant reports.
- **Ledger item moved:** C21-L3 (audit constants, quantifiers, uniformity and scope of all previous-wave main claims; deliver kill/retain register). No actual-Wilson bottleneck row is promoted; the repaired zero-coupling constant is an erratum to a scoped move.

---

## 1. Opening -> result -> ledger change

**Opening.** The previous global live ledger records 20 main-claim rows, each carrying scoped moves with asserted labels and constants. Several constants had already been flagged as conflicting or stale, but the `beta_W=0` sharp BP/BP_loc theorem `(1+1/n)^2` had been recorded as `PROVED` and escaped the constant registry; the O4c torus-rate row mixed a supremum ceiling with fixed rates; and the moving-CFN row mixed `M=20` and `M=32` and carried a missing polylog factor.

**Method.** Pure-stdlib exact enumeration of anchor counts on 4D tori, explicit plaquette test-function evaluation, exact rational dominance checks, exact rational interval evaluation of the `P_M` polylog sum, Decimal boundary checks for wrapping thresholds, and line-locked source comparison of every relevant report. No files are read by `checks.py`; results are deterministic.

**Ledger change.** C21-L3 receives (i) an exact counterexample and corrected sharp zero-coupling constant `1+2/n` replacing `(1+1/n)^2`; (ii) a quantifier repair for the `kappa_V` ceiling and a repair of the over-kill wording on the valid `3/16` rate; (iii) exact kill/repair rulings for `M=20/32`, `C_avg^corr`, scalar-reduction uniformity, and stale constants; and (iv) a 20-row G1-G20 kill/retain register with all actual-Wilson rows remaining `OPEN`.

---

## 2. Exact counterexample to the `(1+1/n)^2` zero-coupling BP/BP_loc theorem, and its repair

### 2.1 The claimed theorem and its support error

The zero-coupling theorem claims: for product Haar on the 4D torus at `beta_W=0`, all even `L>=2n+4`, all real gauge-invariant `f`,
`E_n(f) >= (1+1/n)^2 Var_mu(f)`, with equality for a single-plaquette trace `f(U)=Re Tr U_p`.
Its proof reduces `E_n` to ANOVA components `f_B` and asserts `N(B) >= (n+1)^2 n^2`, with equality for "the four corners of a unit plaquette". Its exact-check script verifies `(n+1)^2 n^2` on the support list
`[(0,0,0,0), (1,0,0,0), (0,1,0,0), (1,1,0,0)]`,
a 2x2 block of four sites. That is not the link-base support of a plaquette.

For a plaquette at site `x` in plane `(1,2)`, the four links are `(x,1)`, `(x,2)`, `(x+e_1,2)`, `(x+e_2,1)`. Their base points are the three distinct sites
`x`, `x+e_1`, `x+e_2` (the link `(x,1)` and `(x,2)` share base `x`). The site `x+e_1+e_2` is not a link-base site.

### 2.2 Exact anchor counts

Let `V_y = y+{0,...,n-1}^4`; an anchor `y` is counted when `V_y` meets the support. For the true L-shape `B={0,e_1,e_2}`:

- In the `(1,2)` plane, anchors hitting `0` form an `n x n` square (`n^2` anchors).
- Anchors hitting `e_1` but not `0` form a new row of `n` anchors; anchors hitting `e_2` but not `0` form a new column of `n` anchors.
- The diagonal anchor `(1,1)` hits neither `0` nor `e_1` nor `e_2`; it hits only the fake corner `e_1+e_2`.

Thus the planar count is `n^2+2n` (not `(n+1)^2=n^2+2n+1`), and multiplying by the `n^2` transverse anchor choices gives
`N_true = (n^2+2n) n^2 = n^4 + 2n^3`.
The fake 2x2 support adds the single planar anchor `(1,1)` in each transverse slice, hence
`N_fake = (n+1)^2 n^2 = n^4+2n^3+n^2 = N_true + n^2`.
Exact enumeration for `n=2,3,4,5` gives true counts `32, 135, 384, 875` and fake counts `36, 144, 400, 900`, with difference `4, 9, 16, 25 = n^2` (`checks.py` A1-A7); all six orientations and three translations give the same true count.

### 2.3 Exact counterexample and sharp constant

Take `f(U)=Re Tr U_p` on a fixed unit plaquette `p`. It is real, gauge invariant, local, mean-zero in each link, so its ANOVA decomposition is the single component `B=p` and `Var_mu(f)=1` for SU(2). Under product Haar, `P_x f = f` if `V_x` misses `p`, and `P_x f=0` otherwise. Hence
`E_n(f) = n^{-4} sum_x mu|f-P_x f|^2 = N_true/n^4 = (n^2+2n)/n^2 = 1+2/n`
(exactly, with no variance assumption needed). The claimed inequality `E_n(f) >= (1+1/n)^2` fails by
`(1+1/n)^2 - (1+2/n) = 1/n^2`: at `n=2`, `9/4 - 2 = 1/4`; at `n=3`, `16/9 - 5/3 = 1/9`; at `n=4`, `25/16 - 3/2 = 1/16`.

**Corrected theorem (`PROVED`).** For every even `n>=2`, every even torus `L>=2n+4`, and every real gauge-invariant `f`,
`E_n(f) >= (1+2/n) Var_mu(f)`, and equality is attained by `Re Tr U_p`. Therefore
`varpi_BP(n;0)=varpi_{BP,loc}(n;0)=1+2/n`.
The same proof gives the zero-coupling all-tori `(H1)` endpoint with `varpi_0=1+2/n_0`, and fine-scale `BP_loc(n',varpi)` sharp at `1+2/n'`.

**Consistency and scope.** This matches the corrected product-Haar gauge-invariant base-point count `n'^2+2n'` and upper bound `1+2/n'` already recorded for the fibre operator, and the plaquette trial value `1+2/n'` previously computed from the three distinct base sites. The old inherited lower bounds `1` and `1/2` remain valid but non-sharp; the claimed ratio comparisons `9/4` vs `1` and `1/2` become `2` vs `1` and `1/2`. The positive-coupling `beta_W>0` problem remains `OPEN`; no positive-coupling or continuum claim is changed.

**Root cause.** The proof and its certificate used the four corners of a 2x2 block instead of the three link-base sites of a plaquette; the brute-force check then self-confirmed the wrong count. The register records the exact support used in the check and marks the old S1/S2 tables and check as needing correction.

---

## 3. Quantifier and constant repairs

### 3.1 `kappa_V` torus rate: ceiling versus fixed rates

The O4c/LOC2 conditional reports prove: for every `eta < min(kappa_0, delta_0/4)`, there is finite `C_V(eta)` (depending on `eta`) such that `|Pi^{T_l,2}-Pi^2| <= C_V(eta) e^{-eta l}`. The endpoint `min(kappa_0,delta_0/4)` is a supremum ceiling and is not asserted as a fixed rate (the constants diverge as `eta` approaches it). The global board's phrase "torus rate `min(kappa_0,delta_0/4)`" therefore needs the quantifier `forall eta<` or a fixed `(1-eps)min(...)`.

Three fixed rates are valid for all positive `kappa_0,delta_0`:
`r_weak = min(k0/2, d0/16) <= r_3 = min(k0/2, 3d0/16) < r_ceiling = min(k0, d0/4)`.
The first inequality is strict iff `k0/2 > d0/16`; the second is always strict. At `kappa_0=delta_0=1`: `1/16 < 3/32 < 1/8 < 3/16 < 1/4`; strict witness `(k0,d0)=(100,1)`: `1/16 < 3/16 < 1/4` (`checks.py` B). Thus the fixed `3/16` rate (the `min(k0/2,3d0/16)` split with `l^8` absorption) is mathematically valid and conservative, not "unsupported"; it just is not the sharp ceiling and not the weakest rate required by the oldest consumer. The kernel rate `delta_0` is likewise a supremum: the polynomial prefactor `|B(x)|^n` can be absorbed to any pure exponential rate `delta<delta_0`, but not to `delta_0` itself. All actual-Wilson unconditional `(O4c)` statements remain `OPEN`.

### 3.2 `M=20` versus `M=32` and the `C_avg` polylog

The exponent transfer gives `M(a)=4a+8`: the row-sum `a=3` branch gives `M=20`, while `a=6` gives the fallback `M=32`. `M=20` is canonical only in the row-sum branch; `M=32` remains valid in the non-row-sum/no-`N_b` branch when labelled. For the averaged bound
`|sum_{j<N}(c_j(delta_j)-B)/u_j| <= C_avg/U_*`,
the printed `C_avg=3C_a+2C_theta/A_L` omits the polylog sum `P_M(1+log U_*)=sum_{k=0}^M (M!/k!)(1+log U_*)^k` whenever `|theta_j|<=C_theta u_j^{-1}(1+log u_j)^M` with `M>=1`. The corrected constant is
`C_avg^corr = 3C_a + C_theta (2/A_L + 1/U_*) P_M(1+log U_*)`.
At `M=32`, `log10 U_*=29.793447`, `P_32(1+ln U_*)/2 = 8.3435e58` (exact rational lower bound `>8e58`; `log10 P_32=59.222`), while `P_2(1+ln100)/100=0.446283` and `P_0=1` (`checks.py` C). The old `C_avg` survives for the automatic state-coboundary/Lipschitz remainder (`M=0`), as used in the construction; the general-theta statement must use `C_avg^corr`. Separately, the scalar-reduction "iff" is true under the uniform-in-`u` quantifier ("for all `u_k>=U_*` at each fixed `k`"); the pointwise restatement is false (set `A_k=0`, `theta_k=-(b_k-B_1)`).

### 3.3 Stale constants killed

The audit confirms the following kills already supported by exact witnesses in the corpus: phase-selection `m^4=1/16`/`varpi=15/16` (witness `1/10>1/16`; corrected per-mode ceiling `m^2=1/4`; `BP_loc(n',1)` survives with `9/64 L0/n0`); one-sided `D_inf<2/137` (witness `D_N=-1<2/137` with `|D_N|=1`; use two-sided `|D_inf|<2/137`, `eps<=2/2329`); old boundary-support spin-network constants and old complete cost-18 jet (old `-2,733,896,513/136,982,613,196,800`, old Borel `-8,372,560/pi`, `-32,035,216/pi`; corrected cost-16 jet, corrected-partial cost-18, `+1/16384` at `beta^10`, truncation difference `41081/2^18`); old coherence 4-star/perpendicular formulas; old `(1+1/n')^2` as exact `lambda_min(D_block^gi)`; old `sigma=0,kappa<2` upgrade (contradicted by `dim Hom>=3` and ambient `1373`); old support count `6*5^{n-1}`; C16 finite-depth estimator prefactor `A_L` (limit `A_L B_eff`, corrected by removing the prefactor) and dummy `max(E-j)=1` (true maximum `-1`).

---

## 4. 20-row kill/retain register (public summary)

The full line-locked table (20 rows with scope, quantifier, uniform-constant and decision columns) is in companion `KILL_RETAIN_REGISTER.md`. Public summary by row:

| Row | Topic | Decision | Main reason |
|---:|---|---|---|
| 1 | Tuned-box `X_N<=1/8192`, failing lemma `L0>0.5671`, fixed-box tables, conditional DAG | Retain | Actual Wilson OPEN; constants consistent; FL named |
| 2 | Principal-box `(CTL)_s`, atom dichotomy, spatial-link counterexample, conditional lead | Retain | Model/abstract; 4D missing explicit |
| 3 | Toron/effective-potential reduced local-chart Ritz and thresholds | Retain | Reduced model only; actual `(B_tun)/E` OPEN |
| 4 | Flux/twist finite-N frontier, sector theorem, RP switching counterexample | Retain | Finite-N/model; artifact now filed; cite filed report |
| 5 | Product-Gaussian coherence `C=1`, counterexample to marginal `C=1`, `K_W^*=2` | Retain with scope repair | `K_W^*=2` testbed supremum, not actual Wilson; old `K_W=1`/Lemma L/Gram formulas killed |
| 6 | Fibre margin/D-block algebra, `S1` admissibility, `S1'`, small-torus spectra | Retain with repair | Kill old D_block fibre `(1+1/n')^2`; corrected count `n'^2+2n'`, bracket `[1,1+2/n']`; actual Wilson OPEN |
| 7 | SDPI Gram M1-M4, Cor.102 conditional chain, level-dependent recurrence | Retain conditional | Actual `(H1)/(M1)-(M4)` OPEN; single-Gamma vs multilevel constants distinct |
| 8 | `beta_W=0` BP/BP_loc endpoint; `BP_loc` separator; class-function separators | **Kill constant + repair** | Kill `(1+1/n)^2`; true sharp `1+2/n`; retain separator and beta>0 OPEN; kill `m^4/15/16` |
| 9 | Polymer tail classification, conditional `(M°)`, support-count erratum | Retain with repair | Kill `6*5^{n-1}`/old B_deg2; conditional `M°` survives; margin arithmetic exact |
| 10 | Spin-network contraction, Q8 sharp constants, wrapping `17/32`, `n_crit` | Retain | `32` sup not attained; `n_crit(17)=19`, `n_crit(32)=20` certified |
| 11 | O4c/LOC2 conditional chain, torus-rate ceiling, `B_eff` straddle, consumer gates | **Repair quantifier** | `forall eta<min(k0,d0/4)`; endpoint not fixed; `3/16` valid, `1/16` safe; no edge to E/H2 |
| 12 | L10/(E1)/(SI+) moving CFN, Dini scalar reduction, M=20/32, `C_avg` | **Kill/repair** | `M=20` row-sum canonical, `M=32` labelled fallback; `C_avg^corr` needed for `M>=1`; uniform quantifier locked |
| 13 | Trajectory thresholds, band/interval, optimal `C_opt`/`q_opt`, UV consumer DAG | Retain with scope lock | Constants exact; mass-gap rate conditional on unchanged fixed-box seed; actual Wilson OPEN |
| 14 | Weight-6 dictionary `Hom>=3`, ambient `1373`, Ward/F3, `N_P` | Repair/retain | Kill old `sigma=0,kappa<2`; retain `>=3` lower bound and `N_P=6n'^2(n'+1)^2`; actual `(I1)/(I2)` OPEN |
| 15 | Dilation defect, two-wall E bridge, sharp `CB1-psi*` | Retain with repair | Kill one-sided `D_inf<2/137`; use two-sided `|D_inf|<2/137`, `eps<=2/2329`; actual `(R_p)` OPEN |
| 16 | UV-wing Gaussian barrier, parity-tilted 2-bit, E4 ratio witness, conditional bridge | Retain with repair | Kill printed `A_L` estimator and dummy `max(E-j)=1`; E4 ratio witness sole OPEN |
| 17 | Connected-odd series, partial cost-18, `+1/16384`, old complete cost-18 refuted | **Kill/repair** | Kill old-support constants/old complete cost-18; retain corrected labelled jets; full beta18/cost18 OPEN |
| 18 | Hot-opening harvest/triage, K=238 Ritz, M=20 minimal residual, NO-GO lift | Retain with repair | Reduced-model constants certified; estimator/dummy artifact killed; actual-Wilson edges OPEN |
| 19 | Alternate-framework loop moments, raw-link Glauber gap collapse, terminal lemma UCE | Retain | Raw-link obstruction scope-limited; convolution gap `0.566872...` distinct from Gibbs gap `1`; spectral gap OPEN |
| 20 | Hostile blueprint `(UG-W)`, finite-torus single-link no-go, loop-moment obstructions | Retain | Scope-limited finite-torus no-go, not global no-go; refresh stale ledger snapshot |

All actual-Wilson bottleneck rows remain `OPEN`. No row was promoted to a positive actual-Wilson theorem; the only actual-Wilson outcomes are the repaired `beta_W=0` endpoint, the scope-limited raw-link chain obstruction, and the scope-limited finite-torus no-go.

---

## 5. Reproducibility and checks

Run from the report directory:
```
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY PASS=96 FAIL=0 TOTAL=96
```
`checks.py` is pure Python 3 standard library (`fractions`, `decimal`, `itertools`, `math`), deterministic, reads no files, and exits nonzero on failure. Sections:
- **A (plaquette anchor audit):** true vs fake support counts for `n=2..5`, ratios `1+2/n` vs `(1+1/n)^2`, exact gap `1/n^2`, all 6 orientations × shifts, plaquette trace violation, S1 table corrections, corruption test.
- **B (`kappa_V`):** exact chain and strict witness.
- **C (`M=20/32`, `P_M`):** `M(a)`, exact rational lower bound `P_32/2>8e58`, `P_2(1+ln100)/100`, `P_0`.
- **D (wrapping):** `17` boundary `16(1+e^-2)>17>16(1+e^-3)`, `n_crit(17)=19`, `n_crit(32)=20`.
- **E (`C_opt`):** exact bracket below `C_prev`, `q_opt`, `-log q_opt>93/20000`.
- **F (misc):** `N_P`, C09 margin, Q8 constants, product-Haar inequality, tamper check.

---

## 6. Credits, limits, and remaining open items

- Read-only predecessor reports from the previous wave (zero-coupling BP/BP_loc report, O4c/LOC2 rate reports, moving-CFN/averaged-bound reports, wrapping and fixed-box reports, global constant registry and its errata register) are cited with credit; no external material was copied and no network was used.
- Limits: the new theorem is actual 4D SU(2) Wilson only at `beta_W=0` (product Haar). The rate repairs are conditional algebra/combinatorics on the abstract `(LOC2*)` package; the moving-CFN statements are abstract difference-equation results; the finite-group/sequence statements are model-class results.
- Remaining OPEN: actual-Wilson `beta_W>0` `(H1)`/BP/BP_loc, uniform fibre margin, `(M1)-(M4)`, `(LOC2*)` unconditional, `(SI+)`, `E-GATE`, `H2-GATE`, mass gap, continuum/UV-OS, full `beta^18`/cost-18 even-spin, and all other actual-Wilson bottleneck rows. The corrected zero-coupling theorem closes no positive-coupling row.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
