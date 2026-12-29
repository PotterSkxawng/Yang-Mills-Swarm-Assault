# Certified Rational Bridge-Input Table, Kernel Axiom Audit, and Bounded-Queue Testbed

## Summary

An independent, self-contained Lean 4 module (`import Init` only) kernel-checks a 24-row finite rational bridge-input table and its extension rows, with a per-declaration axiom audit showing standard axioms only (and five axiom-free declarations), zero `sorry`/`native_decide`/custom axioms, and four non-vacuous kernel corruption controls. A deterministic exact-rational Python testbed independently re-derives every table row from defining formulas, replays the `beta^4..beta^18` series and Borel ledger exactly, and passes 270 checks including 86 table/identity corruption controls. A finite-state testbed verifies the bounded Lean build-queue admission invariant on all 7 reachable states and replays 26 real booking intervals with zero violations. Scope is finite rational algebra and operational scheduling only; no actual 4D SU(2) Wilson, mass-gap, continuum, or Clay statement is claimed or implied.

## Exact claims

1. **Fresh kernel-checked table (71 declarations: 65 theorems, 6 definitions).** Clean-room compile exit 0, 0 errors and 0.97 s under the pinned Lean 4.37.0-rc2 toolchain (commit `97c12b4b3a30da846df0acb6ea9bedffa21428ea`). New rows beyond earlier cores include `Wactual(12) = 82367`, `Rw(12) = 4641`, `16 Rw(12) = 74256`, `Wactual(12) > 16 Rw(12)`, the general `a = 0` sharp/lossy identities `K1star(n0,0) = n0/4` and `K1lossy(n0,0) = n0/16`, aligned ratios `8/25` at `n'=10` and `25/69` at `n'=12`, a sharpness witness for the pair certificate at `(c,x,y)=(2,0,0)`, the full `beta^18` decomposition `(-5675871557)/547930452787200 + (-5597)/163074539520 = (-5694677477)/547930452787200`, the strict separation from the stale partial value `(-2733896513)/136982613196800`, the area-18 sum `41081/16384`, and the Borel cost-18 cumulative/increment `-32035216` / `-23662656`. A single `bridge_input_table_exact` theorem equates the computed 14-entry table to its quoted exact values.

2. **Per-declaration axiom audit.** All 71 declarations were audited in the clean room: 66 use only `[propext, Classical.choice, Quot.sound]`; 5 depend on no axioms (`krawtchouk_trace_at_4`, `borel_area_cumulative_16`, `borel_cumulative_16`, `borel_cumulative_18`, `borel_area18_increment`); 0 bad axioms; 0 `sorryAx`; 0 `Lean.ofReduceBool`. A comment/string-aware scan finds 0 code-level occurrences of `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `opaque`, `partial`, `sorryAx`, `debug.skipKernelTC`, and 0 `axiom` declarations.

3. **Kernel corruption controls.** From the passing clean-room source, four single-point mutations all fail kernel compilation: `K1star 2 0 = 1/2 -> 1/3` (4 errors), `Wactual 12 = 82367 -> 82369` (4 errors), `beta^18` numerator `-5694677477 -> -5694677478` (2 errors), and table entry `8/25 -> 9/25` (1 error). The clean baseline compiles exit 0, so the rejections are genuine.

4. **Independent exact certificate.** A pure standard-library `fractions.Fraction` testbed (no floating-point decisions, deterministic derivation digest) passes 270/270 checks: 24 table rows derived from defining formulas; the `/4` vs `/16` ratio on 16 `(n0,a)` pairs; seam polynomial identity, completed square, negative discriminant, and positivity for `n in {2,4,6,8,10,12,100}`; 3-variable pair identity and 180-point pair grid; full Bessel-series replay of `beta^4..beta^18`; area-16/18 distributions (`16568` and `101616` supports); Borel magnitudes `[16,512,13440,14784,637952,7683584,23662656]` and mixed `[11520,10752]`; tower calibration; four ladder ratios at four `delta` values; two-box margin `345/33017 > 0`; bridge threshold `15*(2/2055) = 2/137`; and CB1 budgets `1/16781312` and `4093/274945015808 > 0`. It reproduces the earlier report partial `beta^18` and confirms its difference from the full coefficient is the area-18 amplitude term `41081/4294967296`.

5. **Corruption controls on the certificate.** Baseline table accepted; 72 single-row mutations (add, negate, denominator) rejected; row swap, drop, duplicate, rename rejected; 8 historical/semantic corruptions rejected (old lossy threshold `1/2`, false seam equality `Wactual 4 = 16 Rw 4`, off-by-one `beta^16` split, off-by-one Krawtchouk trace, partial `beta^18` as full, `(1/16)^4 = 1/16384`, tampered two-box margin, tampered aligned ratio); a `+2^-18` amplitude mutation moves `beta^18` while leaving `beta^16` fixed. Scanner/parser controls: injected code-level `sorry`, `native_decide`, `unsafe`, `sorryAx`, and `axiom` detected; comment/string tokens ignored; missing audit line detected; `sorryAx` and `Lean.ofReduceBool` flagged by the axiom parser.

6. **Bounded-queue finite testbed.** The admission model has 7 reachable states; the invariant `h1 + l1 + l2 <= 2` and `not (h1 and l1 and l2)` holds for every reachable state and admitted transition. Refusal checks cover H1 exclusivity, two lights refusing H1, third-light refusal, and H1+L1 refusing L2. Five corruption controls detect relaxed policies that reach `(True,True,True)` and synthetic overlapping booking intervals. Sweep-line replay of 26 real booking intervals from the hardened queue log shows maximal state `(1,1,0)` and 0 invariant violations; the queue implementation hash matches its pinned report hash.

## Scope and limitations

All mathematical results are finite exact rational identities, rational inequalities, integer sums, and exact finite power-series arithmetic. Transcendental constants, analytic limits, continuum transfer, and all actual 4D SU(2) Wilson dynamics, mass gap, existence, and Clay targets remain OPEN and are not formalized or claimed here. The bounded queue is cooperative; host-wide prevention of unqueued builds is conditional on adoption of one canonical queue and was not proved here.

## Reproduction

```sh
python3 certbed.py      # 270 checks, 86 table corruption controls; writes certbed.log, bridge_table.json
python3 audit_lean.py   # clean-room compile + 71-declaration axiom audit + 4 kernel corruption compiles
```

Requires only Python 3 standard library and the pinned Lean 4.37.0-rc2 binary; all Lean invocations are single-file Init-only checks submitted through the bounded light queue.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
