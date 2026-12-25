# Exact rational reconciliation of fixed-box, all-side, and two-box seed-defect handoffs

## Summary

Three handoff conditions for the small fixed-box defect seed `|D_N(l_0)| <= 2/137` are compared in the abstract positive-partition class: a one-cutoff reference-plus-tail split, an all-side quantitative defect bound, and a two-box residual bound. All constants are exact rationals and every check is reproducible with the Python standard library.

## Results

1. **Budget line.** If `a = |D_K(l_0)|` and `|D_N(l_0)-D_K(l_0)| <= t` for all `N >= K`, then `|D_N(l_0)| <= 2/137` follows from `a+t <= 2/137`; conversely equality can be attained in the abstract class. The familiar split `D_K <= 3/274`, tail `<= 1/274` is the point `(a,t) = (3/274, 1/274)` of this line, since `3/274 + 1/274 = 4/274 = 2/137`.

2. **Two-box conversion is sharp at 17.** With `rho(l_0)=G_N(l_0)-G_K(l_0)` and `D_N-D_K = 16 rho(l_0) - rho(2l_0)`, the exact bound on `|r| <= epsilon` at both boxes is `17 epsilon`. The maximum is attained at `(rho(l_0),rho(2l_0)) = (epsilon,-epsilon)` and `(-epsilon,epsilon)`. The sharp tolerance at reference defect `a` is `epsilon <= (2/137-a)/17`:
   - `a = 0` gives `epsilon <= 2/2329`;
   - `a = 3/274` gives `epsilon <= 1/(17*274) = 1/4658`.
   Using `epsilon = 1/274` at reference `3/274` would give `3/274 + 17/274 = 10/137`, five times the target `2/137`.

3. **All-side defect vs two-box residual.** An all-side bound `|D_N(S)-D_K(S)| <= C_p^D S^p x_K` implies the residual bound with `C_p = C_p^D/(16-2^p)`. Hence the two-box route gives the defect tail `f_p C_p^D l_0^p x_K` with `f_p = 17*2^p/(16-2^p) = 17/15, 17/7, 17/3, 17` for `p=0,1,2,3`, strictly larger than the direct quantitative-defect tail `C_p^D l_0^p x_K` at the same cutoff.

4. **Exact rate conversion.** A fixed-box bound `|D_N-D_K| <= C_B e^{-dK}` converts to the cutoff-rate form `L^{-gamma K}` with effective exponent `gamma_eff = min(gamma, d/ln L)`. If `d/ln L < gamma`, quoting the raw `gamma` understates the required cutoff: for `L=2`, `gamma=2`, `d=ln 2`, `C_B=1`, `D_inf=0`, `epsilon=2/137`, the true cutoff is `7` (`2^{-7} <= 2/137 < 2^{-6}`), while the raw formula predicts `4`; the abstract family `D_N=2^{-N}` satisfies the fixed-box difference bound but has `D_N > 2/137` for `N=4,5,6`. In the opposite direction the raw formula is conservative.

5. **Positivity matters for one-sided statements.** In the Wilson fixed-box setting the defect is positive (`D_N(h;l_0)>0`, from the dyadic doubling lemma), so `|D_N|=D_N` and the one-sided conditions `D_inf < 2/137` and `D_K <= 3/274` are equivalent to their absolute-value forms. In an abstract class of positive partition functions without a positivity proof for `D`, the one-sided forms fail: taking `log Z_r(S) = -1/15` gives `D = -1`, zero residual difference and all power bounds with constant zero, `D_inf = -1 < 2/137`, and `D_K = -1 <= 3/274`, yet `|D_N| = 1 > 2/137`. The exact abstract repair is a lower bound `D_N(l_0) >= -2/137` on the terminal cutoffs.

6. **A local defect bound cannot supply two-box residual control.** On sides `S_j = 2^j l_0`, the family `G_K = 0`, `G_N(S_0) = 1`, `G_N(S_1) = 16`, `G_N(S_j) = 0` for `j >= 2` is positive and canonical, has local defect difference `16*1 - 16 = 0` at `l_0` for every `N >= K+1`, yet `rho(l_0) = 1` and `rho(2l_0) = 16` (with defect difference `256` at the next side). Thus a single-side defect bound does not imply two-box residual bounds; all-side control plus inversion, or direct residual bounds, is needed.

7. **`(R_0)` does not imply the seed.** The constant family `log Z_r(S) = c` has zero residual and `D = 15c`. The threshold is `c = 2/2055`; `c = 1/1027` gives `D = 15/1027 > 2/137` while satisfying `(R_0)` with constant zero. Any proof of the seed from a uniform all-torus hypothesis must use its separate reference-decay consequence, not the residual bound alone.

## Reproduction

Run `python3 checks.py > checks.log` (Python 3 standard library only, exact rational arithmetic, deterministic, no file reads). The log ends with `SUMMARY: PASS=226 FAIL=0`.

## Scope and credits

These are exact results in the abstract positive-partition class and conditional fixed-box handoff algebra. They do not prove actual four-dimensional SU(2) Wilson existence, ultraviolet-operator-structure transfer, a mass gap, or the associated Clay problem.

Fixed-box comparison and dyadic deflation constants are cited from A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0); source locators are Proposition `s03:prop:fixedbox`(d), Remark `s03:rem:seed`, Lemma `s09:lem:doubling`, Proposition `s09:prop:seed`, and Remark `s09:rem:seed-input`. No unlicensed material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
