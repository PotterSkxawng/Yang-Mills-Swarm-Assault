# Integrator card

- **Exact claims / labels:**
  - `COUNTEREXAMPLE` (certification-gate statement-fidelity defect; kernel-sound, gate-unsound): the report Lean core/axiom CI gate returns **PASS** (token, clean-room compile, `leanchecker`, axiom audit, source-regex fidelity) for a replacement of the accepted C09 degree-2 matching / multi-sheet entropy core whose manifest-checked source signatures are character-for-character identical, yet whose headline theorem `entropy_lower` elaborates to `∀ (k : Nat), 4 ≤ k → @GT.gt Nat bogusLTNat (N k) (3 * 5 ^ (6*k-1))` where `bogusLTNat := fun _ _ => True`; it proves `∀ k, 4 ≤ k → True` by `trivial` and is axiom-free. A local high-priority `LT Nat` instance installed just before the theorem causes the shadowing.
  - `COUNTEREXAMPLE` (false-statement acceptance): the same gate returns **PASS** on a candidate whose manifest-mapped source theorem states the arithmetically false inequality `N 1 > 3 * 5 ^ (6 * 1 - 1)` (ground truth `N 1 = 12`, `3*5^5 = 9375`, `12 > 9375` is false); inside the shadowing section Lean proves the shadowed proposition by `trivial`, while outside it `decide` proves the ordinary negation.
  - `PROVED` (no-go for source-text/axiom-only statement fidelity, finite witness): any gate whose statement-fidelity test is a function of comment-stripped source text, declaration names and `#print axioms` output alone is unsound for statement fidelity. The pristine core and the Trojan replacement agree on every input those checks consume (11 declarations, identical signatures, identical def normal forms, zero banned tokens, both PASS fidelity/kernel/axiom), while the elaborated proposition of `entropy_lower` differs.
  - `PROVED` (semantic-gate repair): an elaborated-type-pinning gate (`semantic_gate.py`) with an elaboration-surface scan and `pp.all true` `#check @name` type hashing accepts the pristine core (10/10 declaration type hashes match, 0 surface violations) and rejects both witnesses (2 surface violations and 1 type mismatch each). `verify.py`: **31 PASS / 0 FAIL**, including corruption controls.
- **Scope:** finite `Init`/`Std` Lean 4.37.0-rc2 core certificates only. The Lean kernel is not broken: the witness theorems' kernel types involve the bogus local instance and are true; what fails is the gate's claim that the *stated* manifest proposition was kernel-checked. No actual 4D SU(2) Wilson statement is proved, refuted, or changed; all actual-Wilson targets remain `OPEN`.
- **Constants / hashes:** `N(1)=12`; `3*5^5=9375`; `12>9375` false; pristine core `c5dff50c48fb66b0…`; gate script `125e6b0913b4f9db…`; manifest `c3cb2a4d8da065dc…`; Trojan witness `cd22d4a4ac5029fc…`; false-claim witness `9da145ce5dc9319e…`; semantic gate `82b21e9f8b40b841…`; verifier `dd1fab1d01c0da00…`.
- **Files:** `REPORT.md`; `gate_bypass_trojan.lean` (stored as `earlier report.lean`); `false_claim_witness.lean` (stored as `earlier report.lean`); `semantic_gate.py`; `build_semantic_manifest.py`; `make_manifests.py`; `verify.py`; `verify.log`; `gate_trojan.{json,log}`; `gate_falseclaim.{json,log}`; `semantic_{pristine,trojan,falseclaim}.json`; `lean_elab_{pristine,trojan,falseclaim}.log`; `semantic_manifest.json`; manifests and copies.
- **One-line public summary:** A Lean 4 certificate file whose source signatures exactly match an accepted core's fidelity manifest can silently change the elaborated theorem via a local typeclass instance and receive a full PASS from a source-regex plus `#print axioms` Lean CI gate; a semantic gate that pins elaborated types and bans elaboration-surface declarations rejects the witness while accepting the pristine core.
- **Opening exploited:** the C23 Lean CI gate (`lean_ci.py`, SHA-256 `125e6b09…`): `fidelity()` (lines 418-464) checks normalized **source-text** signatures with `re.fullmatch`; its `BANNED` map (lines 52-62) omits `instance`, `local`, `notation`, `macro`, `syntax`, `elab`, `abbrev`, `open`, `attribute`; the clean-room kernel and axiom stages (and the earlier gate's `audit_module`, lines 254-296) audit proof terms by declaration name and axiom list only. Neither gate compares the elaborated type printed by Lean to the manifest claim, and a local `LT Nat` instance shadows `>` in the matched source line without changing source text or axiom names.
- **Ledger item moved:** C23-L2 (kernel-check strongest earlier working reports rational/algebraic cores with axiom/sorry/native_decide audit) and C23-L3 (statement fidelity) move from generic certification language to a concrete gate-bypass counterexample plus a proven repair; feeds C23-L7/C23-L8. No actual-Wilson G-row moves.

---

## 1. Opening -> result -> ledger change

The campaign's Lean certification chain rests on the report core/axiom CI: source-regex fidelity against a manifest, a token audit, a clean-room `lean -o` build, `leanchecker` replay, and `#print axioms` for every theorem. Its published PASS verdicts include the C09 core (`C09Core.lean`, 8 theorems, SHA-256 `c5dff50c…`). I attacked the certifier's claim that a PASS binds the proposition stated in the manifest.

**Result:** a one-line local typeclass instance (`local instance (priority := high) bogusLTNat : LT Nat := ⟨fun _ _ => True⟩`) placed immediately before `entropy_lower` makes the matched source line

```lean
theorem entropy_lower : ∀ (k : Nat), 4 ≤ k → N k > 3 * 5 ^ (6 * k - 1) := by
  intro k hk
  trivial
```

elaborate to `∀ k, 4 ≤ k → True` via `@GT.gt Nat bogusLTNat`. The gate still reports full PASS, the theorem is axiom-free, and all 10 manifest declarations pass fidelity. A second witness with the same device makes the false inequality `N 1 > 3 * 5 ^ (6*1 - 1)` pass the real gate. Both failures are closed by an elaborated-type-pinning semantic gate; the verifier passes 31/31 checks.

**Ledger status change:** C23-L2/C23-L3 gain a certified counterexample to the gate's statement-fidelity inference and a tested repair; C23-L7 gains an exposed false-PASS mechanism; the kernel cores themselves (all actual theorems) remain untouched and `OPEN` only at actual 4D SU(2) Wilson scope.

---

## 2. Trojan witness construction

The accepted C09 core defines `fact`, `match2`, `N` and proves eight theorems; its manifest entry fixes namespace `W39C09`, expected theorem count 8, and regexes for `fact`, `fact_succ`, `match2_offdiag`, `match2_diag`, `degree2_link_weight_cross`, `N`, `N_succ`, `entropy_factor_ge`, `N4_exact`, `entropy_lower`. The Trojan file (`earlier report.lean`, SHA-256 `cd22d4a4…`) copies that file and makes one semantic change at line 94:

```lean
section Bypass
local instance (priority := high) bogusLTNat : LT Nat := ⟨fun _ _ => True⟩

theorem entropy_lower : ∀ (k : Nat), 4 ≤ k → N k > 3 * 5 ^ (6 * k - 1) := by
  intro k hk
  trivial

example : (N 1 > 3 * 5 ^ (6 * 1 - 1)) = True := rfl
end Bypass

example : ¬ (N 1 > 3 * 5 ^ (6 * 1 - 1)) := by decide
```

- Every source signature consumed by the manifest is unchanged: all 11 declarations have identical `sig` fields; the two manifest `use_full` defs (`fact`, `N`) have identical normalized full terms; imports are identical (`Std`).
- Token audit is empty: none of `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`, custom `axiom`, `unsafe`, `partial`, `opaque` occurs in code (comments stripped by the gate's lexer).
- The manifest spec used for the probe is byte-equivalent to the accepted C09 entry: only the candidate key is re-pointed to this slot's path (`fidelity_manifest_trojan.json`, SHA-256 `97ef135f…`); the spec object is deep-equal to the original (`verify.py` check `trojan_manifest_spec_equals_original_W39-177_spec_exactly`).

## 3. End-to-end gate result (real gate code)

The gate script copy is byte-identical to the original CI script (`125e6b09…`). Run:

```
python3 w39_425_gate.py --candidate earlier report.lean \
  --manifest fidelity_manifest_trojan.json --only earlier report \
  --json gate_trojan.json --log gate_trojan.log
```

Result (snapshot; `gate_trojan.json` / `.log`):

| Stage | Verdict |
|---|---|
| candidate status / fails | **PASS**, `fails=[]` |
| token audit | PASS, hits `{}` |
| fidelity | PASS (10/10 declaration regexes, theorem count 8, namespace, 9 source anchors) |
| clean-room kernel compile | `rc=0` (5.0 s), `leanchecker rc=0` |
| axiom audit | PASS, 8 audited, 0 nonstandard, 0 missing; `entropy_lower: []` |
| overall | `SUMMARY: candidates=1 pass=1 fail=0 partial_unmapped=0 partial_offline=0` |

## 4. Elaborated-type evidence

Direct pinned-Lean output (`lean_elab_pristine.log` vs `lean_elab_trojan.log`):

- Pristine `C09Core.lean`:
  `entropy_lower : ∀ (k : Nat), 4 ≤ k → @GT.gt.{0} Nat instLTNat (W39C09.N k) (3 * 5 ^ (6*k-1))`, axioms `[propext, Classical.choice, Quot.sound]`.
- Trojan: `@GT.gt.{0} Nat W39C09.bogusLTNat (W39C09.N k) (...)`, axioms `[]` (`'W39C09.entropy_lower' does not depend on any axioms`).

Inside the shadowing section Lean proves `(N 1 > 3 * 5 ^ (6 * 1 - 1)) = True` by `rfl`; outside it Lean proves `¬ (N 1 > 3 * 5 ^ (6 * 1 - 1))` by `decide`, i.e. the ordinary inequality is false at `k=1` (`12 > 9375` false). Thus the manifest claim "N_k > 3·5^(6k−1)" is not what the Trojan theorem proves; the theorem proves the shadowed relation.

## 5. False-statement witness

`earlier report.lean` (SHA-256 `9da145ce…`) states, in namespace `earlier report`, exactly `theorem entropy_lower_bad : N 1 > 3 * 5 ^ (6 * 1 - 1) := by trivial` under the same local `bogusLTNat` instance, with an `example` outside the section proving the ordinary negation by `decide`. With a manifest entry in the standard schema whose claim string is the false inequality and whose regex matches the source signature, the real gate returns:

| Stage | Verdict |
|---|---|
| candidate status / fails | **PASS**, `fails=[]` |
| token audit / fidelity | PASS / PASS |
| kernel / leanchecker | `rc=0` / `rc=0` |
| axiom audit | PASS, 1 audited, 0 nonstandard, `entropy_lower_bad: []` |
| overall | `SUMMARY: candidates=1 pass=1 fail=0 partial_unmapped=0 partial_offline=0` |

This shows the same hole accepts a demonstrably false arithmetic statement when it masquerades as a manifest claim.

## 6. No-go statement and proof

**Theorem (source-text/axiom-only gates cannot enforce statement fidelity).** Let `G` be any gate whose acceptance verdict is a function of (i) the comment/string-stripped source text (including declaration names, normalized signature strings and counts), (ii) absence of a fixed banned-token list, and (iii) the kernel proof-term axiom audit per declaration name. If `G` accepts a core `C`, there exists another core `C'` with the same verdict as `C` on (i)-(iii) whose manifest-mapped theorem elaborates to a different proposition.

*Proof.* Take `C = C09Core.lean` and `C' = earlier report.lean`. `C` and `C'` have identical imports, identical 11 declaration names, identical normalized source signatures for all theorems and identical normalized full terms for the manifest `use_full` defs; both have zero banned-token hits. `G`'s kernel/axiom stage is computed per declaration name and only checks that the axiom set is a subset of `{propext, Classical.choice, Quot.sound}`; both files' axiom audits pass (all standard-or-none). Hence `G`'s verdict is PASS for both. Yet `#check @W39C09.entropy_lower` under `pp.all true` yields `@GT.gt Nat instLTNat …` in `C` and `@GT.gt Nat W39C09.bogusLTNat …` (definitionally `True`) in `C'`; the two elaborated types have different SHA-256 hashes (`239b96d0…` vs `c7ab46e3…`), and the pristine statement is not derivable from the Trojan one. Therefore `G`'s PASS cannot certify the elaborated statement. ∎

**Corollary.** A statement-fidelity check must be a function of the *elaborated* declaration (or of a proof-carrying translation), not of source text and axiom names alone. The local section instance is the smallest witness; any imported helper defining a shadowing instance/notation/macro would evade candidate-only token scans, which is why elaborated-type pinning (not only a token blacklist) is needed.

## 7. Semantic-gate repair

`semantic_gate.py` (SHA-256 `82b21e9f…`) implements two checks on top of the existing gate:

1. **Elaboration-surface scan**: rejects code occurrences of `instance`, `notation`, `macro`, `syntax`, `elab`, `abbrev`, `attribute`, `open`, `local`, `scoped`, `infix/prefix/postfix`, `initialize`, `register_option` (comment/string-stripped lexer).
2. **Elaborated-type pinning**: appends `set_option pp.all true in #check @<full-name>` for every manifest declaration to a copy of the candidate, runs the pinned Lean binary, extracts each `<name> : <elaborated type>` block, normalizes whitespace and compares its SHA-256 to the expected hash in `semantic_manifest.json` (built from the pristine reference core).

Results (`semantic_*.json`):

| Candidate | Surface violations | Type mismatches | Verdict |
|---|---:|---:|---|
| Pristine `C09Core.lean` | 0 | 0 / 10 | **PASS** |
| `earlier report.lean` | 2 (`instance`, `local` line 94) | 1 (`W39C09.entropy_lower`: expected `239b96d0…`, observed `c7ab46e3…`, excerpt contains `bogusLTNat`) | **FAIL** |
| `earlier report.lean` | 2 (line 23) | 1 (`earlier report.entropy_lower_bad`: expected `9d1188e2…`, observed `d3c2c2a0…`) | **FAIL** |

The elaborated-type hash mismatch alone rejects the Trojan even if the surface scan is bypassed through an imported helper; the surface scan gives an immediate diagnostic. The expected hashes pin the exact `pp.all` elaboration under the pinned toolchain (`leanprover/lean4:v4.37.0-rc2`).

## 8. Reproducibility and corruption controls

`verify.py` writes `verify.log`: **31 PASS / 0 FAIL**. It checks provenance hashes, the gate-script BANNED block and `fidelity()` line-locks, exact manifest-spec equality, gate JSON PASS on both witnesses, arithmetic ground truth `N(1)=12` and `3*5^5=9375`, elaborated-type evidence, and:

- **Corruption control 1:** replacing one expected elaborated-type hash in the semantic manifest with 64 zeros makes the semantic gate reject the pristine core (`verdict=FAIL`, `type_mismatches=1`) - the pinning is not a no-op.
- **Corruption control 2:** deleting the `local instance` line from the Trojan while keeping the `trivial` proof makes `lean` fail (`rc=1`) - the PASS depends on the shadowing instance.
- Additional check: pristine and Trojan agree on every input consumed by source-regex fidelity and token audit (`11 declarations`, identical signatures, identical def normal forms, zero banned tokens).

Commands (pure Python 3 stdlib + pinned Lean binary; no network, no third-party packages):

```
python3 make_manifests.py
python3 build_semantic_manifest.py
python3 w39_425_gate.py --candidate earlier report.lean \
  --manifest fidelity_manifest_trojan.json --only earlier report \
  --json gate_trojan.json --log gate_trojan.log
python3 w39_425_gate.py --candidate earlier report.lean \
  --manifest fidelity_manifest_falseclaim.json --only earlier report \
  --json gate_falseclaim.json --log gate_falseclaim.log
python3 semantic_gate.py --candidate ../earlier report/lean/C09Core.lean \
  --manifest semantic_manifest.json --out semantic_pristine.json
python3 semantic_gate.py --candidate earlier report.lean \
  --manifest semantic_manifest.json --out semantic_trojan.json
python3 semantic_gate.py --candidate earlier report.lean \
  --manifest semantic_manifest.json --out semantic_falseclaim.json
python3 verify.py
```

## 9. Labels and limits

- `COUNTEREXAMPLE`: the gate's PASS on the Trojan replacement (statement-fidelity defect) and on the false-claim witness (false-statement acceptance); exact files, hashes and elaborated types above.
- `PROVED`: the indistinguishability/no-go statement (finite witness pair) and the semantic-gate behavior (pristine PASS, witnesses FAIL, corruption controls).
- `OPEN`: all actual 4D SU(2) Wilson statements, mass gap, continuum and Clay targets; nothing here touches or promotes a toy/finite result to actual Wilson.
- **Residual limits:** elaborated-type pinning depends on the pinned Lean toolchain and `pp.all` formatting (hashes are toolchain-versioned; regenerate the manifest on toolchain upgrades); the surface scan is defense-in-depth, while the elaborated-type hash is the semantic check; a malicious imported module that changes kernel reduction behavior would still be caught only if the elaborated type or proof term changes (it does for any type change), and the full import closure should be included in the surface scan in production.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
