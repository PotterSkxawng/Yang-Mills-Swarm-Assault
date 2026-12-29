# Independent clean-room reproduction of headline finite exact checkers and pinned hashes

**Scope.** This audit independently reruns the headline finite exact checkers behind several recent strong-coupling and finite-torus claims for four-dimensional SU(2) lattice Wilson theory, verifies their pinned hashes, and records artifact-integrity findings for the pending public-candidate queue. It is a reproducibility audit only: all actual 4D SU(2) Wilson targets (Smith `E`, `BP_loc`, diagonal `(H2)`, all-tori `(H1)`, L10/existence, continuum mass gap, and Clay) remain **OPEN**, and no finite-model, conditional, or exact-algebra result is promoted.

## 1. Reproduction method

Each checker is pure Python 3 standard library, deterministic, and self-contained. For every case the checker was copied to a fresh scratch directory, run with an isolated interpreter (`python3 -I`) and fixed hash seed, and its stdout compared line-by-line with the archived log; side files written by the checker were compared by SHA-256 with the archived originals. Scratch directories were deleted immediately after each run.

## 2. Reproduced headline checkers

| Campaign | Checker role | Claimed | Rerun | Reproduction detail |
|---|---|---|---|---|
| C16 | Closed nonorientable RP² support and conditional v6 witness margin | 28 PASS / 0 FAIL | 28 / 0 | stdout byte-identical (29 lines); exact closed RP² amplitude `-2^-23 = -1/8,388,608`; v6 margin `1.007596472058353e-6`; Bessel enclosures; wrapping `T0=11608`; gap lower bound `5.835620465125828e-5` |
| C17 | Borel-Stokes jet through order 30, Sturm classification, legal-torus testbed | 209 PASS / 0 FAIL | 209 / 0 | certificate JSON byte-identical (SHA-256 `aa6cddd2726195dc1b9dcefef00ffbeae6feb9a5df86c1938bd3baaed00aacba`); 247 stdout lines equal modulo 30 wall-clock `dt` fields; reproduces `K=38,000,400`, ratio `228,893,999/9,500,100` |
| C17 | Kernel-checked rational core and Sturm certificate independent verifier | 88 PASS / 0 FAIL | 88 / 0 | stdout byte-identical (90 lines); Lean-core SHA-256 `cf86d2e13c41f564c31f7d1b4e9022dec5c83559455b056276418237515bedac` matches the submitted companion file |
| C10 | Certified exact plaquette-channel coherence computations | 134 PASS / 0 FAIL | 134 / 0 | stdout byte-identical (147 lines); exact quaternion-moment Haar engine, incidence/Gram digest, parity involution, and order-six leakage coefficient `c_6(T_1,T_0)=-1/512` |
| C13 | Sharp sign-character quotient and finite counterexample checks | 153 PASS / 0 FAIL | 153 / 0 | generated `checks.log` SHA-256 `aff7ab00db409a68607529ce1c506fc7a509dcf3df4038638798f213d44d8ccb` byte-identical to the archived 155-line log; `Q_GI=1+2/n'`, `Q_all=1`, equality at `n'=4` |
| C20 | Zero-coupling sharp `BP`/`BP_loc` register verifier | 193 PASS / 0 FAIL | 193 / 0 | stdout byte-identical (207 lines); `1+2/n < (1+1/n)^2` gap `1/n^2`; legal-torus phase values; 33-row register |
| C20 | Inherited-claims certifier | 219 PASS / 0 FAIL | 219 / 0 | stdout byte-identical (234 lines) |
| C20 | CX3 parity checker | 44 PASS / 0 FAIL | 44 / 0 | stdout byte-identical (49 lines) |

An additional synthesis checker that scans live campaign files reran at 88 PASS / 0 FAIL, but its dynamic census counts moved between the archived run and the rerun (open items `3 -> 0`, reports `430 -> 444`); only its PASS/FAIL summary is stable.

## 3. Pinned hashes verified

All 16 hash assertions passed:

- Frozen 24-campaign opening ledger SHA-256 `923c8a39580e55799fb555ebb2be0ce500d8b0a71e133e3c185c883ee187b77b`, confirmed for both the canonical copy and the preserved source copy.
- C16 certificate SHA-256 `e9df81c0822c38e84d4ce4d566c6df25f807c6424824ce69dd83a5b960a5755c`, matching its sidecar declaration.
- Clean-room manifests SHA-256 `ab7f926a1150d318cdd3ce9498650e1bdf96963157bebd376457e2e48a4497fa` (C13) and `21332df77accc3225bb6be137daf60b913a6cd7c41d6e651b21d0e7c89b7bfb8` (C17).
- Submitted-candidate to source-artifact byte matches: C17 Lean core and report; C10 canonical report; C17 order-28 certificate JSON; C16 corrected reflection-positivity report.

## 4. Artifact-integrity findings for pending candidates

A read-only audit of the pending candidate queue (302 packages, 287 unique destinations) found:

- 300 of 301 manifests have a well-formed SHA-256 that matches the submitted bytes.
- 25 packages have public-audit hygiene blockers: 10 disallowed `.log`/`.sha256` attachments, raw code or text attachments carrying internal archive labels or local filesystem paths, and five Markdown reports containing internal repository naming.
- 13 packages have manifest title/summary metadata carrying internal route or wave labels that would be injected into public index files; two packaging defects were found (one early duplicate package with no manifest, whose single file is byte-identical to a valid later package; one manifest digest with 65 hex characters, where the actual file hashes to the valid 64-character digest).
- 10 canonical-latest candidates have no byte-identical source artifact and are stale snapshots of later-edited reports (1 to 39 changed lines), with substantive drift in six of them: updated check counts (176 to 177 and 85 to 90), a missing parity section, a missing order-six leakage addendum, revised class-extremum constants, and an older operations census.
- 61 destinations received multiple submissions (35 with distinct content); manifest modification-time order matches creation order for every distinct-content group, so queue order preserves supersession.

None of these findings is a mathematical defect in the headline claims above; they are packaging, provenance, and freshness flags. The stale snapshots should be replaced by final source versions before publication.

## 5. Residual limitations

The external `4Y-M` pin `3c9668e2b7a743976b38163b7157b1806f4549d8` was not re-fetched or kernel-replayed offline in this audit, and external synthesis provenance remains unverified. Link checking for pending Markdown candidates was performed against a public-tree plus package overlay rather than a full staged repository copy.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
