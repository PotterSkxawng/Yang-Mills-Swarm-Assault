# C18 formalization core: machine-checked Balaban B4 rational locks, an exact R2 erratum, and a scope counterexample for (0.1)

This note is the formalization/reproducibility deliverable of Campaign C18 (UV-OS transfer, constructive continuum, and Balaban/Smith print locks). It provides a pure Lean 4 core for the rational coupling algebra used in Proposition `s03:prop:uv` and the `(B4)`/`beta_B` lock discussion, an exact rational certificate for the trajectory witness, a static sorry/axiom/import/statement-fidelity audit of the Smith Zenodo 24094979 snapshot, and one explicit counterexample showing that the extensive density bound (0.1) alone cannot yield the finite-size defect bound `D_N <= 2/137`.

All files are in this slot directory; the Lean source, the two pure-stdlib Python scripts, and this report are the public candidates.

## 1. Lean rational core (`W38C18Core.lean`)

`W38C18Core.lean` is self-contained Lean 4 core (`import Init`, no Mathlib). It defines the two comparison allowances
`R1 b = b * (2 + b)` and `R2 b = 1 - (1+b)^{-1} * (1+b)^{-1}` and proves, by the Lean kernel:

| Declaration | Content |
|---|---|
| `R1_eq_sq` | `R1 b = (1+b)^2 - 1` |
| `R1_pos`, `R1_nonneg`, `R1_eq_zero` | sign and zero set of `R1` |
| `beta_pos_of_condition` | if `D' > 0`, `gamma > 0`, `0 <= b` and `D' gamma^2 <= R1 b`, then `0 < b` |
| `R2_eq_div`, `R2_pos`, `R2_nonneg` | `R2 b = R1 b / (1+b)^2` and sign of `R2` |
| `comparison_first` | for `t >= 1`, `1 + (D' gamma^2) t <= (1+b)^2 t` when `D' gamma^2 <= R1 b` |
| `comparison_second` | `2E gamma^2 <= R2 b` gives `1 - 2E gamma^2 > 0` and `(1 - 2E gamma^2)^{-1} <= (1+b)^2` |
| `power_sum_identity` | `g^kappa + C g^{kappa-2} = (g^2 + C) g^{kappa-2}` for every `kappa >= 2` |
| `witness_certificate` | the exact rational witness: `D' = 227/100`, `R1(1/7) = 15/49`, `R2(1/7) = 15/64`, `D' gamma^2 <= R1`, `2E gamma^2 <= R2`, `(gamma^2 + 32/9) gamma^4 <= 1`, and the log envelope `C1 gamma^2 * 15^20 <= A_L/2` with `gamma = 10^{-5}`, `C1 = 10^{-14}`, `A_L = 3/2` |
| `no_uniform_gamma` | if the one-loop scale sequence `A_n` is unbounded, then for every fixed `gamma > 0` and `b` some scale `n` violates `(3/2 (c A_n) + 2E) gamma^2 <= R1 b` |
| `two_le_two_pow`, `two_sided_bound_allows_big_ratio` | exact rational two-point certificate that `2^{-N} <= w <= 2^N` allows `w_0/w_1 = 2^N >= 2` for every `N >= 1` |

The proof of `beta_pos_of_condition` captures the logical observation that downstream hypotheses `hβB : 0 <= βB` plus the first inequality of (4.28) already force `0 < βB`, so those hypotheses are harmless; the actual statement lock is the three existential statements in the Smith Lean snapshot (Section 4).

Compilation, axiom audit, and hashes:

```sh
LEAN=<path-to-lean-4.37.0-rc2-core-binary>
$LEAN -o W38C18Core.olean W38C18Core.lean
LEAN_PATH=. $LEAN W38C18Axioms.lean
```

`lean_compile.log`: exit 0, no warnings. `lean_axioms.log`: all ten queried declarations depend only on the standard Lean core axioms `[propext, Classical.choice, Quot.sound]`; no `sorry`, `admit`, `axiom`, `opaque`, `native_decide`, `unsafe`, `implemented_by`, or `extern` occurs in the source. Source SHA-256 `87aa193eb629ba98fefefb0bd6a2b8e503eeb3e947502d2ec490762be5f522d7`; compiled olean SHA-256 `7ebb1793a4491d639a3a468905fdffe1ee4d5d071f3d8dc770dbb71fd492d91b`.

## 2. Exact rational certificate and inherited-constant erratum (`certify.py`, 314 checks)

`certify.py` uses only `fractions.Fraction`. It verifies:

1. For `beta_B in {1/7, 1/8, 1/10, 1/100, 1/1000, 10^{-6}}` the exact values of `R1` and `R2`, positivity, and `R2 = R1/(1+b)^2`.
2. The trajectory witness `A_L = 3/2`, `c_G = 1/2`, `E = 1/100`, `D' = 227/100`, `beta_B = 1/7`, `kappa = 8`, `theta_B = 1`, `C1 = 10^{-14}`, `gamma = 10^{-5}`, `C_kappa = 32/9`: every comparison chain for all `t = 1..64`, the second inverse bound, the theta condition, and the power-sum identity at sample rationals.
3. The logarithmic condition `C1 gamma^2 (1 + log(1/gamma))^20 <= A_L/2` via the exact rational exponential partial sum `S_14 = sum_{k=0}^{14} 14^k/k! > 10^5`. Since `e^14 > S_14 > 10^5 = 1/gamma`, we get `log(1/gamma) < 14` and hence `1 + log(1/gamma) < 15`, which the certificate combines with `C1 gamma^2 15^20 <= A_L/2`.
4. The analytic lower bound `log 2 = 2 sum_{k>=0} (1/3)^{2k+1}/(2k+1) > 2/3 > 2/137`.
5. The rational two-point weights `w_0 = 2^N`, `w_1 = 1` inside `[2^{-N}, 2^N]` for `N = 1..64`.

**Erratum (exact, checked).** The inherited rational table in the the prior campaign print-lock report listed `R2` at `beta_B = 1/1000` as `2001000/1002001`, which is greater than 1. The exact value is
`R1(1/1000) = 2001/1000000`, `(1+1/1000)^2 = 1002001/1000000`, and
`R2(1/1000) = 2001/1002001`. The other five table entries are correct. The Lean witness uses only `beta_B = 1/7` and is unaffected. `certify.log` has 314 PASS / 0 FAIL; `certify.json` has the machine-readable list.

## 3. Counterexample to the implication `(0.1) => D_N <= 2/137`

Consider the two-point space `{0,1}` at volume `N` and two unnormalized densities
`rho_0 = (2^N, 1)` and `rho_1 = (2^{-N}, 1)`, with `E_+ = E_- = log 2`, `|T| = N`, `chi = 1`, `A = 0`.
Then every weight of both densities lies in `[exp(-E_- N), exp(E_+ N)] = [2^{-N}, 2^N]`, so the pointwise two-sided bound (0.1) holds for both. Their partition-function ratio is `Z_0/Z_1 = 2^N / 2^{-N} = 4^N` (or using the second admissible pair `(2^N, 1)` and `(1, 1)`, ratio `2^N`), and the free-energy defect `|log(Z_0/Z_1)|` equals `2 N log 2` (respectively `N log 2`), which is at least `log 2 > 2/3 > 2/137` already at `N = 1` and grows linearly in `N`. The Lean theorem `two_sided_bound_allows_big_ratio` certifies the underlying rational ratio `2^N >= 2`; `certify.py` certifies the rational weights and `log 2 > 2/137`.

This is a toy/abstract counterexample to the *scope claim* that the extensive bounds (0.1) alone imply a normalized finite-size defect bound. It is not a counterexample to Balaban's theorem: extra comparison/coupling structure beyond (0.1) is needed, and the point is that citing (0.1) as a seed `E` is unsupported.

## 4. Static audit of the Smith Zenodo 24094979 snapshot (`snapshot_audit.py`, 42 checks)

Read-only audit of the unpacked Lean companion (`lean_src/Existence`, 1077 files, 312,511 lines, tree SHA-256 `ee6e240ed3342573bc3a46d81e5c77f845e5424790ec99d1e5c408687df67ad0`) and `paper_src/gen/sec03.tex` (SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`). All 42 checks pass.

- **Sorry/axiom/placeholder status.** Raw scan of all Lean files: `sorry` 0, `admit` 0, `native_decide` 0, `unsafe` 0, `implemented_by` 0, `extern` 0; explicit `axiom` declarations 0; `opaque` declarations 0. This is a source-text scan of the deposited snapshot, not a kernel replay.
- **Imports.** 1,131 distinct imported modules; 0 missing `Existence.*` modules; 81 files import Mathlib. There are 18 unresolved non-Mathlib modules imported by 10 files: 11 `Native*` modules (`NativeCellWeight`, `NativeEigenMoments`, `NativeKernelAdjoint`, `NativeKernelChain`, `NativePhysicalTransferInjectivity`, `NativePositiveTrace`, `NativeRectangularPartition`, `NativeRectangularWilson`, `NativeThermalTrace`, `NativeTransferNuclear`, `NativeWilsonTransfer`) and `UnitA`/`UnitB` modules, in `CDX_AxiomAudit.lean`, `Forest.lean`, `LatticeRP.lean`, `PathOperator.lean`, `PerronTop.lean`, `Restriction.lean`, `SchwingerCore.lean`, `SliceWilson.lean`, `SpatialRP.lean`, `TransferMatrix.lean`. The snapshot's own `CDX_AxiomAudit.lean` allowlist names 1,080 modules, of which 24 are non-`Existence` (`UnitA.*`, `UnitB.*`); those modules are absent from the deposit. The snapshot is therefore not self-contained and cannot be compiled from the deposit alone.
- **Lean statement locks remain present.** `0 <= βB` occurs 13 times in 11 files: existential in `BalabanB4.lean:80`, `Extensive1.lean:339`, `UVStability.lean:262` (each with `7 <= κs`, and also `0 <= βB` in downstream hypotheses), plus 10 downstream occurrences in 8 files (`Admission2`, `GEOx_5`, `GEOx_6`, `GEOx_8`, `GEOy_3`, `RUNx_1`, `TLw_2`, `TrajectoryVI`, and `UVStability:71,179`). `βB <= 1/7` occurs 0 times. Positive forms `0 < βB` occur 3 times: `MGw_8.lean:123` (`0 < p.b4c.βB`), `Main10_1.lean:184` (`0 < βB`), `Main10_1.lean:238` (`0 < p.b4c.βB`). `7 <= κs` in code occurs only in the three existential files.
- **TeX statement locks remain present.** `sec03.tex:213-228` is the literal `(B4)` block with `(0.31)` and no `β_B`; `beta_B in (0,1/7]` is at line 2673; `κ_* > 6` is at line 2674 and `κ_* >= 7` occurs 0 times; (4.28) is lines 2681-2683; the `gamma` definition list is at line 607, before the `β_B` choice at line 2673 and without (4.28)/`D'` in that list. Thus locks L1, L2, L4, and L5 are unchanged in this snapshot.

Consumer bridge for C18 threads: use `beta_pos_of_condition` to justify downstream `0 <= βB` hypotheses once (4.28) is present; replace the three existential conjuncts by `0 < βB` (and optionally add `βB <= 1/7`); fix `β_B = 1/7` (or fix `β_B` before `gamma`) and add (4.28) to the `gamma` smallness list, noting `no_uniform_gamma`; do not cite (0.1) as a normalized finite-size seed; and correct the inherited `R2(1/1000)` entry.

## 5. Limits and credits

The Lean core is exact rational algebra; it does not formalize the analytic estimates of the existence chain. The Smith audit is static text analysis, not a kernel compilation or a page-image check of Balaban's papers; Balaban OCR locators are inherited from prior primary-text audits and are not re-verified here. No external code was copied. Credits: T. Bałaban, Comm. Math. Phys. 98 (1985), 99 (1985), 102 (1985), 109 (1987), 116 (1988), 119 (1988), 122 I-II (1989); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0), including the deposited Lean companion and `sec03.tex` snapshot.

## 6. Reproduction

```sh
# in this slot directory
python3 certify.py           # 314 checks PASS; writes certify.log, certify.json
python3 snapshot_audit.py    # 42 checks PASS; writes snapshot_audit.log, snapshot_audit.json
LEAN=<lean-4.37.0-rc2-core-binary>
$LEAN -o W38C18Core.olean W38C18Core.lean
LEAN_PATH=. $LEAN W38C18Axioms.lean
```

**Labels:** PROVED (Lean kernel theorems `beta_pos_of_condition`, `comparison_first`, `comparison_second`, `power_sum_identity`, `witness_certificate`, `no_uniform_gamma`, `two_sided_bound_allows_big_ratio`; exact rational certificate and erratum); COUNTEREXAMPLE (abstract two-sided-bound class, not a 4D Wilson counterexample); OPEN (Smith Hypothesis 10.16, `(I1)`, `(I2)`, all-field E1/Wightman, literal L10, Clay problem).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
