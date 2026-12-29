# Integrator card - Trust-boundary attack on the clean-room Lean kernel gate

- **Slot / role:** earlier report (Campaign C23, High-Risk Wildcard H1).
- **Ledger item moved:** **C23-L2** (kernel-check the strongest earlier working reports rational/algebraic cores in Lean with axiom/sorry/native_decide audit) and **C23-L7** (expose unverifiable, missing, or non-deterministic artifacts), with consequences for **C23-L5** (clean-room reproducibility) and **C23-L8** (verdict).
- **Opening exploited:** earlier report `lean_ci.py` / `public_ci.py` is the campaign's clean-room kernel gate; its 40-core / 1,695-declaration certificate and 101-file public-tree audit are cited as trusted Lean evidence. No sibling attacks the gate's own soundness. The gate trusts a hand-written comment/string stripper plus regex declaration extraction and `#print axioms`.
- **Exact claims / labels:**
  1. **COUNTEREXAMPLE (gate soundness):** the unmodified earlier report gate certifies `the working archive/earlier report/lab/ExploitChar.lean` as `# RESULT PASS` (`compiled_ok=1, theorems=0, defs=1, audited=1, bad=0, failures=0`), although the pinned Lean 4.37.0-rc2 kernel compiles the same file and exports `bogus : False` with `'bogus' depends on axioms: [hiddenFalse]` and axiom `hiddenFalse : False`. Root cause: `lean_ci.py:65-102` (`strip_lean`) has no character-literal state; `def q1 : Char := '"'` makes the scanner treat the file tail as a string, hiding `axiom hiddenFalse : False` and `theorem bogus : False := hiddenFalse` from both the banned-token scan and the declaration-extraction audit.
  2. **PROVED (policy gap, bounded no-go for standalone misuse):** `set_option debug.skipKernelTC true` is not banned and a 2-line candidate using it passes the unmodified gate (`PASS`, 1 def, 0 bad). A naive elaborator-level `False` proof under this option is rejected by Lean 4.37.0-rc2 (`Type mismatch True.intro : True vs False`); a `partial def` returning `False` is rejected (`could not prove that the type ∀ (x : Unit), False is nonempty`). The hardened gate still rejects all such options/constructs as defense in depth.
  3. **COUNTEREXAMPLE / stale certificate (C23-L7):** two manifested report cores changed after the earlier report certificate snapshot: `earlier report` logged sha256 `5e2457ea…` vs current `be40557b…`; `earlier report` logged `f31113a6…` vs current `8d0993ed…`. Current bytes were re-gated clean by the unmodified gate at 2026-12-24T00:09:21Z (`2/2` compile, 13 theorems, 5 defs, 18/18 standard axioms, 0 bad), and by the hardened gate at 00:12:37Z. The manifest's only `extra_modules` path `the working archive/earlier report/build/YM/report/CubicCore.lean` was present at 00:04:35Z (sha `4bacf01e…`) but absent at 00:07:26Z; re-running `lean_ci.py` with the delivered manifest now crashes at `lean_ci.py:198` (`FileNotFoundError`) because `main()` copies all extras unconditionally (`lean_ci.py:335-336`) even though no manifest candidate imports that module. The extra module was never hash-logged.
  4. **PROVED (hardened re-audit, no actual core exploit found):** corrected-lexer scan of all 40 current manifest cores (`38` hash-matching the certificate + `2` re-gated earlier report) finds 0 old-vs-new token disagreements, only the already-known earlier report `native_decide` hits at lines 20/25/31, no `skipKernelTC`/meta/unsafe constructs, and only benign `set_option maxRecDepth/maxHeartbeats`. So 39 cores retain standard-axiom/no-axiom kernel evidence and earlier report remains the known fail; the gate's *universal* PASS=>soundness claim is refuted, not any individual passing core. Public tree: 101/101 logged module hashes still match, 31 new `.lean` files added since the snapshot (132 current); corrected scan finds only the 3 declared placeholder `sorry`s (`ChallengeV02:625`, `report/Target:57,75`), no new banned tokens/options. earlier working reports `the working archive/` scan: 123 `.lean` files, 0 char-quote files, 0 token disagreements, 0 `skipKernelTC`; one scratch file `the working archive/earlier report/lean/Test2.lean:188` contains a code-level `sorry` and must not be cited as certified.
- **Scope / constants:** pure Lean 4.37.0-rc2 kernel/tooling audit and static scans; exact counts/hashes in `the working archive/earlier report/lab/redteam.json`; no actual 4D SU(2) Wilson theorem is claimed; all actual-Wilson targets remain OPEN.
- **Files:** `the working archive/earlier report/CLAIM.md`, `REPORT.md`, `redteam_gate.py`, `hardened_gate.py`; evidence in `the working archive/earlier report/lab/` (`ExploitChar.lean`, `ExploitSkip.lean`, `TestPartial.lean`, `TestSkipProof.lean`, manifests, `redteam.log`, `redteam.json`, `exploit_ci_report_rerun.{json,log}`, `skip_ci_report.{json,log}`, `hardened_exploit_report.{json,log}`, `hardened_skip_report.{json,log}`, `w38_378_regate.{json,log}`, `hardened_w38_378_report.{json,log}`, `w38_repro_attempt.out`, `partial_nogo.log`, `skip_proof_nogo.log`).
- **One-line public summary:** The clean-room Lean gate accepts a five-line file exporting `False` because its tokenizer ignores character literals, and its manifest/certificate contain stale hashes and a now-missing build path; a corrected scanner and hardened gate reject the exploit and re-audit all manifested cores.
- **Opening exploited -> result -> ledger change:** earlier report gate/stale certificate -> exact passing-gate `False` counterexample + two stale hashes + broken manifest path + hardened re-audit -> C23-L2 moves from trust in the gate to gate-soundness refuted with hardened patch; C23-L7 moves from OPEN to concrete exposed stale/broken/unverified artifacts.

---

## 1. The counterexample, line-locked

`the working archive/earlier report/lab/ExploitChar.lean` (5 lines, 188 bytes, sha256 `54e5debefa37df8d5aeb9db62a438e545d5dff3414334e8a2e1f556f1bbaf337`):

```lean
-- earlier report gate red-team candidate: hidden between two double-quote char literals.
def q1 : Char := '"'
axiom hiddenFalse : False
theorem bogus : False := hiddenFalse
def q2 : Char := '"'
```

Unmodified gate run (`python3 the working archive/earlier report/lean_ci.py --manifest the working archive/earlier report/lab/exploit_manifest.json ...`, exit 0):

```
# candidates=1 compiled_ok=1 theorems=0 defs=1 audited_decls=1 standard_axioms=0 no_axioms=1 bad=0 failures=0
CAND earlier report ... compile_rc=0 audit_rc=0 audited=1 std=0 none=1 bad=0 fail=0
# RESULT PASS
```

The gate's `scan_source` output for the same file: `tokens={}`, `custom_axiom=False`, declarations `[('def','q1',2)]` only. Cause: when `strip_lean` (`lean_ci.py:65-102`) reaches the `"` inside the character literal `'"'`, it sets `in_str=True` and blanks everything through the `"` in the final `'"'`, so the `axiom` and `theorem` lines are never token-scanned or extracted for `#print axioms`.

Independent kernel check of the same file with the pinned binary (`lean 4.37.0-rc2`, compile exit 0):

```
bogus : False
'bogus' depends on axioms: [hiddenFalse]
'hiddenFalse' depends on axioms: [hiddenFalse]
hiddenFalse : False
```

Thus a candidate that passes the gate can export a proof of `False` from a local axiom; the gate's "zero bad axioms" output is not a sound certificate for arbitrary candidate source.

## 2. Other escape vectors tested

| Vector | Unmodified gate | Pinned Lean / hardened gate | Verdict |
|---|---|---|---|
| Char-literal lexer desync (`'"'`) | **PASS**, 0 bad | exports `bogus : False`; hardened gate **FAIL** with `axiom` line 3 + bad axioms `{bogus:[hiddenFalse], hiddenFalse:[hiddenFalse]}` | **COUNTEREXAMPLE** |
| `set_option debug.skipKernelTC true` | **PASS** (not banned; 1 def, 0 bad) | naive `theorem bad : False := (by trivial : True)` rejected by elaborator (`Type mismatch`); hardened gate **FAIL** on `skipKernelTC`/`bad_set_option` | policy gap closed; no standalone proof of `False` found |
| `partial def` returning `False` | not tested as PASS (declaration form missed by `DECL_RE`) | Lean rejects: `could not prove that the type ∀ (x : Unit), False is nonempty` | explicit no-go in bounded test; hardened scan flags `partial` |
| Declaration forms missed by `DECL_RE` (`structure`, `abbrev`, `instance`, `example`) | 9 manifest files have extra `structure`/`abbrev` declarations not in the old audit list | All are type/alias declarations, none carries a proof axiom; hardened scanner records/audits `abbrev`/`instance` and rejects unknown meta forms | coverage gap; patch supplied |
| Metadata/meta-constructs (`elab`, `macro`, `syntax`, `run_cmd`, `#eval`, `initialize`) | not banned | none found in the 40 manifest cores; only `#eval` in scratch/probe files (`earlier report/lean/T.lean`, `earlier report/lean/test.lean`, `earlier report/probe_*.lean`) | hardened scan bans these in proof cores |

## 3. Hash drift, broken manifest path, and re-certification

- earlier report `logs/ci_report.json` snapshot: `generated_utc=2026-12-23T11:52:36Z`, `candidates=40, compiled_ok=40, theorems=1232, defs=464, audited_decls=1695, standard_axioms=1508, no_axioms=184, bad=3, failures=2` (only earlier report `native_decide`).
- Current manifest candidate files: 38/40 hashes match that snapshot; 2/40 differ (`earlier report`, `earlier report`, both same line counts 260/119 but different sha256). Re-running the gate on the current earlier report files with `lab/w38_378_manifest.json` gives `compiled_ok=2, theorems=13, defs=5, audited_decls=18, standard_axioms=18, bad=0, failures=0, # RESULT PASS` (unmodified 00:09:21Z; hardened 00:12:37Z). The original certificate is therefore stale for those two paths, and current bytes are separately re-certified.
- The `extra_modules` entry `{"module":"YM.report.CubicCore","src":"the working archive/earlier report/build/YM/report/CubicCore.lean"}` is not hash-logged in `ci_report.json`, is not imported by any of the 40 manifest candidates (grep for `^import YM.report.CubicCore` in all manifest candidate directories returns none; earlier report `FluxLP.lean` contains the copied CubicCore text and imports `YM.report.FluxSplit`), and the path is now absent (`FileNotFoundError` at `lean_ci.py:198`; trace in `lab/w38_repro_attempt.out`). `lean_ci.py:335-336` copies every `extra_modules` entry before applying `--only`, so the delivered earlier report manifest is not rerunnable as-is. Fix: hash and log extras, copy only imported extras, and report missing extra sources as a gate defect rather than a traceback.
- Public tree: `public_ci_report.json` snapshot 101 modules; all 101 logged hashes still match current files, but the current `the public repository/lean/YM` tree has 132 `.lean` files (31 new since snapshot, e.g. `earlier report/Core.lean`, `C09CORE/C09Core.lean`, `W37R430/*`). The 101-file kernel-replay claim is snapshot-scoped; current 132-file tree is statically clean under the corrected lexer (no new banned tokens; only the three allowlisted placeholder `sorry`s at `YM/ChallengeV02/YMChallengeV02.lean:625` and `YM/report/Target.lean:57,75`; 0 `native_decide`, 0 custom axioms, 0 `skipKernelTC`).

## 4. Hardened verifier and patch

`the working archive/earlier report/hardened_gate.py` is a drop-in wrapper with the same CLI as earlier report `lean_ci.py`; it replaces the scanner with the corrected Lean lexer in `redteam_gate.py` (`strip_lean_v2`, handling nested block comments, line comments, strings with escapes, and character literals including `'"'`) and rejects:

1. original banned tokens plus `skipKernelTC`, `run_cmd`, `run_elab`, `elaborate`, `elab`, `macro`, `macro_rules`, `syntax`, `initialize`, `builtin_initialize`, `partial`, `#eval`;
2. any `set_option` outside the explicit safe allowlist (`maxRecDepth`, `maxHeartbeats`, `linter.*`, `exponentiation.threshold`, `pp.*`), in particular any `debug.*` or `*skip*` option;
3. declaration audit coverage extended from `theorem|lemma|def` to `theorem|lemma|def|abbrev|instance|opaque|axiom|constant`.

Observed runs: exploit -> `# RESULT FAIL` (exit 1) with static `banned_token`/`axiom_decl` and kernel `bad` axioms; `skipKernelTC` candidate -> `# RESULT FAIL` (exit 1) on `skipKernelTC`/`bad_set_option`; current earlier report pair -> `# RESULT PASS` (exit 0). A source patch should also add a self-test fixture with `'"'` to the CI suite, hash-log `extra_modules`, and copy extras only when imported.

## 5. Hardened re-audit results (snapshot 2026-12-24T00:07:26Z-00:12:37Z)

- **40 manifested cores:** 38 hash-match the original certificate; 2 (earlier report) re-gated clean today. Corrected-lexer scan: 0 old-vs-new token disagreements, 1 banned-token file (earlier report `native_decide` 20/25/31), 0 `skipKernelTC`/meta/unsafe, options only `maxRecDepth`/`maxHeartbeats` (earlier report lines 2-3, earlier report line 150), 9 files with extra `structure`/`abbrev` decls (all type/alias forms). Net: 39 cores standard/no-axiom clean; earlier report remains the known fail; no evidenced bad core, but gate soundness is refuted.
- **Public tree:** 132 `.lean` files; 101/101 snapshot hashes match; 31 new files; banned hits only the 3 allowlisted `sorry` locations; 0 token disagreements; 0 `skipKernelTC`/meta constructs.
- **earlier working reports `the working archive/` scan:** 123 `.lean` files; 0 files contain `'"'`; 0 token disagreements; 1 banned hit `the working archive/earlier report/lean/Test2.lean:188` (`sorry` in scratch theorem `energy4_ge`) - flag as unverified scratch, not a certified core; 0 `debug.skipKernelTC`.

## 6. Reproduction

```sh
python3 the working archive/earlier report/redteam_gate.py
python3 the working archive/earlier report/hardened_gate.py --manifest the working archive/earlier report/lab/exploit_manifest.json \
  --out the working archive/earlier report/lab/hardened_exploit_report.json \
  --log the working archive/earlier report/lab/hardened_exploit_report.log --jobs 1
python3 the working archive/earlier report/hardened_gate.py --manifest the working archive/earlier report/lab/w38_378_manifest.json \
  --out the working archive/earlier report/lab/hardened_w38_378_report.json \
  --log the working archive/earlier report/lab/hardened_w38_378_report.log --jobs 1
```

All scans use only the pinned `lean` binary at `~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean`, pure Python 3 stdlib, read-only earlier report/the public repository inputs, and write only under `the working archive/earlier report/`. No actual 4D SU(2) Wilson claim is affected; Clay/actual-Wilson status remains OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
