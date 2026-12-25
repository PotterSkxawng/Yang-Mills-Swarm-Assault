# Infinite iterated-log target ladder for the dilation-defect bound

## Summary

We refine the absolute-log defect target for the dilation-defect operator of the Wilson exact-renormalization programme. Put `Λ(S)=log_2(2S)`, `L_0(x)=x`, `L_{i+1}(x)=log(e L_i(x))`, `D_α(x)=∏_{i=0}^r L_i(x)^{α_i}`, and define the absolute iterated-log weight `W_α(S)=S^4/D_α(Λ(S))` for nonnegative finite exponent vectors `α`. Write `m(α)=min{i:α_i≠1}` (or infinity if all exponents equal 1).

1. **Exact two-weight inversion.** The cross-weight norm of the canonical dilation inverse from defect weight `W_α` to residual weight `W_β` is `(1/16) sup_{n≥1} D_β(n) Σ_{k≥n}1/D_α(k)`. If `m(α)<∞` and `α_m>1`, the sharp residual denominator is the reduced product `D_α^red=D_α/∏_{i=0}^m L_i`; for the level-one weight `α=(1,b)`, `b>1`, the residual weight is `S^4/[log(eΛ(S))]^{b−1}` with constant at most `b/[16(b−1)]` and asymptotic norm `1/[16(b−1)]`. Same-weight inversion is impossible.
2. **Strict infinite target ladder.** Every admissible target with `m(α)<∞`, `α_m>1` implies every deeper target (`min{i:β_i≠1}>m`), in particular every single-log target `|D_N(S)−D_K(S)|≤C S^4 x_K/[log_2(2S)]^b` (`b>1`) implies all deeper iterated-log targets. The converse fails for every adjacent pair: explicit positive canonical towers on `{2^j3^k}` with zero pressure satisfy the deeper bound with constant 1 while violating every shallower iterated-log target, every single-log `b>1` target, and every power bound `(R_p)`, `p<4`. Thus there is an infinite strictly descending chain of admissible sufficient targets and no minimal finite iterated-log target. In particular the level-one bound with weight `S^4/[log_2(2S)(log(e log_2(2S)))^b]`, `b>1`, is strictly weaker than every single-log `b>1` bound yet remains critical-summable and invertible.
3. **Critical-box summability.** At `S_K=L^{γK/4}`, `x_K=L^{-γK}`, the critical-box defect increments under a weight `D_α` are bounded by `C/D_α(1+cK)` (`c=γ log_2 L/4`); the series converges if and only if `m(α)<∞` and `α_m>1`. At the boundary of unit exponents the series diverges, realized by an explicit positive canonical tower.

**Scope.** All statements are exact operator algebra on weighted dyadic sequences, iterated-log summability, and abstract positive-partition towers. They refine the target frontier of the actual four-dimensional SU(2) Wilson dilation-defect problem, whose defect/residual bounds, `(UPT)`, `(CB0)/(CB1)`, seed `E`, and mass gap remain open. No 4D Wilson measure or continuum mass-gap claim is made.

**Keywords:** dilation defect; weighted-ray inverse; iterated-log hierarchy; positive canonical tower; critical-box summability; Wilson exact renormalization.

## Reproducibility

The companion pure-standard-library script `checks.py` deterministically verifies the rational enclosures, exact algebraic identities, interval inequalities, tower construction, and corruption controls: `99 PASS / 0 FAIL`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
