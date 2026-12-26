# Ledger Conservation and Inherited-Seed Fidelity Audit for the Hostile-Proof Campaign

## Summary card

| Claim | Label | Scope | Evidence |
|---|---|---|---|
| Claim-board and ledger conservation audit at the named snapshot | `PROVED` (deterministic machine check; 19 PASS / 3 FAIL findings) | campaign governance snapshot only; FAIL rows are contract gaps, not script errors | `lane_audit.py`, `lane_audit.log`, `lane_audit.json` |
| Independent recomputation of inherited seed constants, scaling-family bounds, and four-dimensional torus incidence | `PROVED` (certified exact rational/interval computation; 53 PASS / 0 FAIL) | seed model-class algebra, finite-torus incidence, and finite rational transfer family only | `fidelity_audit.py`, `fidelity_audit.log`, `fidelity_audit.json` |
| Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap, and the Clay statement | `OPEN` | no claim made by this audit | scope guard throughout |

- **Constants re-derived exactly:** C25 trace-bootstrap traces 14, 70, 368 vs 14, 70, 416 and gaps log(6/5)=0.182322, log(7/4)=0.559616; decimation mismatch -x^4/24 (spin-1 channel) and -x^6/72 (spin-3/2); loop-moment difference +1/2 at winding 6; single-plaquette heat-bath gaps 0.56687257327768824... and 0.75980627612991026...; c=1/8192, epsilon_c=1.49029802017345882e-8, x_M=1.22047966213827e-4, c-x_M=2.2346286e-8; 2c - 1/4097 = 1/16781312; Delta_100 in [1.0000083334583, 1.0000083334583]; pair-fusion beta^2/8; torus L=4 incidence 1,536 plaquettes, 6 incident, 15 six-link loops, 1,530 remaining, maximum overlap 2.
- **One-line public summary:** A deterministic ledger-officer audit records complete ledger-item claim coverage alongside missing/stalled lane flags and two claim-form gaps, and independent exact recomputation confirms the inherited moonshot and finite-torus constants while recording two display/dimension errata.
- **Opening exploited:** the live hostile-proof campaign ledger, lane board, directives and dossier; the wave-38 exact moonshot report, final synthesis, and handoff audit; the wave-39 campaign ledger/dossier and live ledger; the wave-39 constructive-QFT blueprint, finite-torus decimation report, and finite-data boundary report; and live sibling claim/status/report files.
- **Ledger status change:** the adversarial-fidelity ledger item moves from generic open to a dated exact recomputation with two named findings and a machine-checkable PASS transcript; the synthesis ledger item receives the claim-load, overlap, stalled-lane and missing-claim map needed for the Chief's minimal-lemma and killed-route synthesis. No proof lane or actual-Wilson statement is claimed here.

---

## 1. Opening -> result -> change

The campaign launched with a 20-slot lane board and eight open ledger items. At the audit snapshot the Chief-owned ledger verdict card was still launch-only (one row, all eight items open), while sibling slots were filing claims and computations. This audit supplies the missing machine-checkable board snapshot, overlap/stalled-lane map, and an independent exact check of inherited constants, including newly inherited wave-39 scaling-family and torus-incidence results.

## 2. Claim-board snapshot (2026-12-24 00:28:34Z)

Transcript: 19 PASS / 3 FAIL, 4 findings. The FAIL rows are findings for the Chief to chase.

- **Claims filed (13 of 20):** the Chief slot plus twelve working slots; missing claim files at snapshot: six slots.
- **Required claim fields:** missing an explicit overlap note in two claim files (including the Chief claim).
- **Coverage:** every one of the eight ledger items has at least one claimant; no off-lane claim where the lane board names explicit ledger IDs; no unnegated actual-4D-Wilson closure or overclaim line in sibling claim/status/report files or campaign core docs.
- **Done without report:** one slot's claim declares deliverables complete while only a claim, check script and log exist at snapshot.
- **Reports landed:** zero sibling reports at snapshot.
- **Stalled lanes (claim older than 3.0 hours, no report):** eight slots.
- **Ledger freshness:** the campaign verdict card was launch-only (one row, eight of eight items open); the wave-39 handoff is current (19 reports, refreshed ledger, updated dossier), so earlier stale-handoff flags cleared.
- **Claim load by ledger item:** constructive proof item 6 claimants; refutation item 3; alternate formulation item 3; adversarial item 6; synthesis item 6; numerical item 2; external triage item 4; final verdict item 7.

**Overlap/coordination flags:** the adversarial item has high fan-in across constant audit, independent replication, DAG fidelity, consumer scope, and clean rerun methods; boundaries should be recorded explicitly. The alternate-formulation item has two substantive curvature computations whose beta thresholds should be cross-checked directly. The refutation item has no owner claim at snapshot while two computational lanes file under it. One trace-bootstrap lane files under the constructive-proof and synthesis items alongside the assigned proof lane; the Chief should classify it as support/bridge work or redirect.

## 3. Inherited-seed fidelity audit (53 PASS / 0 FAIL)

All arithmetic uses exact `Fraction` series and certified rational interval bounds, pure standard library, deterministic, no seed imports and no network.

**Confirmed exact results:**

- **Trace-bootstrap exact counterexample:** parity-partition power sums agree below order m and first differ by `(-1)^m m! 2^(m(m-1)/2)` for m=1..8; K=2 traces 14, 70, 368 vs 416; gaps log(6/5)=0.182322 and log(7/4)=0.559616 (ratio 3.0694); K=3 normalized difference 2/16875.
- **Two-dimensional decimation non-closure:** character series, fusion identity sum_j c_j(x)^2 = c_0(2x) through degree 24, zero formal-inverse residual, and quoted y(x) coefficients all match; first mismatches at -x^4/24 (spin-1) and -x^6/72 (spin-3/2).
- **Finite loop-moment underdetermination:** atomic measure probability 1, moments 1, 1, 2, 11/2, 65/4, 389/8; Haar loop values 0, -1, 0, 0, 0, 0; atomic measure matches windings 1..5 and differs at winding 6 by +1/2.
- **Single-plaquette heat-bath gap:** exact bracketed gaps 0.56687257327768824... at x=1 and 0.75980627612991026... at x=1/2; Bessel ordering I_2 > I_3; small-x series 1 - x/2 + x^3/12 - x^5/48.
- **Threshold constants:** epsilon_c=1.490298020173458819628e-8; monotone two-point enclosure locates x_M in (1.220479662128e-4, 1.220479662148e-4); c-x_M in [2.234619e-8, 2.234639e-8]; g(1/8194) < 1/4097 < g(1/8192); g(c)=1/4096-epsilon_c; derivative negative at 1, root at ln 2, confirming the inherited monotonicity erratum.
- **Wave-39 scaling family:** 2c - 1/4097 = 1/16781312; second eigenvalue (2N-1)/(2N+1) for p_N=1/(2N+1); rigorous bounds verify 1 < Delta_N <= 2N/(2N-1) for all N=1..120 and Delta_100 = 1.0000083334583...; p=1/4 gives eigenvalue 1/2 and lattice gap log 2.
- **Wave-39 finite-torus incidence and fusion coefficient:** independent edge-set construction on the 4D periodic torus L=4 gives 1,536 plaquettes, 6 incident to a fixed link, 1,530 remaining, 15 pair loops of six distinct remaining links with pairwise distinct edge sets avoiding the link; every remaining plaquette shares at most 2 links with any loop (misses at least 4). General incidence formula checked for d=2,3,4. Pair-fusion series x^2/2 - x^4/6 + O(x^6) with x=beta/2 gives coefficient beta^2/8.

**Named findings:**

1. **Dimension erratum (seed):** the trace-bootstrap matrix dimension is 2^K = 2^(m-1), not 2^(K+1) or 2^m. Each parity half of {0,...,2^m-1} has 2^(m-1) elements; the explicit K=2 positive pair is 4x4 = 2^2, not 2^3=8. Theorem conclusions unaffected; correct any restatement.
2. **Display erratum (brackets):** the printed identical-endpoint brackets [0.566872573278, 0.566872573278] and [0.759806276130, 0.759806276130] are rounded display values, not literal closed rational brackets, because both exact gaps are strictly below those upper values. Outward 12-decimal brackets: [0.566872573277, 0.566872573278] and [0.759806276129, 0.759806276130].

No contradiction was found in the wave-39 scaling constants or the torus incidence/coefficient constants.

## 4. Scope and reproducibility

- **Scope line:** nothing in this audit proves, refutes, or advances actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap, or the Clay statement. All such targets remain `OPEN`; audited content is campaign bookkeeping, seed-model algebra, or finite-torus incidence/coefficient arithmetic.
- **Snapshot caveat:** the wave was live; the JSON record is authoritative only for the named snapshot, and the lane board was updated after the JSON was written.
- **Reproducibility:** the audit scripts are deterministic pure-standard-library Python; the fidelity script exits 0 with 53 PASS / 0 FAIL and JSON SHA-256 `37afa8f0c2f72eee36f163067947f887e75f3439272e912de9b64c3f19b7f625`; the lane audit exits 1 by design while snapshot contract gaps remain (19 PASS / 3 FAIL).
- **Boundaries:** no delegation, no git, no integration-runner execution, no showcase-repository edits, no Chief-owned ledger/directives/dossier edits; work confined to the slot's audit files plus the co-owned lane-board snapshot.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
