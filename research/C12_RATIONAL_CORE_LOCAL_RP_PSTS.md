# Machine-checkable rational core for local reflection-positive/PSTS separators and the tuned-box gap

## Summary

We give an exact-rational, deterministic, dependency-free certificate and corrected finite statements for the local reflection-positive product-Markov separator and the associated tuned-box criterion `(B_tun)`. For the `q`-state product-Markov family with single-site kernel `T(r) = r I_q + (1-r) J_q/q`, `r_N = 1 - gamma_N/N`, and exact trace pressure

`X_{N,T} = (2T)^3 log(1 + (q-1) r_N^T)`, `theta_{N,T} = e^{X_{N,T}} - 1 = (1 + (q-1) r_N^T)^{(2T)^3} - 1`,

the tuned-box datum `(B_tun)` at threshold `c = 1/8192` (with `delta = e^c - 1`) holds **if and only if** `liminf_N gamma_N / log N > 0`. In particular, `gamma_N -> infinity` alone is not sufficient: `gamma_N = ceil(sqrt(log N))` diverges yet fails `(B_tun)` for every `t0 > 0`. The proof is elementary (model class only, not gauge theory).

## Corrected phase-boundary theorem (model class; proved paper-level, finite core certified)

Let `q >= 2`, `0 < gamma_N < N`, `r_N = 1 - gamma_N/N`. `(B_tun)` means: there exist `t0 > 0` and `N0` such that for every `N >= N0` there is an integer `T0` with `3 <= T0 <= N t0` and `X_{N,T0} <= c = 1/8192`.

1. **Pass.** If `liminf gamma_N / log N > 0`, then `(B_tun)` holds. More precisely, if `liminf gamma_N/log N > 3/t0`, then `T0 = floor(N t0)` works for all large `N`.
2. **Failure.** If `liminf gamma_N / log N < 3/(2 t0)` (in particular if it is `0`, or if `gamma_N` is bounded, or if `gamma_N = o(log N)`), then along a subsequence `X_{N,T} > c` for **all** `3 <= T <= N t0` and all large `N` in that subsequence.
3. Hence `(B_tun) <=> liminf_N gamma_N/log N > 0`.

Proof sketch: in (1), `T0/N -> t0`, `(1-x)^T <= e^{-xT}`, and `log(1+x) <= x` give `X_{N,T0} <= 8 t0^3 (q-1) N^{3 - L'(1-eta)t0} -> 0` when `gamma_N >= L' log N` eventually and `L'(1-eta)t0 > 3`. In (2), along a subsequence `gamma_N <= eps log N` with `2 eps t0 < 3`, use `r_N^T >= exp(-2 gamma_N T/N)`, `u = T/N in [3/N, t0]`, and `log(1+x) >= x/(1+x)` to obtain `X_{N,T} >= 8((q-1)/q) N^3 u^3 N^{-2eps u}`; the function `u^3 N^{-2eps u}` has minimum at an endpoint `u=3/N` or `u=t0`, giving `> c` uniformly (at `u=3/N` the bound tends to `216(q-1)/q >= 108`, at `u=t0` it diverges like `N^{3-2eps t0}`).

## Errata repaired in the rational core

- **Displayed-witness error.** A seed proof used `r_N^{T0} <= exp(-gamma_N T0)` instead of `exp(-gamma_N T0/N)`. Explicit counterexample certified with exact rational bounds: `q=2`, `N=10^6`, `gamma_N=14` gives `T0 = ceil((log(1/delta)+4 log N)/14) = 5`, and `r_N^5 > 1/2`, so `theta_{N,5} >= (3/2)^1728 - 1 > delta`, i.e. `X_{N,5} > c`, while the claimed seed bound `N^3(q-1)e^{-gamma_N T0} < delta` holds. The criterion is corrected to `liminf gamma_N/log N > 0`.
- **PSTS permutation witness domain.** The seed witness `(2,2,2,3)` vs `(3,2,2,2)` has entries below the PSTS axiom domain `n_mu >= 3`. The repaired domain-valid witness `(3,3,3,4)` vs `(4,3,3,3)` satisfies `(17/16)^27 != (9/8)^36` exactly.
- **`t0=2` boundary.** The seed chain `8N^3/17 >= 216/17` fails at `N=2`; the conclusion is verified directly: `(1-1/N)^T >= 1/16` for `2 <= N`, `3 <= T <= 2N`, and `(17/16)^216 - 1 > 1 > delta`.
- **Product-exponential PSTS threshold.** At exact critical `liminf alpha_N N^4 = A_c(t0)`, pass/fail depends on subleading terms (`A_c - 1/N` fails, `A_c + 1/N` passes). The existential criterion `liminf alpha_N N^4 > 0` survives; `A=113/100` passes at `t0=1`, `A=112/100` fails at `t0=1` and passes at `t0=2`.

## Finite certificate contents

A pure exact-`Fraction` script (Python standard library only, no files/network/float/randomness) checks 43 statements with exit 0, and an audit checks imports/determinism (7/0):

- **Constants:** exact Taylor enclosures for `exp` (geometric tail) and `atanh` enclosures for `log`; `c < delta < 1/8000`, `delta - c > 0`, `delta` enclosure width `< 1e-40`; `a_* = log(1/delta) in (9.010852311502157, 9.010852311502158)`; `A_c = a_*/8 in (1.12635653893776, 1.12635653893777)`; `exp(1/5) < 5/4` and `exp(1/17) < 17/16`.
- **Single-site kernel and transfer:** for `q in {2,3,4,5}` and five rational `r` values: exact symmetry, strict positivity, row sums 1, `T 1 = 1`, `T(e_0-e_j) = r(e_0-e_j)`, positive leading principal minors; exact brute-force tensor-power trace identity on `2^V`/`3^V` matrices for `V<=3, M<=3`; binomial multiplicity identity `sum_k C(V,k)(q-1)^k r^{kM} = (1+(q-1)r^M)^V`.
- **Tuned-box floor:** exhaustive exact scans `(1-1/N)^T >= 1/4` for `2<=N<=120, 3<=T<=N` and `>= 1/16` for `3<=T<=2N`; uniform power bounds; direct exact `theta > delta` samples; the erratum counterexample and slow-divergence witness; corrected pass samples `N=10^k, k=5..8`.
- **PSTS and diagonal two-sided extremum:** exact repaired witness inequality; product-exponential threshold witnesses; finite diagonal check of `sum_i ((k_i d_i)/(k_0 d_0))^T >= sum_i ((m d_i)/(M d_0))^T` on the spectrum `(10,6,3,1)` for `T=1,2,3` with equality at `k*=(M,m,m,m)`.
- **Corruption controls:** mutated trace exponent, false quarter bound at `N=2,T=4`, false `delta < c`, false power inequality, false PSTS equality, wrong threshold witness `A=111/100`, and reversed box point are all rejected.

## Scope

All results concern an explicit local reflection-positive 4D lattice spin transfer family and abstract PSTS/diagonal algebra. They are not a gauge theory and do not prove or refute actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, Smith `E`, `(H2)`, or the mass gap; all actual-Wilson targets remain **OPEN**. No floating-point value is used in any decision; the certificate is deterministic and reproducible from the standard library.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
