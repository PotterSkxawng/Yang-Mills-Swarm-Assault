# Manifest-Pinned Clean-Room Rerun of Transfer-Operator and Toron-Hamiltonian Yang-Mills Certificates

## Summary

A fresh, pure-standard-library clean-room package independently rebuilds and verifies eight finite/rational certificates supporting the transfer-operator and toron-Hamiltonian route to the Yang-Mills mass gap. Every source file is SHA-256 pinned in a runnable manifest, executed in a fresh empty temporary directory with isolated Python (`-I -B`), minimal environment, no network, and no third-party packages. Results:

- **7/7 runnable certificates PASS, 2,629 exact checks PASS, 0 FAIL** (67.32 s total wall), with 23 pinned files and 0 hash errors.
- **44/0 independent rational re-derivations** (fresh code, no seed-script imports), including an exact rebuild of the `L=2` flat-toron linearized Hessian, exact Bareiss minors, exact positive-definiteness of the integer Gram matrix, central-toron rank, adaptive `K=420` Hamiltonian Ritz bounds, `K=4/5` transfer-matrix pairs, and exact transfer-gap model bounds.
- **18/0 Lean 4 kernel/axiom audit checks**: fresh compiles of two `Init`-only Lean cores (no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`) with emitted `#print axioms` output matching the pinned logs line-for-line.
- **29/29 corruption controls rejected**: SHA-256 byte tampering, semantic data tampering by the scripts themselves, forged summary lines, injected `sorry`/`axiom`/`native_decide`/Mathlib imports, and 24 in-memory semantic certificate mutations.

All results are finite/rational or finite-volume statements in their named scope. **No actual 4D SU(2) Wilson continuum limit, infinite-volume existence, or mass-gap theorem is proved; those remain OPEN.**

## 1. Certificates verified

| Scope | Exact finite/rational content | Checks |
|---|---|---:|
| Actual 4D SU(2) Wilson, periodic `L=2` four-torus | Linearized curvature `D` at rational flat toron `q=(3/5,4/5,0,0)`: exact `288×192` rational matrix (`nnz 1920`), `rank_Q = 141`, `nullity = 51 = 47 gauge + 4 toron`, exact 141-minor `12230590464/244140625`, kernel minor `-36864/625`, `H = DᵀD` PSD with 141 positive `LDLᵀ` pivots in `[2,6]`, central rank `135` (`nullity 57 = 45 + 12`), Cayley `det(s) ~ s⁶`, exact exponent erratum `139/2 = c_L/2 − 1` vs printed `143/2` (gap 2) | 33 + independent re-derivation |
| Actual 4D SU(2) Wilson, finite periodic torus | Toron zero-mode geometry and gauge-invariant single-link heat-bath finite-torus spectral-gap collapse checks (exact quaternion/toron arithmetic, `tau` symmetry, Bessel enclosures) | 2,296 |
| Reduced flat-chart constant-mode toron Hamiltonian `H_cl(β)` | Block-adaptive Gaussian-width exact `K=420` Ritz interval certificate: `Ω_allow(1) ∈ (6.547702, 6.547703)`, failure `β ≥ 0.0881740863`, Ritz upper sheet `β ≤ 0.0881739686`, bracket width `1.177e-7`, exact rational inertia at all 310 cluster endpoints | 34 + independent re-derivation |
| Reduced flat-chart constant-mode toron Hamiltonian `H_cl(β)` | Lean 4 `Init`-only kernel-checked rational core for the single-width `K=420` certificate (20 `#print axioms` lines; arithmetic theorems axiom-free) | fresh compile + axiom audit |
| Finite 1D transfer-matrix model class | Strictly positive symmetric positive-definite rational pairs with equal traces through order `K=4` (5×5) and `K=5` (6×6), different spectra; exact mismatches `p5: 25200`, `p6: −1209600`; PTE(5,4) exact data | 61 + 107 + independent re-derivation |
| Finite Hermitian / transfer-matrix model class | Determinant-aware sharp boundary, gap and conditioning witnesses, exact rational corruption tests | 61 |
| Abstract 16-sector transfer-operator model class (not a Wilson model) | Unique vacuum and positive gap with defect `D > 2/137`: exact rational lower bounds `D_A ≥ 0.0214655577`, `D_B ≥ 41.5588308361`, `60 log 2 ≥ 41.5888308336`; finite-`S` gap `1 − e^{−a/S} ∈ (0, a/S) → 0` | 37 + independent re-derivation |

## 2. Clean-room execution and pins

- **Manifest:** 8 entries, 23 pinned files, 0 hash errors, 0 source-pin drift; schema-versioned manifest with per-file SHA-256, byte count, official-log pin, AST import audit, runner command, expected PASS/FAIL counts and timeout.
- **Isolation:** each runnable entry is copied into a fresh empty temporary directory, executed as `python3 -I -B <runner>` with `PATH=/usr/bin:/bin:/usr/sbin:/sbin, LC_ALL=C, LANG=C, TZ=UTC, PYTHONDONTWRITEBYTECODE=1, HOME=<tmp>`, stdin `/dev/null`.
- **Dependencies:** pure Python 3 standard library; zero third-party imports; zero banned network/process imports; zero dynamic imports.
- **Reproduce:** rebuild the pinned copy and manifest, run the full clean-room rerun, run the tamper controls, run the Lean audit, then run the independent rational re-derivation. All outputs are written as JSON + log files under a single directory.

## 3. Independent rational re-derivation (fresh implementation)

The independent verifier imports no seed script and re-derives from definitions:

1. **L=2 toron Hessian:** rebuilds `D` from quaternion dual numbers (`q · exp(ε E_a)` perturbations, plaquette holonomy derivative), matches every stored sparse entry; checks 51 stored kernel vectors and independently constructs the 47 gauge + 4 Cartan vectors, all in the kernel, rank 51 modulo a prime, identical span; exact Bareiss determinant of the 141×141 minor equals `12230590464/244140625` and matches three stored mod-prime values; exact integer Bareiss on the Gram matrix gives all 141 leading principal minors positive (Sylvester criterion) and exact LDL pivots in `[2,6]`; fresh central-toron rebuild gives rank 135; exponent erratum and Cayley scaling records exact.
2. **Adaptive K=420 Ritz:** 155-cluster partition `0..420`, widths `≤ 6e-7`, parity totals 210/210, unique ground state; exact threshold `X³β₀=1` for failure and sheet endpoints; bracket width `< 1.2e-7`; exact rational exponential comparisons placing `Ω_allow(1)` in `(3273851/500000, 6547703/1000000)`.
3. **Transfer-matrix pairs:** fresh Cayley reconstruction of `H`, orthogonality, strict positivity, positive definiteness, characteristic polynomial equal to the claimed spectrum, trace equality through order `K`, exact nonzero mismatch at `K+1`, distinct Perron gap ratios.
4. **Abstract transfer-gap model:** exact rational exponential/logarithm enclosures certify the stated lower bounds and the finite-`S` gap interval `(0, a/S)`.
5. **Lean static audits:** allowed imports only, no `sorry`/`admit`/custom `axiom`/`native_decide`/`unsafe`/`implemented_by`, bounded elaboration options, and `#print axioms` line counts matching the pinned compile logs.

Every family comes with in-memory semantic mutations; all 24 are rejected by the same checking code.

## 4. Corruption controls

- **Runner-level:** byte-tamper detected by SHA-256 pin; semantic data tamper (rational spectrum `19 → 20`) rejected by the certificate script itself (exit 1, 58 PASS / 3 FAIL); forged summary line rejected while genuine accepted; injected `sorry`, `axiom`, `native_decide`, and `Mathlib` import rejected by the Lean static audit; unmodified control accepted.
- **Core-level:** 24/24 in-memory mutations rejected across all five families (wrong rank, flipped matrix entry, altered kernel vector, altered exact minor, truncated pivot list, wrong erratum gap, wrong central rank, altered ratio bound, altered threshold fraction, broken cluster partition, wrong sheet endpoint, shifted Ω interval, broken δ bracket, enlarged cluster width, altered eigenvalues, non-unit sign, altered trace, lowered model bounds, injected Lean defects).
- **Verifier-coverage note:** two draft mutations turned out to be mathematically non-tampering (flipping an eigenvector sign leaves `H diag(λ) Hᵀ` unchanged; perturbing a Cayley generator keeps `H` orthogonal and preserves the spectrum). They were classified as verifier-coverage findings, not seed errors, and replaced by genuine semantic mutations that are rejected.

## 5. Scope

- Exact rational Hessian/rank/erratum and heat-bath checks concern the actual 4D SU(2) Wilson action on the finite periodic `L=2` / finite torus only.
- Ritz/Ω and Lean cores concern the reduced flat-chart constant-mode `SO(3)`-invariant toron Hamiltonian `H_cl(β)`.
- Transfer-matrix pairs and gap-model constants are finite-dimensional or abstract model classes, not actual 4D SU(2) Wilson models.
- Reproducibility success is an integrity/computation claim. Actual 4D SU(2) Wilson continuum existence, infinite-volume thermodynamics, mass gap, and Clay remain **OPEN**.

## 6. Files

- `REPORT`/this public summary; manifest and SHA-256 sums; dependency list and machine-readable dependency map; clean-room runner and tamper controls; Lean audit; independent verifier; logs and JSON results for the build, rerun, fast subset, tamper controls, Lean audit and verifier.

Acknowledgements: the certificates are prior internal exact-computation results of the same project; no external unlicensed material was copied. External context (Clay status unsolved) is unchanged.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
