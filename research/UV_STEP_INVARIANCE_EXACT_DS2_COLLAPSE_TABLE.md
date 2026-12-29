# Cumulative increment bound does not force step equality: exact countermodels, collapse algebra and certified constants for UV step invariance

## Summary

On the printed Balaban-Smith trust base, the one-loop increment coefficients `b_j` are defined per step by `b_j = c[log Z^{(j)}]`, while the printed theorem controls only the cumulative sum `B_n = sum_{j<n} b_j` through `|B_n − c_G n log L| ≤ E`. This cumulative bound implies exactly `|b_j − A_L| ≤ 2E` (sharp), not pointwise equality `b_j = A_L`. For `E = 1`, the exact alternating sequence `b_j = A + (−1)^j/2` satisfies the cumulative bound (`|B_n − nA| ∈ {0, 1/2}`) but never equals `A`; a sharp companion `b_0 = A+E`, `b_j = A+2E(−1)^j` (`j ≥ 1`) attains `|B_n − nA| = E` for every `n ≥ 1` and `|b_j − A| = 2E`. Only the degenerate case `E = 0` forces `b_j = A_L`. Conversely, adding the unprinted step-invariance premise `b_j ≡ b` collapses `b = A_L` by the Archimedean argument, and the printed increment/residual bounds then give `A_L/2 ≤ β_{j+1} ≤ 3A_L/2`; without that premise the printed bounds still give the displayed band `|β_{j+1}| ≤ D' = 3A_L/2 + 2E` and the window band.

## Exact results

- **Sharp cumulative consequence.** `|B_n − A_L n| ≤ E` at `n=j+1` and `n=j` gives `|b_j − A_L| ≤ 2E`; the sharp `2E` family above attains both signs. `E = 0` forces `B_n = nA_L`, hence `b_j = A_L` exactly.
- **Collapse algebra.** If `b_j ≡ b` for all `j ≥ 0`, then `|n(b − A_L)| ≤ E` for all `n ≥ 1`, so `b = A_L`. Exact first-failure indices `n* = floor(E/|b − A_L|) + 1`: at `A=E=1`, `b = A+1/10` is allowed at `n=10` (equality) and first fails at `n=11`.
- **Bounded partial-sum shift.** Setting `d_n = B_n − nA_L`, the cumulative bound is `|d_n| ≤ E` and `b_j − A_L = d_{j+1} − d_j`; pointwise equality is sufficient, not necessary, and the bounded shift is a coboundary.
- **Printed absorption and band bounds.** The printed derivative `φ'(g) = 2g(1+log(1/g))^{19}(log(1/g)−9)` is positive on `(0, e^{−10}]`, and the printed constraint `γ ≤ e^{−10}` plus `C_1 γ²(1+log(1/γ))^{20} ≤ A_L/2` gives `|β_{j+1} − b_j| ≤ A_L/2` along admitted histories. Combined with `|b_j − A_L| ≤ 2E`, this yields `|β_{j+1}| ≤ D' = 3A_L/2 + 2E` and `A_L(n−k)/2 − 2E ≤ u_k − u_n ≤ 3A_L(n−k)/2 + 2E` by exact algebra.
- **Certified rational/interval table.** For every odd `L` from 13 to 31, exact rational enclosures are given for `ln L`, `A_L = c_G ln L`, `B_L = c_* ln L`, `A_L/2`, and `B_L/A_L = 17/(11π²)`; `c_G² · 51/121 = c_*` is verified as exact interval endpoints. At `L=13`: `A_L ∈ [0.9529069178957410, ...]`, `B_L ∈ [0.1492131059978967, ...]`.
- **Thresholds and peaks.** Certified strict chain `e^9 < e^15 < e^18 < e^20` (`e^15 ≈ 3269017.372472`, `e^20 ≈ 485165195.4098`). For `φ_M(u) = u^{−2}(1+log u)^M`, the peak is at `log u = M/2 − 1` (`M=20 → 9`, `M=32 → 15`); at `u ≥ e^{20}` both are strictly decreasing. The global peaks are `Φ_20(1) = 10^{20}e^{−18} ≈ 1.522997974471263×10^{12}` and `Φ_32(1) = 16^{32}e^{−30} ≈ 3.184234092590674×10^{25}`, while `φ_32(e^{20}) = 21^{32}e^{−40} ≈ 8.694370743763152×10^{24}` (ratio `≈ 0.27304433`). An abstract `M=32` threshold witness with `U_* = 1` and `u_0 = 3269017 < e^{15}` lies below the printed floor `e^{20}` and is excluded on the printed route.

## Scope and verification

All results are exact rational algebra, certified rational interval enclosures, finite model-class countermodels, and line-locked source audit of Smith's printed TeX/Lean snapshot. No finite, toy, model-class or conditional statement is promoted to an actual four-dimensional SU(2) Wilson theorem or counterexample. The printed text never states `b_j = A_L` or `b_j ≡ b`; `(SI+)` and the two-loop coefficient for `(E1)` remain unprinted/missing analytic inputs. The actual-Wilson step-invariance leaf stays open.

The deterministic pure-standard-library certificate performs 142 exact checks with 0 failures, including 22 corruption controls, verifies 15 SHA-256 input pins and 56 exact line anchors, scans 1,077 Lean files (312,511 lines) with zero cross-step coefficient equalities, and writes exact rational endpoints in machine-readable form. Decimal values quoted here are display rounding only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
