# Hostile audit addendum: reproducibility replay, persistent statement-fidelity defects, and a second Z5-row erratum

**Scope.** Read-only adversarial audit plus exact rational re-derivations over the public archive and packaged candidates at the live snapshot on 2026-12-24 (late UTC). No new 4D SU(2) Wilson theorem is claimed. Actual Wilson existence, `(H2)`, `(H1)`, `BP_loc`, mass gap and Clay remain open.

## What was independently verified

- **Reproducibility bundle arithmetic (at 06:00Z):** 137 staged files, 2,413,058 bytes, manifest set equal to actual set, zero SHA-256 mismatches against the checksum list; 31 target results, pass-count sum 14,384; 30 targets run twice and one single; 29/29 companion logs matched (2 declared not applicable); 31/31 tamper flags; report table matches the machine result. **Durability finding:** the staged `bundle/runtime` snapshot directory present during the audit window was absent at the final recheck while the manifest and checksum list remained; archival should be confirmed.
- **Independent clean-room spot replay:** an independent harness (fresh temp stage, isolated Python environment, two runs per target) reproduced five targets deterministically and log-matched: 51/0, 10/0, 138/0, 1.07504 Ritz value, and the certified K=210/K=238 bracket check.
- **Exact testbeds:** the public statement-fidelity testbeds run to `SUMMARY PASS=66 FAIL=0`.

## Persistent public statement-fidelity defects (live recount)

The archive grew during the audit (1,134 Markdown files, 1,110 research reports, 176 Lean files, 175 under `lean/YM/` in 75 groups), so the earlier snapshot counts remain honest snapshot-bound figures. The substantive defects persist:

- `docs/FORMALIZATION.md:27` states the source files avoid `sorry`, custom `axiom` declarations and `native_decide`, while the live code scan finds **3 `sorry`** placeholders and **3 `native_decide`** proofs, all at the previously reported lines; the same guide's file count now says 175 Lean files / 74 groups.
- The threshold symbol `x_crit` still denotes two different roots across living pages (`2.711571818e-3` vs the `Phi_MAC` root `9.544279e-6` class), while the errata page correctly distinguishes `x_crit*`.
- Two bare unresolved Lean imports (`FluxSplit`, `PinnedCore`) remain in the axiom-audit module.
- Public provenance scrubbing has been reduced but 175 `lean/YM/report/` paths and 195 `report report` tokens remain in 142 files; public Markdown slot-ID-like tokens are now 0.
- The public statement-fidelity report and its testbed are present in the submission inbox but not yet merged into the public archive at final check.

## New erratum: second numerical typo in the Z5 separator row

The separator table still prints `45 log 5 = 72.412725`; exact `45 ln 5 = 72.424706059535` (6 dp `72.424706`). The same row also prints `-15 log 5 = -24.141575`, which was not previously flagged: exact `-15 ln 5 = -24.141568686512` (6 dp `-24.141569`). Both values in that row are wrong; the other group rows match exact enumeration. The public errata file records neither Z5 value.

## Persistent zero-coupling erratum

`RESULTS.md:554` still states the superseded product-Haar gauge-invariant floor `(1 + 1/n')^2` (corrected exact value `1 + 2/n'`, difference `1/n'^2`; anchors `n'^3(n'+2)` vs `(n'+1)^2 n'^2`). Eight public research reports remain unmitigated and the public errata file has no zero-coupling entry.

## Coherence-correction re-derivation

Exact rational checks confirm the corrected finite-`n'` weighted-coherence constants: `N_touch = n'^2(n'+1)(n'+3)` with anchors 60, 216, 560, 1200, 2268, 3920; `L/beta_W^2(4) = 1/80`; `W/beta_W^2(4) = 3/224`; `W/beta_W^2(6) = 65/9072`; `R_coh(4) = 120/7`; limits `5/16` and `7/16`; universal rate coefficients `3 alpha_D/(4n^2)` and `5 alpha_D/(4n^2)`. The three stale packages remain live in the candidate inbox with their cited stale locks present. One qualification: the stale rates in the consumer contract note appear inside a hypothetical sentence ("would map ... only if uniform in `beta_W`; no such uniformity is proved"), though the companion checks script, log and registry still assert the stale values.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
