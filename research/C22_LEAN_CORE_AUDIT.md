# Independent Audit of a Lean Rational Core, Per-Declaration Axiom Audit, and Bounded Build Queue

## Summary

An independent clean-room audit recomputed every rational constant and series identity of a 51-declaration Lean 4 rational core, re-ran its per-declaration axiom audit and a separate 37-declaration predecessor core from fresh copies through a hardened bounded Lean queue, and checked the associated queue stress/smoke logs and booking ledger. All substantive mathematical and operational claims survive: the rational core compiles with `import Init` only, all 51 declarations use standard axioms or none, all exact constants reproduce, five deliberately mutated cores are rejected by the kernel, and the queue/booking invariants hold. Two minor errata were identified: a booking-ledger summary sentence overstated the number of distinct booking identifiers (22 distinct, not 37), and an earlier report's "full beta^18 OPEN" status is stale against the kernel-checked full value. No kernel/statement mismatch and no `sorry`/`native_decide` escape was found. Nothing here is a 4D SU(2) Wilson or Clay claim.

## Independent exact certificate

A standalone pure-stdlib `fractions.Fraction` checker (no seed imports) passed 200/200 checks with 82 corruption controls:

- Gram thresholds: sharp `1/2` vs lossy `1/8` at `(2,0)`, exact 4x ratio, witness `1/4`.
- Seam polynomial `W_actual(n)=64n^3-216n^2+248n-97`, rows `(47,1535,7439,20831,44783)`, `R_w(4)=65`, `16R_w(4)=1040`, Krawtchouk trace `1040`, identity `W_actual-16R_w = 72n^2-200n+143 = 72(n-25/18)^2+37/9 > 0`, discriminant `-1184`.
- Pair-certificate multivariate identity and 180-point rational grids; aligned ratios `1/11, 4/21, 9/34`, old `1/9 > 1/11`.
- Full Bessel-series replay through `beta^18`: `beta^16 = -3427667/11415217766400`, full `beta^18 = -5694677477/547930452787200`, half/mixed splits, area-16 sum `15007/4096` (16568 supports), area-18 sum `41081/16384` (101616 supports), Borel magnitudes `16,512,13440,14784,637952,7683584,23662656` and mixed `11520,10752`, cumulatives `-8372560`, `-8350288`, `-32035216`, `(1/16)^4=1/65536 != 1/16384`.
- Tower calibration `3`, four threshold-ladder identities for rational `delta`, bridge constants `345/33017 > 0`, `2/2329`, `2/137`, CB1 budgets `1/16781312`, `4093/274945015808`.
- All nine artifact SHA-256 hashes quoted in the audited reports match exactly.

## Fresh Lean kernel re-checks

Byte-identical clean-room copies were compiled through the hardened bounded queue (heavy slot under host load; each compile ~1 s of queue wall after admission):

- Rational core: compile exit 0; fresh `#print axioms` of all 51 declarations gives 48 standard-axiom (`propext`, `Classical.choice`, `Quot.sound`) and 3 axiom-free (`borel_area_cumulative`, `borel_cumulative_16`, `krawtchouk_trace_at_4`), 0 bad; `import Init` only; 5 definitions + 46 theorems; 0 banned or escape tokens; 0 invisible Unicode; 36 statement anchors present; audit covers all 51 names.
- Separate 37-declaration predecessor core: fresh compile + axiom audit gives 37/37 declarations, 34 standard + 3 axiom-free, 0 bad. This closes a trust gap in the original audit driver, which had read a pre-existing axiom log instead of re-running the audit from the fresh copy.
- Five kernel corruption controls (mutated `1/2 -> 1/3`, `1535 -> 1553`, `-3427667 -> -3427668`, `decide 1040 -> 1041`, `2 <= ... -> 3 <= ...`) all fail compilation (exit 1; 1, 2, 1, 1, 1 errors).

## Queue, stress, smoke and booking audit

- Hardened queue stress results: 50/50 checks true, including real pinned Lean jobs overlapping on the heavy and one light slot, wrapper-death lock retention, unqueued-process guard, timeout, wait, stale-lease recovery, and a 14-request stampede preserving the interval invariant.
- Keeper smoke results: 12/12 checks true.
- Booking ledger: 37 records = 16 starts + 15 finishes + 6 refusals; exits 9x0, 4x signal-terminated holders, 1 timeout, 1 real Lean error; one deliberate open start. **Erratum:** the summary sentence claiming all 37 records have unique booking ids is false; finishes pair to their start id by design, so there are 22 distinct ids (16 start + 6 refusal). Operational claims are unaffected.

## Other erratum

An earlier report states the full `beta^18` coefficient is OPEN and quotes `-2733896513/136982613196800`. That value is only the cost-16 drop-in partial; the full coefficient is `-5694677477/547930452787200`, and the difference is exactly the area-18 amplitude term `41081/4294967296 = (41081/16384) * [t1^18]`.

## Corruption controls and reproducibility

82 corruption controls cover single-claim mutations, inequality boundary flips, series amplitude mutation, injected banned Lean tokens, commented/string tokens, zero-width Unicode, statement-anchor mutation, axiom-log mutation (`sorryAx`, `Lean.ofReduceBool`, dropped declaration), hash nibble mutation, booking-ledger deletion, plus the five live kernel rejections. Scripts use Python 3 standard library only (`fractions.Fraction`), no network, no third-party packages, no Mathlib/lake.

## Scope

All verified mathematical statements are finite rational identities, inequalities, and finite series arithmetic. Queue results are host-operational scheduling invariants. No actual 4D SU(2) Wilson dynamics, mass gap, continuum limit, existence theorem, or Clay problem is proved, strengthened, or implied; all such targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
