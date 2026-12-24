# Adversarial audit of the K=238 toron Ritz certificate and the toron-threshold control matrix

## Integrator card

| Field | Content |
|---|---|
| **Wave / campaign / role** | Wave 40 · Campaign C03 (toron and principal-box effective potential) · Adversarial/Red-Team 1 (X1) |
| **Ledger items moved** | C03-L1 and C03-L4 red-team adjudication. C03-L1: core certified computation **SURVIVES** with explicit outward-rounding errata (no constant, threshold, or inequality changes). C03-L4: control-matrix/scope verdict **SURVIVES** with one inherited countermodel erratum (Family B) and eight total line-locked errata; actual 4D SU(2) Wilson targets remain `OPEN`. |
| **Claims / labels** | (1) `PROVED` (arithmetic/logic audit conditional on the seed cluster-inertia certificates): all 44 cluster brackets of the K=238 (210 even + 28 odd) certificate are structurally consistent (36+8 clusters, multiplicities 210+28, widths 5e-7, unique even ground state); the beta=1 two-sided ratios, Omega allowances, and all four all-beta threshold certificates pass independent exact rational recomputation (69 PASS / 0 FAIL in the companion audit). (2) `PROVED` errata (8): (a) the a=21/20 beta=1 upper ratio endpoint must be rounded outward from 694.444114 to 694.444115 (certified upper bound 694.444114324); (b) the K=210 even-only lower endpoint 680.711433 must read 680.711432 (certified lower bound 680.711432607); (c) the prior-wave Family-B countermodel is false as written - its small-`s` pass is itself a `(B_tun)` witness under the official existential definition; (d) two wording errata (36 even clusters vs 9 weight blocks); (e) two 10-decimal escape-factor upper endpoints in the new control-matrix report round down and need 0.7886687772 / 0.5047487934; (f) the 2D SU(2) benchmark series index `j in N+1/2` should be `j in (1/2)N_{>0}`; (g) two propagation notes for the repeated 694.444114 endpoint. (3) `PROVED` (new C03-L4 constants, independently recomputed): K=238 a=21/20 thresholds `beta >= 441/5000 = 0.0882` (ratio 1.000682334) for `Omega = 0`, `beta >= 127/500 = 0.254` (ratio 1.000936791) for `Omega <= 27/8`, tightening the prior 0.255; `lambda_1 < 4.8045939`, gap 8.1795939 < `a_*`, allowance 4.20625841; gap thresholds 19/125 and 31/50; escape factors `0.7886687759 < f_0 < 0.7886687772`, `0.5047487911 < f_U < 0.5047487934`. (4) Scope: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, mass gap remain `OPEN`; no overclaim found in the accepted source reports. |
| **Scope** | Everything below concerns the reduced flat-chart constant-mode Hamiltonian `H_cl(beta) = -(4 beta)^{-1} Delta_V + beta W(V)`, its SO(3)-invariant polynomial Ritz space, and the named conditional bridge hypotheses `(P)+(P_hol)+(SCAL)` / `(P_loc)`. The Family A/P vs C and Family E/F completions are abstract positive-spectrum transfer families, not 4D Wilson models; the 2D SU(2) benchmark is not 4D. No toy-to-Wilson upgrade is made or endorsed. |
| **Constants verified** | `delta = exp(1/8192)-1` inside `(122077763/1e12, 122077764/1e12)`; `a_* = log(1/delta) in (9.01085231, 9.01085232)`; `c_1 = 11/(3 pi^2) in (0.371511005, 0.371511008)`; K=238 a=1 at beta=1: `B/delta in (692.795200, 692.795547)`, `Omega in (6.540734, 6.540735)`; K=238 a=21/20 at beta=1: `B/delta in (694.443767, 694.444115)` (corrected outward), `Omega in (6.543111, 6.543112)`; a=6/5 tight lower bound 684.829187 vs chief bracket lower bound 684.827802; K=210 even a=1 `(680.711432, 680.711773)` (corrected outward); failure ratios `1.001623745` (a=1, beta=353/4000), `1.000637414` (a=21/20, beta=441/5000), `1.000682334` (a=21/20, Omega=0, 441/5000), `1.000936791` (a=21/20, Omega<=27/8, 127/500); Ritz upper-sheet ratios `0.999542056` (a=1, 441/5000), `0.998607192` (a=21/20, 1763/20000); `lambda_1(a=21/20) < 4.8045939`; gap thresholds `19/125`, `31/50`; escape factors `f_0 in (0.7886687759, 0.7886687772)`, `f_U in (0.5047487911, 0.5047487934)`; `e^{-9} > delta > e^{-9.02}`; `theta_2D(11/5) <= 6.252151e-5 < delta`. |
| **Files** | `REPORT.md` (this card and full audit), `CLAIM.md`, `audit.py` (pure Python 3 stdlib, deterministic, no seed imports, reads seed certificates read-only), `audit.log` (`PASS=69 FAIL=0 ERRATA=8`). |
| **One-line public summary** | Adversarial exact audit of the K=238 toron Ritz certificate and the toron-threshold-to-Wilson control matrix: core constants and quantifiers survive, with explicit outward-rounding, wording, and countermodel errata and no actual-Wilson upgrade. |
| **Opening exploited** | Accepted K=238 two-sided exact rational certificate (`a=1`, `a=21/20`, `a=6/5`, 44 clusters, `DEN=1e7`); independent a=6/5 chief certificate (`DEN=1e6`); K=210 a=1 exact level table; prior consumer bridges (`W38_TORON_CONSUMER_BRIDGE`, `TORON_CONSUMER_BRIDGE`, `PRINCIPAL_BOX_ATTACK`, `THRESHOLDS`); prior consumer/scope reports; the new control-matrix/escape-window report and its fresh a=21/20 thresholds; sibling clean-room audit log. |
| **Opening -> result -> ledger** | Certified Ritz endpoints + consumer constants -> independent exact recomputation and line-locked adversarial audit -> 8 explicit errata, core C03-L1/C03-L4 claims confirmed at their true scope, actual 4D Wilson targets remain `OPEN`. |

---

## 1. Method and independence

The companion script `audit.py` is pure Python 3 standard library, deterministic, and imports no seed code. It implements from scratch:

- exact rational `delta = exp(1/8192)-1` bracket (30-term Taylor + geometric tail, width 5.9e-156);
- exact binary-scaled alternating Taylor bounds `L/Q <= exp(-y) <= U/Q` at `Q = 10^50` (odd 101-term lower partial sum, even 102-term upper partial sum, exact integer recurrence, floor/ceil squaring);
- rational `a_*` and `c_1 = 11/(3 pi^2)` brackets and exact `exp(+x)` Taylor lower/upper bounds;
- exact rational cube-root ceilings/floors verified by integer cube comparisons;
- exact `Fraction` comparisons throughout; floating point is display only.

It reads the published certificate JSON files read-only (K=238 a=1, a=21/20, a=6/5; chief a=6/5; K=210 a=1 level table) and selected report lines for source-fidelity locking. It does not re-run the 210/238-dimensional exact matrix inertia from the Wishart engine: that clean-room matrix replication is a separate lane, and its public audit log independently re-verifies the K=238 a=1 and a=21/20 brackets (39 PASS / 1 FAIL, the single FAIL being a structural check on the unaccepted provisional K=420 object, not on K=238). Accordingly the arithmetic/logic audit below is `PROVED` conditional on the seed cluster-inertia certificates; the endpoint and logic findings are independent of how the inertia was computed.

Result: `python3 audit.py` -> `audit.log`, **PASS=69 FAIL=0 ERRATA=8**.

---

## 2. C03-L1 audit: K=238 Ritz/interval certification

### 2.1 Structural fidelity (all three trial shapes)

For each of `a = 1`, `a = 21/20`, `a = 6/5`:

- 44 clusters: 36 even clusters covering 210 states and 8 odd clusters covering 28 states (238 total).
- Every cluster has contiguous `start`, matching `nnlo = start` and `nnhi = start + mult`, `lo < hi`, `mean` inside `[lo, hi]`, and all widths equal `5e-7 = 1/2000000`.
- Clusters are non-overlapping in start order within each parity.
- The unique global ground state is the multiplicity-1 even cluster: its upper bound lies below the even first-excited lower bound and below the odd lowest lower bound (`3.2686688 < 4.8049665` and `< 7.0160163` at `a=1`; analogous at `a=21/20`, `a=6/5`).
- The JSON `delta` bracket is the same in all three certificates and is conservative relative to the audit's tighter bracket.
- At `a=1`: `lambda_0 in [3.2686683, 3.2686688)`, and the 5-fold first excited cluster is `[4.8049665, 4.8049670)`; the 9 SO(2)-weight blocks of the 210 even states have dimensions `(36,50,50,28,24,10,8,2,2)` (see the wording erratum E4).

These checks confirm the certificate encoding and ordering on which the trace bounds rely. They do not re-derive the inertia counts; that is the clean-room lane's role.

### 2.2 Beta=1 two-sided ratios and Omega allowances

Independent recomputation from the published cluster endpoints gives:

| Quantity | Exact audit bracket | Printed claim | Verdict |
|---|---|---|---|
| `a=1` `B_238(1)/delta` | `(692.795200283, 692.795546681)` | `(692.795200, 692.795547)` | PASS |
| `a=21/20` `B_238(1)/delta` | `(694.443767102, 694.444114324)` | `(694.443767, 694.444114)` | **ERRATUM E1** (outward upper endpoint should be 694.444115) |
| `a=6/5` tight lower bound | `684.829186971` | `684.829187` | PASS; also exceeds chief bound 684.827802 |
| K=210 even-only `a=1` | `(680.711432607, 680.711772963)` | `680.711433 < . < 680.711773` | **ERRATUM E2** (lower endpoint should be 680.711432) |

`Omega_allow(1) = log(B_238(1)/delta)` checks by exact `exp` comparisons:

- `a=1`: `exp(6.540734) < B_lb/delta_ub` and `B_ub/delta_lb < exp(6.540735)`, so `Omega in (6.540734, 6.540735)` - PASS.
- `a=21/20`: `Omega in (6.543111, 6.543112)` - PASS (not affected by E1 because the exact upper ratio 694.444114324 is below `exp(6.543112) = 694.444329...`).

The `a=6/5` chief certificate's lower bound is exactly `684.827802336`, while the newer tighter `DEN=1e7` certificate improves it to `684.829187`, matching the reported `1.38e-3` difference.

### 2.3 All-beta threshold certificates

Every threshold was checked for the exact cube-root orientation and exact ratio sign:

| Certificate | `beta` | `X` | Cube condition | Exact ratio | Claimed | Verdict |
|---|---:|---:|---|---:|---:|---|
| `a=1` failure halfline | `353/4000` | `22461/10000` | `X^3 >= 1/beta` | `1.001623745 > 1` | `1.001623745` | PASS |
| `a=1` Ritz upper sheet | `441/5000` | `56163/25000` | `X^3 < 1/beta` | `0.999542056 < 1` | `0.999542056` | PASS |
| `a=21/20` failure halfline | `441/5000` | `224653/100000` | `X^3 >= 1/beta` | `1.000637414 > 1` | `1.000637414` | PASS |
| `a=21/20` Ritz upper sheet | `1763/20000` | `112347/50000` | `X^3 < 1/beta` | `0.998607192 < 1` | `0.998607192` | PASS |

Sample sectors at `a=1` reproduce exactly: `beta=1/20` `[1.000768e-01, 1.000819e-01]`, `1/10` `[1.579017, 1.579098]`, `1/2` `[159.6485, 159.6574]`, `2` `[2431.599, 2431.754]`, `10` `[24149.57, 24151.44]`; the small-`beta` cases are correctly labelled Ritz-criterion non-failure, not upper bounds on `theta`.

### 2.4 Quantifier and circularity check

- The all-`beta` transfer uses `V = beta^{-1/3} X`, `lambda_j(beta; a_0 beta^{2/3}) = beta^{-1/3} lambda_j(1; a_0)` exactly; the script confirms both cube-root directions and the monotonicity logic: `X^3 >= 1/beta` certifies failure for all `beta' >= beta`, and `X^3 < 1/beta` certifies the Ritz-criterion upper sheet for all `0 < beta' <= beta`.
- The inequality `theta(H_cl) >= B_238` requires the reduced Hamiltonian ground energy to be nonnegative (`H_cl >= 0` since `W >= 0`); this holds. The report under audit explicitly states the small-`beta` sheet is non-failure of the Ritz criterion, not `theta(H_cl) < delta`; the accepted campaign ledger repeats this caveat.
- No circularity: the Ritz certificates use only exact Gaussian moments and rational inertia; the oscillation budget is not assumed in them.
- The provisional K=420 object is NOT part of the accepted C03-L1 certificate and was not used here. Its companion checks log has failed structural checks and a naive alternating-series failure that the clean-room audit shows is a range-reduction artifact, not a disproof of its all-beta ratio; it remains outside the accepted theorem until its own lane adjudicates it.

---

## 3. C03-L4 audit: does the toron threshold control `(B°)`, `(B_tun)`, `E`?

### 3.1 Control-matrix constants

Using the accepted a=21/20 K=238 endpoints, independent exact recomputation confirms:

- `lambda_1 < 4.8045939` (`48045939/1e7`), and the even ground `lambda_0 < 3.2683719`.
- `X_0 = 70203779469/31250000000` satisfies `X_0^3 >= 1/(441/5000)` exactly (margin 2e-12); `B_lb/delta_ub = 1.000682334 > 1`. Hence `(B°)` fails for all `beta >= 441/5000 = 0.0882` when `Omega = 0` in the reduced model.
- `X_U = 315804821897/200000000000` satisfies `X_U^3 >= 1/(127/500)` exactly; `e^{-27/8} B_lb/delta_ub = 1.000936791 > 1`. Hence `(B°)` fails for all `beta >= 127/500 = 0.254` when `Omega <= 27/8`, tightening the prior `51/200 = 0.255`. The reported consistency value 1.011756902 at `beta=0.255` reproduces with the script's own `cube_ceil` witness `X = 1576957321639/10^12` (it is a different valid rational witness from the earlier 1577/1000, hence the different last digits).
- Gap form at `beta=1`, `Omega <= 27/8`: `lambda_1 + 3.375 = 8.1795939 < 9.01085231 < a_*`; allowance `a_* - lambda_1 > 4.20625841`; gap thresholds at `19/125 = 0.152` (`X=936890441961/500000000000`, product `9.0027562 < a_*`) and `31/50 = 0.62` (`X=23454855723/20000000000`, product `9.0095528 < a_*`).
- Escape-window factors: `f_0 = exp(-0.0882/c_1)` has exact bounds `[0.788668775926, 0.788668777118]`; `f_U = exp(-0.254/c_1)` has `[0.504748791142, 0.504748793339]`. The coarse rational brackets `788668/1e6 < f_0 < 788669/1e6` and `504748/1e6 < f_U < 504749/1e6` are valid; the 10-decimal upper endpoints in the control-matrix report need outward rounding (E5). Dyadic `l_0` factors `> 3.85e-4` and `> 2.46e-4` verify.
- Prior constants also verify: K=238 a=6/5 at `beta=51/200`, `X=1577/1000` gives `B_lb/delta_ub = 29.237368 > e^{27/8}`; K=210 a=1 gives `29.372853` and `e^{-27/8}*ratio = 1.005084 > 1`; gap allowances `> 4.205885` (K=210 a=1) and `> 4.205699` (K=238); earlier escape factors `0.503391..0.503392` and `0.788456..0.788457`, and `exp(0.255/c_1) < 2`, `exp(0.0883/c_1) < 250/197` all verify exactly.

### 3.2 Logic and quantifiers

- Min-max inequality `theta(H_cl + U) >= e^{-Omega} B_K(beta)` and gap form `s(E_1 - E_0) <= beta^{-1/3} lambda_1 + Omega` are valid for every bounded measurable SO(3)-invariant `U`; the dimensionless-unit caveat is present in the accepted reports.
- `(B°)` is controlled only as a conditional single-box failure halfline under `(P_hol)` in the reduced model; no source report reviewed claims actual 4D Wilson failure without the named hypotheses.
- `(B_tun)` and Smith `E` receive only necessary escape-window/witness-exclusion statements under `(P)+(P_hol)+(SCAL)` plus the oscillation bound; no sufficiency is claimed. The alternative `(R_hol)` free-trace branch (`0.21`, `0.568 e^{C(h)}`) is kept separate and is not mixed with the `(P_hol)` branch.
- The new non-control construction (two abstract completions sharing the same constant-mode toron sector: one passing at large `s`, one failing at every box) validly shows that no function of reduced toron spectral data alone decides `(B_tun)` or `E`. The 2D SU(2) benchmark (`e^{-2} > delta`, `theta_2D(11/5) <= 6.252151e-5 < delta`) is a valid 2D heat-kernel bound, not a 4D statement.
- No overclaim found: accepted reports consistently label actual 4D SU(2) Wilson `(B°)/(B_tun)/E` and the mass gap `OPEN`, and state that a lower-bound ratio `< 1` is inconclusive (not a non-failure proof) and that the `1027/1028` restricted-flat boundary has no Wilson implication (the latter was outside this audit's scope and remains as labelled).

### 3.3 Family-B erratum (inherited countermodel)

The prior public bridge report `W38_TORON_CONSUMER_BRIDGE.md` (Family B, section 5 item 1) defines `X(s) = log(1 + e^{-sigma(s)})` with `sigma(s) = a_* + eps` for `s <= s_0` and decreasing to `a_* - eps` for `s >= s_1`, and concludes "the window passes, yet `(B_tun)` fails." Under the official definitions `(B_tun) <=> exists t_0 > 0 for all large N: X_N(t_0) <= c` (`PRINCIPAL_BOX_ATTACK.md` eq. (1.8); `THRESHOLDS.md` row `(B_tun)`), and the family's convergence `X_N -> X`, the pass at `s = s_0` itself makes `t_0 = s_0` a `(B_tun)` witness. Exact check with `eps = 1/100`: `e^{-sigma} < delta_lb` for `sigma >= 9.02085231` (certified `1.20863070e-4 < delta`), so `X(s_0) < c`; and `e^{-sigma} > delta_ub` for `sigma <= 9.00085232` (`1.23304664e-4 > delta`), so the large-`s` region fails `(B°)` only. Thus the claimed separation is false as written; the correct statement is that a fixed-box pass with local convergence implies `(B_tun)` (as the new control-matrix report's Theorem 2(3) also concludes). The later abstract Models E/F (`TORON_CONSUMER_BRIDGE.md` section 4) are consistent (Model E passes at large `u`, Model F fails at every `u`) and are what the accepted consumer reports use; they are unaffected. The erratum was already noted as a textual remark in the prior control-matrix script but not counted as a check; this audit turns it into an exact certified erratum.

---

## 4. Explicit errata list (8)

1. **E1 (outward rounding; arithmetic certificate statement).** For `a=21/20`, the beta=1 upper ratio bound is certified at `694.444114323959`, so the printed open interval `(694.443767, 694.444114)` is not established as written; the outward-rounded interval is `(694.443767, 694.444115)`. Propagated in the accepted certificate report (lines 7, 25), its table (line 53), its summary, the project ledger/dossier, the new control-matrix opening line, and the clean-room log line that printed `[... 694.444114324] matches (... 694.444114)` without flagging the rounding direction. No threshold (`0.0882`), Omega bracket (`(6.543111, 6.543112)`), or threshold ratio changes.
2. **E2 (outward rounding).** The exact K=210 even-only a=1 lower bound is `680.711432607 < 680.711433`, so the printed `680.711433 < B_210/delta < 680.711773` rounds the lower endpoint up; the conservative outward statement is `680.711432 < B_210/delta < 680.711773`. The improvement over 680.315562 is unaffected.
3. **E3 (countermodel quantifier).** `W38_TORON_CONSUMER_BRIDGE.md` Family B ("window passes, yet `(B_tun)` fails") is false as written; the fixed small-`s` pass is a `(B_tun)` witness. Corrected by exact inequalities above; the consistent Models E/F remain valid.
4. **E4 (wording).** "36 even SO(2)-weight blocks" (accepted certificate report line 21) and "36 even blocks, 210 states; 8 odd blocks, 28 states" (new control-matrix report line 62) should read "36 even clusters over the 9 SO(2)-weight blocks of dimensions (36,50,50,28,24,10,8,2,2; 210 states), and 8 odd clusters (28 states)." Exact block audit verifies 9 blocks and rank 210.
5. **E5 (outward rounding).** New control-matrix report escape-factor intervals: exact certified upper bounds are `f_0 < 0.788668777118` and `f_U < 0.504748793339`, so the 10-decimal quoted upper endpoints `0.7886687771` / `0.5047487933` must be `0.7886687772` / `0.5047487934`. The report's coarse rational brackets (`788668/1e6 < f_0 < 788669/1e6`, etc.) are valid.
6. **E6 (notation).** New control-matrix report's 2D SU(2) series `sum_{j in N+1/2} exp(-(8/3) s^2 j(j+1))` should be indexed by `j in (1/2)N_{>0} = {1/2, 1, 3/2, ...}` (equivalently `m >= 1`, `j = m/2`); strictly half-integer `j` omits the `j=1` term (negligible at `s=11/5`, and the proven 3-term-plus-tail bound `6.2522e-5` remains a valid upper bound for both variants). Same notation slip in the prior benchmark check.
7. **E7 (propagation).** The new control-matrix report's Opening line repeats the uncorrected `(694.443767, 694.444114)` interval from E1; its own certified claims use `B > 694 (694.443767)` and are unaffected.
8. **E8 (wording).** Same cluster/block wording slip as E4 in the new control-matrix report line 62 (counted separately because it appears in a different report).

---

## 5. Verdict

- **C03-L1:** the accepted K=238 exact two-sided Ritz/interval certificate and all-beta threshold theorem **SURVIVE** adversarial audit in their reduced constant-mode local-chart scope, with E1, E2, E4 corrections (rounding/wording only; no constant, threshold, or inequality changes). The small-beta Ritz upper sheet is correctly marked non-failure of the Ritz criterion, not an upper bound on `theta`. The provisional K=420 object is not accepted and not used. Compact-quotient transfer and actual 4D Wilson remain `OPEN`.
- **C03-L4:** the toron-threshold control matrix **SURVIVES** at its true scope: single-box `(B°)` failure halfline only in the reduced model under `(P_hol)`; `(B_tun)`/E witness exclusion and dyadic-box placement only conditionally; sharp non-control of `(B_tun)`/E by toron data alone; minimal missing escape-window lemma `L_esc` isolated. The prior Family-B countermodel is corrected (E3); all fresh constants verified; escape-factor and notation corrections E5, E6, E7, E8 apply. Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, and the mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
