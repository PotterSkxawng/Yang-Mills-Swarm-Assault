# Campaign C01 lead ledger and lane integrity audit

## Integrator card

- **Exact claims / labels:**
  1. Ledger/lane reconciliation for all eight campaign items C01-L1..L8: all 20 campaign roles are staffed, every item has at least one owner whose lane-board row names it, and the seeded L5-L8 ledger-to-lane owner mismatch was detected independently and resolved by the Chief on 2026-12-24. Label: **PROVED** (line-locked text extraction and live-board check, 8/8 item matches, 20/20 claim files).
  2. C01-L5 wording erratum and ceiling status: the phrase `O(864)` occurs in none of the ten seed artifacts; the proved norm-only ceiling is `delta_N^sharp = e^(3 beta) c_0^3 sqrt(r_N)/(2 - sqrt(r_N)) = delta_N^report/(4 - r_N)`, `r_N = I_(N+2)/I_1`, plus sector `delta_e^sharp = M a_e^2 s_e/(2 - s_e)`, attained by the explicit two-state rank-one `K` (sharp in `0 <= K <= M I`). A theory-exploitation report further proves a strict Wilson-specific improvement at every finite `beta > 0` via the two-sided bound `m I <= K <= M I` (`m=e^{-3 beta}`, `M=e^{3 beta}`), with `beta=2, N=4` gap `7.908e-5`; independent adversarial audit is pending and the exact Wilson sharp constant remains **OPEN**. Label: **PROVED** (text scan + exact rational algebra); actual-Wilson exact constant **OPEN**.
  3. Exact-rational audit of shared constants and identities: `c=1/8192`, `delta=e^c-1`, `a_*=log(1/delta)`, tuned-box identity, fixed/slow-box constants `6/31`, `2/31`, `2/93`, `186/2821`, `log(60/31)`, consumer maps `Phi_vol(c)=2.3014909716850123e-4` and `Phi_*(c)=2.7942523523224948e-5` both `< 2/137`, roots `x_crit_vol=9.5442790266e-4` and `x_*=2.7115718183e-3`, exact integer check `R=18` fails and `R=19` holds `8(32/63)^(R/2) < 2/137`, and stale-float warning on `9.010852311502839`. Label: **PROVED** (outward-rounded rational arithmetic; 46 PASS / 0 FAIL).
  4. Erratum/scope register R-1..R-6: raw `||` in a ledger table cell, constant drift in two seed logs, under-specified fixed-box hypotheses, moving-box quantifiers, three-layer certification labels for finite-box brackets (including the newer PSD-compression `T_cert(2)=30` superseding trace-tail `32`, still conditional on floating quadrature), and the need for independent X2/X3 audit of the new Wilson-specific bound. No new actual 4D SU(2) Wilson theorem or counterexample is claimed; actual-Wilson `X_N(s) <= 1/8192`, `(B_tun)`, `(B°)`, `(P)`, `E`, mass gap, and `(H2)` remain **OPEN**.
- **Scope:** Campaign C01 ledger/lane integrity, shared-constant verification, erratum and overlap register. Deputy/ledger-officer lane only; no proof-thread duplication.
- **Constants:** `c=1/8192`; `delta` interval width `1.52e-71` containing `1.220777633837710765e-4`; `a_*` interval width `1.04e-42`, `9.010852311502157306090797389...`; `186/2821=0.0659340659...`; `a_* - 186/2821 > 8.944918`; `log(60/31)=0.660357357736954...`; `Phi_vol(c)=2.3014909716850123e-4`; `Phi_*(c)=2.7942523523224948e-5`; `2/137=0.014598540145985...`; `8(32/63)^(19/2)/(2/137)=0.878962...`; stale-float offset `6.817e-13`.
- **Files:** `REPORT.md` (this report), `LANE_AUDIT.md`, `audit_checks.py`, `audit_checks.log`, `lane_snapshot.json`.
- **One-line public summary:** Line-locked audit of the tuned-box transfer campaign ledger: verified shared constants, corrected the unsupported `O(864)` tail label to the proved sharp two-block ceiling, reconciled lane ownership and overlaps, and registered the remaining scope and verification actions.
- **Opening exploited:** Seed dossiers on tuned-box transfer, sharp compression ceilings, principal-box limits, and zero-free/multiplicity gaps; six seed reports on the sharp two-block theorem, `(1,1,1)` truncation, exact tuned-box identity, sector-resolved certificates, adaptive character truncation, and volume-uniformity counterexamples; live campaign ledger, lane board, directives, and sibling claims and reports.
- **Ledger item(s) moved:** C01-L5 target restated to the proved sharp norm-only ceiling and updated to record the new strict Wilson-specific improvement with exact Wilson constant open; C01-L1..L8 evidence, ownership, labels, and open gaps reconciled with the live lane board; six-item action register delivered to the Chief.

---

## 1. Opening -> result -> ledger status change

The seed reports supply an exact finite-box transfer dictionary and a sharp block-compression ceiling, but the seeded campaign ledger carried four defects that could erode scope: an unsupported `O(864)` constant in C01-L5, an owner-column mismatch for L5-L8, under-specified fixed-box hypotheses and moving-box quantifiers, and an ambiguous consumer-map notation that conflates two valid quadratic bounds. This audit resolves or flags each with line-locked evidence and exact rational checks, and records the live status of all 20 campaign claims.

Result: all eight items map to live owners, the C01-L5 ceiling is restated exactly, the `O(864)` claim is independently confirmed absent from the seeds, and shared constants pass exact-Fraction verification. Ledger status change: C01-L5 text corrected and its partial decision recorded; L1-L8 status/scope table frozen in `LANE_AUDIT.md`; residual board fixes and coordination risks sent to the Chief.

---

## 2. Ledger and lane findings

| ID | Class | Finding | Action |
|---|---|---|---|
| R-1 | Markdown table hazard | The C01-L4 ledger status cell contains raw `||T-PTP||`, which splits Markdown table cells into extra columns. | Use `‖T-PTP‖` or escaped pipes in the ledger and dossier. |
| R-2 | Constant drift | Two seed logs print `9.010852311502839` / `...284`, offset `6.817e-13` from the certified `a_*` interval. | Never cite those log digits; quote the certified interval. |
| R-3 | Under-specified target | C01-L3 shorthand omits `beta >= 264`, `c=beta/2 >= 132`, `T >= 3`, `eps(c)=12(log c+5.42)/c`, and quoted Theorem 10 provenance; exact derived constants are `6/(31T) <= 2/31`, `2/93`, `186/2821`, `log(60/31)`. A theory-report sharpening gives `T^4 eps < V_T` (`3/32` non-sharp by factor 32 in `v`); a weaker `0.0664` quote in a seed companion is not a contradiction. | Put full hypotheses and the sharpened threshold in the dossier; keep `3/32` as the seed-specialized bound. |
| R-4 | Quantifier | Fixed lattice boxes are killed by the L3 obstruction; the L1/L2 tuned-box witness must be the moving principal box `T_N=floor(Ns)` with spatial side `2T_N`, `beta_N` along AF tuning, pinned physical time `s`. | Require moving-box/floor quantifiers in L1/L2 reports and dossier. |
| R-5 | Label discipline | C01-L4 combines: exact two-block theorem + Bessel tail identity (PROVED); `(1,1,1)` brackets conditional on floating quadrature entries (PROVED-CONDITIONAL); sector trace-tail/PSD values conditional on stored entries (NUMERICAL). A newer seed PSD compression gives `Delta_flux^lo(2)=0.375680604 >= 0.35`, `T_cert(2)=30` (superseding trace-tail `32`; `T_cert(1.5)=17`), and a computation lane is re-evaluating it with exact intervals. Exact symmetry-reduced certified entries remain OPEN. | Keep the three labels separate; do not call the floating-quadrature spectra certified. |
| R-6 | Independent verification needed | A theory-exploitation report proves a strict Wilson-specific improvement `U < delta_N^sharp` via the two-sided bound `m I <= K <= M I` (`m=e^{-3 beta}`, `M=e^{3 beta}`); X2/X3 have not yet reported on it; the `nmax=5` computation is pending. | Direct X3 to independently attack/confirm the two-sided bound and equality conditions, X2 to replicate the algebra, and keep the theory lane as owner. |

No duplicate primary proof lane survives the Chief adjudications. Remaining coordination checks: the two consumer roles are complementary and landed (DAG consumes the theorem/scope card); the two replication roles must keep adversarial mutation/benchmark work separate from the frozen manifested rerun harness; theory-exploitation versus red-team X3 on C01-L5 now centers on independent verification of the two-sided bound.

---

## 3. Exact constant and identity audit

`audit_checks.py` uses only Python 3 standard library (`fractions`, `decimal`, `math`) with outward-rounded rational intervals and exact integer comparisons. All 46 checks pass in `audit_checks.log`.

| Area | Certified result |
|---|---|
| Core constants | `c=1/8192`; `c < delta < 1/8191`; `delta` interval width `1.52e-71`, contains `1.220777633837710765e-4`; `a_*=log(1/delta)` width `1.04e-42`, contains `9.010852311502157306090797...`; `186/2821=0.0659340659...`; `a_*-186/2821 > 8.9449`. |
| Log / threshold | `e^c < 60/31` (`60/(31e^c) > 1.935248`); `log(60/31)=0.660357357736954... > 2/137 > c`. |
| Tuned-box identity | Exact rational spectrum `r1=1/2`, `T=4`: `S=r1^T M_eff=22369/331776`; `S>delta` agrees with `-log S < a_*`; margin identity `X-c=log((1+delta exp(-mu))/(1+delta))`, `mu=-log(S/delta)`. |
| Sharp compression | `a=4, b=3, M=1`, `rho=4/5`, `q=2/5`: `K=[[1/5,2/5],[2/5,4/5]]` PSD, trace 1, det 0; residual eigenvalues `48/5` and `-12/5`; norm `48/5 = M a^2 b/(2a-b)`; ratio `(2 sqrt(r)+r)/(sqrt(r)/(2-sqrt(r)))=4-r` verified at `r=1/9`. |
| Fixed/slow-box chain | `T=3`, `16T^4 eps=3/32`: `T delta_T=6/(31T)=2/31`, `delta_T=2/93`, `q_T=186/2821`, `1+(1-delta_T)^3=1557928/804357 > 60/31`, `1+1-T delta_T=60/31`. |
| Consumer maps | `Phi_vol(c)=2.3014909716850123e-4 < 2/137` (factor `>63.4308`), root bracket `(9.544e-4, 9.5445e-3)`; `Phi_*(c)=2.7942523523224948e-5 < Phi_vol(c) < 2/137`, root bracket `(0.00271157, 0.00271158)`; `512c=1/16 > 2/137`. |
| Consumer decay | Exact integers show `R=18` fails and `R=19` holds `8(32/63)^(R/2) < 2/137`, ratio `0.878962...`. |
| Seed text / logs | Zero `864` tokens in the ten seed artifacts; sharp two-block theorem present; stale float `9.010852311502839` flagged at offset `6.817e-13`. |
| Live board | All 8 items have a LANES-matched owner; 20/20 claim files present; zero stale `UNSTAFFED` rows; lane board/directives carry the `O(864)` erratum; scope gate keeps actual Wilson targets OPEN. |

The sharp compression witness is worth recording explicitly: with `a=4`, `b=3`, `M=1`, `rho=a/(2a-b)=4/5`, `q=sqrt(rho(1-rho))=2/5`, the rank-one contraction `K/M=[[1-rho,q],[q,rho]]=[[1/5,2/5],[2/5,4/5]]` has determinant zero and trace one, so `0 <= K <= M I`. The residual `T-PTP` is `[[0, 24/5],[24/5, 36/5]]`, whose eigenvalues are `48/5` and `-12/5`; its norm equals `48/5 = M a^2 b/(2a-b)`. This exact finite witness certifies optimality in the norm/positivity class without floating-point input, and proves that any improvement using only block maxima and `0 <= K <= M I` is impossible; further improvement must use Wilson-specific structure of `K`.

---

## 4. Reproducibility

Run `python3 audit_checks.py` in the slot directory. It reads only the ten seed documents, the live campaign ledger/lane/directive files, and sibling claim files; it writes `audit_checks.log` and `lane_snapshot.json`. Output is deterministic except for the UTC snapshot timestamp and the live claim snapshot. No network, no third-party packages, no Lean, no proof-lane edits. Detailed findings, slot table, and item/overlap matrices are in `LANE_AUDIT.md`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
