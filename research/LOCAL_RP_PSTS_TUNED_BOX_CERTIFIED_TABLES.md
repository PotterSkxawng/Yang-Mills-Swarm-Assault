# Certified exact-rational tables, finite testbed and corruption controls for local reflection-positive/PSTS tuned-box separators

## Summary

This note provides a deterministic, pure-standard-library exact-rational certification package for the local reflection-positive product-Markov separator, its repaired tuned-box phase boundary, the abstract symmetric product-exponential PSTS threshold, and the beta=1 two-sided-class constants. All pass/fail decisions use exact `fractions.Fraction` interval arithmetic (Taylor exponential bounds and `atanh`-series logarithmic bounds); decimal arithmetic is used only for printing. The checker log reports **59 PASS / 0 FAIL**, **11/11 corruption controls rejected**, and exit 0.

The certified objects are:

1. exact brackets for `c=1/8192`, `delta=e^c-1`, `a_*=log(1/delta)`, and rational kernel/RP/tensor-trace identities;
2. exact counterexample certificates and a repaired criterion for the spatially ultralocal local reflection-positive product-Markov spin family (`r_N=1-gamma_N/N`): the tuned-box criterion holds **iff** `liminf gamma_N/log N > 0`;
3. a finite-N critical physical-gap table `gamma_c(N,2,t0)` obtained by exact rational bisection, and an exhaustive 235-row full-scan tuned-box grid (all failing);
4. exact threshold brackets and rational pass/fail witnesses for the abstract product-exponential PSTS class for `q=2..5`, `t0 in {1/2,1,2,3}`;
5. an adjacent-dimension exact 2D Ising exchange-symmetry toy check, and an independent re-certification of the beta=1 class-extremum numerical table;
6. eleven corruption controls, each rejected.

**Scope.** Everything here concerns an explicit local reflection-positive 4D lattice spin product-Markov family (spatially ultralocal, not a PSTS, not a gauge theory, not actual 4D SU(2) Wilson), an abstract nonlocal PSTS class, exact finite algebra, and an explicitly adjacent-dimension 2D toy. No actual 4D SU(2) Wilson statement is proved or refuted: tuned-box, existence, mass gap and Clay-type targets remain open.

## 1. Certified interval engine

- For rational `x >= 0`, truncating the positive Taylor series after `n` terms gives `S_n <= exp(x) <= S_n + [x^{n+1}/(n+1)!]/(1-x/(n+2))` whenever `x/(n+2)<1`.
- For rational `x >= 0`, with `y=x/(2+x)`, `log(1+x)=2 sum_{k>=0} y^{2k+1}/(2k+1)`; partial sums are lower bounds and the tail is at most `2 y^{2n+1}/((2n+1)(1-y^2))`.
- General logarithms use exact binary range reduction `x=2^k u`, `u in [1,2)`, reducing to `log(1+(u-1))`.
- No pass/fail decision uses floating point or `Decimal.ln`.

Certified constants: `c=1/8192`; `delta=e^c-1` with an exact rational bracket of width `2.25e-51` containing `1.2207776338377107627764e-4`; `a_*=log(1/delta) in (9.010852311502157, 9.010852311502158)`; `log(5/4)>1/5`, hence `216 log(5/4)>216/5=43.2>c`.

## 2. Exact kernel and transfer testbed

For `T(r)=rI+(1-r)J/q` with `(q,r) in {(2,1/2),(2,4/5),(3,1/3),(4,7/10),(5,2/3)}`, exact arithmetic verifies symmetry, stochasticity, strict positivity, eigenvectors `1` and `e_k-e_0` with eigenvalues `1` and `r`, and positive leading principal minors. The tensor-square `T(r)^{otimes 2}` is symmetric positive definite (all leading minors positive). The trace identity

`Tr((T(r)^{otimes V})^T) = (1+(q-1) r^T)^V`

is verified by exact dense rational matrix multiplication for dimensions 4, 8, 9 and 16.

## 3. Erratum certificates and repaired local-family criterion

For the local product-Markov family `R_{N,T}=T(r_N)^{otimes (2T)^3}`, `r_N=1-gamma_N/N`, `X_{N,T}=(2T)^3 log(1+(q-1)r_N^T)`:

- **Displayed-witness failure.** At `N=10^8`, `gamma_N=floor(sqrt N)=10^4`, the formula `T0=max(3,ceil((log((q-1)/delta)+4log N)/gamma_N))` gives `T0=3`, while exact log brackets give `X_{N,3} in (149.687391811, 149.687391811) > c=1.220703125e-4`. At `gamma_N=N/10`, similarly `T0=3` and `X_3>146.488026503`.
- **Slow unbounded divergence fails.** `gamma_N=floor(log2 log2 N)` tends to infinity with `gamma_N/log N -> 0`. At `N=2^32` (`gamma_N=5`), certified lower bounds give `X>c` for `t0=1,2,4,8` with values `3.597e24, 1.306e21, 2.154e13, 7.321e-4`.
- **Repaired criterion (proved for this family).** The tuned-box criterion holds **iff** `liminf_N gamma_N/log N > 0`.
  - Sufficiency: if `L=liminf gamma_N/log N>0`, take integer `t0>12/L` and `T0=floor(N t0)`. For large `N`, `r_N^{T0} <= exp(-gamma_N t0/2) <= N^{-L t0/4}` and `X_{N,T0} <= (2Nt0)^3(q-1)N^{-L t0/4} -> 0 < c`.
  - Necessity: if `liminf gamma_N/log N=0`, along a subsequence with `gamma_N/log N -> 0`, the endpoint-min lemma below gives `min_{3<=T<=floor(Nt0)} X_{N,T}=min(X_{N,3},X_{N,floor(Nt0)})`. There `X_{N,3} -> 216 log q >= 216 log 2 > c`, while `r_N^{floor(Nt0)} >= exp(-2 gamma_N t0)` and eventually `gamma_N t0 <= log N` imply `X_{N,floor(Nt0)} >= (Nt0)^3 log(1+(q-1)N^{-2}) >= (q-1)t0^3 N/2 -> infinity`. Hence no fixed `t0` admits a witness.
- **Admissible PSTS witness repair.** The local family is not a PSTS. An earlier witness using entries `2<3` lies outside the quoted `n_mu>=3` domain; the admissible witness is `Z((3,3,3),4)=(17/16)^27` versus `Z((4,3,3),3)=(9/8)^36`, unequal (`5.139032` versus `69.420991`). Over all 16 tuples in `{3,4}^4`, spatial permutations preserve `Z` exactly while the time-space swap fails for 8/16.
- **Minor arithmetic repair.** For the `t0=2` corollary, the displayed step `8N^3/17 >= 216/17` fails at `N=2` (`64/17<216/17`); the conclusion still holds by direct certified `X_{2,3}>c`, `X_{2,4}>c`, and `8N^3/17>=64/17>c` for all `N>=2`.

## 4. Tuned-box enumeration and finite-N critical physical gap

**Endpoint-min lemma.** For `h(T)=T^3 log(1+A e^{-aT})` (`A>=1`, `a>0`), the logarithmic derivative is `3/T - a z/((1+z)log(1+z))` with `z=A e^{-aT}`; `3/T` decreases and `z/((1+z)log(1+z))` increases as `z` decreases because `D(z)=(1+z)log(1+z)/z` has `D'(z)=(z-log(1+z))/z^2>0`. Thus the derivative is strictly decreasing and the minimum over `[3,Tmax]` is attained at an endpoint. Full scans cross-check endpoint searches on `N=3..14`.

**Exact decision predicate.** `X_{N,T}<=c` iff `r^T <= (exp(c/(8T^3))-1)/(q-1)`; rational exp brackets and rational comparison decide each case exactly.

**Exhaustive grid.** For `q=2`, `gamma in {1,2,3,4}`, `N=gamma+1..32`, `t0 in {1,2}`, all 235 full-scan rows fail (`X>c` for every allowed T). A non-vacuous pass control at `N=32, t0=1, gamma=30` is certified.

**Finite-N critical gap.** For fixed `N,q,t0`, there is a unique `gamma_c(N,q,t0) in (0,N)` with `min_T X=c`. Certified bisection (width `<=2.4e-7`) gives for `q=2, t0=1`:

| N | `gamma_c` | `a_*+3log(2N)` |
|---:|---|---|
| 4 | 3.91161165 | 15.249177 |
| 8 | 7.08299595 | 17.328618 |
| 16 | 11.24317154 | 19.408060 |
| 32 | 15.64964559 | 21.487502 |
| 64 | 19.71488376 | 23.566943 |
| 128 | 23.24048317 | 25.646385 |
| 256 | 26.27723832 | 27.725826 |

The sequence is strictly increasing and stays below `a_*+3log(2N)` at every tabulated N. For `t0=2` (`q=2`): `N=4: 3.54149798`, `N=8: 5.62158577`, `N=16: 7.82482280`, `N=32: 9.85744188`, `N=64: 11.62024159`, below `(a_*+3log(4N))/2`. This is a finite exact diagnostic for the logarithmic threshold, not a replacement for the all-N proof above.

## 5. Symmetric product-exponential PSTS thresholds

For `Z_N(n)=1+(q-1)exp(-alpha_N n_1n_2n_3n_4)` with `alpha_N=A/N^4`, `T0=floor(Nt0)`, one has `X_{N,T0}<=c` iff `8A(T0/N)^4 >= a_*+log(q-1)`. Exact brackets of `A_c(q,t0)=(a_*+log(q-1))/(8t0^4)` (width `<1e-12`) and exact rational witnesses on a 1/1000 grid are certified for all 16 cases `q in {2,3,4,5}`, `t0 in {1/2,1,2,3}`. Selected `A_c` values:

| q | t0=1/2 | t0=1 | t0=2 | t0=3 |
|---:|---|---|---|---|
| 2 | 18.021704623 | 1.126356539 | 0.070397284 | 0.013905636 |
| 3 | 19.407998984 | 1.212999937 | 0.075812496 | 0.014975308 |
| 4 | 20.218929200 | 1.263683075 | 0.078980192 | 0.015601026 |
| 5 | 20.794293345 | 1.299643334 | 0.081227708 | 0.016044979 |

For `q=2`: `A=113/100` passes at `t0=1` for all `N>=3`; `A=112/100` fails at `t0=1` for all `N>=3` and passes at `t0=2` for all `N>=2`. For `t0=3/2`, `A=23/100` passes all `N=60..120` and `A=22/100` fails all `N=2..100` (strict witnesses away from the floor-loss equality boundary).

## 6. Adjacent-dimension toy check

For the 2D isotropic Ising model at high-temperature parameter `t=tanh K=1/2`, exact enumeration over all `2^{nm}` spins on the periodic `n x m` torus gives `Z(n,m)=S(n,m)/3^{nm}` with `S(3,4)=S(4,3)=691134861312`, verifying exact coordinate-exchange symmetry. The ultralocal `r=1/2` product family instead has `Z((3,3,3),4) != Z((4,3,3),3)`. This is an adjacent-dimension toy only; it is not a 4D model, not actual Wilson theory, and proves no tuned-box claim.

## 7. Beta=1 two-sided-class constants re-certification

Exact rational Bessel series with geometric tails bracket `I_1(1)` to width `7.1e-68` and give `r_1=0.240193723870...`. Independently bracketed: `S_1=4.423925317880...`, `S_2=1.558870650273...`, `S_3=1.126231900185...`; `A_1=2.121344670813e-1`, `A_2=1.713115040596e-5`, `A_3=6.526208058570e-9`; `Q_1=3r_1+6r_1^2+5r_1^3 in (1.136,1.137)`, `e^{-6}Q_1>delta`, `e^{-12}Q_2 in (1.19e-6,1.195e-6)`. The exact attainment identity on a rational 3x3 spectrum holds for `T=1,2,3`, and the equality witness operator is positive, non-scalar and within its two-sided bounds. These are statements about the relaxed two-sided class, not actual Wilson `X_T`.

## 8. Corruption controls and reproducibility

Eleven intentionally mutated claims are each rejected: changed `c`; shifted `delta` bracket; `A=112/100` declared passing at `t0=1`; wrong trace formula; negative kernel parameter; displayed witness declared passing; bounded-gap grid point declared passing; out-of-domain PSTS witness; inverted log bracket; `A=1/2` declared PSTS passing; corrupted tail comparison. The deterministic Python 3 standard-library checker reads no files and produces `SUMMARY PASS=59 FAIL=0`, `CORRUPTION SUMMARY 11/11 controls correctly rejected`, exit 0.

**Final scope statement.** All finite/exact certificates and the repaired local-family boundary concern the explicit spatially ultralocal local reflection-positive spin family or the abstract nonlocal PSTS class. The 2D Ising check is an adjacent-dimension toy. Actual 4D SU(2) Wilson existence, tuned-box behavior, mass gap and Clay-type targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
