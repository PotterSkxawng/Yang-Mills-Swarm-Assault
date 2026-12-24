# Machine-checked rational core for tuned-box transfer/trace thresholds and consumer certificates

## Summary

This note packages a machine-checked Lean 4 rational/integer core for finite-algebraic components of the tuned-box Wilson transfer/trace campaign. It formalizes: (i) the scalar two-sided compression inequality that strictly improves the sharp norm-only transfer tail in both branches of `Phi(s,t)`, together with the exact rational branch-2 witness `s=99/100`; (ii) the exact rational sharpness witness `a=4,b=3`, `K=(1/5)[[1,2],[2,4]]`, `D=diag(16,9)` with residual eigenvalue `48/5`; (iii) the exact rational threshold algebra `Delta_T(v)<d <=> v<V_T` with exact `T=3` witnesses and factor bounds; and (iv) exact rational/integer consumer certificates for exponent inequalities and dyadic dilation sides. The Lean development uses only `Init`, with no `sorry`, no extra axioms, and an independent pure-Python exact-arithmetic checker. No actual 4D SU(2) Wilson proof or counterexample is claimed; the actual tuned-box trace bound, transfer criteria, and mass gap remain open.

## 1. Two-sided compression scalar core

Let `0<s<1`, `0<t<1`, `0<=eta<=1`, and set

`quadScaled(s,t,eta) = 2 s t eta (1-eta) + s^2 eta^2`,

`phi1(s,t) = s t^2/(2t-s)`, `sharp(s) = s/(2-s)`, and

`phi(s,t) = phi1(s,t)` if `s<=t`, else `s^2`.

Then, over exact rationals:

- **Exact completion of square:** `phi1(s,t) - quadScaled(s,t,eta) = s (t - (2t-s) eta)^2 / (2t-s)` for `0<t`, `s<=t`.
- **Branch bounds:** `quadScaled(s,t,eta) <= phi1(s,t)` for `0<t`, `0<=s<=t`, `0<=eta<=1`; and `quadScaled(s,t,eta) <= s^2` for `0<t<=s`, `0<=eta<=1`.
- **Maximizer:** `etaStar = t/(2t-s)` lies in `[0,1]` and attains equality `quadScaled(s,t,etaStar) = phi1(s,t)`.
- **Strict improvement over the sharp norm-only scalar:** for `0<s,t<1`,
  - branch 1: `sharp(s) - phi1(s,t) = s(1-t)(2t - s(1+t))/((2-s)(2t-s)) > 0`;
  - branch 2: `sharp(s) - s^2 = s(1-s)^2/(2-s) > 0`;
  - hence `phi(s,t) < s/(2-s)`.
- **Scaling:** `quad2(a, a s, t, eta) = a^2 quadScaled(s,t,eta)` with `quad2(a,b,t,eta)=2ab t eta(1-eta)+b^2 eta^2`; therefore
  `quad2(a,a s,t,eta) <= a^2 phi(s,t) < a^2 s/(2-s)` for `a>0`.

**Rational branch-2 witness:** for `s=99/100`, `s^2 = 9801/10000`, `sharp(s)=99/101`, and `sharp(s)-s^2 = 99/1010000 > 0`.

## 2. Exact rational sharpness witness (`48/5`)

Take `a=4`, `b=3`, `K=(1/5)[[1,2],[2,4]]`, and `D=diag(16,9)`. Exact sum-of-squares identities give `0 <= K <= I` (quadratic form of `K` is `(1/5)(x+2y)^2`; that of `I-K` is `(1/5)(2x-y)^2`). The residual `[[0,24/5],[24/5,36/5]]` has eigenvector `(1,2)` with eigenvalue `48/5`, and `48/5` satisfies its characteristic polynomial `lambda^2 - (36/5)lambda - 576/25 = 0`. Moreover `quad2(4,3,1,4/5) = 4^2 * quadScaled(3/4,1,4/5) = 48/5 = a^2 b/(2a-b)`.

## 3. Sharp fixed-box threshold algebra

Define `Delta_T(v) = 32 v/(T^2(1-16v/3))` and `V_T(d) = (3/16) d/(d+6/T^2)`. For rational `T>0`, `16v<3`, `d>0`:

`Delta_T(v) < d  <=>  v < V_T(d)`.

Exact witnesses: `Delta_3(1/10)=16/21` with `(1-16/21)^3 = 125/9261`; `Delta_3(1/9)=32/33` with `(1-32/33)^3 = 1/35937`. Also `V_T(d) < 3/16 = 32*(3/512)` for `T>0,d>0`, and `V_T(d) >= 27/272 > 3/512` when `d>=3/4` and `T^2>=9`. (The quoted analytic input supplying `Delta_T` as an upper gap bound is external to this algebraic core.)

## 4. Consumer exponent and dilation certificates

All are exact rational/integer inequalities:

- `q_max = (1708/25)*(2/137) = 3416/3425 < 1`.
- Linear bound at the threshold: `512*(1/8192) = 1/16 > 2/137`.
- Floor-safe squared inequality: `64 * 32^19 * 137^2 < 4 * 63^19`.
- Optimal-ascent surrounding ratios with `u=32/63` and root bracket `271157/10^8 < x_* < 271158/10^8`:
  - `R=26/5` works: `(32/63)^(13/5)/64 < 271157/10^8`, certified by its fifth power `32^13*10^40 < 271157^5*64^5*63^13`;
  - `R=5` fails: `(32/63)^(5/2)/64 > 271158/10^8`, certified by its square `32^5*10^16 > 271158^2*64^2*63^5`.
- Dyadic dilation sides with `delta_j^max=(25/1708)(3416/3425)^{2^j}`:
  - `delta_10^max > 1/8192`: `1708*3425^1024 < 25*3416^1024*8192`;
  - `delta_11^max < 1/8192`: `25*3416^2048*8192 < 1708*3425^2048`.

## 5. Verification and scope

The Lean 4 file imports only `Init`, contains no `sorry`/`admit`/`native_decide`/extra axiom, compiles with exit 0, and prints axiom dependencies for every theorem: 53 theorems use only `propext`, `Classical.choice`, `Quot.sound`; 5 closed `decide` theorems use no axioms. A pure-Python standard-library checker recomputes every identity/bound on hundreds of exact rational samples, verifies all exact witnesses and integer inequalities, exercises negative corruption controls, and audits the Lean source and axiom log: 50 checks pass, 0 fail. All statements are finite rational/integer algebra; actual 4D SU(2) Wilson tuned-box trace bounds, transfer criteria, and the mass gap remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
