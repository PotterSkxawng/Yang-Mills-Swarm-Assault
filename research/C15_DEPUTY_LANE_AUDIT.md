# Campaign C15 Deputy Ledger-Officer Audit: lane-control census, owner-column conflict, and seed-errata register

## Integrator card

- **Exact claims and labels.**
  1. **Lane-control census (`PROVED`, file-state audit at 2026-12-23 18:32 UTC, refreshed 18:47 UTC).** At 18:32, 19/20 campaign roles had filed `CLAIM.md` (the wildcard role had neither claim nor directory); by 18:47 all 20/20 had filed, the wildcard claiming C15-L7 primary. No role had filed `STATUS.md` at either snapshot; one `CLAIM.md` lacked a `Status:` field. At 18:47 C15-L6 was the only ledger item with zero explicit textual claimants; C15-L7 became committed after the first snapshot. Reports on disk at 18:47: theory exploitation (L1), computation support (E3), both bridge/consumer roles (B1, B2), and scout (S1); five reports total, with P4 still claim-plus-checks only.
  2. **Ledger-owner conflict (`PROVED`, line-locked).** The campaign ledger owner column names the computation roles and the first red-team role (E1, E2, E3, X1) for C15-L5..C15-L8 and the E2 role for C15-L6, while the campaign lane board and role briefs assign those roles to computation support on C15-L1/L2/L3, red-team on C15-L4+L1, red-team on C15-L5, and bridge/consumer on C15-L8. Observed consequence: one computation role filed "C15-L5 primary" citing the ledger; the C15-L3 computation role explicitly flagged the mismatch and followed the lane board; the C15-L2 computation role disclaimed C15-L6. **C15-L6 has zero claimants at both snapshots**; C15-L7 was picked up by the wildcard role after the first snapshot (the E3 role named by the ledger owner column followed the lane board and claimed C15-L3 only). Label `OPEN` for C15-L6 as an unowned lane, not as mathematics.
  3. **Seed erratum E-C15-1, two-sided E cutoff (`COUNTEREXAMPLE` in the abstract positive-partition class).** The seed consumer theorem states that `D_inf(l0) < 2/137` together with `(R_p^D)` and rate `x_N` yields the seed `E`, defined by `|D_N(l0)| <= 2/137` for all `N >= K_0`. The one-sided hypothesis is insufficient. The canonical constant family `log Z_r(S) = -1/15` has `F_r = 0`, `G_r = -1/15`, `rho_{N,K} = 0`, all `(R_p)` and `(R_p^D)` with constant 0, `D_inf = -1 < 2/137`, yet `|D_N| = 1 > 2/137`, so `E` fails at every box. The repaired hypothesis is `|D_inf(l0)| < 2/137` (or a separate lower bound `D_N >= -2/137`).
  4. **Seed erratum E-C15-2, all-weight defeat of the coexistence tower (`COUNTEREXAMPLE` in the abstract positive-partition class).** The seed claim says every admissible weight with `K(w) < infinity` has `C_w^min = infinity` on the coexistence tower because `w(S)/S^4 -> 0` along every dyadic orbit. That inference confuses the limit along each fixed orbit with a limit across the disjoint base sides `S_k = 3^k`. The explicit weight `w(2^j 3^k) = 3^(4k) 8^j` has `a_j = 3^(4k) 2^(-j)`, so `K_j(w) = (1/16) sum_{m>=0} 2^(-m) = 1/8` uniformly and `K(w) = 1/8 < infinity`, while `w(3^k)/3^(4k) = 1`; with coexistence peak `A_k = R` and budget `x_k = R 3^(-4k)`, the ratio `A_k/(w(3^k) x_k)` equals 1 for every `k`. Hence `C_w^min = 1`, not infinity. The P4 worker claim declares the seed equation refuted/corrected and its checks script was on disk at 18:47, but its report had not yet been filed; the ledger status is **contested, correction pending**.
  5. **Minor erratum E-C15-3 (`ERRATUM`, scope).** The sharp admissible-weight ceiling theorem of a C15 theory report states strict positivity `a_j > 0`, but its sharpness witness is `a = [1, r, 0, ...]`. Treat it as nonnegative or limiting sharpness (supremum not attained) or perturb by `eps > 0`.
  6. **Worker-reported errata and sibling contradiction pending Chief adjudication (`ERRATUM` / `OPEN`).** (a) The E3 report proves envelope-versus-diagonal incompatibility: for every positive envelope `eps`, `H(eps) < infinity` implies `K(S^4/eps) = infinity` and `K(S^4/eps) < infinity` implies `H(eps) = infinity`, refuting the seed diagonal identification `w_j = q^(4j)/eps_j`; power weights hid the error by numerical coincidence. (b) The B1 report flags an extra `A_0` typo in the seed P1 Theorem 2 proof line 137 (`17 C_0 A_0 L^(-gamma K0)` should be `17 C_0 L^(-gamma K0)`); conclusions survive and the certified cutoff shifts from 3 to 4 at `A_0 = 100, L = 3, gamma = 4`. (c) The B1 consumer edge B7 still repeats the one-sided `D_inf < 2/137` cutoff corrected by B2 and by E-C15-1, so the C15-L8 consumer verdict currently contains contradictory E hypotheses and must be reconciled by the Chief before acceptance.
- **Scope.** Everything here is campaign coordination, line-locked source audit, exact operator/sequence algebra, or exact counterexamples in the abstract positive-partition class. No actual 4D SU(2) Wilson estimate, seed, bridge hypothesis, or mass-gap claim is proved; all actual-Wilson targets remain `OPEN`. Constants are exact rational identities unless stated.
- **Constants certified.** `16 + 2^p` (`17, 18, 20, 24, 32`); `1/(16 - 2^p)` (`1/15, 1/14, 1/12, 1/8`); round trip `17/15`; `2/137 = 15*(2/2055)`; `2/2329 = (2/137)/17`; log-series lower bound at `1027` exceeding `2/2055`; negative-shift witness `D = -1`; weight constant `K(w) = 1/8` and tower ratio `1`.
- **Files.** This report; reproducible audit script `audit.py` and its log `census.log` in the campaign workspace (pure Python standard library; deterministic exact checks print `SUMMARY: PASS=81 FAIL=0`).
- **One-line public summary.** A live lane-control audit of Campaign C15: owner-column conflict, unowned C15-L6/L7 lanes, one missing role claim, and three concrete seed errata (one-sided E cutoff, false all-weight tower defeat, and a positivity scope slip), with exact rational checks.
- **Opening exploited.** Prior-wave C20 seed dossier and reports (envelope inversion, log threshold, repaired UPT bridge, coexistence towers, two-state sharp constants, phase boundary) plus all live campaign claim files and the lane board, inspected at the 18:32 UTC snapshot.
- **Ledger item moved.** Cross-cutting C15-L1..C15-L8 lane-control state: lane board updated with factual snapshot and contradiction register; C15-L6 and C15-L7 marked unowned; C15-L4 seed claim contested pending correction report; C15-L8 erratum E-C15-1 independently confirmed and logged (consumer-contract owner already carries the correction; no duplicate lane).

---

## 1. Method and data

The audit has two parts, both reproducible from `audit.py`:

1. **Census.** Read the 20 campaign role directories for `CLAIM.md`, `STATUS.md`, and `REPORT.md`; extract explicit ledger-item mentions `C15-L1..C15-L8`; compare against assignments transcribed from the campaign lane board; record missing claims, missing status files, missing required claim fields, cross-lane mentions, and scope checks. The census is a point-in-time file-state observation and is not a mathematical judgment on unfinished work.
2. **Exact checks.** Deterministic `Fraction` arithmetic verifying inherited power constants, the `E` threshold arithmetic, the negative-shift counterexample to the one-sided cutoff, the two-sided repaired margin, the `p=0` tower and worked-example exponents, the `1027/1028` log-series arithmetic, bracketed constants, and the explicit weight refuting the all-weight defeat formula.

Run from the campaign workspace:

```sh
python3 audit.py > census.log
# last line: SUMMARY: PASS=81 FAIL=0
```

## 2. Lane-control census (2026-12-23 18:32 UTC)

Roles are listed by campaign function; mathematical lane labels are as in the campaign ledger.

| Role | Claim filed | Items mentioned | Assigned lanes | Flags |
|---|---|---|---|---|
| Chief (C00) | yes | L1..L8 (ownership) | all | no STATUS file; ledger-sync discrepancy (Section 3.4) |
| Deputy (D1) | yes | all (coordination) | all | no STATUS file |
| Exploitation Lead Theory (L1) | yes | L1, L3, L8 | hot theory opening | missing `Status:` field; no STATUS file |
| Exploitation Lead Computation (L2) | yes | L3, L4 | hot computation opening | no STATUS file |
| Proof/Breach 1 (P1) | yes | L1 (L2 mentioned in overlap check) | L1 | no STATUS file |
| Proof/Breach 2 (P2) | yes | L2 | L2 | no STATUS file |
| Proof/Breach 3 (P3) | yes | L3 | L3 | no STATUS file |
| Proof/Breach 4 (P4) | yes | L4 | L4 | claim only at snapshot; asserts seed eq. refuted/corrected |
| Computation 1 (E1) | yes | L1, L2, L5, L8 | L1 (brief) / L5 per ledger owner column | owner conflict; claims L5 primary |
| Computation 2 (E2) | yes | L1, L2, L4 | L2 | L1/L4 mentions are disclaimers; claims L2 only |
| Computation 3 (E3) | yes | L3, L7 | L3 | L7 mention flags ledger/board mismatch; claims L3 only |
| Adversarial 1 (X1) | yes | L4, L1, L8 | L4 + L1 | adds L8 hostile bridge audit |
| Adversarial 2 (X2) | yes | L1..L5 | replication/referee | cross-cutting; distinct method |
| Adversarial 3 (X3) | yes | L5 | L5 | no STATUS file; status is "IN PROGRESS" |
| Bridge/Consumer 1 (B1) | yes | L2, L8 | L8 | L2 is a bridge theorem |
| Bridge/Consumer 2 (B2) | yes | L1, L8 | L8 | scope enforcement plus L8 contract |
| Formalization 1 (F1) | yes | L1, L3, L4, L5 | formal core | no STATUS file |
| Formalization 2 (F2) | yes | L1..L5 | manifest rerun | no STATUS file |
| Scout (S1) | yes | L1, L3, L5, L8 | scouting | no STATUS file |
| Wildcard (H1) | yes (after 18:32 snapshot) | L3, L4, L7, L8 | wildcard | claims L7 primary; no STATUS file |

Census totals at 18:47: 20/20 roles filed claims (19/20 at the 18:32 first snapshot, wildcard empty); 0/20 filed `STATUS.md`; heuristic flags are dominated by legitimate cross-item mentions and explicit disclaimers and were adjudicated manually below. At 18:47 five reports were on disk (L1, E3, B1, B2, S1); P4 had claim plus `checks.py` but no report.

## 3. Findings

### 3.1 Coverage, overlap adjudication, and stalled lanes

No duplicate proof thread was found; all overlapping claims declare distinct methods:

- **C15-L1:** direct proof-chain role (P1), theory exploitation on the Smith constant obstruction (L1), nominal computation table role (E1), plus red-team/formal/repro (X1, X2, F1, F2). P1 and L1 both touch Smith Prop. 4.32 from different sides (terminal-response reduction versus all-subexponential weight obstruction); they should cross-cite and avoid claiming the same lemma twice.
- **C15-L2:** direct route (P2), certificates (E2), and the two-box bridge theorem in B1. P2 and B1 both prove weaker fixed-box/adjacent-step bridges around constant 17; coordinate attribution.
- **C15-L3:** weighted-ray classification (P3) and envelope-versus-diagonal erratum testbed (E3); distinct.
- **C15-L4:** all-weight defeat correction (P4), sharp two-state constants (L2 computation lead), hostile audit (X1); distinct.
- **C15-L5:** adversarial boundary/feasibility (X3) and exact rational CB1 table (E1), plus X2 boundary arithmetic. E1 and X3 both touch the CB1 threshold; coordinate exact table versus adversarial boundary.
- **C15-L8:** typed consumer DAG (B1), consumer contract and overclaim ledger (B2), hostile bridge audit (X1). Three claimants, distinct methods, highest density; the Chief verdict should merge them into one consumer verdict. B1 itself notes overlap with B2.
- **Cross-cutting X2 (replication), F1 (formal core), F2 (manifest rerun)** have distinct methods and are not duplicates.

Stalled or uncommitted lanes:

1. **C15-L6 (multi-box sharp thresholds and phase boundary 1027/1028) had zero claimants at both snapshots.** The ledger owner column points to the E2 role, which explicitly disclaims it; the lane board assigns no role to it. Chief should either assign a role (for example redirect the wildcard after its L7 claim) or record a seed-closed verdict citing the prior-wave exact `1027/1028` certificate, and state what new result in this wave would move C15-L6.
2. **Wildcard role resolved after first snapshot.** It was empty at 18:32; at 18:47 it filed a claim for C15-L7 primary (abstract positive-partition counterexamples and separators; multi-block-factor plateau tower and unbounded-block-factor rigidity) with C15-L3/L4/L8 consequences. C15-L7 is no longer unowned. The claim was filed with a checks script and log but no report yet, so it is early-stage, not stalled.
3. **P4 report pending.** P4 filed a claim whose outcome line asserts the seed all-weight defeat equation refuted/corrected and a weight-adapted Theorem 3 proved; its `checks.py` exists but no report was on disk at 18:47. This is a liveness gap, not evidence against the claim; if the report is still missing at the next census, escalate as a stalled lane.
4. **No `STATUS.md` in any role at either snapshot.** Claims exist and reports/checks are appearing, but the daily status channel requested by the campaign contract is absent; workers should file a one-line status and keep `CLAIM.md` status current.

### 3.2 Owner-column contradiction between ledger and lane board

The ledger table lists owner lanes C15-L1..L4 as the four proof/breach roles (consistent with the lane board), but then lists C15-L5..L8 as lanes 289, 290, 291, 292. The lane board and role briefs instead assign:

- role 289 (E1): computation/support for C15-L1;
- role 290 (E2): computation/support for C15-L2;
- role 291 (E3): computation/support for C15-L3;
- role 292 (X1): adversarial audit of C15-L4 and C15-L1;
- role 294 (X3): adversarial audit of C15-L5;
- roles 295 and 296 (B1 and B2): C15-L8.

Observed effects in claims: role 289 filed C15-L5 as primary citing the ledger; role 291 flagged the C15-L7/C15-L3 mismatch and followed the lane board; role 290 claimed L2 only and disclaimed L6; role 292 claimed L8 primary plus L4/L1; role 294 claimed L5. The lane board was updated with a snapshot recording these facts and treating the lane board and role briefs as authoritative pending Chief correction. The Chief alone should edit the ledger owner column and issue any reassignment directive; the Deputy did not modify the ledger, dossier, or directives.

### 3.3 Scope audit

All filed claims describe actual 4D SU(2) Wilson targets as `OPEN`; the positive theorems claimed are operator algebra, exact computation, or abstract positive-partition statements. No claim at either snapshot asserts an actual-Wilson proof. The one scope risk is P4's claim-only outcome statement "seed eq. (0.3) refuted/corrected; new Theorem 3 proved" with a checks script but no report yet on disk; this is a liveness gap, not a scope overclaim. The theory exploitation report explicitly labels its Smith-weight result an estimate-level obstruction, not a refutation of actual Wilson, which is the correct scope.

### 3.4 Chief ledger-sync discrepancy

The Chief claim says the campaign ledger was updated and abstract/operator items were decided. At the 18:32 and 18:47 UTC censuses, the ledger and dossier files still had launch-time modification stamps (23:17 local, before the claim), the ledger verdict card still contained only the launch `OPEN` row, and the dossier had no filled verdict card. This is a synchronization discrepancy, not a mathematical contradiction; the Chief must write the verdict card before consumers or the global ledger cite it. The Deputy lane-board update is timestamped separately in the lane board.

### 3.5 Sibling contradiction and worker-reported seed errata (pending Chief adjudication)

1. **B1 versus B2 on the E cutoff.** The B1 report (filed at 18:47) has consumer edge B7 and its open-root table stating one-sided `D_inf(l0) < 2/137` implies `E`, with `eps = 2/137 - D_inf(l0)`. The B2 report corrects the same statement to two-sided `|D_inf(l0)| < 2/137`, and this audit's E-C15-1 independently confirms the correction with the exact witness `log Z_r = -1/15`. B1's own two-box theorem B17 is two-sided and unaffected. The C15-L8 consumer verdict currently contains contradictory E hypotheses; B1 must adopt the B2 correction (or cite B2 O1) before Chief acceptance.
2. **Envelope-versus-diagonal incompatibility (E3 report).** For positive `eps`, let `H(eps) = sup_j sum_{m>=0} eps_{j+m}` and `w_j = q^(4j)/eps_j`. The E3 report proves `H(eps) < infinity => K(w) = infinity` and `K(w) < infinity => H(eps) = infinity`; the fresh proof is that `H(eps) < infinity` makes `eps_m -> 0`, so `sum 1/eps_m = infinity`, and `K(w) < infinity` makes `sum 1/eps_m < infinity`, so `eps_m -> infinity` and `H(eps) = infinity`. Thus the seed final-paragraph identification of `H(eps)/q^4` with the diagonal `K(w)` at `w_j = q^(4j)/eps_j` is false for every positive sequence; power envelopes hide the error because two different weights share the power constant, while log and factorial envelopes expose it. Exact finite-`J` certificates are in the E3 report's 309-check log.
3. **Extra `A_0` typo in the seed P1 Theorem 2 proof.** The B1 report notes the seed proof line 137 writes `17 C_0 A_0 L^(-gamma K0) <= 1/137` after defining `C_0 = C_{0,adj} A_0/(1 - L^(-gamma))`; the extra `A_0` duplicates the factor already absorbed into `C_0`. The correct bound is `17 C_0 L^(-gamma K0) <= 1/137`, matching the line-136 `K_0` criterion. Conclusions survive; at `A_0 = 100, L = 3, gamma = 4` the literal reading shifts the certified cutoff from 3 to 4. B1's 199-check log certifies the corrected arithmetic.
4. **Ledger-officer ruling.** These three items are recorded as `OPEN - Chief adjudication` in the lane board; no Deputy proof lane is opened. The owners (B2 for E-C15-1, E3 for the envelope-diagonal erratum, B1 for the typo and for adopting B2's E correction) retain attribution. The Chief should place them on the live verdict card with exact labels and scope.

## 4. Seed errata register (exact)

### 4.1 E-C15-1: one-sided E cutoff is insufficient

**Source lock.** Seed consumer theorem (prior-wave B1 report, Theorem 2(c), proof line 146, summary line 16, edge B7 line 201, item 6 line 300) states: under `(R_p^D)` with `x_N = L^(-gamma N)` and `D_inf(l0) < 2/137`, choose `eps = 2/137 - D_inf(l0)` and `K_0` with `C_p^D l0^p L^(-gamma K_0) <= eps`; then `D_N(l0) <= 2/137` for all `N >= K_0`, asserted to be seed `E`. But `E` is defined in the same corpus (seed line 28; repair report Theorem 2) as `|D_N(l0)| <= 2/137`. A one-sided upper bound does not imply the absolute-value bound. The source's proof only bounds `D_N` from above.

**Counterexample (abstract positive-partition class).** Set `log Z_r(S) := -1/15` for every depth `r` and side `S`. Then `Z_r > 0`, `F_r = lim S^(-4)(-1/15) = 0`, `G_r = -1/15 = o(S^4)` is canonical, `rho_{N,K} = G_N - G_K = 0`, so all `(R_p)` and `(R_p^D)` hold with `C_p = C_p^D = 0`, and `D_r(S) = 16(-1/15) - (-1/15) = -1` for every `r, S`. Thus `D_inf(l0) = -1 < 2/137`, `eps = 2/137 + 1 > 0`, `|D_N - D_inf| = 0 <= eps`, yet `|D_N| = 1 > 2/137`, so `E` fails at every box. The exact check also verifies the one-sided conclusion `D_N + eps <= 2/137` while `|D_N| > 2/137`.

**Correction.** Require two-sided control `|D_inf(l0)| < 2/137`, set `eps := 2/137 - |D_inf(l0)| > 0`, and choose `K_0` with `C_p^D l0^p L^(-gamma K_0) <= eps`; then `|D_N(l0)| <= |D_inf(l0)| + eps = 2/137`. If a separate lower bound `D_N(l0) >= -2/137` is available, the one-sided form suffices. The consumer-contract claim already carries this correction (its item O1) with a 246-check script; this audit independently confirms the exact witness and records the ledger-level contradiction in the lane board. No duplicate proof lane is claimed.

### 4.2 E-C15-2: all-weight defeat of the coexistence tower is false as stated

**Source lock.** Seed Theorem 2 / section 2.3 (prior-wave P1 report, equation (0.3) and line 126) considers the positive coexistence tower on disjoint dyadic rays `O_k = {2^j 3^k}` with peak `A_k = R = 1 - log cosh 1` at `S_k = 3^k` and budget `x_k = R S_k^(-4)`, and claims that every positive weight `w` with `K(w) < infinity` has `C_w^min := sup_k A_k/(w(S_k) x_k) = sup_k S_k^4/w(S_k) = +infinity`, because `K(w) < infinity` implies `w(S)/S^4 -> 0` along every dyadic orbit. The final inference is invalid: `w(S)/S^4 -> 0` as `j -> infinity` on each fixed orbit `O_k` does not imply `w(3^k)/3^(4k) -> 0` as `k -> infinity` across distinct orbits.

**Explicit counterexample weight.** On the side class `{2^j 3^k : j >= 0, k >= 1}` define

```text
w(2^j 3^k) = 3^(4k) * 8^j.
```

Writing `w_j = 16^j a_j` on orbit `O_k` gives `a_j = 3^(4k) * 2^(-j)`. Therefore the diagonal weight constant is

```text
K_j(w) = (1/16) * sum_{m>=0} a_{j+m}/a_j
       = (1/16) * sum_{m>=0} 2^(-m)
       = (1/16) * 2 = 1/8
```

for every `j` and every `k`; hence `K(w) = 1/8 < infinity` uniformly on the full side class. Along each fixed orbit `w(2^j 3^k)/(2^j 3^k)^4 = 3^(4k) 8^j / (3^(4k) 16^j) = 2^(-j) -> 0`, so `w` has the asserted orbitwise decay and is admissible. At the coexistence sides, however, `w(3^k) = 3^(4k)`, so `w(3^k)/3^(4k) = 1` for every `k`, and with `A_k = R`, `x_k = R 3^(-4k)`:

```text
A_k / (w(3^k) x_k) = R / (3^(4k) * R * 3^(-4k)) = 1.
```

Thus `C_w^min = 1`, not infinity. A single fixed admissible weight uniformizes this coexistence tower; the seed all-weight defeat claim is false as stated. This is consistent with the weight-adapted positive-tower criterion: the weighted ratio is finite exactly when `A_k/(w(S_k) x_k)` is bounded. The P4 claim declares the seed equation refuted/corrected and announces a weight-adapted Theorem 3; its checks script was on disk at the 18:47 refresh but its report was not, so the ledger marks the seed statement contested pending that report. Exact rational checks in `audit.py` verify `16^j a_j = 3^(4k) 8^j`, `a_j/3^(4k) = 2^(-j)`, the geometric partial sums `sum_{m=0}^M 2^(-m) = 2 - 2^(-M)`, `K = (1/16)*2 = 1/8`, and the coexistence ratio `1` for `k = 1..4`.

### 4.3 E-C15-3: positivity hypothesis versus sharpness witness

The theory exploitation report's Theorem A assumes strictly positive `a_j > 0`, but its sharpness example is `a_0 = 1`, `a_1 = r`, `a_m = 0` for `m >= 2`. Zeros are outside the strict positivity hypothesis (the weight norm degenerates). The ceiling `max(1, 16K(w) - 1)` is still the correct supremal constant for strictly positive weights: perturb `a_m` by `eps > 0` or truncate with `eps` to approach the same ratio. The report should state "nonnegative/limiting sharpness (supremum, not attained)" or give the perturbed witness. Low severity; no mathematical result changes.

### 4.4 Editorial seed nits

- Prior-wave P1 report section 2.2 works the `p_*` example twice in one sentence, initially writing `S_k = 3^(k/p_*)` with `A_k/x_k = 3^(4k)` (yielding ratio `4p_*`) and then correcting to `x_k = S_k^(-p_*) L^(-gamma k)`. The final statement is correct; the dead first attempt should be removed. The `audit.py` check confirms `S_k = 3^k, x_k = 3^(-4k), A_k = 1` gives `p_* = 4` and `S_k = 3^k, x_k = 3^(-p k), A_k = 1` gives `p_* = p` for `p = 1, 2, 3`.
- Prior-wave P1 report line 97 contains a garbled expression `O(j^(1-beta)/?) -> 0`; the surrounding computation only needs `pi_j/16^j -> 0`, which holds. No mathematical change.
- Prior-wave P3 report's `p_0 = 0` bump tower (`S_s = 3^(s^2)`, `x_s = 3^(-s)`) has exponent ratio `s/s^2 = 1/s -> 0`, unattained; exact checks confirm the first ratios `1, 1/2` and the bound `<= 1/s`.

## 5. Exact check summary

`audit.py` prints `SUMMARY: PASS=81 FAIL=0` (exit 0). Groups:

- Power constants and round trip: 9 checks (`1/(16-2^p)` for `p=0..3`, forward `16+2^p`, `17/15`).
- Threshold and constant-family witness: 5 checks (`2/2055 = 2/(15*137)`, `log 2` bracket and constant family failing `E`).
- E-C15-1 negative-shift counterexample and repaired two-sided margin: 7 checks.
- `p_0 = 0` tower and worked-example exponents: 7 checks.
- Phase-boundary log-series arithmetic: 3 checks (`D(1027) > 2/137`, crude `D(1028) < 2/137`, order).
- Coexistence/constant brackets and two-box ceiling: 3 checks (`R` bracket, `C_D^*` bracket, `2/2329`).
- E-C15-2 counterexample weight: 48 checks (weight ratios, base ratios, geometric partial sums, `K = 1/8`, coexistence ratio 1).

All checks are exact `Fraction` arithmetic; no floating-point trust is used.

## 6. Lane-board update and recommendations to the Chief

The Deputy appended dated snapshot and addendum sections to the campaign lane board only, without changing any assignment and without editing the ledger, dossier, or directives (Chief-owned). Recommendations:

1. Correct the ledger owner column for C15-L5..C15-L8 to match the lane board and role briefs, or issue an explicit reassignment directive; specifically rule on E1's C15-L5 primary claim versus the lane board's C15-L1 computation assignment.
2. Assign or close C15-L6 (still zero claimants at 18:47); C15-L7 is now claimed by the wildcard role, so keep that lane and do not redirect it unless its scope drifts. Require P4's report on disk.
3. Publish the Chief verdict card in the ledger and dossier with exact statuses and line-locked evidence; do not let the claim's "ledger updated" statement stand uncorrected while the file is launch-state.
4. Accept E-C15-1 with the B2 correction and require B1 to update its edge B7 to the two-sided hypothesis before the C15-L8 consumer verdict is accepted; accept E-C15-2 only after P4's report is on disk and its corrected weight-adapted criterion is stated; adjudicate the E3 envelope-diagonal erratum and the B1 extra-`A_0` typo; record E-C15-3 as a low-severity witness qualification.
5. Require one-line `STATUS.md` files and a `Status:` field in every claim; update the daily census.

## 7. Limitations

This is a two-snapshot audit at 2026-12-23 18:32 and 18:47 UTC during an active wave. Claims, reports, and verifications were still being produced; absence of a report on disk is a liveness observation, not a mathematical refutation. The census does not validate unfinished proofs or certify any worker's theorem; it locks the file state, the owner conflict, the unowned C15-L6 lane, the sibling B1/B2 contradiction, and the seed errata, all reproducible from the included script. All actual 4D SU(2) Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
