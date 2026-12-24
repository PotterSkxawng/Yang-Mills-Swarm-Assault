# C17 Ledger-Officer Audit: Exact Reconciliation of the Old-Support vs Connected-Odd Series Baseline and Live Lane Control

## Integrator card

- **One-line public summary:** Exact rational reconciliation proves the old boundary-support strong-coupling series and Borel jet are contradicted by the missing even-spin sector, and a live lane audit flags duplicate, stalled, and mis-cited repair lanes.
- **Claims and labels:**
  - `PROVED` (exact rational reconciliation, pure-stdlib `Fraction`): the old-support baseline (series through β¹⁸ and cost≤16/18 Borel leading log) and the connected-odd baseline cannot both be correct; the missing nine-monomial shift reproduces every corrected constant and the leading-log shift of `2,104,704`. The connected-odd baseline governs.
  - `ERRATUM` (exact scope correction): in addition to the chief ruling on the old-support series/jet, the cost-20 mixed-spin completeness theorem and the "no erratum found" audit of the cost-20 families are valid only inside the restricted boundary-support class; the missing even-spin monomials at costs 10, 14, 16 already refute unrestricted mixed-spin completeness.
  - Ledger-officer audit (live board status, not a mathematical claim): duplicate-lane register, stalled-lane list, one sibling-claim citation erratum, and absence of status files recorded; no toy-to-actual-Wilson leak found in reviewed claims.
  - `OPEN`: actual 4D SU(2) Wilson existence, H2/O4c, continuum, and mass gap; full corrected β¹⁸ and cost≤18 Borel-Stokes jet pending cost-18 even-spin enumeration.
- **Scope:** exact finite strong-coupling spin-network series and formal Borel algebra on the finite torus, plus campaign lane governance. No actual 4D SU(2) Wilson theorem is claimed.
- **Key constants:** old-support vs connected-odd β¹⁰ `509/1105920` vs `1153/2211840`; β¹⁶ `-3427667/11415217766400` vs `+51396613/11415217766400`; partial β¹⁸ (cost≤16) `-2733896513/136982613196800` vs `-3455397773/136982613196800`; old-support cost≤18 β¹⁸ `-5694677477/547930452787200`; corrected known β¹⁸ `-8580682517/547930452787200`; leading-log numerator `K=-π C_log` cost≤16 `8,372,560` vs `10,477,264` (missing shift `2,104,704`); old-support cost≤18 `K=32,035,216`; corrected-partial cost≤18 `34,139,920` (all-in `OPEN`).
- **Artifacts:** `reconcile.py` → `reconcile.log` (33/33 PASS); `CONFLICT_REGISTER.md`; `CLAIM.md`; live lane board `LANES.md` updated in place.
- **Opening exploited:** the contradiction between the old boundary-support `E_c1` series/jet and the missing even-spin-face counterexample, plus newly filed sibling claims that repeatedly recomputed the same corrected jet.
- **Ledger item moved:** C17-L8 (ledger-integrity lane: contradiction register, lane-overlap and stall audit, baseline ruling), feeding baseline decisions for C17-L1, C17-L2, C17-L4, and C17-L6.

---

## 1. Baseline contradiction and exact reconciliation

The old `∂S=B0` boundary-support expansion (`E_c1 = Σ_{S:∂S=B0} Σ_{n_f} A_S(n) ∏ ρ_{n_f/2}`) omits connected spin networks with odd-spin skeleton `O` (`∂O=B0`) plus even-spin faces `E` satisfying `∂E≠0` attached along links of `O`. The minimal missing block has total activity cost 10: 16 area-8 supports `O`, one spin-1 face `Q` attached along boundary links, amplitude `1/128` each, total `1/8` on monomial `ρ_{1/2}^8 ρ_1`. The old expansion predicts zero.

Two families of seeds built incompatible baselines on this point:

| Quantity | Old-support baseline | Connected-odd baseline | Reconciliation check |
|---|---:|---:|---|
| β¹⁰ | `509/1105920` | `1153/2211840` | difference `+1/16384` |
| β¹² | `-165277/849346560` | `-185797/849346560` | difference `-19/786432` |
| β¹⁴ | `1515833/11890851840` | `1692667/11890851840` | difference `+12631/849346560` |
| β¹⁶ | `-3427667/11415217766400` | `+51396613/11415217766400` | difference `+65267/13589544960`; sign flip |
| partial β¹⁸ (cost≤16) | `-2733896513/136982613196800` | `-3455397773/136982613196800` | difference `-12025021/2283043553280` |
| leading-log numerator `K` cost≤16 | `8,372,560` | `10,477,264` | missing shift `2,104,704` |
| old-support cost≤18 `K` | `32,035,216` | `OPEN`; corrected-partial `34,139,920` | cost-18 even-spin insertions unenumerated |

`reconcile.py` independently rebuilds the exact Bessel-ratio series `ρ_j=(2j+1)I_{2j+1}/I_1` through β¹⁸, the seven area amplitudes (`4:1/8, 8:1/8, 10:21/32, 12:77/512, 14:89/64, 16:15007/4096, 18:41081/16384`), the cost-16 mixed families A (`10/81`) and B (`3/256`), the nine missing monomials, and the leading-log functional `K=2 C ∏(2j_f+1) N_odd`. It verifies that:

1. the old-support series reproduces every published old coefficient and `K=8,372,560` at cost≤16 and `32,035,216` at cost≤18;
2. adding the nine missing monomials reproduces every corrected coefficient β¹⁰-β¹⁸ and the missing shift `K=2,104,704`, giving `K=10,477,264`;
3. the contradiction certificates are exact (β¹⁰ differs; β¹⁶ flips sign; `8,372,560 ≠ 10,477,264`).

Log: `reconcile.log`, ending `SUMMARY: 33/33 PASS`. No seed code is imported; all arithmetic uses exact `Fraction`. Cost≤10/12 corrections are exhaustive; β¹⁴/β¹⁶ carry the connected-odd-support and residual-disconnected-component caveat.

Per-monomial missing leading-log numerators (all sign-aligned): `ρ_{1/2}^8ρ_1` 1,536; `ρ_{1/2}^{10}ρ_1^2` 5,760; `ρ_{1/2}^{12}ρ_1` 82,944; `ρ_{1/2}^4ρ_1^5` 768; `ρ_{1/2}^{10}ρ_1^3` 3,840; `ρ_{1/2}^{12}ρ_1^2` 129,024; `ρ_{1/2}^{14}ρ_1` 1,876,224; `ρ_{1/2}^8ρ_1^4` 3,072; `ρ_{1/2}^3ρ_1^5ρ_{3/2}` 1,536; sum 2,104,704.

## 2. Additional erratum: cost-20 mixed-spin completeness is old-support only

The cost-20 mixed-spin completeness theorem states that the only mixed-spin monomials in `E_c1` through total cost 20 are A, B, C, D, with no other term at cost 20. This is false as a statement about the full activity: the nine missing monomials above are mixed-spin (each contains `ρ_1` or `ρ_{3/2}` factors), already occur at costs 10, 14, and 16, and lie outside A-D. The theorem survives only in the restricted boundary-support class.

Consequences:

- The subsequent "no erratum found" audit of the cost-20 families scanned the same boundary-support universe and therefore confirms C/D only within that class, not the unrestricted theorem.
- The partial β²⁰ coefficient and its leading-log threshold depending on the area-20 all-half sum are old-support-only; additional cost-20 even-spin mixed terms are unenumerated.
- The old-support cost≤18 "complete jet" is likewise restricted to the boundary-support expansion. Its independent Möbius-band support, topology, and sign results do not depend on the series baseline and remain valid.

## 3. Live lane board audit (2026-12-24)

Seventeen of twenty campaign slots had filed `CLAIM.md` at audit time. Three slots had no claim or directory: the L2 computation exploitation lead, the L3 proof lane, and the formalization F1 lane. No `STATUS.md` existed in any slot in the wave; status is embedded in claims/report cards.

| Cluster | Slots claiming it | Audit finding and routing |
|---|---|---|
| L2 corrected Borel-Stokes jet | four slots (theory lead, proof lane, computation lane, wildcard) plus chief and proof-lane reports already delivering corrected jets | Highest duplication risk. The proof-lane report already derives the old-support jet, the exact nine-monomial shift, and the corrected-partial cost≤18 jet (`Q0=-34,139,920`, `Q1=-1,628,460,408`, `Q2=-18,677,772,597`, `G0=1,000,234`, `G1=-25,981,644`). Redirect theory lead and wildcard to the unique remaining input (cost-18 even-spin enumeration/jet) or to H2/Wall-II consequences; keep the computation lane on interval/PSD/corruption certification. |
| L6 replication | four slots (referee X2, reproducibility F2, scout, computation lane) | Overlap; assign distinct outputs: adversarial referee with mutation tests, clean-rerun manifest with hashes, source-locked opening map plus minimal counterexample, Borel certificate. Require one canonical corrected-baseline table; never score old-support constants as PASS. |
| L8 audit | bridge auditor, scout, and two secondary consumers | Two primary L8 claims. Bridge auditor produces the deterministic stale-constant/public-CSV/scope audit; scout produces the source-locked opening/attack map and must not duplicate the scanner. Wildcard's claim mis-cites its lane row as L8; its executed lane (L4 + L1) matches the board, so only the citation needs correcting. |
| L7 actual-Wilson consequences | four slots | Only one builds the consumer DAG; others are scope card, testbed guard, and jet recomputation. All reviewed claims keep actual 4D SU(2) Wilson H2/O4c/mass-gap routeI `OPEN`; finite Borel facts are conditional obstructions only. |
| L3 legal torus | one testbed slot only | Proof lane stalled/unlaunched; general noncentral/complex `2∈V_crit(L)` is unattacked. |
| L5 Wilson strips | one adversarial slot only | Thin coverage: no primary proof or computation owner. |

The live lane board was updated in place with per-slot statuses, the exact duplicate/stall register, and four recommended directives for the Chief to ratify (close/redirect duplicate L2 jet work; canonical corrected baseline table; add the cost-20 completeness scope erratum; launch or record closure of stalled lanes). No ledger or dossier files were written by the Deputy; those remain solely the Chief's writes.

Scope audit: no claim reviewed presents finite spin-network, testbed, or constrained pure-link results as actual 4D SU(2) Wilson theorems. The main leak-risk boundaries remain the constrained pure-link separator repairs and low-dimensional testbeds, both explicitly labeled.

## 4. Ledger status change

- **C17-L8 (ledger-integrity lane):** closed as an exact reconciliation and live lane-control pass. Conflict register with source-line citations, machine-checked reconciliation (33/33 PASS), baseline ruling, overlap/stall register, and updated lane board delivered.
- **Feeds C17-L1/L2/L4/L6:** old-support β¹⁰-β¹⁸/jet values are superseded; corrected baseline and the exact remaining obstruction (cost-18 even-spin sector) are fixed; cost-20 mixed completeness and partial β²⁰ are quarantined to the restricted class; old-support Möbius/orbit finite data and area-16 sum `15007/4096` stand.
- **Actual 4D SU(2) Wilson H2/O4c/mass-gap routeI/existence/mass gap:** unchanged, `OPEN`.

## 5. Reproduction

Run `python3 reconcile.py > reconcile.log` (pure Python 3 standard library, exact `Fraction`, well under a second; log ends `SUMMARY: 33/33 PASS`). `CONFLICT_REGISTER.md` holds the source-line citations and the full overlap/stall routing table. No files outside this work slot and the campaign lane board were modified.

**Final labels:** `PROVED` exact baseline reconciliation and contradiction certificate; `ERRATUM` old-support series/jet supersession and cost-20 mixed-completeness scope restriction; ledger-officer lane audit recorded (not a mathematical claim); `OPEN` full corrected β¹⁸, cost≤18 corrected jet, general legal-torus membership, closed-support positivity, and all actual 4D SU(2) Wilson statements.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
