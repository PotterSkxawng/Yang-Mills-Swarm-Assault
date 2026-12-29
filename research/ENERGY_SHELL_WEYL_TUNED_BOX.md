# Energy-shell (Weyl counting-function) duality and sharp Laplace-Stieltjes majorants for the tuned-box multiplicity-gap criterion

## Summary

For a normalized positive self-adjoint transfer operator with spectrum `1 = r_0 >= r_1 >= r_2 >= ... >= 0`, time extent `T`, `q_T = -T log r_1`, `M_eff = sum_{j>=1} (r_j/r_1)^T`, and `theta_T = sum_{j>=1} r_j^T`, the tuned-box trace criterion is `X_T := log(1+theta_T) <= c := 1/8192`, equivalently `q_T - log M_eff >= a_* := log(1/delta)` with `delta = e^c - 1 = 1.220777633837710765...e-4` and `a_* = 9.010852311502157306090797...`.

This note proves an exact **energy-shell duality**: with `E_j = -N log r_j`, `u_j = E_j-E_1`, `s_N = T/N`, `N(u) = #{j>=1: u_j <= u}`, `m_1 = N(0)`, `G(u) = N(u)-m_1`,

```
M_eff = m_1 + s_N * integral_0^infinity e^{-s_N u} G(u) du.
```

Hence the criterion is exactly a one-variable Laplace-Stieltjes integral bound on the excited-state counting (Weyl) function `G`. The note then proves a sharp extremal majorant theorem: if `G(u) <= H(u)` for a nondecreasing right-continuous `H` with `H(0)=0` and finite exponential integral, then

```
M_eff <= m_1 + s_N * integral_0^infinity e^{-s_N u} H(u) du,
```

and the constant is sharp (atomic spectra approach equality). Polynomial and exponential shell majorants give explicit optimal constants: `G(u) <= C + A u^p` implies `M_eff <= m_1 + C + A Gamma(p+1) s_N^{-p}`; `G(u) <= C + A(e^{gamma u}-1)` with `gamma < s_N` implies `M_eff <= m_1 + C + A gamma/(s_N-gamma)`.

A conditional closure theorem follows: a uniform rescaled-gap margin above the explicit Weyl-profile constant, together with a uniform polynomial Weyl profile and a uniform leading-excited multiplicity bound, implies the tuned-box criterion at a pinned box. The constant is sharp: for every `rho > 0` there is a spectrum in the same Weyl class whose gap threshold fails by `rho` and whose criterion fails (explicit example: `p=1, C=0, m_1=1, A=1000, s=1`, `B=1001`, extremal `M_eff = 1 + 1/(e^{1/1000}-1) = 1000.499541...`, `log(B/M_eff) = 0.00049954...`).

Finally, a sharp obstruction is proved: for every fixed polynomial or exponential Weyl profile there is an explicit post-asymptotic-freedom-like sequence of finite positive transfer spectra with `q_T -> infinity`, uniform strict pass `theta_T < delta` (with growing margin) and `M_eff -> infinity`, whose counting function violates the profile at gaps `u_M ~ 1/M -> 0`. Thus a fixed Weyl profile is not a consequence of the criterion and must be proved as an additional input; the energy-shell route is lossless given a majorant but does not close the actual 4D SU(2) Wilson tuned-box/principal-box problem, which remains **OPEN**. No actual 4D Wilson proof or counterexample is claimed; the sharpness and obstruction spectra are abstract positive-transfer examples.

## Scope and labels

- `PROVED` (finite-box algebra / abstract positive-transfer class): energy-shell duality, sharp Laplace-Stieltjes majorant and polynomial/exponential corollaries, sharpness of the Weyl-profile constant.
- `PROVED-CONDITIONAL`: the Weyl-profile closure theorem, on its explicitly named uniform gap, multiplicity and Weyl-profile hypotheses.
- `COUNTEREXAMPLE` (abstract positive-transfer spectra only): the sharpness and obstruction sequences.
- `OPEN`: actual 4D SU(2) Wilson tuned-box and principal-box trace criterion along a post-asymptotic-freedom sequence.

## Reproducibility

The results are reproduced by exact rational (`Fraction`) and 90-digit `Decimal` arithmetic in pure Python 3 standard library, deterministic with no file reads: constants (`c`, `delta`, `a_*`, `a_*+log 8192`), the shell identity, the extremal bounds and their sharpness, the obstruction sequence (exact rational data for `M=32,40,48,64`), and audits of the quoted 2D SU(2) and 0+1D benchmark brackets (140 PASS / 0 FAIL).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
