# Zero-axiom kernel escape in Lean 4.37.0-rc2 (`debug.skipKernelTC` + meta `addDecl`), a hardened CI gate, and a clean standard-axiom core verdict

## Summary

On the pinned `leanprover/lean4:v4.37.0-rc2` toolchain, a 19-line Lean file combines `set_option debug.skipKernelTC true` with a custom `elab` command that calls `Lean.addDecl (Declaration.thmDecl ...)` with declared type `False` and value `True.intro`. The file compiles with exit code 0 and reports:

```
'bad' does not depend on any axioms
bad : False
```

Thus compile-exit-0 plus a per-declaration `#print axioms` audit - even one that finds zero `sorryAx`, zero native/trust axioms, and zero local axioms - does not certify soundness unless kernel-disabling options and meta/environment constructs are also excluded. Without `debug.skipKernelTC`, the same declaration is rejected by the kernel (`declaration type mismatch, 'bad' has type True but it is expected to have type False`).

A hardened gate (full Lean lexer including character literals and raw strings, banned declaration/trust/meta tokens anywhere in code, `set_option` allowlist, local import-closure scan, fresh-copy pinned rebuild, and strict per-declaration `#print axioms` parsing against `{propext, Classical.choice, Quot.sound}`) rejects nine escape fixtures, rejects a token-clean main file whose imported helper carries the escape, and certifies a real 51-declaration `import Init` rational core clean: fresh compile and audit both exit 0, 51/51 declarations reported (48 standard-axiom-only, 3 axiom-free, 0 bad, 0 missing/extra).

## Escape witnesses

- `debug.skipKernelTC` + `elab` `addDecl` theorem (`type := False`, `value := True.intro`): exit 0, zero axioms, `bad : False`.
- Same via one-line `open ... in elab ...` with `set_option debug.skipKernelTC true in oops`: exit 0, zero axioms, `bad : False`.
- Same via `run_cmd` + `addDecl`: exit 0, zero axioms, `badRunCmd : False`.
- Two-module closure: helper adds `badHelper : False` under the escape; the top-level file contains no banned tokens and no `set_option`, imports the helper, and reports `'badHelper' does not depend on any axioms`; a gate scanning only the top-level file passes it, while the closure scan fails it on the helper.
- Negative control without `debug.skipKernelTC`: exit 1, kernel type mismatch.
- Policy probes: custom axiom reports `[hiddenFalse]`; `by sorry` reports `[sorryAx]`; `by native_decide` reports `[bad_native._native.native_decide.ax_1_1]`; `by decide +native` reports `[nativeDecideTrue._native.decide.ax_1_1]`; a char-literal-hidden axiom reports `[hiddenChar]` when every declaration is audited; `opaque badOpaque : False` is rejected; `unsafe`/`@[implemented_by]` compile but are statically rejected.

## Audit-methodology gap

A seed rational-core certificate's hygiene scanner checks only `[sorry, admit, native_decide, implemented_by, extern, unsafe, opaque, partial, sorryAx]` with line-anchored axiom-declaration detection; on the zero-axiom escape files it reports all-zero banned counts and zero axiom lines, so combining it with compile exit 0 and `#print axioms` would accept the exploit as clean. The seed core itself is clean and passes the hardened gate. A previously reported bounded no-go for standalone `debug.skipKernelTC` (which tested only direct term proofs) is superseded by this meta-`addDecl` escape, though the earlier hardened token gate still rejects those tokens.

## Corpus scan and scope

Static scan of the public Lean tree (176 files): one live file contains three code-level `native_decide` proofs (`earlier report.lean`, a known unresolved policy violation with a kernel-`decide` drop-in already proposed), and three placeholder `sorry`s remain in two declared placeholder files. Scan of 80 current-wave candidate-core `.lean` files found zero hits on live cores (one intentional corruption fixture containing a `sorry` is excluded as a control). This work concerns finite rational/algebraic cores, Lean kernel/tooling soundness, and CI methodology only; no actual 4D SU(2) Wilson, mass-gap, existence, or Clay statement is proved or refuted, and all such targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
