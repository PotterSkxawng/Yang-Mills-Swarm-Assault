# report - C23 X2 adversarial referee: kernel-checked report pair certificate, report Lean axiom audit, and exact independent replication

**Slot:** report (Campaign C23, X2 Adversarial/Red-Team 2) · **Wave:** report · **Date:** 2026-12-23
**Canonical labels:** `PROVED` (exact rational/finite algebra, kernel-checked or exact-arithmetic certified), `PROVED-CONDITIONAL` (reduction relying on quoted report-level reduction steps), `ERRATUM`/fidelity note, `OPEN` (actual 4D SU(2) Wilson; external Lean replay not re-run here).

---

## 0. Verdict card

1. **Residual product-Gaussian proof-gap audit (README report line 11) closes in favour of report: `C=1` is `PROVED` for the 4D product-Gaussian testbed.** The non-orthogonality objection of report is real and independently reproduced (`<W_{e,+},W_{ef,++}> = 1/8 * alpha!`), but report's pair certificate (PC) repairs the proof without `A`-seam orthogonality. I audited the proof line by line, verified the exact Gram formula (G) from direct multivariate Wick moments for 1-2 edges and degrees `m in {1,2,3}`, checked (PC) on all type pairs for supports `[1],[2],[1,1],[1,2],[2,2],[1,1,1]`, checked the quadratic inequality on exact feasible capacity samples, and **kernel-checked the full pair certificate in Lean 4** (`YM.W38_385.pair_certificate`). Actual 4D SU(2) Wilson `R_coh <= C n'^3` remains `OPEN`.
2. **Lean public-candidate audit (inbox snapshot): 13 slots, 23 files, 5,009 lines, 366 theorem/lemma declarations - all 23 files compile from a clean copy under pinned `leanprover/lean4:v4.37.0-rc2`; zero code `sorry`/`axiom`/`admit`/`unsafe`/`extern`/`implemented_by`.** All 366 declarations depend only on the standard kernel axioms `[propext, Classical.choice, Quot.sound]` or on no axioms, **except 3 declarations in report** that depend on local generated `_native.native_decide.ax_1_1` axioms because of `native_decide`. report's report already disclosed those local axioms; this audit **repairs them**: all three statements are proved by pure kernel `decide` in 0.2 s with zero axioms (`tripled_cube_counterexample_B_kernel`, `cubeFamily_k4_kernel`, `cubeFamily_k5_k7_kernel`).
3. **Independent exact replication: 23/23 PASS.** Direct Wick-moment verification of (G) for `m=[1],[2],[3],[1,1],[1,2]` (including cross-`A` 1/8); exact (PC) margins; polynomial sum-of-squares identity and grid; exact quadratic feasible samples; sharpness ratio `(2^m-2)/(2^m-1)` for `m=1..14`; explicit 4D cut-anchor count `n'^3` per sign for `n'=2,3,4`; report arithmetic; report fibre constants; report `K1*=1/2`; report seam row sum at even `n'=2,4,6,8` = `(47,1535,7439,20831)`.
4. **Statement-fidelity / CI gate.** (a) Hand-written `AxiomAudit.lean` files cover subsets (e.g. report audits 8 of 26 declarations; report audits all 17); generated per-declaration audit is the reliable CI gate. (b) `docs/FORMALIZATION.md` states the tree avoids `sorry`; public tree has 3 declared placeholder `sorry`s (`ChallengeV02/YMChallengeV02.lean:625`, `report/Target.lean:57,75`) - public wording needs the "declared placeholder" qualifier (corroborates report). (c) Recommend CI banning `native_decide` in kernel-only artifacts unless explicitly allowlisted with generated axioms printed. (d) External Lean replays (Goldstein qed3, bharathsrivats area law, ColinBundschu, an external public claim package) were not re-run in this slot; `OPEN` audit item (report/439/440 own the replay/CI support thread).

---

## 1. New kernel-checked Lean 4 core (`W38_385_RefereeCore.lean`)

Toolchain `leanprover/lean4:v4.37.0-rc2`, `import Init` only. Compile: `lean W38_385_RefereeCore.lean` → exit 0, no output. Axiom audit (`axiom_audit.log`): all 9 analytic theorems depend only on `[propext, Classical.choice, Quot.sound]`; the three repaired report theorems depend on **no axioms**.

Formalized chain:
1. `rat_sq_nonneg`, `rat_nonneg_of_mul_nonneg`: order helpers for `Rat`.
2. `two_pow_ge (n : Nat) : (2 : Rat)^n >= 1 + n` by induction.
3. `poly_core (c x y : Nat) (hc : 1 <= c)`:
   `2(c+x)(c+y) <= c(c+y)(1+y) + c(c+x)(1+x)`, proved from the exact identity
   `c(c+y)(1+y)+c(c+x)(1+x)-2(c+x)(c+y) = (x-y)^2 + (c-1)(c(x+y)+x^2+y^2) >= 0`.
4. `cross_bound`: under `Q_A,Q_B >= 0`, `Q_A(1+x) <= 1`, `Q_B(1+y) <= 1`,
   `c (Q_A(c+y) + Q_B(c+x)) >= 2 Q_A Q_B (c+x)(c+y)`.
5. `pair_numer_bound`: cross-multiplied report pair certificate
   `2 P Q_A Q_B (1-P) a b <= c [P Q_A(1-P Q_A) b + P Q_B(1-P Q_B) a]` with
   `a=c+x, b=c+y`, `0 <= P <= 1`, `0 <= Q_A,Q_B <= 1`, `Q_A 2^x <= 1`, `Q_B 2^y <= 1`.
6. `pair_certificate`: the full division-form certificate (PC) of report:
   \[
   c\left(\frac{d_A}{c+x}+\frac{d_B}{c+y}\right)\ \ge\ 2K_{AB},
   \quad d_A=P Q_A(1-P Q_A),\quad K_{AB}=P Q_A Q_B(1-P),
   \]
   obtained from `pair_numer_bound` by clearing the positive denominators `(c+x)(c+y)`.
7. Concrete cross-`A` identity/margin (`cross_A_gram_and_certificate_concrete`):
   `1/4 - (1/2)(1/4) = 1/8` and `C=1/4+3/32=11/32 >= 2K=1/4`; sharpness `m=2`: `(4-2)/(4-1)=2/3`.
8. Kernel repair of report (`fact385`, `cubeFamily385`): the three `native_decide` theorems re-proved by `decide`, zero axioms.

**Scope of the Lean theorem (`PROVED-CONDITIONAL` statement fidelity):** the Lean file formalizes the purely algebraic certificate (PC) and its supporting power/polynomial inequality. It does **not** formalize Gaussian measure spaces, cube geometry, the capacity double-counting step, or the quadratic-form summation; those report-level steps are audited in §2 and exactly replicated in Python. No actual-4D-SU(2)-Wilson statement is encoded or claimed.

---

## 2. Adversarial verification of the report product-Gaussian `C=1` repair (`PROVED`, testbed)

**Claim under audit.** For the 4D product-Gaussian straight-path testbed, all mean-zero coarse `g` satisfy `R_coh(g) <= n'^3` (sharp `C=1`), superseding earlier working reports's `OPEN`/`1 <= C* <= 2` status.

**Hostile checks performed.**

- **Cross-`A` non-orthogonality is real.** `replicate.py §A` builds the coarse Hermite vectors `lambda_e He_m(u_{e,±})` as exact rational multivariate polynomials (parity of `He_m` cancels all `sqrt(2)` factors) and computes Gaussian moments by exact Wick pairings. For `m=(1,1)` all 64 type-pair inner products match (G) exactly; `<W_{e,+},W_{ef,++}>/alpha! = 1/8`. This confirms report's counterexample to any literal `A`-seam orthogonality step, so any proof relying on that orthogonality would be invalid.
- **Proof of (PC) is correct.** Put `a=|A|, b=|B|, c=|A∩B| >= 1`, `x=a-c`, `y=b-c`, `P=P(A∩B)`, `Q_A=P(A\B) <= 2^{-x}`, `Q_B=P(B\A) <= 2^{-y}`. Then `d_A >= P Q_A(1-P)`, `d_B >= P Q_B(1-P)`, `K_{AB}=P Q_A Q_B(1-P)`. The bound reduces to `c(2^y/(c+x)+2^x/(c+y)) >= 2`, which follows from `2^t >= 1+t` and the sum-of-squares identity; `x=y=0` cannot occur for distinct compatible types because equal `A` with different signs is incompatible and equal `(A,sigma)` is the same type. Degenerate cases (`P in {0,1}`, `Q_A=0`, `Q_B=0`, `c=0` disjoint) are all trivial or handled by nonnegativity. The Lean proof `pair_certificate` formalizes exactly this chain without division-by-zero gaps.
- **Assembly inequality.** For compatible pairs use (PC); incompatible pairs have `K_{AB}<0` and `C_{AB}>=0`; disjoint pairs both vanish. Capacity at `(e,sigma_i(e))` gives `1-u_i >= sum_{j != i: e in A_j, sigma_j(e)=sigma_i(e)} u_j`; multiplying by `d_i u_i/|A_i|` and summing over `e in A_i`, then over `i`, gives `sum_i d_i u_i(1-u_i) >= sum_{i<j} C_{ij} u_i u_j`. Hence `sum_i d_i u_i - u^T K u >= sum_{i<j}(C_{ij}-2K_{ij})u_i u_j >= 0`. This is the correct quadratic-form step; `replicate.py §C` confirms it on 920 exact feasible capacity samples (none negative; worst slacks `75/676`, `1741/16928`, `35025/126736` for `m=[1,1],[1,2],[1,1,1]`).
- **Anchor counts.** Explicit half-link cube enumeration on tori `M=2n'` confirms `n'^3` anchors per cut sign for `n'=2,3,4` (`8,27,64`), supporting the capacity normalization `u=N/n'^3`.
- **Sharpness.** Single-edge ratio `(2^m-2)/(2^m-1)` verified for `m=1..14`, tending to 1; collinear two-edge pair attains `n'^3` (report).
- **Errata/status resolution.** report's `1 <= C* <= 2` is correct as an audit at its snapshot but is superseded by report's repair: its upper-bound argument is not sharp and its counterexample is neutralized by (PC). report's corrected finite pair values (including cross-`A` terms) are consistent; no new numerical conflict found.

**Residual caveat (not a gap in the testbed theorem):** the report's density/continuity extension from monomials to all `g in L^2(mu^c)` and the multihomogeneous orthogonality of `W_x(He_alpha)` were checked conceptually, not formalized in Lean; they are standard finite-chaos closure steps (same status as report's `PROVED` label). Actual-Wilson coherence remains `OPEN`.

---

## 3. report Lean package audit (`audit_lean.py` → `lean_audit.log`, `lean_audit_report.json`)

Method: copy every public-candidate `.lean` file in the report candidate inbox to a private sandbox; compile in dependency order with the pinned toolchain; strip comments and scan for `sorry`/`axiom`/`admit`/`unsafe`/`extern`/`implemented_by`/`native_decide`; then generate an audit file importing each module and running `#print axioms` on **every** `theorem`/`lemma` parsed from the source. No inherited script or log is trusted.

| Slot | File(s) | Lines | Thm/lem | Compile | Forbidden code | Axioms beyond standard |
|---|---|---:|---:|---|---|---|
| report | `YM/W38_032/Core`, `AxiomAudit` | 305 | 25 | PASS | none | none |
| report | `YM/W38_049_CTLCore` | 531 | 47 | PASS | none | none |
| report | `YM/W38_083/Core`, `AxiomAudit` | 377 | 24 | PASS | none | none |
| report | `YM/W38E100/TruncationCore` | 158 | 15 | PASS | none | none |
| report | `W38_117_Core` | 64 | 7 | PASS | **3 `native_decide`** | **3 local native axioms** (repaired §1 item 8) |
| report | `YM/W38_134/Core`, `AxiomAudit` | 323 | 34 | PASS | none | none |
| report | `YM/W38_168/Core`, `AxiomAudit` | 851 | 54 | PASS | none | none |
| report | `YM/W38_185/FibreCore` | 378 | 26 | PASS | none | none |
| report | `YM/W38_202/{Core,Optimizer,Tower,AxiomAudit}` | 565 | 17 | PASS | none | none |
| report | `YM/W38_236/Core`, `AxiomAudit` | 724 | 46 | PASS | none | none |
| report | `YM/W38_253/GaugeCompressionCore` | 314 | 29 | PASS | none | none |
| report | `YM/W38C16/{HarmonicCore,RationalCore}` | 319 | 38 | PASS | none | none |
| report | `YM/W38_391/TowerAll`, `AxiomAudit` | 100 | 4 | PASS | none | none |

Totals: 23 files, 5,009 lines, 366 declarations; 363 clean, 3 report `native_decide`; all files recompiled from source. Note report public dependency `YM.W37_377.Core` (which imports `YM.report.SDPIGramUpgrades` → `YM.report.SDPIGram`) was compiled from public tree sources for report; it too compiled cleanly. This audit also confirms report's claimed 8-theorem standard-axiom result and extends it to all 26 declarations in `FibreCore`.

**Fidelity finding.** Hand-written `AxiomAudit.lean` files list selected theorems, not all declarations (report has no separate audit file; 8 of 26 queried; report audits 7 of 25; report 10 of 24; report 10 of 34; report 7 of 46; report 17/17; report 4/4). The generated per-declaration audit in this slot closes that coverage gap; CI should compute the declaration list mechanically.

---

## 4. Independent exact replication (`replicate.py` → `replicate.log`, 23 PASS / 0 FAIL)

Pure stdlib `fractions.Fraction`; no imports of other agents' scripts; deterministic RNG seed.

- **A. Exact Wick Gram:** direct polynomial construction of `He_m(c_e)`, `lambda_e He_m(u_{e,±})`, `W_{A,sigma}` over `Q`; exact Gaussian expectation by double-factorial moments; 64/64 type pairs match (G) for `m=[1,1]` and `[1,2]`, 4/4 for `m=[1],[2],[3]`; cross-`A` `1/8` confirmed.
- **B. Pair certificate and core algebra:** all type pairs checked exactly for `m=[1],[2],[1,1],[1,2],[2,2],[1,1,1]` (margin >= 0, min 0); `2^t >= 1+t` for `t<=64`; exact identity `c[b(1+y)+a(1+x)]-2ab = (x-y)^2+(c-1)(c(x+y)+x^2+y^2)` and `>=0` grid `c=1..8, x,y=0..8`.
- **C. Quadratic form:** 400+400+120 feasible capacity samples exact (zero violations).
- **D. Sharpness:** exact `(2^m-2)/(2^m-1)` for `m=1..14`.
- **E. Anchors:** explicit 4D cube/half-link enumeration `(n', plus, minus) = (2,8,8),(3,27,27),(4,64,64)`.
- **F. Inherited constants:** seam row sum `64n'^3-216n'^2+248n'-97` = `47,1535,7439,20831` at `n'=2,4,6,8` (note: even `n'`; no error, just index set); report counts and inequalities; report `alpha_D*Lambda=kappa`, `alpha_D*D0=1`, `D0<1/16`; report `K1*=1/2` at `n0=2,a=0`.

---

## 5. Errata / OPEN items

- **E385-01 (upgrade, not error):** report `native_decide` axioms are unnecessary; all three theorems compile with kernel `decide` and no axioms. Replace in public artifact.
- **E385-02 (doc fidelity):** `docs/FORMALIZATION.md` no-`sorry` statement needs the declared-placeholder caveat for the 3 public placeholder `sorry`s (verified count 101 Lean files, 3 code `sorry`s in 2 files).
- **E385-03 (status update):** report product-Gaussian `OPEN`/`C<=2` status is superseded by report `PROVED C=1` (testbed); report's cross-`A` counterexample remains valid against literal seam orthogonality.
- **OPEN:** actual 4D SU(2) Wilson coherence/fibre/SDPI/Clay; Lean formalization of the measure/capacity/quadratic-assembly layer; external Lean replay audit (Goldstein qed3, bharathsrivats area law, ColinBundschu, an external public claim package); independent full beta^16/area-18 series recomputation (not attacked in this slot).

---

## 6. Credits and sources

Internal inputs (read-only): `NEXTGEN_SWARM_W38.md`; report README and report assignment; report report (product-Gaussian adjudication and seam constants); report report (pair certificate and product-Gaussian repair theorem); report report (cross-`A` Gram counterexample); report report; report report; report report; report audit; report public-candidate Lean submissions (read-only). External credits unchanged from the cited reports; no external code copied; no unlicensed material copied. Toolchain: `leanprover/lean4:v4.37.0-rc2`. Actual 4D SU(2) Wilson/Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
