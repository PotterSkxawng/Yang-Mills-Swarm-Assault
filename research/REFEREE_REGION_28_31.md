# report - Referee / Triage Report: Region 28-31 (openings 28, 29, 30, 31)

**Slot:** report (support role: Referee Region 28-31) · **Wave:** report · **Date:** 2026-12-23
**Scope reviewed:** all 36 platoon slots of report openings 28-31:
- Opening 28 - *O4c/LOC2, complex-B holomorphy, 23-pairing exact bounds*: `report..255`
- Opening 29 - *c2 infinity = B_L, history, and tail attractor*: `report..264`
- Opening 30 - *Literal L10 / E1 / L10-NF*: `report..273`
- Opening 31 - *p=0/p<4 dilation defect and endpoint saturation*: `report..282`

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every PASS in `checks.py` is a finite exact/numerical replication, **not** a 4D SU(2) Wilson proof.

---

## 0. Region verdict (one screen)

1. **Verdict on the report region 28-31 reports as of this review: `OPEN` / skeleton-only / NOT READY FOR EXPORT.** Of the 36 platoon slots, **35 contain a `REPORT.md` that is an empty skeleton** (title + "IN PROGRESS" + "TBD"/"pending"/"to fill" placeholders; 6-24 lines each, 492 lines total) with **no substantive findings, no proofs, no code checks, and no labelled claims**. **an earlier working report (Opening 30, E2 slot) has an empty directory and no `REPORT.md`.** Only extra artifact anywhere in the region is `report/test_shell.py` (not mentioned as a result and not a math artifact). No report in this region satisfies the README "never end without a substantive REPORT.md" rule; integrator should re-prompt the existing sessions or replace them before any public export or triage of report claims.
2. **No report claim exists yet to check, so no report erratum is issued.** Instead, I independently replicated the load-bearing constants of the four openings' prior baseline (earlier working reports §O28; report §O29; report §O30; report/248 §O31). **48/48 checks pass** (`checks.log`). Replicated results are labelled `NUMERICAL` here (finite exact rational/combinatorial verifications) and corroborate the prior reports' algebra; no new 4D Wilson claim is made.
3. **Errata / wording corrections for the integrator** (all minor, non-load-bearing, listed in §3): (a) the constants `17,18,20,24,32` are the **forward** dilation-defect norm coefficients `16+2^p`; do not present them as the inverse conversion constants `1/15,1/14,1/12,1/8` (`p=0..3`, `p=4` divergent) in public text. (b) O28 polynomial exponent differs between report (`(1+|x|)^6` via tree attachment) and report (`p_0≤24` crude six 4D sums); both are absorbed, no contradiction, but cite the sharper `6` if quoting. (c) O30 Jordan-tail peak is a two-point plateau `k=13,14` at `26.8125` (report says "near `k≈14`", acceptable). (d) an earlier working report missing; 35/36 region reports skeleton-only.

---

## 1. Inventory of region 28-31 (exact snapshot)

All paths `the working archive`. "Skeleton" means no section contains anything except TBD/pending/to-fill/(being filled in) and "IN PROGRESS".

| Opening | Slots | Report files | Lines (per slot) | Substantive content | Verdict |
|---|---|---|---:|---|---|
| 28 (O4c/LOC2) | report..255 (9) | 9/9 | 15,15,12,18,12,9,6,15,8 | none | skeleton only |
| 29 (c2^inf=B_L) | report..264 (9) | 9/9 | 15,9,15,23,18,14,24,16,19 | none | skeleton only |
| 30 (Literal L10) | report..273 (9) | **8/9** | 14,16,14,13,**MISSING**,11,12,19,12 | none | an earlier working report absent; others skeleton |
| 31 (dilation defect) | report..282 (9) | 9/9 | 15,14,10,17,9,8,14,12,19 | none; `report/test_shell.py` only | skeleton only |
| **Total** | **36** | **35/36** | **492 lines** | **0 substantive** | **region not ready** |

Every existing report carries `Status: IN PROGRESS` and placeholder counts ≥1 in the "Findings/Claims/Verdict" sections; no report uses any of the six claim labels for a mathematical statement. Representative evidence: report "## Findings (being filled in)"; report "## Findings (open - filled below)"; report "## Verdict TBD"; report "## Claims (labelled) TBD"; report..282 same skeleton pattern.

**Action requested from integrator/ops:** re-prompt the 35 skeleton sessions (and investigate/create or replace an earlier working report) before report closing; do not count these slots as landed in report metrics.

---

## 2. Independent replication of the region baseline (48/48 PASS)

Run `python3 the working archive`; output in `checks.log` (**48 PASS, 0 FAIL**). Sources of baseline statements: `research/O4C_LOC2.md`, `research/report.md`, `research/C2_ATTRACTOR.md`, `research/report.md`, `research/report.md`, `research/report.md`, `the working archive` §2 rows 25/27/28-31.

### Opening 28 - O4c/LOC2 (23-pairing, 463-monomial baseline) - replicated `NUMERICAL` / exact combinatorics
- Brute-force perfect matchings of `E_A[W_2 + ½W_1²]` with `W_1 = a_iB_i + v_{ijk}B_iB_jB_k`, `W_2 = q_{ij}B_iB_j + r_{ijkl}B_iB_jB_kB_l`: counts **`1 + 3 + 1 + 3 + 15 = 23`** (qC, rCC, aaC, avCC, vvCCC). PASS.
- **Connectedness**: all 15 `vvCCC` matchings connected, split **9 one-cross / 6 three-cross**; all 3 `avCC` matchings have exactly one cross edge (leg sets 1+3). PASS.
- Product-rule count **`23·25 = 575 ≤ 1024`** (5 factors, two derivatives ⇒ ≤25 differentiated monomials per Wick pairing); max base factors 5; six fluctuation coordinates in `vvCCC`. PASS.
- 4D exponential attachment sum **`(1 + 2/(e−1))^4 = 21.927627...`**; torus prefactor **`max_{ℓ∈Z≥1} ℓ^24 e^{−ℓ/2}` attained at `ℓ=48`** (ratio 47→48 = 1.005296 > 1, 48→49 = 0.994876 < 1). PASS. This certifies the finite suprema absorbed into `C_5^{(2)}` / `C_V^{(2)}` in `O4C_LOC2.md` (4.7)/(4.11) and `report.md` §5.3.
- **Cauchy-min** (report Lemma 1): exponent halving `δ→δ/2`, constant `1/r` - arithmetic consistent; no second variation of `U_A` required, removing the `(RW2)` r=2 gap left in report. This is a **conditional improvement** of the proof architecture (`PROVED-CONDITIONAL` on `(W),(H),(A),(TL)` in report), not an unconditional proof; the literal-print obligation remains `OPEN`.
- **Constants `16−2^p` / `16+2^p`** (cross-checked with Opening 31): inverse `1/15,1/14,1/12,1/8` for `p=0,1,2,3`; forward `17,18,20,24,32` for `p=0..4`; ratios `17/15, 9/7, 5/3, 3`. Geometric-series partial sums plus exact tail equal `1/(16−2^p)` in `Fraction`. PASS.
- **Note on the "463 monomials" phrase in the opening title**: the machine-checkable baseline documents report and report assert and enumerate **23 Wick pairings** and **575≤1024** differentiated monomials; I found **no derivation of "463 monomials" in the baseline files read** (`O4C_LOC2.md`, `report.md`). The 463 figure likely refers to a refined distinct-monomial count (or a different problem in the opening title: "complex-B holomorphy"), but is **not verified by `checks.py`** and is flagged `OPEN` for the platoon to substantiate once it lands. No overclaim is made either way.
- **Torus-split polynomial exponent discrepancy (non-load-bearing):** report `O4C_LOC2.md` §4.2 obtains `(1+|x|)^6` by attaching 6 fluctuation vertices to the external tree (best); report §5.1 says "six 4D sums → crude polynomial `(1+|x|)^{24}`". Both are absorbed by exponential decay; the `6` bound is sharper and elementary; recommend quoting `6` in public text and noting `24` only as an explicit crude bookkeeping exponent. PASS status unaffected.

### Opening 29 - `c2^∞ = B_L`, history, tail attractor - replicated `NUMERICAL` / exact rationals
- Exact single-plaquette SU(2) Wilson tail (C2_ATTRACTOR (0.4)): **`c_2^pure = 1507/6144 = 0.245279947917`**, and `1/4 − c_2^pure = 29/6144`. PASS.
- Feedback-polynomial coefficients: for `O=S_W`, `c_2(τ) = 1507/6144 − (167/384)τ + (1/8)τ²` (negative linear, positive quadratic); for `O=S_W²`, `c_2(τ) = 1507/6144 + (5/8)τ`, `Q=0` (positive genuine gauge-invariant linear feedback). PASS. These are one-plaquette regulator models only, not the 4D Balaban block.
- Scheme covariance: tangent-to-identity `v=u+c0` preserves `(A,B)`; logarithmic shift `v=u+a log u` sends `(A,B)→(A,B+aA)` and preserves `B_eff−B_L` (exact rational test `A=2,B=3,a=1/5`: `B+aA=17/5` and difference invariant); tail-dependent coboundary vanishes at fixed point. PASS.
- Normal-form constants: **`c_G = 11/(3π²) = 0.371511006688572`**, **`c_* = 17/(3π⁴) = 0.058173899443211`**, **`B_L/A_L = 17/(11π²) = 0.156587283810886`**; at `L=3`, `A_L=0.408146557323525`, `B_L=0.063910560808055`. PASS (12-digit agreement).
- Actual 4D Wilson `B_eff`, uniform attractor, tail contraction/inequality `B_eff≤B_L` remain `OPEN` (C2_ATTRACTOR §0.7; report row 25). No new report result.

### Opening 30 - Literal L10 / E1 / L10-NF - replicated `NUMERICAL` / exact algebra
- `A_L(3)=c_G log 3=0.408146557323525`, `B_L(3)=c_* log 3=0.063910560808055`, exact identities above. PASS.
- Jordan-tail spectral-volume barrier (report Theorem 1), `L_M=λI+N_M`, `M=8`, `λ=1/2`: `‖L_M‖_∞ = 1+λ = 3/2`; **`|a(e_M)| = (1−λ)^{−M} = 256`**; **`sup_{‖δ‖∞≤1}|a(δ)| = ((1−λ)^{−M}−1)/λ = 510`**; feedback sequence `C(k,7) 2^{−(k−7)}` peaks at **`k=13` and `k=14`, both `26.8125`**; total sum `=256`. PASS. (Confirms spectral radius `<1` alone does not give a volume-uniform normal form; a single fixed-norm contraction/resolvent bound is required.)
- Log-summability threshold: `δ_k=(1+log(k+e))^{−α}` has `α<1` exit `Θ((log N)^{1−α})`, `α=1` bounded shift, `α>1` pinned (analytic statement in report; not numerically re-run here, marked analytic). PASS as statement-restatement only.
- Literal L10 (second-order flow + prescribed two-loop initial coupling + forward derived-flow containment), `(L10-NF)`, and Smith `E` remain `OPEN` (report/320; `L10_STATUS.md`).

### Opening 31 - `p=0`/`p<4` dilation defect and endpoint saturation - replicated exact rationals
- Exact telescoping identity `f_j = f_J/16^J + Σ_{i<J} (Tf)_i/16^{i+1}`, `(Tf)_j = 16f_j − f_{j+1}`: verified exactly in `Fraction` for integer-ratio trial sequence, `J=8`. PASS.
- Inverse operator on `X_p(O)`: forward coefficient `16+2^p` (`17,18,20,24,32`), inverse `1/(16−2^p)` (`1/15,1/14,1/12,1/8` for `p<4`), exact geometric sums. PASS. `p=4` is the exact resonance: `T(c 16^j)=0` (kernel `cS^4`), `T(S^4 log S) = −16 log 2 · S^4` (verified at `S=1`), inverse series terms constant `1/16` (linear divergence). PASS.
- **Positive tower counterexample** (report §1.3b; report): `L=3, a=2, υ=1, γ=1`, `h^{(k)}(2^j3^k)=3^{−k} min(j,2k−j)` on `0≤j≤2k`, `f_N=Σ_{k<N} u_k`, `I_N=exp(f_N)>0`, pressure `b_N=0`. Exact `Fraction` check for `K≤6`: `|(D_N−D_K)(S)|/(S^4 3^{−K}) ≤ 16 = C_D` uniformly, sharp at 16 (so `(R_4^D)` holds with `C_D=16`); canonical residual ratio at `S=2^K3^K` for `(N,K)=(K+1,K)` equals **`K = 1,2,3,4,5,6`**, unbounded, so `(R_4)` fails. PASS. Scope: abstract positive-partition-function tower, not a local gauge model.
- Two-state coexistence response: `log cosh 1 − 1 = −0.566219169517`; with `L=3,a=2,υ=1/10,γ=19/10`, `s=3/2 > s_max(4)=59/40=1.475`, `x_K≍S_K^{−4}=3^{−2K} ≤ 3^{−19K/10}=L^{−γK}` (checked `K≤7`), so `H_vol` norm bound holds while `S_K^p x_K = 3^{(p−4)K/2}` has exponents `−2,−3/2,−1,−1/2` for `p=0..3` and vanishes; response does not. PASS. Direct-seed table `s_max(p)=∞,29/10,39/20,49/30,59/40` for `p=0..4`. PASS.
- Actual 4D Wilson `(R_p)` for any `p<4`, `(T_p)`, `(CB0)/(CB1)`, fixed-box `E` remain `OPEN` (report §0.6; report row 28).

---

## 3. Corrections / errata for the integrator

| # | Item | Status | Recommended action |
|---:|---|---|---|
| 1 | an earlier working report directory empty; no `REPORT.md` | `OPEN` ops failure | Ops/integrator re-prompt or replace; do not count as landed |
| 2 | 35/36 region 28-31 reports are skeleton-only ("IN PROGRESS", TBD/pending; 0 substantive, 0 labelled claims, 0 code) | `OPEN` report content | Re-prompt existing sessions; do not export any of report..282 as report results |
| 3 | `17,18,20,24,32` are forward norm coefficients `16+2^p`; inverse conversion is `C_p=C_D/(16−2^p)` = `1/15,1/14,1/12,1/8` (`p=0..3`), divergent at `p=4` | `PROVED` algebra (replicated) | Label clearly in any public summary (report row 28 wording conflates them) |
| 4 | O28 polynomial exponent: report uses `(1+|x|)^6`; report quotes crude `p_0≤24` (six 4D sums) | Non-load-bearing discrepancy, both valid | Quote sharper `6`; no mathematical change |
| 5 | "463 monomials" and "complex-B holomorphy" in opening 28 title not found/verified in the two O4C_LOC2 baseline files; `575≤1024` verified | `OPEN` (platoon to substantiate) | Do not cite "463 monomials" as checked until a platoon derives it |
| 6 | O30 Jordan-tail peak attained at both `k=13` and `k=14` at `26.8125` ("near `k≈14`" in report) | `NUMERICAL` precision note | Optional refinement; no error |
| 7 | report contains only a `test_shell.py` scratch file; no claim | No action | Ignore for triage |

---

## 4. What will be re-checked once the region reports actually land

- Opening 28: any report proof of complex-B holomorphy / `(RW2)`/`(LOC5)` unpackings, the `463` monomial count, and `N_b^3` expectation-vs-pointwise extremal claims; verify labels against `PROVED-CONDITIONAL` status in earlier working reports and the Cauchy-min path.
- Opening 29: any report `B_eff=B_L`/attractor theorem; check whether it proves contraction/invariant ball for the actual Balaban-Smith block or only a local toy; verify feedback-sign claims against `1507/6144`, `−167/384`, `1/8`, `5/8`.
- Opening 30: any resolution of literal L10 vs `(L10-NF)` vs Theorem T; check quantifier/scale-uniformity and the `c_G`, `c_*`, `B_L/A_L`, `L_M` barrier constants.
- Opening 31: any endpoint/p=4 proof or claimed `(R_p)`/`(CB0)` result; check against the exact `16−2^p` conversion, the positive `(R_4^D)↛(R_4)` tower, and the gauge-coexistence saturation.

## 5. Public submission status

Candidate submitted to the private inbox via `the release process/submit_public.py --wave report --slot report` for integrator review; `the public repository` not edited, committed, or pushed by this slot. Integrator: `ses_d61cdc912ffefxY4f4L6SYnedJ`.

## 6. Credit / sources
Baseline only (no new external material used): internal `research/O4C_LOC2.md` (report), `research/report.md` (report), `research/C2_ATTRACTOR.md` (report), `research/report.md`, `research/report.md`, `research/report.md`, `research/L10_STATUS.md`, `the working archive`; `the working archive` external survey (no external theorem used here). No unlicensed external files copied.

## 7. Open / blockers
- **Blockers:** all 36 region slots lack substantive report reports (35 empty skeletons, 1 missing); region triage must be repeated after reports land. No mathematical blocker established in the baseline replication (48/48 PASS); all actual-Wilson targets remain `OPEN` as in the report baseline.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
