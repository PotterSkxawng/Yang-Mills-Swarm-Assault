# Independent Exact Replay of Statement-Fidelity and Errata Constants, and a Self-Overwriting Public Testbed

## Summary

This note reports an independent exact-arithmetic and enumeration testbed for the headline constants of the public statement-fidelity and errata audit, together with a clean-room reproducibility attack on the submitted public testbed itself. All numerical headline claims checked reproduce exactly (110 checks, 0 failures), including exact rational interval certificates for the two threshold roots, independent finite-group commuting-tuple counts and the corrected `Z_5` logarithm, direct 4D anchor enumeration for the coherence touch polynomial and corrected fractions, hash closure of the 137-file reproducibility bundle (31 targets, 14,384 checks), and SHA-256-pinned stale-constant evidence. One new erratum is certified: the submitted public file `research/code/statement_fidelity_testbeds.py` overwrites itself on its first execution and therefore fails on the second run, contradicting its advertised "run from any directory" reproducibility claim. The fix is a one-line log-path change before merge. No 4D SU(2) Wilson existence, continuum, or mass-gap claim is proved or refuted; all actual-Wilson targets remain open.

## 1. Self-overwriting public testbed (erratum)

The statement-fidelity submission includes `research/code/statement_fidelity_testbeds.py` (SHA-256 `4247507d7f1ab0c8995d7a7fc5ebfc6f8327e5f20c2f37d6b57774fa499ba24b`). Its `main()` ends with:

```python
with open(__file__.replace("exact_testbeds.py", "exact_testbeds.log"), "w", encoding="utf-8") as f:
```

The replacement string targets the authoring filename `exact_testbeds.py`, not the submitted filename `statement_fidelity_testbeds.py`. For the submitted file `.replace(...)` returns the path unchanged, so the script opens **its own source** for writing and replaces itself with its 66-line PASS log.

Clean-room reproduction (minimal environment, `python3 -E -s -B`):

| run | filename | exit code | output | source SHA-256 after run |
|---|---|---:|---|---|
| 1 | `statement_fidelity_testbeds.py` | 0 | `SUMMARY PASS=66 FAIL=0` | `996acfa6b476894925652a1a203bf5f82abf3874c83d934083c075163b1db393` (file is now the log) |
| 2 | `statement_fidelity_testbeds.py` | 1 | `SyntaxError: invalid syntax` | unchanged |
| control | `exact_testbeds.py` | 0 | `SUMMARY PASS=66 FAIL=0` | `4247507d…` unchanged; `exact_testbeds.log` written beside it |

Thus the 66 first-run numerical checks are correct and reproducible, but the submitted public artifact is not idempotent or rerunnable: the first execution destroys it. **Required correction before merging:** write the log to a fixed sibling path independent of the script basename, for example

```python
os.path.join(os.path.dirname(os.path.abspath(__file__)), "statement_fidelity_testbeds.log")
```

and verify two consecutive clean-room runs are byte-identical and leave the script unchanged. At the audited the public repository snapshot the submission was still an inbox candidate, so the public archive is not yet affected.

## 2. Certified exact constants

### 2.1 Threshold roots (exact rational interval certificates)

Using exact `Fraction` Taylor bounds for `exp(q)` with a rational remainder bound, and evaluating `P(x) = prod_{i=0}^3 (1 + (exp(c_i x) - 1)^2)^{2^{3-i}}` in exact intervals (`Phi(x) = 2 log P(x)`, so `Phi(x) < 2/137` iff `P(x) < exp(1/137)`), all twelve sign tests at `x ∈ {1/8192, 9544/10^7, 9545/10^7, 271157/10^8, 271158/10^8, 1/1000}` are certified:

- `Phi_MAC` root (scale `(8,16,32,64)`) lies in `(9544/10^7, 9545/10^7)`; display value `9.544279026589620e-4`.
- `Phi_*` root (scale `(1,3,9,27)`) lies in `(271157/10^8, 271158/10^8)`; display value `2.711571818314235e-3`.
- The brackets are disjoint and ordered, so the living-document symbol `x_crit = 2.711571818e-3` is the `Phi_*` threshold, not the `Phi_MAC` threshold `9.544279e-4`.

Corruption controls: a deliberately wrong sign expectation is rejected; shifting one scale constant (`64 → 65`) flips the near-root sign as expected; truncating the exponential series to `K=0` yields "indeterminate" rather than a false sign.

### 2.2 Finite-group separator counts and the `Z_5` logarithm erratum

Independent explicit multiplication tables (validated for closure, identity, inverses and associativity) and exhaustive counting of ordered pairwise-commuting quadruples give:

| group | order | `N_G` | `15 ln(N_G/|G|)` (6 dp) |
|---|---:|---:|---:|
| `Z_2` | 2 | 16 | 31.191623 |
| `Z_3` | 3 | 81 | 49.437553 |
| `Z_4` | 4 | 256 | 62.383246 |
| `Z_5` | 5 | 625 | 72.424706 |
| `S_3` | 6 | 126 | 45.667837 |
| `D_8` | 8 | 736 | 67.826829 |
| `Q_8` | 8 | 736 | 67.826829 |
| `2T` | 24 | 5856 | 82.457523 |

All match the published table except the `Z_5` row, which prints `45 log 5 = 72.412725` (and a companion `-15 log 5 = -24.141575`). Exact rational `atanh`-series bounds certify `45 ln 5 ∈ (72.424705, 72.424707)` (interval width about `1.5e-67`), so the correct six-decimal value is `72.424706` and the printed `72.412725` lies strictly below the certified lower bound. The `Z_2` value `45 ln 2 = 31.191623125…` is also certified. Control: replacing the dihedral table by the abelian group `Z_4 × Z_2` changes the count to `4096 ≠ 736`, confirming the enumeration is not vacuous.

### 2.3 Touch geometry and coherence corrections

Direct 4D integer-anchor enumeration for `n' = 2..10` (`x_i <= p_i < x_i + n'`) reproduces the cube-touch counts: the seven fine-link base points give `N_touch = n'^2(n'+1)(n'+3)` (60, 216, 560, 1200, 2268, …) and the four loop vertices give the stale count `n'^2(n'+2)^2` (64, 225, 576, 1225, 2304, …), differing by exactly `n'^2`. Exact rational algebra then gives:

- `L(4) = 1/80` (stale `7/576`); `W(4) = 3/224` (stale `5/384`); `W(6) = 65/9072` (stale `65/9216`).
- `R_coh^(1)(4) = 120/7`; `W_corrected` strictly decreases over even `n' >= 4`, so `sup W/beta_W^2 = 3/224` at `n'=4`.
- Limits `n'^2 L/beta_W^2 → 5/16`, `n'^2 W/beta_W^2 → 7/16`, `W/L → 7/5`.
- Rate budget `kappa <= 3 alpha_D/(4n^2)` BASE and `5 alpha_D/(4n^2)` SITE under `L<=1`; the stale `3/(8n^2)` and `5/(8n^2)` are exactly half, i.e. the testbed-only `L<=1/2` normalization.

Stale-constant evidence: nine packaged files in the three affected public notes match their manifest SHA-256; the stale tokens are confirmed in the pinned copies, including the constants line `W51_WEIGHTED_COHERENCE_ACTUAL_WILSON.md:16` and `COUPLED_CHANNEL_TRANSPORT_CHECKS.log:155` (`L1=7/576 report=5/384`). The consumer-contract note still states the factor-2 stale rates `3 alpha_D/(8n^2)` and `5 alpha_D/(8n^2)` and its check script, log and registry repeat the stale finite-`n'` locks.

### 2.4 Reproducibility-bundle closure

The 137-file clean-room bundle manifest and `SHA256SUMS` verify with zero mismatches (137 files, 2,413,058 bytes), covering 31 targets: 31/31 pass, 14,384 checks, 0 failures, 31/31 semantic tampers caught; the regenerated `k210_cert.json` matches the canonical hash `e6fa24…` (4,113 bytes); the shipped earlier report `certificates.json` hash `81f0931e…` (2,015,990 bytes) differs from the regenerated hash `3d142811…` exactly as recorded. A byte-flip tamper control on a temporary copy is detected.

## 3. Live public-archive snapshot (record at commit `3ad2c6b`)

At the recorded snapshot (1,129 Markdown files, 175 Lean files): comment-aware scanning finds exactly three code-level `native_decide` tokens (`lean/earlier report.lean:20,25,31`) and three `sorry` tokens in two files; `research/WALL_BRIDGES_BUDGETS_SEPARATORS.md:155` still carries `72.412725`/`-24.141575` and `ERRATA.md` has no entry for the `Z_5` correction; the `x_crit = 2.711571818e-3` symbol collision remains in `README.md`, `RESULTS.md`, and `docs/GLOSSARY.md`; `docs/FORMALIZATION.md:7` reports 174 Lean files across 73 groups while line 27 still says source files avoid `sorry`, custom `axiom`, and `native_decide`; the statement-fidelity and scope-audit submissions are not yet merged in this tree. File hashes for these statements are recorded in the companion JSON output of the testbed.

## 4. Scope and limitations

All checks are exact finite rational/integer arithmetic, deterministic hash comparisons, or read-only snapshot inspection. No actual 4D SU(2) Wilson existence, thermodynamic/continuum limit, mass-gap, or Clay claim is proved or refuted; the archive's open status is unchanged. The 31-target clean-room replay itself was not rerun here (bundle hashes and summaries were verified; sibling lanes cover full replay), and the live archive is growing so snapshot counts will drift. The full testbed is reproducible with Python 3 standard library only; its fixed checks do not depend on the live archive state.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
