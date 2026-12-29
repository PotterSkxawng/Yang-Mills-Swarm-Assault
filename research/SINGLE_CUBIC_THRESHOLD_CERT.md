# Certified interval computation for the single-cubic mass-gap threshold

## Summary

For the single-cubic torus bound used in the Smith-Wilson mass-gap route, the sharp threshold is the unique root `x_*` of

```
Phi_*(x) = 2 sum_{i=0}^3 2^(3-i) log(1 + (exp(3^i x) - 1)^2) = 2/137.
```

A pure-stdlib outward-rounded interval computation certifies, with exact decimal endpoints,

```
x_lo = 0.00271157181831423489415968610012209086920007237591
x_hi = 0.00271157181831423489415968610012209086920007989908
```

(width `7.523e-45`), with `Phi_*(x_lo) < 2/137 < Phi_*(x_hi)`. On this enclosure `Phi_*'(x)` lies in `[11.0799846812, 11.0799846813]`, and every derivative term is positive for `x > 0`; hence `x_*` is the unique root and

```
x_* = 0.00271157181831423489415968610012209086920007...
```

The certificate passes 44 checks with 0 failures and detects 9/9 deliberately corrupted boundary tests.

## Published-decimal precision erratum

The commonly quoted 16-digit value `x_pub = 0.002711571818314235` is the correctly rounded nearest 16-significant-digit decimal. However, it lies strictly **above** the exact root:

```
0 < x_pub - x_* <= 1.059e-19   (approximately 1.0584e-19).
Phi_*(x_pub) - 2/137 in [1.1727090566e-18, 1.1727090567e-18]  (strictly positive).
```

Thus `Phi_*(x_pub) > 2/137`; the statement `Phi_*(x_*) = 2/137` holds for the exact symbolic root, not to `1e-18` at the printed decimal. Moving one unit in the last displayed place down, to `0.002711571818314234`, crosses the root and gives `Phi_* - 2/137 ≈ -9.907276e-18`. A certified rational safe point below the root is `x0 = 13/5000 = 0.0026`; the exact rational bound gives

```
Phi_*(x0) <= 2 sum w_i (3^i x0/(1 - 3^i x0))^2
          = 4510755686051960411795948830 / 315434892055266535668205698961
          = 0.01430011644134... < 2/137.
```

Use the exact root or a certified lower rational point in the threshold hypothesis; do not use the printed decimal as an equality point.

## Dyadic endpoint and coverage erratum

With `q = 3416/3425` and `delta_j^max = (25/1708) q^(2^j)` (exact integer powers):

- `delta_9^max = 3.805245e-3 > x_*` (level 9 is insufficient for the sharp threshold);
- `delta_10^max = 9.8926626483e-4`, and `delta_10^max > 1/8192 = 1.220703125e-4`;
- `delta_11^max = 6.6861213784e-5 < 1/8192`.

Hence `1/8192` is **outside** `[delta_10^max, x_*]`; the level-10 coverage claim is false, and the level-11 repair `1/8192 in [delta_11^max, x_*]` is certified. Also `delta_10^max < x0 < x_*`, `s_* = e^(x_*) - 1 = 0.002715251454291249...`, `x_*/(1/8192) = 22.213196335...`, and the four positive term contributions at the root sum to `2/137`:

| i | weight | 3^i x_* | 2 w_i log(...) |
|---|---|---|---|
| 0 | 8 | 0.0027115718 | 0.0001179610125 |
| 1 | 4 | 0.0081347155 | 0.0005336978953 |
| 2 | 2 | 0.0244041467 | 0.0024404779100 |
| 3 | 1 | 0.0732124395 | 0.0115064033282 |

## Positivity inputs and checks

The certificate also checks the elementary positivity inputs to the universal bound: monotonicity of `f(t) = 2 log(1+t) - log(1+t^2)` on `[0,1]` via `f'(t) = 2(1-t)/((1+t)(1+t^2)) >= 0`, exact positive-spectrum time-squaring `theta(2S) <= theta(S)^2` (identity with nonnegative cross terms `2 sum_{j<k} (r_j r_k)^S`), and 2x2 Gram positivity `[[1,r],[r,1]] >= 0` for sampled rational `r` with `|r| <= 1`. These certify the quoted bound's positivity inputs; they are not Wilson-specific estimates.

An independent 120-digit Taylor evaluation at the root midpoint lies inside the interval enclosure. The corruption tests check that shifting `2/137` by `1e-35`, moving `x_pub` by one ulp, perturbing weights, moving `x0` to `0.00272`, or deleting the level-11 repair each makes the corresponding certificate predicate fail.

## Scope

This is a certified arithmetic and constant audit of the scalar threshold and the displayed constants. The actual 4D SU(2) Wilson mass-gap input and the constructive-existence cut remain open; no actual-Wilson bound, mass gap, existence theorem, or Clay claim is proved. The universal bound and its logical equivalence are quoted from earlier work, credited to Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (Zenodo 24094978, CC-BY-4.0) for the constants `C_* = 1708/25`, `2/137` and the exact-shooting framework.

## Files and reproduction

- `wall1_cert.py`: pure Python 3 stdlib, deterministic, no network or file reads; writes `wall1_cert.log`.
- `wall1_cert.log`: `SUMMARY: PASS=44 FAIL=0 CORRUPTION_DETECTED=9/9 elapsed=0.23s`.

Run `python3 wall1_cert.py`. Output written by the script is reproduced in the log.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
