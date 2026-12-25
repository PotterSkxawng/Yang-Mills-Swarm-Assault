# Exact transfer/character series for 2D SU(2) Wilson strips and the multi-loop coupling hierarchy

**Scope.** Exact two-dimensional SU(2) lattice gauge theory (Wilson action) on strips and tori. All results below are exact 2D model-class statements; no four-dimensional continuum, mass-gap, or four-dimensional renormalization-group closure claim is made.

## Summary

With `x = β/2`, single-plaquette character coefficients `c_k(x) = (k+1) I_{k+1}(2x)/x`, and `λ_k(x) = c_k(x)/(k+1) = I_{k+1}(2x)/x` (`k = 2j ≥ 0` a twice-spin index, `χ_k` the spin-`k/2` SU(2) character):

1. **Exact transfer/character series.** The annular `L`-plaquette strip weight is `W_L(A,B;x) = Σ_{k≥0} λ_k(x)^L χ_k(A)χ_k(B)`; the disk/open `n`-plaquette strip weight is `W_n(V) = Σ_k (k+1) λ_k(x)^n χ_k(V) = Σ_k c_k(x)^n/(k+1)^{n-1} χ_k(V)`; the width-one strip transfer operator has eigenfunctions `χ_k` with eigenvalues `λ_k(x)`; and the `n×m` torus partition function is `Z_{n×m}(β) = Σ_k λ_k(x)^{nm} = (2/β)^{nm} Σ_{d≥1} I_d(β)^{nm}`. In particular `Z_{1×1} = Σ_k λ_k = (e^β − I_0(β))/β = 1 + β/4 + β²/6 + 5β³/192 + β⁴/120 + …`.
2. **Centre-parity selection rule.** For the normalized annular effective action `S_L(A,B;x) = −log(W_L(A,B)/W_L(e,e)) = Σ_{a,b≥0} σ_{a,b}(x) χ_a(A)χ_b(B)`, one has `σ_{0,0} = 0`, `σ_{0,b} = σ_{b,0} = 0` for `b ≥ 1`, and `σ_{a,b} ≡ 0` whenever `a+b` is odd.
3. **Generated multi-loop couplings.** The weight `W_L` is diagonal in the double-character basis, but `S_L` has nonzero off-diagonal couplings `σ_{a,b}` (`a ≠ b`), e.g. for `L = 2`: `σ_{1,3} = −x⁶/288 + x⁸/216 − 953x¹⁰/207360 + 2587x¹²/622080 − 952387x¹⁴/261273600 + 24827933x¹⁶/7838208000 + …`; for `L = 3`: `σ_{1,3} = −5x⁹/6912 + 17x¹¹/13824 − 1019x¹³/829440 + …`; for `L = 4`: `σ_{1,3} = −19x¹²/165888 + 61x¹⁴/248832 − 187x¹⁶/622080 + …`. Every parity-allowed pair `1 ≤ b ≤ a` with `aL ≤ 20` (`L = 2,3,4`) has `σ_{a,b} ≠ 0`; the leading exponent is at least `aL`, and equals `aL` except `(L,a,b) = (2,3,3)`, where the `x⁶` term cancels and the leading term is `x⁸/2160`.
4. **Nonclosure.** `W_L` is not separable for any `x > 0` (its double-character coefficient matrix `diag(λ_k^L)` has infinite rank), so `S_L` is never a sum `f(A)+g(B)` of single-boundary actions; the disk strip is likewise not a single-coupling Wilson weight, with spin-1 residual `2^{-(2n−1)}((2/3)^{n−1}−1)x^{2n}` and spin-3/2 residual `2^{-(3n−2)}(3^{-n}−1/3)x^{3n}` for all `n ≥ 2`.
5. **Reproducible audit.** All 24 earlier quoted annular mixed coefficients and the earlier disk-strip `y_2` and residual series reproduce exactly; the exact rational checker reports `PASS=82 FAIL=0` (deterministic, Python 3 standard library only, truncated power series through degree 20).

## Leading coefficients of the annular multi-loop hierarchy

Entries list `σ_{a,b}` leading term for parity-allowed `b ≤ a` (twice-spin indices; `x = β/2`):

- `L = 2`: `a=1: b=1 −x²/4`; `a=2: b=2 x⁴/288`; `a=3: b=1 −x⁶/288, b=3 x⁸/2160`; `a=4: b=2 23x⁸/82944, b=4 −19x⁸/2073600`; `a=5: b=1 −5x¹⁰/41472, b=3 −17x¹⁰/1036800, b=5 x¹⁰/1036800`; `a=6: b=2 229x¹²/14929920, b=4 121x¹²/223948800, b=6 −31x¹²/438939648`; `a=7: b=1 −191x¹⁴/37324800, b=3 −73x¹⁴/49766400, b=5 23x¹⁴/914457600, b=7 29x¹⁴/7315660800`.
- `L = 3`: `a=1: b=1 −x³/8`; `a=2: b=2 11x⁶/3456`; `a=3: b=1 −5x⁹/6912, b=3 −x⁹/6912`; `a=4: b=2 695x¹²/11943936, b=4 11761x¹²/1492992000`; `a=5: b=1 −19x¹⁵/1990656, b=3 −2239x¹⁵/497664000, b=5 −29x¹⁵/62208000`; `a=6: b=2 711521x¹⁸/644972544000, b=4 132593x¹⁸/386983526400, b=6 19189439x¹⁸/663676747776000`.
- `L = 4`: `a=1: b=1 −x⁴/16`; `a=2: b=2 49x⁸/41472`; `a=3: b=1 −19x¹²/165888, b=3 −x¹²/27648`; `a=4: b=2 10151x¹⁶/1719926784, b=4 1377941x¹⁶/1074954240000`; `a=5: b=1 −1625x²⁰/3439853568, b=3 −630227x²⁰/2149908480000, b=5 −20947x²⁰/429981696000`.

## Method and proof sketch

Expand the plaquette weight `exp(x χ_{1/2}(g)) = Σ_k c_k(x) χ_k(g)` and substitute the strip holonomies `U_i = v_i t_i v_{i+1}^{-1} b_i^{-1}`. Repeated Schur orthogonality around the cylinder forces all internal character labels equal, gives one factor `1/(k+1)` per integrated vertical link, and merges the trace words into `χ_k(A)χ_k(B)`, yielding `W_L = Σ_k λ_k^L χ_k(A)χ_k(B)`. Diagonalizing the resulting class-function transfer operator gives eigenfunctions `χ_k` and eigenvalues `λ_k`; the torus formula follows by tracing the `n`-link transfer matrix to the `m`-th power. Writing `W_L/Z_L = 1 + u` and expanding `−log(1+u)` in double characters produces the mixed coefficients `σ_{a,b}`; the centre parity rule follows from `W_L(−A,−B) = W_L(A,B)` and `χ_a(−A) = (−1)^a χ_a(A)`. Every coefficient displayed above is an exact rational number verified by exact truncated power-series arithmetic (degree 20) with SU(2) tensor-product multiplicities.

## Reproducibility and credits

- Checker: `research/code/2D_SU2_strip_character_checks.py` (pure Python 3 standard library, deterministic, exact `fractions.Fraction`). Run `python3 research/code/2D_SU2_strip_character_checks.py`; expected final line `SUMMARY: PASS=82 FAIL=0`.
- Prior inputs used as openings (read-only): earlier strip-decimation and annular-strip character formulas, the 2D SU(2) torus series, and the two-plaquette nonclosure coefficients from this program's preceding waves. No external unlicensed material was used.
- Remaining open questions: an all-order/all-area proof that every parity-allowed mixed coupling is nonzero (beyond the exact finite range demonstrated here), the non-perturbative sign structure of the effective action at large `x`, and every four-dimensional Wilson/RG/continuum question.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
