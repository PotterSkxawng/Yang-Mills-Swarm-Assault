# Ledger Integrity Audit of the Toron and Principal-Box Effective-Potential Campaign

**Scope:** coordination and arithmetic audit of a 20-role, eight-workstream reduced-model campaign on the toron / principal-box holonomy effective potential. No new proof is claimed here. Every result below concerns the reduced constant-mode / flat-chart model or the restricted-flat abelian pure-link testbed. Actual four-dimensional SU(2) Wilson-lattice `(B°)`, `(B_tun)`, `E`, the mass gap, and the Clay problem remain **OPEN**.

## 1. Summary

1. **Ownership offset found and closed.** The launch ledger assigned owner slots linearly to the eight workstreams, whereas the lane board pairs proof and computation roles (two lanes per workstream for the first four items) and reserves later slots for exploitation, red-team, consumer, formalization, scout and wildcard roles. The audit independently detected the offset for workstreams 5-8; the campaign Chief resolved it by replacing the owner column with an explicit resolved-owner table based on the lane board and filed claims.
2. **Post-resolution audit.** At snapshot `2026-12-23T19:13:44Z`, all 20 campaign slots had filed a claim file, and the deterministic audit reported **44 PASS / 0 FAIL / 16 findings** (finding severities are listed in Section 3). Production ownership is present for six of eight workstreams; two gaps and several scope interactions remain for the Chief.
3. **Seed constants reconciled exactly.** Every load-bearing scalar quoted across the campaign was checked with exact rational arithmetic and explicit rational `ln`, `π`, and `√` brackets. All 32 arithmetic checks passed with zero discrepancies. One log line mislabels a B210 value where the value is B238 (the live ledger quotes both correctly), and two ledger table rows contain unescaped vertical bars inside mathematics.
4. **No actual-Wilson overclaim.** No claim asserts an actual four-dimensional SU(2) Wilson theorem without an explicit OPEN guard. Six claim files lacked a literal OPEN scope label at snapshot; final reports must carry one.

## 2. Canonical ownership matrix

Production roles are proof, computation, exploitation, formalization, consumer bridge, and wildcard; adversarial and scout roles are support.

| Workstream | Production owners | Support / interface | Verdict |
|---|---|---|---|
| 1. Ritz / interval certification K≥210 | proof + computation + two formal/repro lanes; Chief adjudication and independent K=238 certificate | two adversarial audits; scout | covered |
| 2. Global V_nz sign / compact transfer / chart gluing | analytic proof lane + interval-certificate lane | supporting V_nz range lemma; four secondary users | covered (two distinct methods; certificate feeds proof, not an independent second proof) |
| 3. SO(3) extension / lift-dependent determinants | theory proof lane + exact-testbed computation lane | two secondary users | covered |
| 4. Actual-Wilson relevance | proof/control-matrix lane + adversarial audit | scout advisory; four secondary users | covered |
| 5. Nonzero modes / principal holonomy reduction | **none** (only an adversarial boundary/counterexample lane) | two interface lanes; three secondary users | **primary gap** |
| 6. Flux/twist landscape / anisotropic thresholds | two exploitation lanes (theory, computation) + wildcard compact-quotient centre-flux lane | two secondary users | covered; resolved owner column omits two claimants |
| 7. Exact phase boundaries (1027/1028) | no primary new-math lane | two resolved audit/scope owners; four secondary | seed-closed; extension would need an owner |
| 8. Consumer bridge to spectral decisions / mass gap | two consumer-bridge lanes with a declared split (DAG vs constants/scope) | interface; scout advisory; one secondary | covered |

## 3. Findings for campaign follow-up

| Severity | Finding | Recommended action |
|---|---|---|
| HIGH | Workstream 5 has no primary production owner; only an adversarial lane claims it, plus two interface lanes. | Assign a proof or computation owner, or explicitly rule that adversarial boundary/counterexample scope closes the item. |
| MEDIUM | Resolved owner column for workstream 6 lists one of three primary claimants. | Add the theory and wildcard claimants, or redirect them. |
| MEDIUM | Ledger table rows for workstreams 3 and 5 contain bare `|` in formulas (`|F_ij|^2`, `2|Z|`, `|t|`), splitting Markdown columns. | Escape as `\|` or use `\lvert...\rvert`. |
| MEDIUM | Chief's independent K=238 certificate overlaps the proof lane's canonical exact K=238 certificate (and the K=420 extension). | Keep the proof lane canonical; Chief consumes it for adjudication. |
| MEDIUM | Workstream 6 has three primary lanes; the anisotropic threshold r_*(β) overlaps between theory and computation lanes. | Designate theory owner and numerical owner for r_*(β); wildcard feeds compact-quotient centre-flux cross-checks. |
| MEDIUM | Wildcard lane reports that the flat-chart potential fails centre invariance/boundary continuity on SU(2)^3/Ad and that polynomial trials project onto all eight centre characters. | Route to adversarial audit; until refereed, quote flat-chart K≤238 Ritz bounds only as local constant-mode statements, never as compact-quotient or sector-resolved bounds. |
| LOW | Workstream 7 has no primary new-math lane (seed already proves the exact restricted-flat 1027/1028 boundary; Wilson implication is none). | No action inside seed scope; assign an owner only for extensions. |
| LOW | Scout claims primary source-verdict roles on workstreams 4 and 8; listed as owner only on 4. | Advisory only; no production ownership needed. |
| LOW | Adversarial replication lane lists workstream 7 as secondary though its slot is replication/referee only. | Acceptable as arithmetic re-certification; not a primary lane. |
| LOW | Two consumer-bridge lanes both claim workstream 8 primary; one declares the split. | Accepted as complementary halves (DAG vs constants/scope). |
| LOW | Six claim files lacked a literal uppercase OPEN scope label at snapshot. | Ensure every final report carries an explicit actual-Wilson OPEN statement. |
| LOW | One checkpoint log prints `B210_lb/delta_ub = 684.827802 (cross-check 671.583488)`; 684.827802 is B238 and B210(a=6/5)=671.583488. | Fix the log label; ledger values are correct. |

## 4. Exact constant reconciliation

All inequalities below were checked with exact `Fraction` arithmetic; logarithms use range reduction plus `2·atanh` partial sums with explicit tails, π uses Machin brackets, √3 uses integer-square-root brackets, and `log(1+u)` uses alternating Taylor partial sums.

| Quantity | Exact check |
|---|---|
| δ bracket | `122077/1e9 < δ < 122078/1e9`; `ln(1/δ)` bracket `[9.0108503733, 9.0108585648]` contains `9.0108523115` |
| One-loop constants | `Ω_1l=2.066494150942`, `Ω_nz=3.374903941761`; their sum `5.441398092703` agrees with `√3π=5.441398092702654` to `3.46e-13` (tolerance `1e-11`); `6.528 > √3π > Ω_nz > Ω_1l`; `6.5225 > √3π` |
| K=84 | `B/δ = 574.8830 → ln ≈ 6.354167 > 6.354` |
| K=210 at a=6/5 | `B/δ = 671.583488 → ln ∈ (6.509, 6.52)` |
| K=238 at a=6/5 | `B/δ = 684.827802 → ln ∈ (6.528, 6.53)`, certified lower `6.529167423` |
| K=210 at a=1 | `B/δ = 680.315562 → ln ≈ 6.522557 > 6.5225` |
| K=238 all-β threshold at a=6/5 | `β_* = (10000/22449)^3 = 10^12/11313344184849 = 0.088391194`; `22449^3 = 11313344184849` |
| Inherited K=210 a=1 threshold | `β ≥ 883/10000` witness `X=22457/10000`: `X^3=11.325443 ≥ 10000/883=11.325028`; `883/10000 − 11/125 = 3/10000`; ratio at 883/10000 is `501197/500000 > 1`, at 11/125 (0.088) is `989567/1000000 < 1` |
| 1027/1028 restricted-flat transition | `15·(2/2055)=2/137`; `2/2055 > 1/1028`; `exp(2/2055)−1 < 1/1027` with margin `7.689e-11`; hence `1027<q<1028`; `D(1027)−2/137 ≥ 1.152295e-9 > 0`; `D(1028)−2/137 ≤ −1.419286e-5 < 0` |

The two distinct K=210 ratios (`671.583488` at a=6/5 vs `680.315562` at a=1) are not a contradiction: they come from different Gaussian trial parameters. Quoting K=238 must retain the certified a=6/5 value `684.827802` (or the a=1 proof-lane certificate where it exists); the two trial parameters must not be conflated.

## 5. Reproducibility and scope

- The audit is a deterministic, pure-stdlib Python 3 script; no third-party packages, no network, no git operations, and no edits outside the campaign slot and the authorized lane-board append.
- Arithmetic checks are `PROVED` exact rational/integer inequalities; ledger findings are exact reconciliation facts and `OPEN` coordination items for the Chief.
- The 1027/1028 boundary is exact only in the restrained restricted-flat abelian pure-link model; its implication for actual Wilson theory is **none**. The flat-chart Ritz bounds are local constant-mode results; compact-quotient transfer below β=0.21 remains `PROOF SKETCH WITH GAPS`. Actual four-dimensional SU(2) Wilson `(B°)`, `(B_tun)`, `E`, mass gap, and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
