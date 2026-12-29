# Principal-box trace wildcard: sharpened off-asymptotic-freedom pass, moving-box class straddle, raw-bound no-go, and rescaled spectral-gap necessary condition

## Summary card

- **Object.** Actual four-dimensional SU(2) Wilson lattice gauge theory on finite principal boxes `(2T)^3 x T` (`P = 24 T^3` spatial links/plaquettes), transfer operator `T_D = D^{1/2} K D^{1/2}` with `D_e = sum_{n>=0} (n+1) c_n(beta) chi_n`, `c_n(beta) = 2 I_{n+1}(beta)/beta` (seed convention `dim V_n = n+1`), `K = prod_p exp(beta cos theta_p)`, `m I <= K <= M I` with `m=e^{-beta P}`, `M=e^{beta P}`. Trace defect `X_T = log(Tr T_D^T / lambda_max(T_D)^T) = log(1 + theta_T)`, `theta_T = sum_{j>=1} r_j^T`; `c = 1/8192`, `delta = e^c - 1`, `a_* = log(1/delta) = 9.010852311502157...`.
- **Atom studied.** `exists s > 0 exists N_0 forall N >= N_0: X_N(s) <= 1/8192 = c` on the moving principal box `L_N = 2T_N`, `T_N = floor(Ns)`, along the asymptotic-freedom tuning class `ell(beta_N) = log N + C(h) + o(1)`. **Status of the atom: OPEN** - this note proves no direct tuned-sequence upper bound and exhibits no tuned-sequence counterexample.
- **Exact results (labels).**
  1. **PROVED (actual 4D SU(2) Wilson, finite principal boxes, off-AF tuning).** For every integer `T >= 2`, at coupling `beta_T = 1/(196700 T^4)` the actual untruncated Wilson transfer operator obeys `X_{(2T)^3}(T; beta_T) < c`, with explicit bound `X_T <= 24/196700 + 24 T^3 (S_T(beta_T)-1) <= 1.2201329583e-4 < 1.220703125e-4 = c`, where `S_T(beta) = sum_{n>=0}(n+1)^2 r_n(beta)^T`, `r_n = I_{n+1}/I_1`. This improves earlier actual-Wilson off-AF principal-box passes (`T >= 10`, `beta_T = 2^{-T^2}`) to every `T >= 2` and couplings near the exact raw-bound ceiling `c/24 = 1/196608`.
  2. **PROVED (operator algebra; moving tuned-box class straddle).** Along any tuned sequence `beta_N -> infinity`, `ell(beta_N) = log N + C(h) + o(1)`, and any `s > 0`, for all sufficiently large `N`: `K_* = mI + (M-m)P_0` in the two-sided class gives `0 <= X_N^{K_*}(s) <= exp(-24 beta_N T_N^4) -> 0 < c`, while `K' = m P_0 + M(I-P_0)` in the class gives `X_N^{K'}(s) >= log(24 T_N^3) -> +infinity > c` (here `T_N = floor(Ns)`, `P_0` projects onto the top eigenvector of `D`). Hence the class `mI <= K <= MI` with the exact `D` spectrum straddles the threshold on every large tuned principal box: neither direction of class-only argument can decide the atom.
  3. **PROVED (method no-go).** The raw upper bound `X_T <= beta P T + P log S_T(beta)` (from `K <= e^{beta P} I`, `lambda_max >= d_0`, `Tr D^T = d_0^T S_T^P`) can certify `X_T <= c` only when `24 beta T^4 <= c`, i.e. `beta <= c/(24 T^4) = 1/(196608 T^4)`. Every tuned sequence has `beta_N T_N^4 -> +infinity`, so this elementary mechanism fails at every slope for all large `N`.
  4. **PROVED (necessary rescaled spectral-gap rate).** If the atom holds at slope `s`, then `liminf_{N->infinity} (-N log r_1^{(N,s)}) >= a_*/s > 0`, where `r_1^{(N,s)}` is the top eigenvalue ratio of the normalized actual transfer operator on the slope-`s` principal box. Thus any proof or counterexample must control a uniformly positive rescaled top spectral gap (continuum mass-gap ratio); if it vanishes along a tuning at every slope, the atom fails at every slope.
- **Certified computation.** Pure standard-library exact rational/interval checker (66 checks, 0 failures, deterministic, no file reads) brackets all constants and verifies every inequality and eight corruption controls.
- **Scope.** `X(1) > 0.699862173 = 5733.27 c` on the fixed one-site slice at `beta=1` and `X_1 > 1.4408 c` on the fixed principal-aspect box `L=2, T=1` at `beta in [0.03,0.055]` are separate finite-box statements and are not verdicts on the moving tuned sequence. No actual-Wilson continuum, mass-gap, uniqueness, or Clay claim is made.

---

## 1. Theorem 1 - sharpened actual-Wilson off-AF principal-box pass for all `T >= 2`

**Theorem 1.** For every integer `T >= 2`, on the principal box `L = 2T` (`P = 24 T^3`), at coupling `beta_T = 1/(196700 T^4)`,

```
X_{(2T)^3}(T; beta_T) <= 24/196700 + 24 T^3 (S_T(beta_T) - 1) < c = 1/8192,
```

with the uniform exact bound `1.2201329583e-4` (margin `5.701667e-8`); `T = 1` fails the same raw bound at this coupling.

**Proof.** (i) `<0|K|0> = Z_{3D}(beta) >= 1` by Jensen (`cos theta_p` has mean zero under independent Haar links), so `lambda_max(T_D) >= d_0`. (ii) `T_D <= e^{beta P} D` gives `Tr T_D^T <= e^{beta P T} Tr D^T`; with corrected multiplicity `(n+1)^2`, `Tr D_e^T = c_0(beta)^T S_T(beta)` and `Tr D^T = d_0^T S_T(beta)^P`, hence `X_T <= beta P T + P log S_T(beta) <= beta P T + P(S_T-1)`. (iii) For `0 < beta <= 1/4`, positive Bessel series give `r_n(beta) <= q(beta)^n` with `q(beta) = beta e^{beta^2/12}/4 <= beta`, so `S_T(beta)-1 <= beta^T G(beta)`, `G(x) = (1+x)/(1-x)^3 + 2/(1-x)^2 + 1/(1-x) < 401/100` for `x <= beta_2 = 1/(196700*16) = 3.1774e-7`. (iv) With `alpha = 1/196700`, `beta_T = alpha/T^4 <= beta_2`, `beta_T P T = 24 alpha = 1.220132181e-4`, and `P(S_T-1) <= 24(401/100) alpha^T T^{3-4T} <= 24(401/100) alpha^2/32 = 7.7698e-11` (`T^{3-4T} <= 2^{-5}` for `T>=2`). Sum gives `1.2201329583e-4 < c`. ∎

## 2. Theorem 2 - moving tuned-box class straddle

**Theorem 2.** Let `(beta_N)` satisfy `beta_N -> infinity`, `ell(beta_N) = log N + C(h) + o(1)`, fix `s > 0`, and put `T_N = floor(Ns)`, `L_N = 2T_N`, `P_N = 24 T_N^3`, `m = e^{-beta_N P_N}`, `M = e^{beta_N P_N}`. For all sufficiently large `N` (`beta_N >= 1`, `T_N >= 2`, `beta_N <= 4 T_N`), with `P_0` the projection onto the simple top eigenvector of `D`:

```
K_* = mI + (M-m)P_0 in [mI, MI]:   0 <= X_N^{K_*}(s) <= exp(-24 beta_N T_N^4) -> 0 < c,
K'  = mP_0 + M(I-P_0) in [mI, MI]: X_N^{K'}(s) >= log(24 T_N^3) -> +infinity > c.
```

**Proof.** `T_* = D^{1/2}K_*D^{1/2}` has eigenvalues `M d_0` and `m d_i` (`i>=1`), so `lambda_max(T_*) = M d_0` and `X_T^{K_*} = log(1 + e^{-2 beta P T} (Z_T^{GI}-1))`. Every non-vacuum gauge-invariant state has `d_i/d_0 <= r_1`, so `Z_T^{GI}-1 <= r_1^{T-1} S_1(beta)^P`; using `S_1(beta) <= e^{beta^2/4}(1+beta/2)e^{beta/2}` and `log(1+x)<=x`, the exponent is at most `-48 beta T^4 + 24 T^3(beta^2/4 + beta/2 + log(1+beta/2)) <= -24 beta T^4` when `1 <= beta <= 4T` and `T>=1`. Since `beta_N = O(log N)` and `T_N >= sN/2`, `beta_N <= 4T_N` eventually and `24 beta_N T_N^4 -> infinity`, giving `X_N^{K_*} <= exp(-24 beta_N T_N^4) -> 0`. For `K'`, `T' = D^{1/2}K'D^{1/2}` has eigenvalues `m d_0` (on `P_0`) and `M d_i` (`i>=1`); on a torus of side `L=2T >= 4` the top non-vacuum `D`-eigenvalue ratio is `d_1/d_0 = r_1^4` (smallest cycle length four with label `n=1`), so `d_0/d_1 = r_1^{-4} <= r_1(1)^{-4} < 300.44 < e^6 < e^{48} <= e^{2 beta P}` for `beta>=1, T>=2`; hence `lambda_max(T') = M d_1`. Dividing the trace by `(M d_1)^T` gives `X_T^{K'} >= log(m_1) >= log(P) = log(24T^3) > log 192 > c`. ∎

At `T=1, L=2` the same `K'` yields `X_1^{K'} >= log 12 > c` for `beta >= 1`.

## 3. Theorem 3 - raw trace/`lambda_max` upper-bound no-go

**Theorem 3.** The bound `X_T <= beta P T + P log S_T(beta)` can certify `X_T <= c` only if `beta P T = 24 beta T^4 <= c`, i.e. `beta <= c/(24 T^4) = 1/(196608 T^4)`. Along every tuning `beta_N -> infinity` with `T_N = floor(Ns) >= sN/2` eventually, `24 beta_N T_N^4 -> +infinity`, so the raw bound exceeds `c` for all large `N` at every slope `s > 0`. More generally any upper bound using only `K <= e^{beta P} I` and `lambda_max >= e^{o(beta P)} d_0` retains an uncancelled positive term `(1-o(1)) beta P T -> +infinity` along tuned sequences. This is a method no-go; it makes no claim about actual `X_N(s)`.

## 4. Theorem 4 - necessary rescaled spectral-gap rate

**Theorem 4.** Fix `s > 0` and a tuned sequence `(beta_N)`. Let `r_1^{(N,s)} = lambda_1(R_{N,s})` be the top eigenvalue ratio of the normalized actual Wilson transfer operator on the slope-`s` principal box. If `X_N(s) <= c` eventually, then

```
liminf_{N->infinity} ( -N log r_1^{(N,s)} ) >= a_*/s = log(1/delta)/s > 0.
```

**Proof.** `theta_{T_N} >= (r_1^{(N,s)})^{T_N}`; `X_N(s) <= c` gives `theta_{T_N} <= delta`, hence `-N log r_1^{(N,s)} >= N a_*/T_N = a_*/s_N` with `s_N = T_N/N -> s`. ∎

The thresholds are `a_*/s = 9.010852 (s=1)`, `4.505426 (s=2)`, `18.021705 (s=1/2)`, `90.108523 (s=1/10)`. Since `ell(beta_N)=log N+C(h)+o(1)` identifies `N` with `e^{ell(beta_N)}` up to constants, a passing slope requires a uniform positive continuum mass-gap ratio along the tuned boxes. The top ratio depends on `s` through `L_N=2floor(Ns)`; no monotonicity in `s` is asserted. Positive gap alone is not sufficient: uniform control of the effective excited-state multiplicity `M_eff,N(s) = sum_{j>=1}(r_j/r_1)^{T_N}` is also required.

## 5. Verification

The companion pure-standard-library exact-rational checker (`wildcard_checks.py`, output `checks.log`, 66 PASS / 0 FAIL, runtime ~34 s, deterministic, reads no files) brackets `c`, `delta=e^c-1`, `a_*=log(1/delta)`, `r_1(1) = 0.24019372387...`; verifies Theorem 1 uniformly and for `T=2..12`, the `T=1` failure, and the sharp raw-bound ceiling `c/24 = 1/196608`; verifies the series bound for `S_1(beta)` at `beta=1,2,3,1/2`, the tuned reduction steps and `e^6 > r_1(1)^{-4}`, the `log(24T^3) > c` lower bounds; the raw-bound thresholds; the gap thresholds; corrected one-site constants `A_2 = 5.71279e-6`, `A_3 = 2.70332e-9` (weights `(n+1)^2`) and the exact `K=mI` threshold (`Q_T > delta` for `T=2..7`, `Q_T < delta` for `T>=8`); plus eight corruption/negative controls (rejecting a smaller `c`, `alpha=c/24`, wrong `(2n+1)^2` weights, the `T>=1` claim at `alpha=1/196700`, `alpha=c/24*(1+1e-6)`, a corrupted `r_1`, and the small-`beta` failure of the `lambda_max=Md_1` condition).

## 6. What remains open

The atom `exists s > 0 exists N_0 forall N >= N_0: X_N(s) <= 1/8192` along the tuning class `ell(beta_N) = log N + C(h) + o(1)` remains **OPEN**. Class-only, raw-trace/Jensen, and finite-box-only routes cannot decide it; a decisive proof or counterexample requires new actual-Wilson control of the rescaled top spectral gap and low-lying effective multiplicity along moving tuned principal boxes (equivalently, the time-direction thermodynamic/free-energy uniformity for the 4D SU(2) Wilson transfer operator). No continuum limit, mass gap, or other Clay-level claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
