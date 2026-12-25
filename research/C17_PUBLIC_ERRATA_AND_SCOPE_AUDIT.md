# Public C17 Errata and Scope Audit: Superseded Cost-18 Series, a Refuted Mixed-Spin Completeness Claim, and Conflicting Live Constants

**Scope:** line-locked audit of the public archive for the exact strong-coupling spin-network series and Borel structure campaign, plus a live-ledger conflict report for the current wave. All results are finite spin-network/formal Borel algebra statements or public-artifact accuracy findings; no actual 4D SU(2) Wilson `(H2)`, existence, mass-gap, or Clay claim is made.

## 1. Summary

1. **The public archive still presents the superseded boundary-support expansion as current/complete.** The missing even-spin sector (faces `E` with nonzero mod-2 boundary attached to odd-spin supports) changes every coefficient from beta^10 onward and shifts the cost<=16 Borel jet. `ERRATA.md` records earlier area-10/12/14 and `-5008/pi` corrections but contains no even-spin entry; the public C17 documents contain zero corrected connected-odd constants (`1153/2211840`, `Q0=-10477264`, etc.) and still advertise old-support beta^18 `-5694677477/547930452787200` and cost<=18 jet `Q0=-32035216` as full/complete.
2. **A published "cost-18 mixed-spin completeness theorem" is false as written.** `research/COST18_COMPLETENESS_BETA18_BOREL_JET.md:18` states that no mixed-spin configuration of cost 17 or 18 contributes and that the only mixed-spin terms through cost 18 are two cost-16 families. The certified cost-10 mixed-spin configuration `(1/8) rho_{1/2}^8 rho_1` (16 supports, amplitude 1/128 each) is a missing even-spin monomial of cost 10 and directly contradicts the claimed completeness.
3. **Two incompatible corrected full beta^18 constants are circulating in the live wave.** One lineage gives `-7963164917/547930452787200` with cumulative K `38,000,400`; another gives `-7963769717/547930452787200` with cumulative K `37,992,720`. They differ by `604800/547930452787200` in the beta^18 coefficient and `7680` in K. One live audit script currently stops on `cost18_amplitudes.csv has 393 rows`. Both values must remain open until reconciled; neither should enter a verdict card yet.
4. **Scope hygiene survives.** The audited public C17 documents explicitly mark actual 4D SU(2) Wilson targets open; the defect is stale/false finite-series claims and missing errata propagation, not a promoted toy-to-Wilson theorem.

## 2. Public errata register (line-locked)

| Public file and lines | Defect | Required correction |
|---|---|---|
| `ERRATA.md:54-97` | No even-spin sector entry; old beta^16/18 and Borel `-8372560`, `-32035216` remain the documented state. | Add authoritative missing-even-spin erratum with corrected cost<=16 series and jet; mark old-support beta^10..beta^18 and cost<=18 jet superseded. |
| `research/COST18_COMPLETENESS_BETA18_BOREL_JET.md:1,7,10-13,18,31-35,45` | Old-support series called "full beta^18"; false cost-18 mixed-spin completeness theorem; old jet `-32035216`, `-1531579704`; "56 PASS". | Relabel boundary-support-only; withdraw the mixed-spin completeness theorem; add even-spin correction pointer. |
| `research/EXACT_SERIES18.md:1,26-31,40,43-55,101` | "complete beta^18" and boxed old `-5694677477/547930452787200`. | Banner: boundary-support-only, superseded; cost-18 even-spin insertions open. |
| `research/BOREL_T2_JET_AND_LEGAL_TORUS_U1.md:10,19,27` | Calls cost<=16 graph polynomial corrected while giving old `pi a_0=-8372560`; omits even-spin monomials. | Replace leading cost<=16 value by `Q0=-10477264` with corrected `Q1,Q2`; mark old table historical. |
| `RESULTS.md:167,278-285,525,575` | Recent-additions entries advertise old-support beta^16/18 and Borel `-8372560`, `-32035216` as exact/full. | Append errata notes and corrected constant pointers. |
| `research/EXACT_BETA18_BOREL_COST18_AUDIT.md:24,90`; `research/AREA18_SERIES_BOREL_SYNTHESIS.md:17`; `research/C09_EXACT_SERIES_BOREL_FORMALIZATION.md:11,13`; `research/AREA18_SERIES_BOREL_143.md:19-23`; `research/NEGATIVE_AREA18_AND_BETA18.md:47,66` | Old-support beta^18 / cost<=18 Borel table stated as full without even-spin caveat. | Same supersession banner or corrected values. |
| `research/CONSTRUCTIVE_RG_BRIDGE_ENVELOPE_AND_BETA10_CUMULANT.md:106` | Claims no other spin configuration contributes through beta^10; refuted by the cost-10 even-spin sector. | Add erratum: minimal cost-10 even-spin sector changes beta^10 to `1153/2211840`. |
| `lean/YM/C09CORE/C09Core.lean:131-136,144-146,181-185,204` | Kernel-checked theorem names `beta10`, `beta12`, `beta14`, `beta16_full`, `beta18_partial`, `beta18_full`, `elim_values`, `C_old` encode old-support constants. | Statement-fidelity erratum: valid only for the boundary-support polynomial; rename/relabel and add corrected connected-odd statement or withdraw "full" names. |

The corrected connected-odd cost<=16 constants are: beta^10 `1153/2211840`, beta^12 `-185797/849346560`, beta^14 `1692667/11890851840`, beta^16 `51396613/11415217766400`; corrected cost<=16 Borel jet `Q0=-10477264`, `Q1=-457158936`, `Q2=-4768567617`, `G0=342938`, `G1=-8234652`. The corrected series is exact over connected-odd supports (with the known connected-odd enumeration caveat and residual disconnected-component caveat at cost>=14); full cost<=18 remains open pending resolution of the conflict in §3.

## 3. Live constant conflict to adjudicate

| Lineage | Orbit/support count | Cost-18 monomial check | Full corrected beta^18 | Cumulative K |
|---|---:|---|---:|---:|
| Older aggregate log | 397 orbits / 20,672 supports | `rho_{1/2}^{10}rho_1^4`: 29/1296 over 240 supports | `-7963164917/547930452787200` | `38,000,400` |
| Current audit lineage A | 393 orbits / 20,528 supports | `rho_{1/2}^{10}rho_1^4`: 23/1296 over 192 supports | `-7963164917/547930452787200` (asserted; script fails earlier on CSV row count) | not reached |
| Current audit lineage B | 393 orbits / 20,528 supports | five-monomial totals from same source tables | `-7963769717/547930452787200` | `37,992,720` |

The two 393-orbit lineages disagree by `604800/547930452787200` in beta^18 and `7680` in cumulative K, and the 397-vs-393 orbit discrepancy is exactly 144 supports (4 orbits) with claimed contribution `+1/216` on `rho_{1/2}^{10}rho_1^4`. The live ledger should record both values as unresolved until a single exact machine check passes end-to-end and documents whether those four disconnected-odd orbits are already included in the 393-orbit aggregate. The corrected cost<=16 series/jet and all finite area-16/18 orbit sums are unaffected.

## 4. Working-consumer and scope notes

- A working area-16 orbit table still carries 433 rows with 52 amplitude mismatches against the corrected table; stale totals at areas 12/14/16 are `235/1536`, `1651/1152`, `137023/36864` versus corrected `77/512`, `89/64`, `15007/4096`. The table should be regenerated or quarantined; public CSV files scanned have no old-constant hits.
- Lane accounting: the current wave has method-distinct but overlapping claims on the Borel-Stokes jet (proof vs engine), exact replication (engine, clean-room, Lean, manifest rerun), public errata/scope (public-archive audit vs external-credit map vs consumer DAG vs finite-subgroup scope guard), and beta^18 enumeration (Chief synthesis vs independent enumeration vs red-team). Several assigned lanes have no filed claim at audit time; the legal-torus proof, refined orbit-table proof, and consumer-bridge lanes are the highest-value unfilled gaps.
- Scope guard: all audited public C17 pages state that actual 4D SU(2) Wilson `(H2)`, O4c, mass-gap, and continuum statements remain open. No public C17 page should be cited as proving an actual-Wilson theorem.

## 5. Credit and evidence

Evidence is line-locked to the public files named above and to the exact rational finite spin-network computations of the preceding campaign. No external sources or unlicensed material were used. This is an errata/ledger audit and conflict report, not a new proof of the finite-series claims.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
