# Rational finite core and exact certificate for the product-Gaussian coherence theorem (C=1)

**Scope:** Campaign C10 formalization/reproducibility deliverable. All kernel-checked results below are exact rational/finite algebra; the product-Gaussian sharp-C=1 statement is a model-class theorem (scalar product-Gaussian testbed), not a statement about the actual 4D SU(2) Wilson measure.

**Labels:** `PROVED` (Lean 4 kernel / exact rational algebra), `PROVED` (model-class product-Gaussian theorem), `COUNTEREXAMPLE` (non-Wilson class), `OPEN` (actual 4D SU(2) Wilson).

## 1. Summary

- **Lean 4 rational core: 54 kernel-checked theorems** in `lean/YM/W38_168/Core.lean` (imports only the rational baseline `YM.report.SDPIGram`, hence only `Init` transitively; no Mathlib; no placeholder declarations; no custom axioms; no native reduction). `lean/YM/W38_168/AxiomAudit.lean` prints axioms for all 54 theorems; every line in `axiom_audit.log` is `[propext, Classical.choice, Quot.sound]`, with no `sorryAx`. Compilation exits 0 with 0 errors (linter warnings only).
- **Independent exact certificate: 673 checks pass, 0 fail** (`checks.py`, pure Python stdlib): Lean audit, exact rational arithmetic, from-scratch Q(sqrt2) Gaussian Wick inner products, independent 4D closed-link geometry enumeration for n'=4,6,8, finite weighted Gram row-sum checks, dense reflection-positive common-mode growth table, and seam row sums.
- **Adjudication corroborated:** in the 4D product-Gaussian straight-path testbed the sharp full-space constant is C=1 (`R_coh <= n'^3`). Longitudinal adjacent pairs attain `R_coh/n'^3=1` exactly; transverse first-chaos values `1/11, 4/21, 9/34` match `2(1-2/n')^2/(3+10/n')`; transverse `He_2 He_2` values `13/37, 20/63, 95/282` are `<1`. The stale C=2 and C=10/9 claims are refuted by exact arithmetic.
- **Convention audit:** closed-link segment geometry vs site-based path-anchor counts are kept separate; the adjudicated pair table uses closed-link segments (fine link inside iff both endpoints inside). Seam fixed-cube Schur row sum is `W_actual=64n'^3-216n'^2+248n'-97` (`1535` at n'=4), not the raw-union `2145`.

## 2. Lean results (`lean/YM/W38_168/Core.lean`)

1. **Sign-Gram quadratic form and bound.** For a fixed seam set A, let the sign Gram have diagonal `D_T - D_C` and every off-diagonal `-D_C`. `gramQuad_eq` proves the double sum `sum_{i,j} G_{ij} n_i n_j` equals `(D_T-D_C) sum_i n_i^2 - D_C ((sum_i n_i)^2 - sum_i n_i^2)`. `sign_gram_bound` proves: if `D_C >= 0`, `D_T - D_C >= 0`, `0 <= M`, and `0 <= n_i <= M`, then
   `sum_{i,j} n_i n_j G_{ij} <= M (D_T - D_C) sum_i n_i`.
   `sign_gram_family_bound` sums this over orthogonal seam blocks; `sign_gram_coherence_ratio` gives `Num/Den <= M` when `Den>0`. With `M=n'^3` this is the finite rational reduction `R_coh <= n'^3` of the product-Gaussian theorem.
2. **Sharpness arithmetic.** `singleEdgeRatio m = (2^m-2)/(2^m-1) = 1 - 1/(2^m-1)` for m>=1 (`singleEdgeRatio_eq_sub`), strictly increasing (`singleEdgeRatio_lt_succ`), `<1`, with gap bound `1 - r_{k+1} <= 1/2^k`; exact values `0, 2/3, 6/7, 14/15, 254/255, 1022/1023` for m=1,2,3,4,8,10. `collinear_exact` proves `(p^3/2)*p^3 = p^6/2` (i.e. N=D*p^3, so R_coh=p^3 exactly for N=p^6/2, D=p^3/2). `alignedPair_eq_original` and `staleW116_eq_original` identify the exact aligned-pair formula `2(1-2/p)^2/(3+10/p)` and the stale formula `2(1-2/p)^2/(1+14/p)`; exact values at p=4,6,8 are `1/11,4/21,9/34` vs `1/9,4/15,9/22`; `alignedPair_lt_two_thirds` holds for p>=2; `aligned_lt_stale` for p>2; `staleW116_gt_one_at_64` proves `1 < stale(64) = 961/624`, while `aligned(64) = 961/1616`.
3. **Wilson leading channel.** `wilsonV2_eq` and `wilsonV2_lt_cube` prove `R_coh^(2) = p^2(2p^2-2p+1)/(2p-1) < p^3` for p>1; `wilsonV2_ratio` gives ratio `1-(p-1)/(p(2p-1))`; values `400/7, 7232/15, 123136/31` at p=4,8,16 with ratios `25/28, 113/120, 481/496`. The weighted quotient `q2(p)=(2p^2-2p+1)/(128(p+1)(p+3))` satisfies `1/64 - q2(p) = (10p+5)/(128(p+1)(p+3)) > 0` (`q2_correction`, `q2_lt_one_over_64`), with `q2(4)=5/896`, `q2(8)=113/12672`; this confirms the corrected `1/64` against the stale `1/16`.
4. **Dense reflection-positive common-mode model.** `denseDerivation` proves the exact algebraic identity `||sum w||^2/(M||w||^2) = 3M(N-V)/(3N-V)` for `0<V<N`, `M>0`. `denseRcoh_16_1_16` gives `720/47` at (N,V,M)=(16,1,16). `denseTorusN4_growth` gives at minimal 4D torus L=n'+2, n'=4 (N=1296,V=16,M=1296): `R_coh=155520/121`, `R_coh/n'^3=2430/121>1`. In checks, the minimal-torus ratio grows `20.08, 19.20, 24.95, 39.43, 69.67, 253.21, 988.46` at n'=4..1024, with `R_coh/n'^4 -> 45/47`. This is a class-level `COUNTEREXAMPLE` in a nonlocal reflection-positive Gaussian model, not a Wilson counterexample.
5. **Seam row-sum arithmetic.** `Rw(p)=(p-1)^4-(p-2)^4=4p^3-18p^2+28p-15` (`Rw(4)=65`, stale printed polynomial `175`); `W_actual(p)=64p^3-216p^2+248p-97` equals the shifted form `64s^3-24s^2+8s-1` at `s=p-1`, with values `47,1535,7439,20831` at p=2,4,6,8. `seam_rowsum_refute` proves `1535 != 2145` (raw union polynomial), and `per_offset_le_Wactual` proves `16 Rw(p) <= W_actual(p)` for p>=2.

## 3. Independent exact checks (`checks.py`, 673 pass / 0 fail)

- **Lean audit:** only import `YM.report.SDPIGram`; no banned tokens in code; no axiom declarations; all 54 theorems audited; standard axioms only; compile log error-free.
- **Exact rational arithmetic:** single-edge ratio m<=20; aligned/stale formulas up to n'=10^6; report formula refutation; joint `He_2He_2` norm `15/64` and sign correlation `-1/15`; collinear exact; Wilson V2 values and `q2` correction p=4..2048; dense RP derivation for 8 triples; seam row sums p=2..39.
- **Q(sqrt2) Wick audit:** explicit Hermite polynomial construction of `W_{A,sigma}` in independent Gaussian variables c,d and exact Gaussian moments. Single-edge m=1,2 and two-edge pairs (1,1),(1,2),(2,2),(2,3): diagonal `D_T-D_C`, off-diagonal `-D_C`, distinct-A seam blocks orthogonal, `D_T-D_C = lambda^2(1-lambda^2) alpha!`.
- **Geometry enumeration (closed-link segments):** L=n'+4, n'=4,6,8; single-path cut `128,432,1024` (`2n'^3`) and per-sign `64,216,512` (`n'^3`); both-inside `(n'-2)n'^3`; touched `n'^4`. Pair nonzero cubes: longitudinal `128,432,1024`; transverse `192,576,1280`; all `N(A,sigma) <= n'^3`. Exact coherence ratios:
  - longitudinal adjacent: `He_1He_1 = He_2He_2 = He_1He_2 = He_3He_3 = 1` for n'=4,6,8;
  - transverse: `He_1He_1 = 1/11, 4/21, 9/34`; `He_2He_2 = 13/37, 20/63, 95/282`; `He_1He_2 = 1/5, 16/63, 31/98`; `He_3He_3 = 415/959, 508/1533, 663/2170`.
- **Weighted Gram row-sum bound:** exact checks for symmetric weights with row sums <= B and `G_{ij} <= omega_{ij}(d_i+d_j)/2` imply `sum G_{ij} <= B sum d_i` (K=2,4,8,12).

## 4. Scope, errata, and open items

- **Confirmed:** sharp product-Gaussian C=1 (`R_coh <= n'^3`); single-edge limit `->1`; collinear saturation; aligned transverse ratio `->2/3`; Wilson `V_2` ratio `->1`; weighted quotient `->1/64` (not `1/16`); `W_actual` row sum `1535` (not raw union `2145`); `R_w` polynomial `65` at n'=4 (not `175`).
- **Rejected stale:** report C=10/9; report C=2 and its pair formula; earlier working reports Wilson `1/16`; report misprinted `R_w` polynomial; `2145` as fixed-cube Schur row sum.
- **Convention note:** report's auxiliary site-based count "both half-link bases inside cube `(n'-1)n'^3`, touched `(n'+1)n'^3`" differs from the closed-link segment count `(n'-2)n'^3` / `n'^4`; the cut count `2n'^3` and per-sign count `n'^3` agree, and the adjudicated pair nonzero counts and ratios match the closed-link segment convention exactly.
- **OPEN:** actual 4D SU(2) Wilson all-g/all-order/all-intermediate-law `R_coh <= C n'^3`, weighted coherence (W), seam orthogonality and common-mode elimination, higher-order Wilson channels, and higher-order V2 channels. Lean formalization of the full analytic Hermite/Wick derivation and the general abstract weighted Gram row-sum lemma remain open (the latter is checked only in finite exact tests here).

## 5. Files

`lean/YM/W38_168/Core.lean`, `lean/YM/W38_168/AxiomAudit.lean`, `checks.py`, `checks.log`, `compile_core.log`, `axiom_audit.log`. Reproduce with Lean 4.37.0-rc2 after compiling a local copy of the baseline `YM/report/SDPIGram.lean` as an olean and running `python3 checks.py`.

**Final status labels:** Lean rational/finite core and exact arithmetic identities: `PROVED` (kernel-checked, standard axioms). Product-Gaussian all-chaos sharp C=1: `PROVED` (model-class; independently audited here). Dense RP common-mode `R_coh/n'^3 -> infinity`: `COUNTEREXAMPLE` (non-Wilson class). Actual 4D SU(2) Wilson coherence, weighted (W), seam/common-mode control: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
