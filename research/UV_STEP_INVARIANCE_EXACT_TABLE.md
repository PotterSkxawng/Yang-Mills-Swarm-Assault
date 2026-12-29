# Certified exact table for UV step invariance and the moving-coordinate absorbing estimate

## Summary

On the printed Balaban-Smith trust base, the per-step one-loop coefficients `b_j` are coupling-independent (`b_j=c[log Z^{(j)}]`), but the printed theorem controls only the cumulative sum `B_n` (`|B_n-c_G n log L|≤E`). It implies exactly `|b_j-A_L|≤2E`, with sharp constant, and does not imply pointwise `b_j=A_L` unless `E=0`. The printed coupling-range constraint `γ≤e^{-10}` places all admitted inverse couplings `u_j=g_j^{-2}` above `e^{20}`, beyond the monotonicity peak `e^{18}` of Smith's increment function; hence the moving-coordinate absorbing estimate holds, and an abstract counterexample with `U_*=1` is inadmissible and does not block it. The two-loop coefficient needed for `(SI+)/(E1)` is not printed. The actual-Wilson step-invariance leaf remains open.

## Exact results

- Pinned source line-locks (SHA-256 checked): `A_L=c_G log L`, `u_{k+1}=u_k-β^B_{k+1}`, per-step `b_j=c[log Z^{(j)}]`, `|β_{j+1}-b_j|≤C1 g_j²(1+log(1/g_j))^{20}`, cumulative `|B_n-c_G n log L|≤E`, `γ≤e^{-10}`, and `C1γ²(1+log(1/γ))^{20}≤A_L/2`. No printed `b_j=A_L`, `b_j=b_k`, `c_{2,k}`, or step-invariance statement exists. The large-field `(B4)` hypothesis is a coupling-sequence reading, not step equality.
- Exact rational series enclosures: `⌊e^9⌋=8103`, `⌊e^{15}⌋=3269017`, `⌊e^{18}⌋=65659969`, `⌊e^{20}⌋=485165195`; `e^{20}-e^{18}>4.19×10^8`. `c_G=11/(3π²)∈(0.371511006688,0.371511006689)`, `B_L/A_L=17/(11π²)`, and certified intervals for `A_L(L), B_L(L)` at `L=13,15,…,25` (widths `<10^{-12}`).
- `(DS2)` consequence/table: exact telescoping gives `|b_j-A_L|≤2E`; the exact rational sequences `(A-E,A+2E,A,…)` (attacks `2E`) and `A+(-1)^jE` satisfy `(DS2)` with `E` but do not equal `A`; at `E=0`, `(DS2)` forces `b_j=A`.
- Absorbing test: for `u=g^{-2}`, the increment function `u^{-1}(1+½log u)^{20}` has peak at `u=e^{18}`; on the printed range `γ≤e^{-10}`, `u≥e^{20}>e^{18}`, so the function is decreasing and `|β_{j+1}-b_j|≤C1φ(γ)≤A_L/2`. The abstract `U_*=1` counterexample is excluded; at `L=13`, `C1≥1`, the printed condition forces `γ<e^{-36}`, `U_*>e^{72}`.
- Two-loop gap: `c_{2,k}` is not printed and not extractable from the printed remainder bound; `(2LKE)` remains an independent open analytic input.

## Scope and verification

All exact results are rational/interval arithmetic on the printed trust base plus abstract/model-class separators; no finite/toy/model-class statement is promoted to an actual four-dimensional SU(2) Wilson theorem or counterexample. The deterministic standard-library certificate runs 118 exact checks with 0 failures and 16/16 corruption controls. The actual-Wilson step-invariance, `(SI+)`, `(E1)`, mass-gap and continuum targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
