# Machine-checkable exact rational core and hash-pinned dependency closure for reproducibility and errata checks

## Summary

We give an exact finite/rational certificate for the reproducibility-and-errata statements used in the current synthesis: which constants are correct, which printed values are errata, and whether the accepted clean-room replay bundle is closed under its own hashes. The certificate has two independent layers:

1. a pure Lean 4 core file (no Mathlib) that kernel-checks 28 closed rational/integer theorems with zero axioms - no `sorry`, no `native_decide`, no custom axioms; and
2. an independent Python standard-library exact-rational checker with 103 passing checks and 0 failures, including exhaustive finite enumerations and seven corruption controls.

No continuum, thermodynamic, or mass-gap statement is proved or claimed here. The 4D SU(2) Wilson existence and mass-gap problem remains unsolved; all results below are finite arithmetic, finite-group arithmetic, or dataset-hash audits.

## 1. Machine-checked finite rational statements

Lean toolchain `leanprover/lean4:v4.37.0-rc2` checks a self-contained core file in which rational numbers are pairs of natural numbers with exact unreduced arithmetic and cross-multiplied comparisons. All proofs are by kernel reduction (`decide`). Axiom audit (`#print axioms`) reports **“does not depend on any axioms” for all 28 theorems** - not even `propext`, `Classical.choice`, `Quot.sound`, or a native-decide trust axiom.

### 1.1 Two threshold functions are distinct (11 theorems)

For
`Phi_MAC(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{8*2^i x} - 1)^2)` and
`Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2)`,
exact truncated-Taylor lower and upper rational bounds for `exp` (remainder bounded by the geometric tail after the `K`-th term, `K=4`) prove:

- `Phi_MAC(1/8192) < 2/137` and `Phi_*(1/8192) < 2/137`;
- `Phi_MAC(9544/10^7) < 2/137 < Phi_MAC(9545/10^7)`, so the `Phi_MAC` root lies in `(0.0009544, 0.0009545)`;
- `Phi_*(9545/10^7) < 2/137`;
- `Phi_*(271157/10^8) < 2/137 < Phi_*(271158/10^8)`, so the `Phi_*` root lies in `(0.00271157, 0.00271158)`;
- `Phi_MAC(271157/10^8) > 2/137` (the roots are distinct and ordered);
- `Phi_*(1/1000) < 2/137 < Phi_MAC(1/1000)`.

Display-only 90-digit values are `x_crit_MAC = 0.0009544279026589619467…` and `x_star = 0.0027115718183142348941…`. The living-document value `2.711571818e-3` labelled `x_crit` is the `Phi_*` root, not the `Phi_MAC` root; the symbol collision is a statement-fidelity erratum.

### 1.2 Weighted-coherence erratum (12 theorems)

For a cube side `n'`, the number of fine-link base anchors touched is
`N_touch = n'^2 (n'+1)(n'+3)` (values 60, 216, 560, 1200, 2268, 3920 for `n'=2..7`), not the stale `n'^2 (n'+2)^2` (64, 225, 576, 1225, 2304, 3969); the difference is exactly `n'^2` for `n'=2..30`. Exact rational cross-multiplication identities then give:

- `L(4)/beta_W^2 = 1/80` (stale printed value `7/576`);
- `W(4)/beta_W^2 = 3/224` (stale `5/384`);
- `W(6)/beta_W^2 = 65/9072` (stale `65/9216`);
- `R_coh^(1)(4) = 120/7` (unchanged by the correction);
- `W(n')` strictly decreases on even `n'=4..402`, so its supremum is `3/224` at `n'=4`;
- rate-budget coefficients `3/(4n^2)` and `5/(4n^2)` equal `2·(3/(8n^2))` and `2·(5/(8n^2))` and the `R_coh <= C n'^2`, `L<=1`, `n'=2n` form for `n=1..20`.

An independent Python checker additionally enumerates 4D cube anchors directly for `n'=2..10` and confirms both formulas: the seven fine-link base points yield `n'^2(n'+1)(n'+3)` and the four loop vertices yield `n'^2(n'+2)^2`.

### 1.3 Finite-group separators and the `Z5` table erratum (5 theorems)

From the artanh series `ln((1+t)/(1-t)) = 2 sum_{j>=0} t^{2j+1}/(2j+1)` with exact rational tail bounds (`t=2/3`, `K=24`; `t=1/3`, `K=8`) the kernel proves:

- `72.424706 < 45 ln 5 < 72.424707`, and in particular `45 ln 5 > 72.412725` - so the printed table value `45 log 5 = 72.412725` is a strict erratum; the correct six-decimal value is `72.424706`;
- `31.191623 < 45 ln 2 < 31.191624`.

The independent Python layer enumerates all ordered commuting 4-tuples for `Z2, Z3, Z4, Z5, S3, D8, Q8, 2T` and confirms `N_G = |Hom(Z^4,G)| = 16, 81, 256, 625, 126, 736, 736, 5856`, every `N_G >= 2|G|-1`, and `D = 15 ln(N_G/|G|) > 2/137` via exact rational exponential bounds. These are exact finite-group calculations only; they are not actual 4D Wilson estimates.

## 2. Hash closure of the clean-room replay bundle

The accepted clean-room replay bundle (31 computation targets) was checked against its manifest and checksum file:

- 137/137 staged bundle files match manifest SHA-256 and byte size; 137/137 checksum-file lines match;
- independently recomputed totals from the 31 per-target result records: 31/31 targets passed, 14,384 checks passed, 0 failed;
- 31/31 semantic tamper controls caught; hash-tamper and missing-dependency controls detected; 0 bundle-hash issues.

The full clean-room re-execution is recorded in the replay bundle's own run log; this note certifies its hash and total closure at the recorded snapshot. After the snapshot, the bundle directory was removed by an external cleanup; the frozen snapshot certificate and log are retained and a later rerun reports exactly the three bundle-file-dependent checks as failing (100 pass / 3 fail), while all rational and finite-group checks remain unchanged.

## 3. Live statement-fidelity snapshot

A static read-only scan of the public archive at the recorded snapshot finds persistent statement-fidelity defects:

- 3 code-level `sorry` placeholders (in `ChallengeV02` and `report/Target`);
- 3 `native_decide` theorems in the root core file, contradicting living-document policy sentences that source files avoid `native_decide` and use only standard axioms;
- 2 unresolved bare imports in `report/AxiomAudit.lean`;
- the living-document `x_crit = 2.711571818e-3` symbol collision;
- the `72.412725` separator-table erratum for `45 ln 5`;
- a living-document claim that source files avoid `sorry`.

The archive grew during the scan (175 to 176 Lean files, 73 to 74 module groups, 1,128 to 1,130 Markdown files); the token and line-lock findings were unchanged across both snapshots.

## 4. Independent checks and corruption controls

The exact Python checker passes 103 checks with 0 failures. Its seven corruption controls all detect tampering: flipped threshold sign; stale coherence value substituted for the corrected value; printed `72.412725` placed inside the exact `45 ln 5` bracket; a one-byte flip in a hashed bundle file; `sorry` inside code versus inside a comment or string; a missing dependency path; and an invalid Taylor remainder ratio `q/(K+2) > 1`.

## 5. Scope and limitations

- The Lean kernel check covers the exact rational arithmetic of the certificates; the analytic remainder inequalities for `exp` and `ln` are stated and proved in the accompanying report and are independently exercised by exact rational arithmetic in the Python checker.
- The public-archive scan is static (tokens, imports, literal line locks), not a proof-assistant verification of every public document.
- Everything here is finite rational/integer arithmetic, finite-group enumeration, or dataset-hash auditing. No actual 4D SU(2) Wilson theorem - existence, continuum limit, mass gap, or any Clay-level statement - is proved, refuted, or promoted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
