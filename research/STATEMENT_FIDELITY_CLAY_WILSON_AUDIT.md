# Statement-fidelity audit of public Lean and claims against Clay / actual 4D Wilson

## Integrator card

| Field | Value |
| --- | --- |
| Exact claims / labels | **C1 Free-scalar realization counterexample** to `ChallengeV02.YangMillsTarget` statement fidelity: `COUNTEREXAMPLE` (standard mathematical model; not a 4D Wilson proof; no kernel replay). **C2 `Theorem_10_18_statement` false as stated** (`DeltaPerp` unbounded-`sSup` branch): `COUNTEREXAMPLE`. **C3 `report.ExistsTheoremAData` vacuous**: `COUNTEREXAMPLE` (statement-fidelity vacuity, not unsoundness). **C4 Public-doc/Lean policy contradictions**: `PROVED` line-locked audit errata. **C5 No-entailment ceiling**: `PROVED` (source-audit ceiling): zero kernel-checked public Lean declarations entail the Clay target or an actual 4D SU(2) Wilson mass-gap theorem. All actual 4D SU(2) Wilson and Clay targets remain **OPEN**. |
| Scope | Statement-fidelity audit of the live public `lean/` tree and public claim files, snapshot **2026-12-24T04:14:31Z** (`snapshot_manifest.json`): 164 Lean files under `lean/YM/` in 68 module groups plus 1 root Lean file (`lean/earlier report.lean`), 4,297 declarations (3,127 theorems/lemmas, 1,022 defs, 75 structures, 2 classes, 0 `axiom` declarations). The tree changed during the audit; every citation below is line-locked to the recorded SHA-256 in `snapshot_manifest.json`. |
| Constants | Exact counts: `sorry` code occurrences = 3 (`ChallengeV02/YMChallengeV02.lean:625`, `report/Target.lean:57,75`); `native_decide` = 3 (`lean/earlier report.lean:20,25,31`); `admit`/custom `axiom`/`unsafe`/`opaque`/`implemented_by`/`extern` = 0; module-map omissions = 36 of 68 groups; connected four-point of `:phi^2:` = 48 C^4 (combinatorial count 48 of 105 Wick pairings, with 45 self-loop and 12 disconnected pairings removed). |
| Files | `REPORT.md`; `witness_check.py` -> `witness_check.log` (58 PASS / 0 FAIL), `witness_check.json`; `audit.py` -> `audit.log`, `audit_census.json`; `snapshot_manifest.json`; `docs_check.log` (offline doc link check PASS, 918 Markdown files, 11,520 links). |
| One-line public summary | The public Lean tree proves zero Clay/actual-Wilson theorems; its draft Clay predicate is satisfied by a free massive scalar QFT with collapsed gauge-content labels, its Smith Theorem 10.18 target is false as stated, its report existence bridge is vacuous, and public docs overstate source hygiene and module coverage. |
| Opening exploited | Statement-fidelity errata F1-F8 and H-1/H-2/M-1/M-3/L-2 from prior audits, plus the live `ChallengeV02`, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report, an earlier working report interfaces and current public docs. |
| Ledger item moved | C23-L3 statement-fidelity audit: moves the lane from "prior defects persist" to an explicit free-scalar countermodel of `YangMillsTarget`, a line-locked false-statement counterexample, and a measured no-entailment ceiling with source manifest. |

---

## 1. Verdict at a glance

| # | Result | Label | Scope |
|---:|---|---|---|
| 1 | `ChallengeV02.YangMillsTarget` is inhabited by the standard 4D free massive scalar Wightman field together with the normal-ordered composite `:phi^2:` and a scalar multiplication label; `YMFieldContent.realize` collapses all gauge polynomials onto three labels. Thus the draft target is satisfied by a non-Yang-Mills free theory for every compact simple gauge Lie algebra. | `COUNTEREXAMPLE` (statement fidelity; mathematical construction, conditional only on standard free-field QFT, not kernel-replayed) | Draft formal target vs Jaffe-Witten/Clay; **not** an actual-Wilson result |
| 2 | `YM.report.Theorem_10_18_statement` is false as stated: on `E = R` with `S.U t = id`, `omega = 1`, `SpectralGapAt S m` holds for every `m > 0` while `DeltaPerp S = sSup (0, infinity) = 0`; hence `(d)` is true and `(e)` is false for `m = 1`. | `COUNTEREXAMPLE` | Abstract Smith Theorem 10.18 interface |
| 3 | `YM.report.ExistsTheoremAData` is trivially satisfiable by a one-dimensional vacuum datum (`H = C`, identity semigroup, `Omega = 1`, `Test = C`, `psi = id`, `twoPt = conj f * g`, `vac = f`, `B = 0`), so it is not the open analytic bridge from finite-torus `BP(n_k, varpi)` data. | `COUNTEREXAMPLE` (vacuity; prior finding re-verified in current source) | Abstract Theorem A interface |
| 4 | Public documentation contradicts the shipped Lean tree: docs claim source files avoid `sorry`/`native_decide` and all proved declarations use only standard axioms, while the tree has 3 code `sorry`s and a root `earlier report.lean` with 3 `native_decide` proofs; the 164-file count excludes that root file; the module map omits 36 of 68 groups. | `PROVED` static audit / errata | Public Lean tree and docs |
| 5 | **No-entailment ceiling:** no kernel-checked declaration in the public Lean tree entails the Clay target or an actual 4D SU(2) Wilson mass gap. The only declaration with a Clay-scope conclusion (`yangMillsExistenceAndMassGap`) has proof `sorry`; every other mass-gap/limit declaration is conditional on abstract interfaces, some with trivial models. | `PROVED` source-audit ceiling | Public Lean tree snapshot |

All actual 4D SU(2) Wilson targets, the Clay problem, and all analytic inputs remain `OPEN`.

---

## 2. Method (`witness_check.py`, `audit.py`; pure Python 3 stdlib)

This is an adversarial **realizability / statement-fidelity** audit, distinct from exact constant replay and from kernel replay of rational cores:

1. **Census extraction** over every `.lean` file in the public tree (comment/string-aware lexer for nested `/- ... -/`, line comments, strings and chars), collecting all bounded tokens (`sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `opaque`, `implemented_by`, `extern`) and all top-level declarations.
2. **Target extraction**: every declaration whose name or type mentions Clay/actual-Wilson/continuum/limit predicates (`YangMillsTarget`, `HasMassGap`, `WightmanTheory`, `CompactSimpleGroup`, `IsWilsonMeasure`, `HasSpectralGapAndSimpleZero`, `HasLimitBridge`, `ExistsTheoremAData`, `Theorem_10_18_statement`, `Def44LimitData`, etc.).
3. **Line locks and SHA-256 snapshot** for every cited source line; `witness_check.py` checks all locks against `snapshot_manifest.json`-era files.
4. **Explicit trivial-realization witnesses** for target interfaces: free massive scalar QFT (headline counterexample), `E = R` semigroup (`Theorem_10_18_statement`), and one-dimensional vacuum datum (`ExistsTheoremAData`).
5. **Combinatorial exact check** of the free `:phi^2:` four-point: enumerate all 105 pairings of eight legs grouped as four normal-ordered two-leg vertices; remove 45 self-loop pairings and 12 disconnected `2+2` pairings; 48 connected pairings remain, forming 3 four-cycles each of multiplicity 16. For `f1 = f2 = f3 = f4 = f` with `C = W(f,f) != 0`, the subtracted `connected4` reads `48 C^4 != 0`.
6. **No-entailment ceiling** from the census: classify every declaration with a Clay/mass-gap/limit target by conclusion and hypothesis structure.

---

## 3. Headline finding C1: free massive scalar realizes `ChallengeV02.YangMillsTarget`

**Source locks (`lean/YM/ChallengeV02/YMChallengeV02.lean`, SHA-256 `5d3c63fe...`).**
`YangMillsTarget` is defined at lines 531-535 as: for every real Lie algebra `g` satisfying `CompactSimpleGaugeAlgebra g`, there exists `Y : YangMillsTheory g` with `HasMassGap Y.wightman`, `IsNontrivial Y.wightman`, and `Nonempty (StressTensorData g Y.wightman)`. The components are:
- `WightmanTheory` (lines 373-398): separable complex Hilbert space, strongly continuous unitary Poincare rep, self-adjoint `H,P_i` with derivative convention `U(time t)=exp(-i t H)`, unique Poincare-invariant unit vacuum, `spectrum_nonneg` for `H`, operator-valued tempered fields on a dense invariant domain with covariance, Hermiticity on real labels, spacelike locality and cyclicity.
- `HasMassGap` (lines 400-410): spectral gap `Delta > 0` plus `BddAbove` for finite mass.
- `IsNontrivial` (lines 458-462): a centered real label `l` with nonzero `connected4`.
- `YMFieldContent` (lines 501-509): `realize : (d) -> GaugeInvariantLocalPolynomial g d -> Label` with `realize_real`, `dimension_le`, and surjectivity `labels_generated`; **no injectivity, no gauge-dynamics or short-distance constraint**.
- `StressTensorData` (lines 521-526): symmetric Hermitian rank-2 label family with `WardIdentity` (lines 479-484) and `StressTensorNontrivial` (lines 487-492).
- `OSAxioms`/`EuclideanData` (lines 593-618) are **never consumed** by `YangMillsTarget` (checked by `witness_check.py`).

**Construction (4D free massive scalar, mass `m > 0`).** Let `(H, U, Omega, phi)` be the standard free massive scalar Wightman field on `R^4` in the convention `U(g) Phi(f) U(g)^{-1} = Phi(pull g f)`:
- Hilbert space: symmetric Fock space over one-particle `L^2(R^3)`; `U` the second quantized Poincare representation; `Omega` the Fock vacuum; `H` with spectrum `{0} union [m, infinity)`; `P_i` the momentum operators; standard dense invariant domain; all Wightman axioms hold.
- Labels: `Label = { phi, phiSq, S }`, all declared real. `op phi f` is the free scalar smeared with `f`; `op phiSq f` is the normal-ordered `:phi^2:(f)`; `op S f := (integral f) * id_H`.
- Check `FieldSystem`: linearity, domain stability, temperedness, Hermiticity on real tests, and spacelike locality hold for free `phi`, Wick square `:phi^2:`, and scalar `S` (`S` commutes with everything, and `integral(partial_nu f)=0`).
- Check `WightmanTheory`: `omega_norm`, `omega_vacuum`, unique invariant vacuum, `spectrum_nonneg`, cyclic vacuum (generated by the `phi` label's field algebra), covariance (the scalar multiplication label `S` is invariant because Poincare pullbacks preserve the integral), strong continuity and generator derivative fields all hold.
- `HasMassGap`: `realSpectrum H = {0} union [m, infinity)`; `Delta = m > 0`; gaps set is `(0, m]`, bounded above. Satisfied.
- `IsNontrivial`: take `l = phiSq`. Its one-point function vanishes by normal ordering. With `f1=f2=f3=f4=f` a real Schwartz test function and `C = integral f(x) f(y) W(x-y) dx dy != 0`, the Wick combinatorics above gives `connected4 phiSq f f f f = 48 C^4 != 0`. Satisfied.
- `StressTensorData`: take `stressTensor mu nu := S` for every `mu,nu`. Symmetry is `rfl`; `realLabel S` holds; `WardIdentity` is `sum_nu op S (partialDeriv nu f) v = (sum_nu integral partialDeriv nu f) * v = 0`; `StressTensorNontrivial` holds with `f` of integral 1 and `v = Omega` (then `op S f Omega = Omega != 0`). Satisfied.
- `YMFieldContent`: define `quantumDim := fun _ => 0` (so `dimension_le` is `0 <= d`); define `realize d p` by mapping `const 0 -> phi`, `const 1 -> phiSq`, `const 2 -> S`, and every other polynomial to `phi`. All outputs are real labels, and `labels_generated` holds because every label in `{phi, phiSq, S}` is hit by the corresponding constant polynomial. This does not depend on `g`; hence it works for every `g` satisfying `CompactSimpleGaugeAlgebra` and `YangMillsTarget` is inhabited.

**Why this is a sharp statement-fidelity counterexample.** A free massive scalar QFT has no gauge field, no asymptotic freedom, no operator product expansion, no Wilson lattice limit, and `:phi^2:`/constant `S` are not Yang-Mills stress tensors; it is not a Yang-Mills theory in the sense of Jaffe-Witten/Clay OFF-01/02/04. Yet it satisfies every field of the formal `YangMillsTarget`. Therefore:
1. `YangMillsTarget` does not formalize Yang-Mills dynamics; its `sorry` at line 625 is not evidence of Clay-level difficulty;
2. the `YMFieldContent` "correspondence" is vacuous under non-injective collapse, and `StressTensorData` is satisfied by a translation-invariant scalar multiplication label because `WardIdentity` only integrates total derivatives;
3. the target lacks the joint spectrum condition, spin/field transformation law, OPE/asymptotic-freedom/matching clauses, an OS-Wightman bridge, and any Wilson lattice quantifier. It is strictly weaker than Clay OFF-01/02/04.

Label: `COUNTEREXAMPLE` (formal statement fidelity, standard mathematical model; **not** kernel-checked in Lean here because Mathlib `.olean`s are absent, and not a proof or disproof of actual Yang-Mills). The exact combinatorial certificate is computed in `witness_check.py` / `witness_check.json` (105 total pairings, 45 self-loop, 12 disconnected, 48 connected, 3 cycles x 16).

---

## 4. Headline finding C2: `Theorem_10_18_statement` is false as stated

Source locks (`lean/YM/report/SpectralCertificate.lean`, SHA-256 `07d2b423...`):
- `OSemigroup` lines 47-57; `SpectralGapAt` lines 85-88; `VacuumUnique` lines 107-109;
- `DeltaPerp S := sSup {m : R | SpectralGapAt S m}` lines 171-175;
- `Theorem1018d S m := VacuumUnique S ∧ SpectralGapAt S m` lines 248-250;
- `Theorem1018e S m := 0 < m ∧ m ≤ DeltaPerp S` lines 253-255;
- `Theorem_10_18_statement` lines 262-270 includes `(Theorem1018d S m <-> Theorem1018e S m)` for every `m > 0`.

**Explicit counterexample.** Take `E = R` with the standard real inner product, `S.U t = id` for all `t`, `S.omega = 1`. Then:
- `SpectralGapAt S m` requires `0 < m` and decay on `omega^perp = {0}` only, so it holds for **every** `m > 0`;
- `{m : R | SpectralGapAt S m} = (0, infinity)` is unbounded above, so in Mathlib's conditionally complete `Real` lattice `sSup (0, infinity) = 0` (`DeltaPerp S = 0`; the convention comment at lines 171-172 only covers `inf empty`, not unbounded rate sets);
- `VacuumUnique S` holds because every `v : R` is `v • 1`;
- for `m = 1`, `Theorem1018d S 1` is **true** and `Theorem1018e S 1` is `0 < 1 ∧ 1 <= 0`, **false**.

A `RateData S` with `iota = Empty`, `a N = (2^N)^{-1}`, `L = 2` exists vacuously (all `corr`/`corr2` fields are functions from `Empty`; `total` holds since `omega^perp = {0}`). Hence `Theorem_10_18_statement RD` is false at `m = 1`. This is a false proposition in the public tree, not merely an unproved one; the proof-bearing `theorem1018b_of_spectralGap` is unaffected. Fix `DeltaPerp` in `WithTop R`/`ENNReal` or add a boundedness/nontriviality side condition.

Label: `COUNTEREXAMPLE` (line-locked; mathematical proof; not kernel-replayed because Mathlib is absent).

---

## 5. Headline finding C3: `report.ExistsTheoremAData` is vacuous

Source locks:
- `lean/YM/report/Target.lean:18-20` describes `ExistsTheoremAData` as "the remaining analytic existence bridge from the finite-torus `BP(n_k, varpi)` family ... to an abstract `TheoremAData`";
- lines 52-53 define only `def ExistsTheoremAData (varpi : R) : Prop := exists D : TheoremAData.{0,0}, D.m = mBP varpi D.ell` - no `BP`, no finite-torus sequences, no `Nontrivial`, no Wilson measure;
- `lean/YM/report/TheoremACore.lean:49-95` holds abstract Hilbert/semigroup/convergence/bound fields and no nontriviality tie.

**Explicit trivial inhabitant.** For any `varpi > 0`, take `H = C`, `Omega = 1`, `semigroup.evolve t = id`, `Test = C`, `psi = id` (dense range), `a0 = 1`, `a k = 1`, `n k = 2`, `ell = 2` (so `n k * a k = 2 <= ell`), `twoPt k f g tau = conj f * g`, `vac k f = f`, `B = 0`, `m = mBP varpi 2 > 0`. Every `TheoremAData` field holds: `twoPt` and `vac` converge to the inner-product limits, `centered Omega (psi f) = 0`, and `||0|| <= 0` makes `connected_bound` true. Hence `ExistsTheoremAData varpi` holds trivially for every `varpi > 0`, and `gap_of_exists_theoremAData` yields only the trivial `H = C` "gap" (`Omega^perp = {0}`, fixed vectors `= C Omega`).

The same vacuity pattern applies to the old `YM.report.HasLimitBridge` (`lean/YM/report/Target.lean:29-30`; `TuningLimitData` at `report/Endgame.lean:41-73` has no tie to `tuning.Zsys`), which the public tree itself acknowledges at `report/LimitBridge.lean:10-12`; `YM.report.HasLimitBridge` (`report/LimitBridge.lean:102-103`) repairs non-vacuity but still only ties to `T`'s `PSTS` transfer trace at `cube 1`, not to an actual Wilson measure. Also `report/Target.lean:15-24` leaves `BP : Def44LimitData -> Prop` as an arbitrary parameter, so its "open target" is not a concrete `BP(n_k,varpi)` statement. `report/Definitions.lean:98-111` defines `CompactSimpleGroup` with no connectedness/Lie/simple field; it admits `U(1)` and finite abelian groups, so any report conditional theorem quantified over it is not Clay-scope "compact simple"; and `report/Definitions.lean:366-375` (`HasMassGapWitness`) omits `v in Omega^perp` from its type.

Labels: `COUNTEREXAMPLE` (statement-fidelity vacuity; no proved conditional theorem is unsound; an earlier working report finding re-verifies the earlier earlier report F1 in current source).

---

## 6. Headline finding C4: public Lean/doc claim contradictions

All line locks checked by `witness_check.py` against the snapshot manifest:

| ID | Public claim (file:line) | Actual tree (code-level, comment/string aware) | Verdict |
|---|---|---|---|
| D1 | `docs/FORMALIZATION.md:27` "The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`." | 3 `sorry` (`ChallengeV02/YMChallengeV02.lean:625`; `report/Target.lean:57,75`) and 3 `native_decide` (`lean/earlier report.lean:20,25,31`); 0 custom `axiom`, 0 `admit`/`unsafe`/`opaque`/`implemented_by`/`extern`. | **Erratum**: wording false for the shipped tree; scope it to "no `sorry`/`native_decide` in proved library modules, except declared placeholders and root standalone file" and fix/remove root `native_decide`. |
| D2 | `RESULTS.md:103` "All proved declarations use only `[propext, Classical.choice, Quot.sound]`"; `README.md:211-213` same. | The three `earlier report.lean` theorems `tripled_cube_counterexample_B` (line 18-20), `cubeFamily_k4` (23-25), `cubeFamily_k5_k7` (28-31) use `native_decide`, which introduces compiler-trust local axioms (`*_native.native_decide.ax_*`), not the standard three. The file sits at `lean/` root, outside the `lean_lib YM` target (`lakefile.toml:10-11`). | **Counterexample to unqualified claim**; either rebuild these proofs with `decide`/explicit arithmetic, move the file out of the published `lean/` tree, or explicitly scope the claim to the `YM` library. Prior earlier report finding F8 is still present in the public tree. |
| D3 | `docs/FORMALIZATION.md:7` "164 Lean source files across 68 module groups"; `README.md:7,79,105` "164 source files, 68 module groups". | `find lean -name '*.lean'` = 165 files: 164 under `lean/YM/` + root `lean/earlier report.lean`; module groups (directories of `lean/YM/`) = 68. | **Count is exact only for the `YM/` subtree**, and the one excluded file is exactly the `native_decide` offender; state the scope explicitly and include or remove root file. |
| D4 | `docs/FORMALIZATION.md:61-72` module map. | Of 68 actual module groups, 36 are absent from the map (at snapshot): `C09CORE`, `SharpGram`, an earlier working report, an earlier working report, an earlier working report, `W37R430`, `earlier report`, `W38C16`, `W38C18`, `W38C21`, `W38Cert`, `W38E100`, `W38F1`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`, `earlier report`. Rows also list an earlier working report twice and omit root cavalry files `W36Cavalry.lean`, `W37Cavalry.lean`, `earlier report.lean`. | **Erratum**: module map is stale; regenerate from the tree and keep the count synchronized. |
| D5 | `report/Target.lean:9-11` "exact §3.5 One Cube main target statements" vs lines 21-27 disclosing `hω`/`StateZ4` missing; lines 42-57, 60-75 are `sorry` placeholders. | Statement is not the §3.5 theorem (missing torus-limit link/`hω`, `CL` unconstrained by `hBP`); both declarations have `sorry`. | **Erratum/wording**: relabel as weakened abstract placeholders; do not cite as exact §3.5. Prior M-1 persists. |

The offline link/anchor checker (`the public repository/scripts/check_docs.py`) passes (`918 Markdown files, 11520 relative links, 27 required files`) but does not check any of D1-D5.

---

## 7. Headline finding C5: no-entailment ceiling for the public Lean tree

**Ceiling statement (source-audit theorem).** At snapshot `2026-12-24T04:14:31Z`, among all 4,297 top-level declarations in the 165 public `.lean` files, the only declaration whose conclusion is the Clay-scope target `YangMillsTarget` is `YM.ChallengeV02.yangMillsExistenceAndMassGap` (`lean/YM/ChallengeV02/YMChallengeV02.lean:624`), and its proof is `sorry` (`:625`). Every other declaration mentioning `HasMassGap`, `HasSpectralGapAndSimpleZero`, `HasLimitBridge`, `HasPhysicalLimitBridge`, `ExistsTheoremAData`, or `Def44LimitData` either:
1. takes an abstract datum/structure as an explicit hypothesis (`report/Definitions.lean:302-330`, `report/Main.lean:35-104`, `report/TheoremACore.lean:49-95`, `report/LimitChain.lean:34-55`, `report/Endgame.lean:41-73`, `report/PhysicalBridge.lean:149-171`), or
2. is an interface predicate/vacuity target (`report/Target.lean:29-30`, `report/Target.lean:52-53`, `report/Target.lean:15-24`), or
3. is a conditional theorem over such an interface (all other target-bearing declarations in `audit_census.json`).

No declaration states a theorem about actual 4D SU(2) Wilson lattice measures (no compactness/OS reconstruction, no uniform 4D Wilson estimate, no actual measure existence). Together with C1-C3 (explicit non-Yang-Mills/trivial/abstract models of the target interfaces), this proves the public Lean tree **entails zero Clay/actual-Wilson theorems**. The only unproved Clay-scope line uses `sorry`, and the `earlier report.lean` root file is outside the `YM` Lake library and uses non-standard `native_decide` axioms. This ceiling is a statement-fidelity result about the archive, not a mathematical impossibility result about future proofs.

The public topology is also consistent with this: `STATUS.md:7,9-10` says "The Clay problem is open" and "The actual 4D SU(2), SU(N), and general compact-simple-group Wilson weak-coupling estimate remains unproved"; `OPEN_PROBLEMS.md:81-84` states a valid solution needs a complete proof of an OS or Wightman QFT as a continuum scaling limit with positive mass gap for all compact simple gauge groups and that a conditional theorem/toy/Lean-only artifact is not a solution. C1-C5 make the formal Lean artifacts match that public status rather than overstate it.

---

## 8. Reproduction and artifacts

Run from the audit artifact directory (repository root in this work tree; pure Python 3 stdlib, read-only on `the public repository/`):

```sh
python3 audit.py > audit.log
python3 witness_check.py > witness_check.log
python3 the public repository/scripts/check_docs.py > docs_check.log
```

Expected: `audit.py` writes `audit_census.json` and reports the snapshot counts; `witness_check.py` reports **58 PASS / 0 FAIL** (line locks, census/doc scope, target-predicate checks, free `:phi^2:` combinatorics); `check_docs.py` reports `DOCS CHECK PASS`. `snapshot_manifest.json` records the SHA-256 of each audited source file. The tree is live and may change after the snapshot; any line number must be rechecked against the manifest hash.

**Final labels:** C1 `COUNTEREXAMPLE` (statement-fidelity model; standard free-field QFT; not kernel-replayed); C2 `COUNTEREXAMPLE`; C3 `COUNTEREXAMPLE` (vacuity); C4 `PROVED` static audit errata; C5 `PROVED` source-audit ceiling. Actual 4D SU(2) Wilson existence, mass gap, H2, E, and Clay remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
