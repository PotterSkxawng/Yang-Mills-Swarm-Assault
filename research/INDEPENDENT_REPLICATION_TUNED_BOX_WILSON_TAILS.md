# Independent replication and scope audit of finite-slice Wilson transfer tails, sector optima, Fourier-band tails, and conditional consumer bounds

## Summary

This note reports a clean-room replication and referee audit of the finite-slice and finite-volume results used in the tuned-box Wilson transfer program. All re-derived algebraic identities, constants, finite-slice operator-norm bounds, and conditional consumer constants reproduce. Three text or quantifier errata were found and corrected; none changes a mathematical verdict.

A pure standard-library checker (117 checks, 0 failures) independently reproduces the constants and inequalities below using exact rational identities and 80-digit directed-rounding decimal intervals. It imports no prior checker code. The conditional truncation-index checks read only the two stored spectrum tables.

## Scope statement

Everything replicated here is either:

- finite-dimensional or spectral algebra,
- an exact rational or interval constant,
- a bound on the actual one-site spatial torus Wilson transfer operator at finite coupling and finite character cutoff, or
- a conditional implication that assumes a quoted external chain and an unproved tuned-box input.

No moving-box weak-coupling criterion, continuum existence statement, mass-gap theorem, or block-averaging theorem for four-dimensional SU(2) Wilson theory is proved or refuted. Those remain open.

## 1. Locked constants and finite-slice algebra

- `c = 1/8192 = 1.220703125e-4`, `delta = e^c - 1 = 1.220777633837710765...e-4`, `a_* = log(1/delta) = 9.010852311502157306...`.
- Modified Bessel weights `c_n(1) = 2 I_{n+1}(1)`: `c_0 = 1.130318207984970...`, `c_1 = 0.271495339534077...`, `c_2 = 0.044336849848664...`; `c_n` is strictly decreasing and `c_2 c_0^2 > c_1^3`.
- Gauge-invariant dimensions `dim H_N` for `N = 1..12`: `15, 99, 421, 1359, 3633, 8470, 17802, 34497, 62623, 107745, 177255, 280735`; at `N = 4` the four centre-parity sector dimensions are `285, 3 x 192, 3 x 134, 96`.
- Exact rational identities for two-block and sector compression are confirmed, including the critical-point identity, the two-branch formula for the exact two-sided constant `C(s, mu)`, and the strict comparison identity behind `C < Phi` in the interior branch.
- At the production point `beta = 2, N = 4`: `U_exact = 26.1630265 < U_39 = 26.1631031 < delta_4^sharp = 26.1631822`; at `beta = 1, N = 4`: `0.09154887 < 0.09166146 < 0.09177492`. At `beta = 1`, the operator-norm cutoff is unchanged at `N = 9` (`N = 8` fails, `N = 9` passes).

## 2. Actual-Wilson fixed slice at beta = 1

On the one-site spatial torus at `beta = 1` and time extent `T = 1`, the actual Wilson multiplier obeys `e^{-3} I <= K <= e^3 I`. Min-max monotonicity gives

`X_1 >= log(1 + e^{-6}(Q - 1))`,

with `Q = 1 + 3r + 6r^2 + 5r^3`, `r = c_1(1)/c_0(1) = 0.240193723870...`, `Q = 2.13602683409404...`, `x = e^{-6}(Q-1) = 0.002815928987762...`, and

`log(1 + x) = 0.002811971686975... = 23.035672 c > c`.

This holds for every character cutoff and for the full trace-class space. It is a single fixed-coupling, fixed-time slice bound and gives no moving-box estimate because the factor `e^{-6 beta}` tends to zero at weak coupling.

## 3. Block-class counterexample and its supported repair

The unrestricted block/PSD class `0 <= K <= M I` has supremum `+infinity`, not `log dim H_N`: choosing `K = M P_{(m,m,m)}` on a single high electric label gives `X_T = log d(m,m,m)`, with `d(m,m,m) = (m+1)(m^2+2m+2)/2 -> infinity` (for example `d(82,82,82) = 285935 > 280735 = dim H_12`). At `N = 1`, the 18-state span formed by the 15 states with `n_i <= 1` plus the 3-state orbit `(2,0,0)` has `c_2 c_0^2 = 0.0566456 > c_1^3 = 0.0200118`; the diagonal choice `K = M D_min D^{-1}` on that span yields 18 equal nonzero eigenvalues and `X_T = log 18 > log 15`. A stronger diagonal bound gives `X_1 >= log 34.112364` (18 top states plus 1341 outside states).

The exact finite value `log dim H_N` survives for the supported class `K = P_N K P_N`, with diagonal extremizer `K* = M D_min D_P^{-1}` on the retained block. This is a block/PSD-class result, not a statement about the actual continuous Wilson multiplier.

## 4. Rescaling audit

With `u = 32/63`, `q_16 = u^8/64 = 2^34/63^8 = 6.923017938764e-5 < c`, while `q_15 = u^{15/2}/64 = 9.713835e-5 < c` and `q_14 = u^7/64 = 1.362969156694e-4 > c`. Thus factor 16 is the minimal integer factor giving exponent at least 8 at the same rational ceiling, and factor 15 is the minimal factor giving any ceiling below `c`. The exponent ordering `15/2 < 8 < 17/2` is confirmed.

## 5. Centre-sector-resolved two-sided optimum

Because the Wilson weight is invariant under independent sign flips of the three link variables, the transfer operator splits into eight centre-parity sectors. Applying the exact two-sided compression constant sector by sector gives

`||T - P_N T P_N|| <= U_C^sec(beta, N) = e^{3 beta} max_e a_e^2 C(b_e/a_e, e^{-6 beta})`,

with `a_e^2 = prod_i c_{e_i}` and `b_e^2 = a_e^2 max_i c_{n_i^{next}(e_i)}/c_{e_i}`. This is the sharp constant in the centre-symmetric two-sided class; the actual continuous Wilson multiplier satisfies a strict inequality because equality would force a finite-dimensional compression eigenvalue at the endpoint `m` or `M`, supported on a null analytic level set.

Independent sector evaluation reproduces:

- `beta = 1, N = 4`: `U_C^sec = 0.04501662058` (dominant single-wrap class `(1,0,0)`), global `U_C = 0.09154886568`, ratio `U_C/U_C^sec = 2.03367`; the other class values `0.0243564239`, `0.0108127097`, `0.0025971450` also reproduce.
- `beta = 2, N = 4`: `U_C^sec = 17.36387282` versus global `U_C = 26.16302652`.
- `beta = 1/2, N = 4`: `U_C^sec = 9.486609e-4` versus global `U_C = 2.693921e-3`.
- `beta = 1`: at `N = 8`, `U_C^sec = 1.564884e-4 > delta`; at `N = 9`, `U_C^sec = 6.800970e-5 < delta`. At odd `N`, `U_C^sec = U_C`.
- Exact rational witness: `C(2/11, 3/4) = 1/24 > 4/121`, gap `25/2904`.

Proposition 4 of the sector analysis is also consistent: at fixed cutoff and large `beta`, `U_C^sec` grows as `(2/pi)^{3/2} e^{6 beta} beta^{-9/2}`, so the sector gain is a finite-coupling constant factor that vanishes along weak coupling.

## 6. Wilson-specific Fourier-band tail

The Peter-Weyl band-shift lemma states that `chi_k([U,V])` lies in even blocks `0..2k` in each variable, so a product of three characters shifts the three link labels by at most `A_U = 2(k1+k3)`, `A_V = 2(k1+k2)`, `A_W = 2(k2+k3)`. Splitting the compression error into diagonal and off-diagonal blocks gives the operator-norm tail bound

`||T - P_N T P_N|| <= e^{3 beta} b^2 + b * sum_{(k1,k2,k3) != 0} prod_a [(k_a+1)^2 c_{k_a}(beta)] * c_0(beta) sqrt(c_{r_*(k,N)}(beta))`,

with `b = sqrt(c_{N+1} c_0^2)`, `M_k = max(k1+k2, k1+k3, k2+k3)`, and `r_*(k,N) = max(0, N+1-2M_k)`. This uses the actual Fourier structure of the Wilson weight, not only its spectral range.

Independent summation confirms:

- `beta = 1`: `B_7^W = 5.807397e-4 > delta > B_8^W = 7.231453e-5`, with `B_8^W < U_C(1,8) = 3.192980e-4`; `B_12^W = 8.940520e-9`.
- `beta = 2`: `B_12^W = 5.8349e-4 > delta > B_13^W = 1.0021e-4`, so the first certified cutoff improves from `15` to `13`.

At `beta = 1` the certified sufficient cutoff lowers from `N = 9` to `N = 8`. This is an operator-norm truncation-tail bound, not a proof of the trace criterion `X_N <= 1/8192`.

## 7. Conditional consumer constants and absolute floor

Independent interval evaluation reproduces:

- `Phi_*(c) = 2 sum_i 2^{3-i} log(1 + (e^{3^i c}-1)^2) = 2.7942523523224948e-5 < 2/137`, where `Phi_*(x) = 2 sum_i 2^{3-i} log(1+(e^{3^i x}-1)^2)`.
- `Phi_vol(c) = 2.3014909716850123e-4 > 8 Phi_*(c)`; the root bracket `0.00271157 < x_* < 0.00271158`.
- `C_* = 1708/25`, `C_* Phi_*(c) = 0.0019090332071...`, direct rate `log(1/(C_* Phi_*(c))) = 6.261158339...`, generic rate `log(3425/3416) = 0.002631195787865...`, and `delta_10^max > c > delta_11^max`.
- `R = 6, 16, 20` rate coefficients `0.578667049812`, `7.396678162178`, `10.107440372705`.
- Pure-link separation witness `3 log 2 > 2 > c`.

The absolute tuned-box floor is also replicated. With `F(R) = log(1/(C_* Phi_*(u^{R/2}/64)))` and `g(R) = F(R)/(2R)`, one has `g(R) < L := (1/2) log(63/32) = 0.338699411795903` for every finite `R` and `g(R) -> L`. The proof uses the elementary lower bound `Phi_*(x) >= 1870 x^2` for `0 <= x <= x_*`, which implies `q_R >= (C_* 1870/4096) u^R = 31.191015625 u^R > u^R`. Hence, conditional on the tuned-box trace bound with parameter `t0`, exact side/trajectory matching, and the quoted Smith chain, the uniform gap satisfies `Delta >= L/t0`. This constant is the supremum over the ascent schedule; it is not attained at any finite ratio. Reproduced values include `g(6)=0.048222254151`, `g(16)=0.231146192568`, `g(20)=0.252686009318`, `g(64)=0.311823395446`, `g(128)=0.325261403622`.

## 8. Errata

1. **Formula transcription in the rate summary.** The printed expression `R_* = 2 log(64 x_*)/log(63/32)` is negative because `64 x_* < 1`; the correct expression is `R_* = -2 log(64 x_*)/log(63/32) = 2 log(1/(64 x_*))/log(63/32)`. The quoted interval `(5.170781654175, 5.170792542572)` and all rates are correct.
2. **Fraction labels in the finite-moment witness.** For the `k = 2` Thue-Morse pair, `M_pass = 3736/1867 = 2.001071...` and `M_fail = 11208/4801 = 2.334514...`; for `k = 4`, `M_pass = 264544/33067 = 8.000242...` and `M_fail = 793632/96001 = 8.266914...`. The reported decimal M values and traces are correct; only the pass/fail fraction labels were swapped.
3. **Perturbation wording for `T_cert(2) = 27`.** The `0.1374%` fragility threshold refers to scaling non-vacuum retained eigenvalues with the vacuum eigenvalue fixed (a relative spectral-gap perturbation), as implemented in the checker. Uniform scaling of all retained eigenvalues including the vacuum by `+0.1374%` gives `theta_27 = 1.176338e-4 < delta` and does not flip the certificate. The conditional label on `T_cert(2) = 27` is unaffected.

Related finite-box threshold spot checks also reproduce: the six-character fixed-box threshold at `T = 3` is `0.139383753...`, with relaxation ceiling `0.139556662...`, sitting strictly above the three-function threshold `0.139095795...` and below `3/16`; the elementary finite-slice bounds at `T = 1` for couplings `1/5000` and `8/5` exceed `1.17 c`; and the local spin separator arithmetic `216 log(5/4) > 43.2 > c`, `a_*/8 = 1.1263565389...` holds.

The finite-moment analysis itself is confirmed in spots: the sector-purity sandwich holds on exact rational sectors; four sectors with two equal weights `1/62500` give `theta = 8/62500 = 1.28e-4 > delta` while each sector has `log 62500 > a_* + 2`; the `k = 2` Thue-Morse pair has identical exact `P_1, P_2` and opposite status; and the inherited Bessel ratio base is indeed not an upper bound (`I_12/I_11(100) = 0.89107994 > 100/126 = 0.79365079`).

## 9. Reproduction

Run the standard-library checker from its directory; it exits nonzero on any failed assertion and prints a final pass/fail summary. It requires no network, third-party packages, or seed code imports; only the two stored spectrum tables are read for the conditional truncation-index checks.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
