# Reproducible finite rational core for UV step-invariance: exact block-spin step-dependence, threshold counterexample arithmetic, and axiom-free Lean 4 certificates

## Summary

This note reports a clean-room reproducibility package for the strongest finite/rational statements relevant to the step-invariance question for second-moment constants in the constructive Yang-Mills route. Everything here is exact rational arithmetic, source-text line-locking, or finite Lean 4 kernel checking. No actual four-dimensional SU(2) Wilson theorem or counterexample is claimed.

### 1. Exact step-dependence in the 1D periodic quartic block-spin model

For the periodic 1D quartic block-spin hierarchy with block factor `L=2`, quartic coupling `λ=1`, `M_c=4` coarse sites, and depths `j=0,1,2`, an independent exact-`Fraction` implementation (bordered Lagrangian linear-response solve plus constraint-kernel Gram inverse, not importing earlier code) reproduces:
- `b_0 = 17/72`, `b_1 = 3624365/3258288`, `b_2 = 1362750495/305166356`;
- exact second-variation rows `row_0=(-323/288, 0, 17/288, 0)`, `row_1=(-19503169/6516576, -6089/53856, 2180567/6516576, -6089/53856)`, `row_2=(-47693570117/4272328984, -40011879/99356488, 181609101/137817064, -40011879/99356488)`;
- `0 < b_0 < b_1 < b_2`, `b_1-b_0 = 2855047/3258288 > 7/8`, `b_2-b_1 = 626258325505/186761809872 > 3`, `b_1/b_0 > 4`, `b_2/b_1 > 4`;
- fixed-depth composite coefficients `B_2 = 663475/383328` and `B_3 = 589995063/78752608`, with level coefficients `b_0^{(2)}=366395/592416`, `b_0^{(3)}=89197537863/70225848352`, `b_1^{(3)}=21025495753527/11973507144016`, pairwise distinct; constant-functional fits `B_n = n b` are rejected.

This is an exact model-class counterexample to uniform step invariance `b_j ≡ b`; it is not Balaban's 4D SU(2) Wilson operator.

### 2. Exact arithmetic of the M=32 threshold counterexample

At `M=32`, `A=10^{-8}`, `U_*=1`, `C_r=A/(8·2^{32})`, `C_v=4·2^{32}C_r=A/2`, `u_0=3269017`, `r_0=3u_0/5`, exact rational checks (with a positive-term atanh-series rational lower bound `ln(3269017)>14.999999886`) confirm all printed `U_*`-thresholds, the remainder bound `r_0 < C_r u_0^{-2}(1+\ln u_0)^{32}`, and the exact orbit `u_1=2u_0/5-10^{-8}`, `u_2=u_1-10^{-8}` with `u_1/u_0=0.4<1/2` and `|u_0-u_1|/K>1.96·10^{14}` for `K=A+C_r`; the residual bound still holds. Exact rational enclosures give `e^{15}∈(3.269017·10^6,3.269018·10^6)`, `Φ(e^{15})=16^{32}e^{-30}∈(3.1·10^{25},3.3·10^{25})` and `f(e^{15})/f(4)>3.47·10^{14}`. The defect is the `U_*`-only margin; the repair `U_*≥e^{M/2-1}` (or replacing `u^{-2}(1+\ln u)^M` by its supremum `Φ(U_*)`) excludes this witness and does not affect the physical route where `U_*~10^{29.8}`.

### 3. Source line-lock

The pinned Smith TeX snapshot (`sec03.tex`, SHA-256 `513bc045…5142`, 4022 lines) defines `log Z^{(k)}`, `b_j=c[\log Z^{(j)}]` (line 1339), and `Δ^{(j)}` per step (lines 188, 1412, 1566, 1577), states rescaling invariance of `c` (line 1323), and prints `(DS1)` at line 727; it never prints `b_j=b`. Mutating or dropping line 1339 is detected by the same anchor predicate.

### 4. Lean 4 kernel-checked cores and axiom audit

A self-contained Lean 4 file (import `Init` only; pinned toolchain `leanprover/lean4:v4.37.0-rc2`) encodes exact rational-pair arithmetic over `Int` and kernel-checks 32 theorems: the exact `b_0,b_1,b_2` values from the exact rows, positivity, strict increase, gaps `>7/8` and `>3`, ratios `>4`, non-equality/step-invariance failure, composite sums and distinctness, and the earlier report witness rational arithmetic (`C_v=A/2`, `K` identity, `u_1` ratio failure, step size `>K` with ratio `>10^{14}`, crude residual bound, mutation non-violation). Compilation exits 0 with empty output; `#print axioms` reports all 32/32 theorems **do not depend on any axioms** (no `propext`, no `Classical.choice`, no `Quot.sound`, no `sorryAx`, no `native_decide`). A second self-contained Lean 4 file kernel-checks the depth-0 model-to-row certificate (fine sites `n=8`, block `B=2`): the four explicit rational response vectors `phi_0..phi_3` satisfy the block-average constraint and cycle-Laplacian stationarity; the kernel Gram matrix `G=circulant(6,1,0,1)` satisfies `G·H=96 I_4` for an explicit integer `H=96 G^{-1}`, giving weights `w_i=17/96`; the second-derivative row equals `(-323/288, 0, 17/288, 0)` and `b_0=17/72`. Its 17 theorems use only standard axioms at most (6 axiom-free, 11 using `[propext, Classical.choice]`; no `sorryAx`/`native_decide`). A static scan of all Lean sources finds no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, or `#eval` in code; fresh copies with injected `sorry`, custom `axiom`, `native_decide`, or an import of Mathlib are rejected, as are forged axiom-log lines, missing `#print axioms` lines, and a semantic row-target tamper. The existing scalar coboundary core `lean/YM/report/C12Core.lean` (27 theorems) freshly compiles with exit 0 and zero forbidden tokens.

### 5. Dependency pins and corruption controls

The reproducibility manifest pins 20 frozen inputs by SHA-256 (the frozen opening ledger `923c8a39…77b`, the Smith TeX and text snapshots, seed scripts/reports for the exact block-spin computation and threshold counterexample, and the pinned scalar Lean core). All 20 pins verify. Eleven clean-room mutation/tamper controls (sign-flipped weights, dropped nested term, wrong block normalization, `λ`-scaling, wrong distance vector, false invariance claim, witness mutation, pin tamper, forged summary, injected `b_j=b` source line, dropped source line) and nine Lean injection/tamper controls (plus positive scanner controls) all reject as expected. Overall: clean-room script 88/88 checks PASS, Lean audit 37/37 checks PASS.

### Scope

All results are finite-dimensional model-class or abstract scalar facts, source-text locks, or finite Lean rational arithmetic. Actual 4D SU(2) Wilson step invariance `b_j≡b`, `(SI+)`, `(E1)`, UV-OS continuum, and mass gap remain open.

**Credits.** Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0 (unrefereed snapshot); T. Bałaban CMP series as cited in the seeds; no external code copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
