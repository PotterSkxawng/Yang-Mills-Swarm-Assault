# Independent Certified-Computation Audit: Interval, Ritz and Weighted-Coherence Certificates

**Scope.** This note reports an independent audit of exact, interval and spectral computations in the principal-box, constant-mode Ritz, and product-Gaussian weighted-coherence threads of the campaign. All audited objects are finite-dimensional benchmarks, finite-group toy transfer matrices, or exact model-class computations. The audit proves no new actual 4D SU(2) Wilson theorem; actual-Wilson `(P)_s`, `(CTL)_s`, `(B_tun)`, weighted `(W)`, `E` and the mass gap remain open.

## 1. Audit method

- A separate 110-digit directed-rounding `Decimal` interval implementation was written with independently coded `exp`, `log` and modified-Bessel `I_n` series and explicit geometric/factorial tail bounds.
- Exact `Fraction` arithmetic was used for polynomial interpolation of `det(xI-T)`, leading principal minors, Sturm chains, root multiplicities, finite-atom sums, finite-window trace identities, exact Taylor bounds for Ritz trace sums, and full-Gram weighted-coherence enumeration.
- Producer check scripts were rerun read-only and their outputs compared with stored certificates and reports. Four in-memory certificate corruptions were injected into the independent verifier and all were rejected.
- Producer corruption suites were rerun where available; full inertia/Wishart matrix construction for the Ritz certificates was checked through the producer verification scripts rather than rebuilt from scratch by the auditor.

## 2. Verdict table

| Computation | Audit result |
|---|---|
| Principal-box threshold brackets for `X_cont(s) = 1/8192` | Root brackets pass; stored `X_at_1` enclosures fail strict certification (erratum 1) |
| Principal-box tuning brackets, level energies, `X_N(1)`, atom counts | Pass independent containment and limit checks |
| Finite-group 8x8 transfer matrix: PSD, characteristic polynomial, Sturm counts, multiplicities, `T_cert = 15` | Pass exact independent checks; finite-window spectrum equality is definitional by construction |
| Constant-mode K=238 Ritz certificate (`a=6/5`, `beta=1`) | Mathematical claims pass; stored even-trace field carries a cache mislabel (erratum 2) |
| Constant-mode K=420 Ritz certificate (`a=11/10`, `beta=1`) | Passes independent trace/threshold recomputation from the exact brackets |
| Floor-compatibility and counterexample suite | Passes: 39334 checks, 0 failures; corrected q=2 limit and sign confirmed |
| Weighted coherence 8-star lower bound | Passes: `R_coh = n'^3`, `L = 2/(n'+8)`, `R_w = 2n'/(n'+8)`, `K_W >= 2` |
| Weighted coherence 4-star arithmetic | Fails full-Gram check: diagonal-only value corrected (erratum 3); claimed `K_W <= 2` upper-bound proof has a gap |
| Independent referee replication | Current revision passes: 1505 checks, 0 failures; all reported boundary corrections confirmed |

## 3. Explicit errata and corrected values

### 3.1 Decimal interval-arithmetic defect in the principal-box certificate library
- **Defect.** The interval library negates `Decimal` endpoints with Python's unary minus inside its negation and negative-multiplication branches. Unary minus is context-sensitive: it rounds to the ambient thread context (28 significant digits) before the 56-digit outward-rounded operation. Rounding is therefore not outward and endpoints lose digits.
- **Observed.** Stored `X_cont(1)` enclosures do not contain the true values:
  - SU(2): stored `[0.13121135596737220675141165385943451654656906262224987421, 0.13121135596737220675141165385943451654656906262225180970]` versus true `0.13121135596737220675141165385689287381640619760851192611...` (error `+2.54164e-30`).
  - U(1): stored `[0.57246838394690071367251173029992380113800233492962795664, 0.57246838394690071367251173029992380113800233492963201356]` versus true `0.57246838394690071367251173029987313739675335280393975460...` (error `+5.066e-32`).
- **Verifier masking.** The bundled verifier imports the same interval library and permits a `1e-30` padding on the `X_at_1` containment test, so it reports PASS on the defective enclosure.
- **Fix.** Replace unary minus with exact endpoint negation (`.copy_negate()`), regenerate the threshold certificate and report constants, remove the `1e-30` padding, and require strict containment.
- **Impact.** All threshold root brackets, tuning brackets, energy and `X_N` enclosures, atom counts and Sturm/PSD checks still pass the corrected strict arithmetic: their margins exceed the ~`1e-30` endpoint defect by several orders of magnitude. The mathematical conclusions stand; the strict machine-checked certificate claim requires regeneration.

### 3.2 Cached even-trace mislabel in the K=238 certificate
- **Defect.** The trace-lower-bound cache is keyed only by the scaling argument `X`, not by the state list. The even-only call at `X=1` therefore returns the cached 237-state total.
- **Observed.** The stored certificate/log field for the even 209-state trace prints `684.827802` instead of `671.583488`; the written report table already uses the correct value.
- **Independent values.** Even-only `B210_lb/delta_ub = 671.583488`; odd-sector contribution `13.244314`; full `B238_lb/delta_ub = 684.827802`. Threshold boundary: `X = 22449/10000` gives ratio `1.000403821 > 1`, `X = 22450/10000` gives `0.999908351 < 1`, with certified halfline `beta >= 10^12/11313344184849 = 0.088391194...`.
- **Fix.** Include the state-list identity in the cache key (or use separate caches), assert the even trace against the inherited value, and regenerate the certificate and log. B238 threshold claims are unaffected.

### 3.3 Full-Gram correction to the 4-star weighted-coherence value
- **Defect.** The 4-star checks used a diagonal-only numerator `sum_A (p_A sum_sigma c^2 - p_A^2 N_A^2)`, omitting cross-`A` Gram terms. The exact Wick Gram contains the compatible-union term `p_{A union B}`; for the 4-star its aggregate contribution is `-n'^3/4` in the numerator.
- **Independent exact values.** At `n'=4`: diagonal-only `S = 1048591/256`, full-Gram `S = 1044495/256`, `D = 16399/256`, `W-denominator = 6143/16`, giving
  - `R_coh(4-star) = 1044495/16399`,
  - `R_w(4-star) = 1044495/1572608`.
  The old diagonal-only values `1048591/16399` and `1048591/1572608` are superseded. At `n'=6`: `R_coh = 3976709/18437`, `R_w = 3976709/5308224` (old `3981317/18437`, `3981317/5308224`).
- **Consequence.** The 8-edge star identities (`R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)`, violation of Lemma L for `n'>8`, `K_W >= 2`) remain valid. The claimed sharp upper bound `K_W <= 2` based on the diagonal-only bound has a proof gap; the exact testbed weighted constant is open in `[2, infinity)` unless a full-Gram upper-bound proof is supplied. Reports and certificates should replace the 4-star constants and downgrade the upper-bound label.

## 4. Confirmations of corrected computations

- **Floor-compatibility suite:** current version passes 39334 checks with 0 failures. The true `delta = e^c - 1 = 1.220777633837710765035...e-4` agrees with the cited decimal to `3.5e-21`. For the q=2 benchmark the exact limit is `4 s_N` (not `8 s_N`), and `E_1^floor = 4 s_N (1 + 1/(3 N^4) + ...) >= 4 s_N`, with excess at most `4 s / N^4`.
- **K=420 Ritz certificate:** 72 contiguous two-sided rational brackets covering 420 levels (210 even + 210 odd) with an even singlet ground state. Independent trace recomputation at `X=1` gives `B_lb/delta_ub = 696.136142`; the threshold is `X = 224647/100000` with ratio `1.000034580 > 1`, next `X = 224648/100000` gives `0.999985017 < 1`, and `beta0 = 10^15/11337097192088023 = 0.088206000 < 883/10000`. Fixed-beta ratios reproduce `1.033651`, `1.012353`, and `1.003858`.
- **Referee replication:** current clean-room reimplementation passes 1505 checks with 0 failures. Its boundary corrections (`n'=2` collinear ratio `24/11 = (3/11)n'^3`; product-law ceiling ratio `2`; seam values `1/32, 2/9, 9/512, 1/384`; cross-`A` Gram witness `+1/8`) were confirmed independently. An earlier revision with a fixed two-edge product-law width produced two spurious failures; the current single-edge witness has local bracket `4/405` (the two-edge product is `16/6561`) and ratio `2`.

## 5. Remaining open items

- Regenerate the principal-box threshold certificate with exact endpoint negation and strict containment; remove verifier padding.
- Fix and regenerate the K=238 certificate/log fields; retain the verified total and threshold.
- Replace the 4-star weighted constants and either repair the full-Gram upper-bound proof for `K_W <= 2` or keep the exact constant open in `[2, infinity)`.
- Regenerate all producer logs from final script revisions and record script/log hashes to avoid stale-log citations.
- Actual 4D SU(2) Wilson statements remain open; no benchmark, finite-group, or product-Gaussian result in this audit is an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
