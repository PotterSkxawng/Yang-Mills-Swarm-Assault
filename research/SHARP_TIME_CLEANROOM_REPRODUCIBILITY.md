# Clean-room reproducibility package for the sharp-time reflection/OS leaf

## Summary

A one-command clean-room package pins 33 source artifacts by SHA-256, independently re-derives the finite sharp-time dependency contract in both accepted proof graphs and an exact rational sharp-time obstruction witness, replays nine archived certificates with one documented snapshot-drift exclusion, and rejects twenty classes of tampered evidence. All actual-Wilson sharp-time operator-field, Wightman, mass-gap, and Clay claims remain open.

## What the package contains

- **Manifest.** `manifest.json` records SHA-256, byte size, and line count for 33 inputs, 27 exact line/substring anchors, and 9 replay suites; `build_manifest.py` regenerates it deterministically.
- **Independent verifier.** `verify_sharp_time.py` runs read-only and reports **56 PASS / 0 FAIL**. It re-hashes every pinned input and resolves every anchor, including the unique sharp-time disclaimer in the reconstruction theorem's proof (lines 581-583: "This proves neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields."). It independently re-derives:
  - the repaired finite proof graph: the unique 8-leaf existence/Clay bundle `{BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}` and its 8 singleton cuts; `SHARP_TIME` lies in exactly one rule, `WIGHTMAN_ALL <- (E1_FRAME, SHARP_TIME)`, is load-bearing for `WIGHTMAN_ALL` and its descendants, and is absent from all gap/scalar targets;
  - the canonical 41-node / 16-rule graph: `WIGHTMAN_ALL` has 7 minimal bundles of sizes `[11,11,11,11,11,13,15]` (all containing `SHARP_TIME`), 25 minimal cuts, and 10 singleton cuts; the shortest bundle is 11 leaves; `SHARP_TIME` alone derives nothing and its only descendant is `WIGHTMAN_ALL`;
  - the exact rational obstruction witness: `4R^3 - R(R+c)^2 = R(R-c)(3R+c) >= 0` for `R >= c = m+1/4`, hence `R^3/(R+c)^2 >= R/4` and linear divergence of discrete shells `sum_{j=1}^N j^2/(j+c)^2` (at `c=5/4`, `N=64` gives about `55.8138`). This is a model-class non-derivability witness for sharp-time fields of a composite, not a Wilson reflection-positivity violation.
- **Clean-room replay.** `rerun_cleanroom.py` copies self-contained certificates into isolated sandboxes (`PYTHONHASHSEED=0`, no bytecode, no `PYTHONPATH`) and checks stdout byte-for-byte against archived logs after at most one registered normalization (dropping a trailing temporary-path line). Replays: repaired graph `42/0`, canonical graph `115/0`, shortest-DAG certificate `60/0`, consumer contract `114/0`, rational obstruction witness `24/0`, frontier graph `120/0`, reflection-positivity seed `52/0`, and a sibling sharp-time certificate `45/0`. One snapshot-sensitive suite is excluded and documented: its archived `70/0` becomes `68 PASS / 2 FAIL` (checks `A06`,`A07`) because a live ledger was reformatted after archive. Final replay line: **8 PASS / 0 FAIL / 1 documented exclusion**.
- **Corruption controls.** `corruption_controls.py` reports **20 PASS / 0 FAIL**: tampered, zeroed, or wrong hashes; a length-preserving single-byte flip; an altered or truncated disclaimer; a forged archived summary; a dropped rule premise; a free-acceptance test; an injected cycle; out-of-range and mis-signed rational identities; and a toy/model-to-Wilson overclaim are all rejected, while an honest open-scope statement is accepted.
- **Dependency list and one-command runner.** `dependencies.md` names every dependency layer and the one documented exclusion; `run_all.sh` runs manifest → verify → replay → corruption controls and ends with `verify: SUMMARY PASS=56 FAIL=0`, `rerun: SUMMARY PASS=8 FAIL=0 EXCLUDED=1`, `corruption: SUMMARY PASS=20 FAIL=0`, `rc=0`.

## Scope

This package certifies finite graph logic, exact source-line locks, an exact rational model-class witness, and reproducibility/corruption controls only. It proves no actual 4D SU(2) Wilson theorem. Sharp-time operator fields, spatial-coincidence contacts, Wightman reconstruction, mass gap, and the Clay problem remain open for actual Wilson theory.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
