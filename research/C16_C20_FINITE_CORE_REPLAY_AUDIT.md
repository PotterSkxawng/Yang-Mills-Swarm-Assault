# Certified Replay of Finite Cores and Headline Constants in the Lattice Gauge Programme

**Summary.** An independent pure-stdlib audit replayed ten finite-core certificate scripts from the C16-C20 lattice-gauge campaigns, a finite-subgroup census, and a seed-fidelity auditor. All produce deterministic output byte-identical to their shipped logs (for example 240/0, 93/0, 101/0, 42 assertions/0, 90/0, 44/0, 399/0, 118/0, 46/0, 60/0, and 53/0 PASS/FAIL counts), and independent clean-room derivations confirm the load-bearing rational constants, the sign-flip flat-class lemma for the quaternion groups Q8 and 2T, and the exact plaquette-curl curvature spectrum underlying the C20 Bakry-Émery obstruction. Two inherited display errata in the single-plaquette heat-bath gap brackets are confirmed and corrected with outward rational brackets. One publicly packaged scout report prints a 96 PASS / 0 FAIL check log whose script now reruns as 92 PASS / 4 FAIL because it asserts volatile words in sibling status files; the numeric constants still pass, but that reproducibility claim is stale. Every actual four-dimensional SU(2) Wilson target remains open.

## 1. Replay results

The audit copies each script into a fresh isolated directory, runs it twice with bytecode disabled, hashes stdout, and compares the first run byte-for-byte with the shipped log. All rows below are deterministic and match their logs except the last row.

| Core | Shipped result | Fresh replay |
|---|---|---|
| C16 bounded-density / tilted-parity check | 240 PASS / 0 FAIL | identical |
| C16 full-support E4 obstruction check | 93 PASS / 0 FAIL | identical |
| C16 scout threshold and legality check | 101 PASS / 0 FAIL | identical |
| C17 cost-18 series and Borel-Stokes check | 42 assertions PASS / 0 FAIL | identical |
| C17 rational Borel / Lean checker | 90 PASS / 0 FAIL | identical |
| C18 corrected estimator / separation check | 44 PASS / 0 FAIL | identical |
| C18 non-Gaussian weighted-coherence testbed | 399 PASS / 0 FAIL | identical |
| C18 consumer contract v2 | 118 PASS / 0 FAIL | identical |
| C19 Schmidt-rank certificate | 46 PASS / 0 FAIL | identical |
| C20 plaquette-curl spectrum and heat-bath check | 60 PASS / 0 FAIL | identical |
| C17 Q8 / 2T finite-subgroup census (C) | Q8 32,768 configurations / 608 critical; 2T 7,962,624 / 3,360 | identical |
| C20 seed-fidelity auditor | 53 PASS / 0 FAIL, 2 seed errata | identical |
| C18 scout attack-list check | 96 PASS / 0 FAIL printed | **92 PASS / 4 FAIL** (stale log, see §4) |

Three additional cores (a sign-orbit check, a 238-cluster Ritz certificate, and a failure-frontier certification) were not fully re-replayed for runtime reasons; their shipped logs record 119/0, 21/0 + 33/0, and 87/0. The key lemma of the first is independently confirmed below. This is a coverage limit, not a verification claim.

## 2. Independent clean-room re-derivations

No producer code is imported. Exact rational arithmetic, integer matrix powers, and explicit series remainder bounds give:

- **Sign-flip flat-class lemma.** For Q8 and the binary tetrahedral group 2T, the numbers of commuting link-holonomy quadruples are 736 and 5856. Testing all 16 sign flips under exact simultaneous SU(2) conjugacy gives orbit-size histograms {16: 16, 8: 720} for Q8 and {16: 5136, 8: 720} for 2T; no tuple has a fixed class. The lemma used by the fixed-torus flat-limit argument therefore survives independent checking.
- **Weighted-coherence constants.** For an 8-edge star, R_w = 2n'/(n'+8) takes the values 2/3, 6/7, 1, 10/9, 6/5 at n' = 4, 6, 8, 10, 12. For the corrected 4-star at n'=4, R_coh = 1044495/16399 and R_w = 1044495/1572608. The identity 15·(2/2055) = 2/137 holds.
- **Tuned-box and 1027 boundary constants.** Rational Taylor bounds certify e^(1/8192) − 1 in (122077/10^9, 122078/10^9), 1027 < q < 1028 for q = 1/(e^(2/2055) − 1), and D(1027) > 2/137 > D(1028) where D(n) = 15 ln(1+1/n), with D(1027) > 0.014598541298 and D(1028) < 0.014584347285.
- **Schmidt-rank constants.** c_n = 1/[n!((n+1)!)^3] gives 1/8, 1/432, 1/82944, 1/41472000 for n = 1..4. Alternating-boundary cut ranks Q_N = Σ_{n=0}^N (n+1)^4 give Q_2 = 98, Q_3 = 354; contiguous cut ranks S_N = Σ (n+1)^2 give S_2 = 14, S_3 = 30.
- **Single-plaquette heat-bath gap brackets.** Rational Bessel series certify gap(1) in (0.566872573277, 0.566872573278) and gap(1/2) in (0.759806276129, 0.759806276130), strictly below the printed identical twelve-digit endpoints 0.566872573278 and 0.759806276130. The outward brackets are the correct closed intervals; the seed dimension statement should also read 2^(m−1) = 2^K rather than 2^(K+1).
- **Plaquette-curl curvature spectrum.** Independently building the 64×64 scalar link matrix M on the 2^4 torus from plaquette boundary incidence gives a symmetric integer matrix with diagonal 6, zero row sums, trace 384, and exact traces tr(M^k) = 64, 384, 3840, 43008, 522240 for k = 0..4. These match scalar multiplicities {0:19, 4:12, 8:18, 12:12, 16:3} (colored ×3: {0:57, 4:36, 8:54, 12:36, 16:9}). Hence K = 2I − βM at β=1 has spectrum {−14:9, −10:36, −6:54, −2:36, 2:57}. On 4^4, the staggered field v(x,μ) = (−1)^(Σx)(1,−1,0,0) satisfies Mv = 16v with norm² 512 and is divergence-free. Even-L minimum curvature is 2 − 16β, nonnegative iff β ≤ 1/8; the ordered configuration 2I + βM is positive semidefinite.

## 3. Artifact and scope integrity

Every own-path file listed in a report's Files bullet was found on disk at snapshot (166 claims, 0 missing). A scan of 489 reports found no positive claim promoting a finite, model, or testbed result to an actual four-dimensional SU(2) Wilson proof; all such targets remain open.

## 4. Errata and reproducibility findings

1. **Stale scout check log (public reproducibility defect).** A C18 scout report prints 96 PASS / 0 FAIL and was packaged publicly, but its checker now deterministically returns 92 PASS / 4 FAIL. The four failing assertions test volatile words in live sibling status files ("IN PROGRESS" in three claims that are now complete, and an originating instruction phrase in a campaign directives file). All numerical and credit checks still pass. The log and status card should be refreshed or the volatile assertions removed; until then the 96/0 claim is stale.
2. **Snapshot tools are not certificates.** A C20 lane auditor and a C18 ledger census depend on the live tree; re-snapshotting changed the lane auditor from 20 PASS / 2 FAIL to 19 PASS / 3 FAIL as reports landed, and the census is timestamped with no PASS/FAIL summary. The C20 seed-fidelity auditor is deterministic and reproduces 53/0 byte-for-byte.
3. **In-flight repairs observed.** During the audit window several shipped harnesses were repaired by their owners before the final snapshot: spurious sign-orbit failures, a tolerance mismatch on an asymptotic constant (true value 1158.909186 vs printed 1159.2), a CSV row-count crash (393 expected vs 397 present), a near-miss interval assertion crash at Ω = 3, a Fraction-as-list-index crash, three direct-fine-space vs Gram discrepancies, six intentionally failing witness predicates, and a failing 2D Z2 positive-semidefiniteness check. The final snapshot reruns clean for all of these except the stale scout log above.

## 5. Scope statement

This note certifies exact finite arithmetic, deterministic replay, artifact integrity, and scope discipline only. No actual four-dimensional SU(2) Wilson existence, mass gap, continuum limit, or Clay problem claim is proved, refuted, or advanced beyond its stated open status.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
