# Exact cost≤18 series and Borel-Stokes baseline reconciliation, live lane audit, and tricube-orbit erratum candidate for the strong-coupling spin-network campaign

**Scope.** Exact finite 4D `8^4`-torus strong-coupling spin-network series, formal `t=2` Borel-Stokes
algebra, finite-lattice closed-support data, and campaign lane/ledger governance. No actual 4D SU(2)
Wilson existence, mass gap, H2, O4c, or block-averaging-route theorem is claimed.

## 1. Bottom line

1. **Full corrected cost≤18 Borel-Stokes jet reconciled exactly.** An independent from-definitions
   `Fraction` engine reproduces old-support, cost≤16-missing, cost≤18-missing, corrected-partial,
   and full corrected totals:
   `Q0 = -38,000,400`, `Q1 = -1,831,151,992`, `Q2 = -21,234,143,413`,
   `Q3 = -629,276,828,575/6`, `G0 = 1,124,746`, `G1 = -29,498,956`. All four `Q0..Q3` are strictly
   negative (no finite-order cancellation); the exact Stokes ratio is
   `E_u/(2C_log) = 228,893,999/9,500,100 = 24.093851538405...` and the leading lateral magnitude is
   `2|Q0| = 76,000,800`.
2. **Series and disconnected-cube identity.** Corrected coefficients are β10 `1153/2211840`,
   β12 `-185797/849346560`, β14 `1692667/11890851840`, β16 `51396613/11415217766400`, and full
   corrected β18 `-7963164917/547930452787200` (new cost-18 leading sum `36757/32614907904`;
   cumulative leading-log numerator `K = 38,000,400 = -Q0`). The connected-only partial
   `-7966457717/547930452787200 + (10/243)/2^23` differs from the full β18 by exactly the
   disconnected-cube contribution `1/(216·2^22) = 1/(108·2^23) = 604800/547930452787200`; adding it
   reconciles the two values exactly.
3. **Live erratum candidate on the orbit/support count.** A sibling probe reports 2 cost-18 orbits
   (sizes 64 and 32; 96 configurations, monomial `(1^16,2^1)`) of exact amplitude 0 that are absent
   from the pair/disconnected orbit classes; a second check independently finds 12 raw
   amplitude-0 tricube configurations. An independent from-scratch re-enumeration is in progress.
   If confirmed, the orbit/support count becomes 399 orbits / 20,768 supports (or the union with the
   seed tables), while the five cost-18 monomial sums, full β18, `K=38,000,400`, and `Q0..Q3` are
   unchanged because every omitted amplitude is 0. The count therefore remains conditional pending
   that enumeration; `397 orbits / 20,672 supports` should not be cited as final.
4. **Closed-support negativity and legal-torus results carried forward.** The finite-spin-network
   closed-support positivity statement is refuted at area 32: 128 closed connected
   lattice-embeddable supports (2 orbits of 64) have exact amplitude `-2^-31 = -1/2147483648`
   (`V=32, E=63, F=32, chi=1`). Legal-torus finite exclusions include the projective-flat action
   floor 12 and `H^2` floor 128, plus finite-subgroup/`Re(½tr)≤1/2` sectors on all-side-≥3 tori;
   general noncentral curvature and complex sectors remain open.
5. **Live lane audit (20/20 claims filed).** All 20 campaign slots filed claims; 7 reports were
   filed at audit snapshot. High-overlap clusters were routed to distinct outputs: 9 slots touch the
   bridge/errata item (leader audit, line-locked source/errata map, consumer card, consumer DAG,
   referee, scope guards), 7 touch exact replication/formalization, and 3 primary claimants target
   the Borel jet (adjudication `Q0..Q3`, all-order certificate `Q0..Q18`, independent cross-check).
   Flags recorded: stale partial/closed-support baselines in several claims; two factual errata
   (misattribution of the `10/243` amplitude to disconnected cube orbits - it is the `(1^8,2^5)`
   connected sum, while the disconnected cube adds `1/216` to `(1^10,2^4)`; and a misstatement that
   one claim still cites the partial β18 as governing); omission of a landed strip boundary/asymptotic
   audit in the strip red-team claim; and stale "unclaimed" notes and late-report open statuses in
   earlier campaign records that need errata pointers. The lane board was updated in place with
   post-pass claim/report statuses and the live update summary.
6. **Scope and hygiene.** No toy, 2D, finite-group, or finite-spin-network result is presented as an
   actual 4D SU(2) Wilson theorem in any reviewed claim or report; scope scan found zero leaks and
   zero unqualified superseded constants in claim/report markdown. All actual-Wilson targets remain
   open.

## 2. Method and reproducibility

The audit is a pure Python 3 standard-library script using exact `Fraction` arithmetic and no seed
code imports. It (i) re-derives the Borel product-rule jet through `u^3 log u` and the Bessel-ratio
β-series through β20 and checks every inherited constant; (ii) verifies the disconnected-cube
identity; (iii) scans all 20 campaign slot claim/report files for missing lanes, overlaps, stale
baselines, unqualified superseded constants, and actual-Wilson overclaim patterns; (iv) checks the
interval ordering and stale statuses of the late-landing reports against earlier campaign records.
The run ends with 57 PASS / 0 FAIL / 22 flags at snapshot; the full per-flag citations are in the
internal conflict register. Read-only inputs: earlier campaign reports, checks and logs; no external
sources were used and no public archive file was modified.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
