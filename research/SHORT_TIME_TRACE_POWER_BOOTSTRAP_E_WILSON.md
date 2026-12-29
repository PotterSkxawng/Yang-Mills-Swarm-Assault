# Sharp short-time trace-power bootstrap for the Wall-I finite-box defect bound

## Summary

Let `T` be a positive trace-class operator normalized to top eigenvalue `1`, with excited trace `θ_T(t) = Tr(T^t) − 1` and purity defect `b_T(n) = 2 log Tr(T^n) − log Tr(T^{2n}) = 2 log(1+θ_T(n)) − log(1+θ_T(2n)) ≥ 0`. We prove the trace-power inequality `θ_T(kt) ≤ θ_T(t)^k`, its Hölder dual `θ_T(2kt)^{k−1} θ_T(t)^k ≥ θ_T(kt)^{2k−1}`, and the sharp envelope

```
b_T(kt) ≤ f_1(s^k),   f_1(x) = 2 log(1+x) − log(1+x^2),   whenever θ_T(t) ≤ s, s∈[0,1], s^k ≤ 1/2 (k ≥ 2).
```

The bound is attained by a rank-one excited spectrum. For `k = 1`, the exact supremum is `2 log(1+s)`. Applied to the four transverse transfer matrices of the finite 4D torus telescope `D_N = Σ_{i=0}^3 w_i b_i(n)` (`w = (8,4,2,1)`, `n = ℓ0/a_N`), a uniform short-time excited-trace bound `θ_i(n/k) ≤ s_i` implies the full-box defect `D_N ≤ 2/137` whenever

```
k = 1 :  Σ_i w_i 2 log(1+s_i) ≤ 2/137,
k ≥ 2 :  Σ_i w_i f_1(s_i^k) ≤ 2/137   ⇔   ∏_i ((1+s_i^k)^2/(1+s_i^{2k}))^{w_i} ≤ e^{2/137}.
```

All-equal thresholds are `x_1 = e^{1/2055} − 1 = 0.000486736422614800...` for `k=1` and `σ_k = x_sh^{1/k}` for `k≥2`, where `x_sh = f_1^{-1}(2/2055) = 0.00048685499418548...`. Certified values include `σ_2 = 0.02206479082578`, `σ_4 = 0.14854221900113`, `σ_8 = 0.38541175254672`, `σ_16 = 0.62081539329073`, `σ_32 = 0.78791839253233`. Per-orientation roots `q_i = f_1^{-1}(2/(137 w_i))` are `0.000913242517134`, `0.001828157641943`, `0.003663036489346`, `0.007353207196357`.

The budget is exact for any criterion based only on the four short-time traces: the supremum of `D` at fixed `s_i` is `Σ w_i f_1(s_i^k)` for `k≥2` (attained rank-one) and `Σ w_i 2 log(1+s_i)` for `k=1`. Every `k` yields a condition strictly stronger than the target defect bound: explicit rational positive-transfer examples satisfy the full-time bound while failing the short-time budget (`k=1` rank-one `θ = 1217/2500000`; `k=2` spectrum `diag(1,(1/1000)^{×400})`; `k=3` `diag(1,(1/30)^{×12})`; `k=4` `diag(1,(1/100)^{×63})`), and a general equal-eigenvalue construction gives strictness for every `k≥2`. For `k|k'`, `k,k'≥2`, the short-time conditions nest: `(STB_{k'}) ⇒ (STB_k)`.

For actual 4D SU(2) Wilson theory along the exact-shooting couplings `β_N(h)`, the required short-time excited-trace bound is not proved: it is an explicit open analytic lemma. All accepted finite-box Wilson ceilings are lower bounds on trace ratios and do not supply an upper excited-trace bound, so the Wall-I defect bound itself remains open. No actual-Wilson theorem, counterexample, mass-gap statement, or continuum claim is made here.

## Verification

`checks.py` is pure Python 3 standard library, deterministic, reads no files, and uses exact rational interval arithmetic (`fractions.Fraction`) for every deciding inequality. `checks.log` reports `SUMMARY PASS=50 FAIL=0 TOTAL=50`, covering: exact constants and weight arithmetic; trace-power and Hölder-dual inequalities on rational spectra; sharp envelope and the universal `2 log(1+s^k)` bound; certified rational enclosures for `x_1`, `x_sh`, `q_0..q_3`, `σ_2..σ_64` and the one-cutoff root; rank-one boundary sharpness; strictness examples; budget geometry; divisibility nesting; eight corruption/negative controls; and inherited Smith constants `C* = 1708/25`, `q = 3416/3425`, `1−q = 9/3425`, `c = 1/8192`, `δ = e^c−1`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
