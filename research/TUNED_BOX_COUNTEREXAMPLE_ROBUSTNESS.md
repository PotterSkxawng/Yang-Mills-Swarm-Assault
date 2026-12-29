# Exact counterexample and sharp-robustness theorems for the tuned-box transfer criterion

## Summary

We study the finite-box tuned-box transfer criterion `X_T := log(Tr T_D^T / lambda_max(T_D)^T) <= c := 1/8192` for the actual 4D SU(2) Wilson transfer operator on finite boxes, together with its abstract positive-transfer skeletons. We deliver four exact results in the class/conditional layer (the actual-Wilson tuned moving-box and principal-box thermodynamic limit along the asymptotic-freedom tuning remains OPEN):

1. **Convention-fixed gauge-invariant multiplicities and exact class envelope.** In the standard SU(2) labelling where the link weight is `c_n(beta)=2I_{n+1}(beta)/beta` (`V_n` has dimension `n+1`, spin `n/2`), the exact one-site gauge-invariant multiplicities for `n_i <= 1` are `1, 3, 6, 5` (15 states), not `1, 3, 9, 15` (28 states). The latter belongs to a different spin-label convention requiring weights `2I_{2n+1}(beta)/beta`. The single-link full-space multiplicity is `(n+1)^2`, not `(2n+1)^2`. At `beta=1` this gives certified values `S_1 = 2.404881926`, `S_2 = 1.245000694`, `S_3 = 1.055974999`, `A_2 = e^{-12}(S_2^3-1) = 5.712793e-6`, `A_3 = e^{-18}(S_3^3-1) = 2.703321e-9`, and exact gauge-invariant class-envelope ratios `29.997 delta` (T=1, above `delta`), `0.01006093 delta` (T=2, below `delta`), `5.35575e-6 delta` (T=3, below `delta`), where `delta = e^{1/8192}-1`.
2. **Floor-exact sharp majorant theorem.** For every real-valued nondecreasing right-continuous cumulative majorant `H` with `H(0)=0`, the exact sharp upper bound on the excited effective multiplicity of any normalized positive transfer spectrum with shell counting function `G <= H` is `m_1 + s * integral e^{-s u} floor(H(u)) du`, attained by the staircase `G = floor(H)`. The corresponding integral with `H` is sound but not sharp unless `H` is integer-valued a.e. Explicit defects and counterexamples are given.
3. **Universal no-profile obstruction and sharp threshold robustness.** For every cumulative profile `H`, there is a simple-spectrum positive-transfer sequence with `m_1=1`, `q_T -> infinity`, uniform strict pass with arbitrary margin, and `G(u) > H(u)` at arbitrarily small gaps `u -> 0`. Hence no shell majorant follows from `(B°)` plus uniform strict pass; the entire content of the criterion is the exact inequality `q_T - log M_eff >= a_*`, and the effective-multiplicity ceiling `m_1 <= e^{q_T - a_*}` / `q_T >= a_* + log m_1` is sharp with rational witnesses.
4. **Actual-Wilson weak-coupling principal-box pass sequence.** On the principal boxes `(2T)^3 x T` of the actual 4D SU(2) Wilson theory, the explicit super-weak-coupling sequence `beta_T = 2^{-T^2}` satisfies `X_T <= c` for every `T >= 10`. This is an off-tuning pass proving that ceiling satisfaction alone does not encode a mass gap or tuning alignment; it neither proves nor refutes the tuned moving-box/principal-box limits along `beta_N -> infinity`.

All finite constants and inequalities are certified by deterministic exact rational-interval arithmetic (77 PASS / 0 FAIL). The actual 4D SU(2) Wilson tuned-box criterion `(B_tun)`, principal-box transfer lemma `(FL_princ)`, Smith `E`, and the mass gap along the asymptotic-freedom tuning remain OPEN.

## 1. Setup and finite-box master equivalence

On a finite spatial three-torus, the actual 4D SU(2) Wilson transfer operator is `T_D = D^{1/2} K D^{1/2}`, where `D = tensor_e D_e` is diagonal in the link representation basis and `K = product_p omega(U_p)`, `omega(g) = exp(beta cos theta_g)`, `cos theta_g = (1/2) tr g`. Let `1 = r_0 >= r_1 >= ...` be the normalized eigenvalues. Put

```
X_T = log(Tr T_D^T / r_0^T) = log(1 + theta_T),   theta_T = sum_{j>=1} r_j^T,
q_T = -T log r_1,   M_eff = sum_{j>=1} (r_j/r_1)^T,   delta = e^c - 1,   a_* = log(1/delta),   c = 1/8192.
```

Then for every finite box,

```
X_T <= c   <=>   theta_T <= delta   <=>   q_T - log M_eff >= a_*.        (1.1)
```

With excited energies `E_j = -N log r_j`, gaps `u_j = E_j - E_1`, `s_N = T_N/N`, and shell counting function `G(u) = #{j >= 1 : 0 < u_j <= u}`,

```
M_eff = m_1 + s_N * integral_0^infinity e^{-s_N u} G(u) du,    m_1 = G(0^+) multiplicity.   (1.2)
```

**SU(2) convention.** The formula `c_n(beta) = 2 I_{n+1}(beta)/beta` fixes the link label `n = 2j` (spin `j = n/2`, dimension `n+1`): the character expansion of `e^{beta cos theta}` is `sum_{n>=0} (n+1) c_n chi_n` with `chi_1 = 2 cos theta`. In this labelling SU(2) tensor products step by 2: `V_{n/2} tensor V_{m/2} = sum_{k=|n-m|, |n-m|+2, ..., n+m} V_{k/2}`. The single-link Peter-Weyl multiplicity is therefore `(n+1)^2`.

## 2. Gauge-invariant multiplicities and exact class envelope

On the one-site spatial torus, gauge transformations act by simultaneous conjugation on the links, so the invariant space is `direct sum Inv(End(V_{n1}) tensor End(V_{n2}) tensor End(V_{n3}))`. The exact dimension for an ordered triple is the character integral

```
m(n1,n2,n3) = integral_{SU(2)} dg chi_{n1}(g)^2 chi_{n2}(g)^2 chi_{n3}(g)^2 = dim End_G(V_{n1/2} tensor V_{n2/2} tensor V_{n3/2}).
```

Exact character-ring evaluation gives for `n_i <= 1`: `(0,0,0): 1`, `(1,0,0): 1` (3 permutations = 3), `(1,1,0): 2` (3 permutations = 6), `(1,1,1): 5`, total 15. The 2-dimensional invariant space for `(1,1,0)` is explicitly `span{tr U tr V, tr(UV)}`. The alternative table `1,3,9,15` (28 states) is the result of applying the spin-1 step-1 tensor rule to spin-1/2 weights; it is inconsistent with `c_n = 2I_{n+1}/beta` (which gives `r_1 = I_2(1)/I_1(1) = 0.24019...`, whereas the spin-1 coefficient ratio is `I_3(1)/I_1(1) = 0.0392... < 0.04`).

With the corrected single-link multiplicity `(n+1)^2` (instead of the overestimate `(2n+1)^2`), certified at `beta=1`:

| `T` | `S_T = sum (n+1)^2 r_n^T` | `A_T = e^{-6T}(S_T^3 - 1)` | exact GI class exponent / `delta` |
|---:|---|---|---|
| 1 | `2.404881926` | `3.1997e-2` | `29.997061 ... > 1` |
| 2 | `1.245000694` | `5.712793e-6` | `0.010060933 < 1` |
| 3 | `1.055974999` | `2.703321e-9` | `5.3558e-6 < 1` |

Because the old `(2n+1)^2` factor was larger, the inherited upper-bound no-go conclusions survive; the corrected bounds strictly sharpen them. The exact gauge-invariant two-sided-class infimum of `X_T` at `beta=1` is `log(1 + e^{-6T}(Z_T^{GI}-1))` with `Z_T^{GI} = sum_{triples != 000} m(n) (r_{n1} r_{n2} r_{n3})^T`; it is `> c` at `T=1` and `< c` at `T=2,3`. Hence no proof using only the gauge-invariant two-sided range `m I <= K <= M I` can certify a ceiling at `T >= 2` on principal boxes. This is a class statement, not a bound on the actual Wilson `X_T`.

## 3. Floor-exact sharp majorant theorem

**Theorem.** Let `H: [0,infinity) -> [0,infinity)` be nondecreasing and right-continuous with `H(0)=0` and `s * integral e^{-su} H(u) du < infinity`. For any normalized positive transfer spectrum with excited counting function `G`, the following hold.

1. If `G <= H` then `M_eff <= m_1 + s * integral e^{-su} H(u) du` (sound majorant).
2. Since `G` is integer-valued, `G <= H` is equivalent to `G <= floor(H)`, and
   `sup { M_eff - m_1 : G <= H } = s * integral e^{-su} floor(H(u)) du`,
   attained exactly by the staircase `G = floor(H)` (jumps as atoms with integer multiplicities). The H-integral bound is sharp if and only if `H - floor(H) = 0` a.e.
3. For `H(u) = C + A u^p`, the exact ceiling uses `floor(C + A u^p)`; for integer `C >= 0` the sharp asymptotic constant is `m_1 + C + A Gamma(p+1) s^{-p}` (attained in the limit `A -> infinity` by atoms `u_j = (j/A)^{1/p}`), while for real non-integer `C` the H-integral loses the fractional-part integral in `(0,1)`.
4. The Weyl-profile closure threshold holds without a strict additive margin: `q_T >= a_* + log(m_* + s_N integral e^{-s_N u} floor(H(u)) du)` (with the corresponding integer-`C` polynomial constant) implies `theta_T <= delta` and `X_T <= c` eventually, with equality attained by the staircase extremum.

**Counterexamples to real-valued sharpness.** (i) `H_1(u) = u/(2(1+u))` satisfies `0 < H_1 < 1/2`, hence `floor(H_1) = 0` and the exact sharp supremum of `M_eff - m_1` is `0`, while `s * integral e^{-su} H_1(u) du = 0.2018...` at `s=1` (certified positive lower bound `> 0.03875`). (ii) `H_2(u) = 1/2 + u` at `s=1` has exact floor integral `0.959517...` versus H-integral `1.5`, a strict defect `> 0.4`. (iii) `H_3(u) = floor(u)` at `s=1` is integer-valued, and its staircase integral `1/(e-1) = 0.5819767...` is exactly attained by atoms at `u_j = j`. Finally `ceil(H)` is not the sharp replacement: for `H_1` it gives integral `1` while the exact supremum is `0`; the sharp majorant is `floor(H)`.

## 4. Universal no-profile obstruction and sharp threshold

**Theorem (no-profile obstruction).** Let `H` be any nondecreasing profile with `H(0)=0` (or any profile finite at arbitrarily small points), `rho > 0`, and `M_0` any integer. There is a sequence of boxes with `T_N = N`, `s_N = 1` and simple positive spectra with `m_1 = 1` and finitely many additional excited eigenvalues such that:

- `q_T -> infinity`,
- exact pass `theta_T = delta e^{-rho - M_0}` with `M_0 -> infinity` (so `d_B = q_T - log M_eff = a_* + rho + M_0 -> infinity` and `X_T = log(1 + theta_T) < c` with arbitrary margin),
- `G(u) > H(u)` at some `u -> 0`.

*Construction.* Choose `u_M -> 0`, put `R_M = floor(H(u_M)) + 1`, place `m_1 = 1` state at gap 0 and `R_M` atoms at gap `u_M` (split into distinct close gaps for a simple spectrum), set the box `N = T = M`, `s = 1`, and choose the leading excited eigenvalue `r_1 = exp(-q_M/M)` with `q_M = a_* + log(1 + R_M e^{-u_M}) + rho + M`. Then `M_eff = 1 + R_M e^{-u_M}` and `theta_M = e^{-q_M} M_eff = delta e^{-rho-M}` exactly; `G_M(u_M) = R_M > H(u_M)`. Since `R_M >= 1`, `q_M -> infinity`. QED.

Thus no fixed cumulative shell majorant (polynomial, exponential, log-corrected, bounded, or any finite-valued profile) is a consequence of uniform strict pass of `(B°)` alone, even with simple spectrum and `q_T -> infinity`. All content of the tuned-box criterion is the exact joint inequality (1.1); a Wilson-specific joint input on `q_T` and `M_eff` is unavoidable.

**Sharp threshold and effective-multiplicity ceiling.** For every finite box,

```
X_T <= c  <=>  M_eff <= e^{q_T - a_*}  <=>  q_T - log M_eff >= a_*,
```

and if `m_1` is the multiplicity of the leading excited eigenvalue then `m_1 <= e^{q_T - a_*}` is necessary and `q_T >= a_* + log m_1` is sharp for each integer `m_1 >= 1` (attained with exactly `m_1` leading atoms and no others). Rational witnesses at `T=1`: a single excited eigenvalue `r_1 = 1/30000` passes (`theta = 3.33e-5 < delta`, `q_T = log 30000 > a_*`); `r_1 = 1/2` fails; `m_1 = 3` with `r_1 = 1/30000` passes (`10^{-4} < delta`) and with `r_1 = 1/20000` fails (`1.5e-4 > delta`); the exact boundary `e^{-q_T} = delta/3` separates them.

## 5. An actual-Wilson weak-coupling principal-box pass sequence

**Theorem.** On the principal box `(2T)^3 x T` (`P = 3(2T)^3 = 24T^3` spatial links and plaquettes) of the actual 4D SU(2) Wilson theory at coupling `beta_T = 2^{-T^2}`, one has `X_T <= c` for every integer `T >= 10`.

*Proof.* (i) Let `|0>` be the constant unit vector in the link configuration space. Then `<0|T_D|0> = d_0 <0|K|0>` with `d_0 = c_0(beta)^P`. Each plaquette holonomy is Haar-distributed under independent Haar links, so `E cos theta_{U_p} = (1/2) E tr U_p = 0`. Jensen's inequality gives `<0|K|0> = integral exp(beta sum_p cos theta_{U_p}) dU >= exp(beta sum_p E cos theta_{U_p}) = 1`, hence `lambda_max(T_D) >= d_0`. (ii) Since `K <= e^{beta P} I`, `Tr T_D^T <= e^{beta P T} Tr D^T`; on the full link space `Tr D^T = (sum_{n>=0} (n+1)^2 c_n(beta)^T)^P`, so with `r_n = I_{n+1}(beta)/I_1(beta)` and `S_T(beta) = sum_{n>=0}(n+1)^2 r_n^T`:

```
X_T <= beta P T + P log S_T(beta) <= beta P T + P (S_T(beta) - 1).
```

(iii) For `0 < beta <= 1` and `n >= 1`, `I_1(beta) >= beta/2` and factoring the positive series gives `I_{n+1}(beta) <= (beta/2)^{n+1} exp(beta^2/(4(n+2)))/(n+1)!`. Since `(n+1)! >= 2^n`, `r_n <= q^n` with `q = beta exp(beta^2/12)/4 <= beta` for `beta <= 1/4`. (iv) With `beta_T = 2^{-T^2}`, `q <= 2^{-T^2}` and `S_T(beta_T)-1 <= 2^{-T^3} C_0` where `C_0 = sum_{n>=1}(n+1)^2 2^{-10(n-1)} < 10`. At `T=10`, `24 T^4 2^{-T^2} = 1.8933e-25` and `24 T^3 2^{-T^3} C_0 = 8.565e-303`, whose sum is `< 1/8192`; both terms are decreasing in `T >= 10`. Hence `X_T <= c` for all `T >= 10`. QED.

**Scope.** This is an actual 4D SU(2) Wilson finite-box statement at `beta_T -> 0`, not along the asymptotic-freedom tuning `beta_N -> infinity`, not a continuum or thermodynamic limit, and not a mass-gap or Smith `E` theorem. It shows that the box inequality `X_T <= c` alone is trivially satisfiable off tuning and must not be used as a mass-gap criterion without the tuning alignment; it neither proves nor refutes the tuned-box/principal-box limits along `beta_N -> infinity`, which remain OPEN.

## 6. Verification and scope

All arithmetic is checked by a deterministic pure standard-library rational-interval script (77 PASS / 0 FAIL, exit 0): exact constants `c, delta, a_*`; character-ring multiplicity tables; Bessel positive-series enclosures and explicit tail bounds for `S_T`, `A_T`, and the exact gauge-invariant class envelope; floor-majorant counterexamples; pass/fail/boundary/effective-multiplicity rational witnesses; the actual-Wilson weak-coupling inequality at `T=10` and monotonicity; and corruption controls that reject the retracted `1,3,9,15` table, the `(2n+1)^2` multiplicity, the ceil-majorant, and corrupted constants.

**Label summary.** Exact convention-fixed multiplicities and class-envelope constants: PROVED/CERTIFIED exact finite computation; counterexample to the `1,3,9,15` identification. Floor-exact sharp majorant theorem: PROVED in the abstract positive-transfer class, with explicit counterexamples to the uncorrected real-valued sharpness and to `ceil(H)`. Universal no-profile obstruction: PROVED/COUNTEREXAMPLE in the abstract positive-transfer class. Sharp threshold/effective-multiplicity ceiling: PROVED. Weak-coupling actual-Wilson principal-box pass: PROVED (actual 4D SU(2) Wilson finite box, off-tuning `beta_T = 2^{-T^2}`). Actual 4D SU(2) Wilson tuned-box/principal-box ceiling along the asymptotic-freedom tuning, Smith `E`, and the mass gap: OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
