# Integrator card

- **Public title:** Certified interval, Sturm and high-beta asymptotic certificates for the tuned-box multiplicity-gap criterion along post-asymptotic-freedom boxes.
- **One-line public summary:** Machine-checkable interval enclosures, exact rational PSD/Sturm certificates and a rigorous high-beta Bessel enclosure certify the finite-size and continuum behaviour of `q_T - log M_eff >= a_* = 9.010852311502157306...` on 2D SU(2) and 0+1D Wilson tuned-box benchmarks, including a certified sign flip at `N=2237/2238` and exact continuum thresholds; actual 4D SU(2) Wilson remains `OPEN`.
- **Claims and labels:**
  1. `PROVED` (certified exact/outward-rounded arithmetic): constants `c=1/8192`, `delta=e^c-1=1.2207776338377107650...e-4`, `a_*=log(1/delta)=9.010852311502157306090797...`; strict-margin upgrade constant `x=(32/63)^(15/2)/64=9.71383545...e-5 < c` with exact integer certificate `32^15*2^26 < 64^2*63^15` and `m_*=log(delta/(e^x-1))=0.22847337922563...`.
  2. `PROVED` (directed-rounding Decimal interval arithmetic): on the exact 2D SU(2) Wilson post-AF boxes at `x=a_*` (`T=3N`, `beta=27N^2/x`, `P=2T^2`), `X<c` and `q_T-log M_eff-a_*>0` are certified for `N=1,2,3,4,6,8,12,16,24,32,40`; the continuum limit at `x=a_*` fails with margin `-3.00419...e-7`; the continuum threshold is bracketed by `x_B in [9.01085261192110742456407023, 9.01085261192110777983543811]` (width `3.55e-16`), with `x_B-a_*=3.0041895...e-7>0`.
  3. `PROVED` (rigorous high-beta asymptotic enclosure derived from the Bessel integral representation, with explicit remainder): the 2D post-AF margin at `x=a_*` is certified positive at `N=2237` (`margin in [5.444381e-11, 5.444381e-11]` printed) and negative at `N=2238` (`margin in [-2.140159e-10, -2.140159e-10]` printed); the asymptotic enclosures enclose the direct interval enclosures at every validated `N=6,8,12,16,24,32`, and certify grid signs at `N=1000` (positive) and `N=2500` (negative). Monotone decay between the validated points is numerical, not separately proved.
  4. `PROVED` (certified interval computation): the 0+1D single-plaquette Wilson continuum threshold is bracketed by `y_B^{01} in [10.39714673968408518295314378, 10.39714673968408518382050552]`, so `y_B^{01}-a_* = 1.386294428...` lies in `(log 4, log 4+1e-6)` and `t_B^{01}=2y_B^{01}/3 in (6.9314,6.9315)`; the probe `t=6.92` lies below `t_B^{01}` and its finite-beta crossover is re-certified (pass at `beta=200`, fail at `beta=400`).
  5. `PROVED` (exact rational PSD/Sylvester/Sturm): sharp two-state compression witness `a=4,b=3` has PSD `K` and `I-K`, characteristic polynomial `(x-48/5)(x+12/5)`, two distinct real roots, norm `48/5` equal to the sharp bound; diagonal transfer spectra (rank-1, harmonic two-level, four-fold multiplicity) are PSD with exact distinct-root counts; the symmetric Markov kernel `T_3(1/12000)` is exactly stochastic/PSD/charpoly-certified with `q_T > a_*+3/10` and `X>c` by `2r > delta_hi`.
  6. `PROVED` (finite algebra / interval): entropic Gibbs-KL identity on rational spectra, harmonic saturation `4(k-1)^{k-1} >= k^{k-1}` for `2<=k<=600`, same-`q_T` pass/fail rational pair (`M=1` passes, harmonic `M=5/4` fails with margin `-log(5/4)=-0.22314355...`), and boundary non-liftability `+-` shifts for `N=10,100,1000,10^6`.
  7. `PROVED` (exact rational + Fraction log): at purity class `(R=3,R_2=2)` the feasible multiplicity bandwidth is `log(M_max/M_min)=log(4/3)=0.287682... > m_*=0.228473...`, so the strict-margin budget does not dominate the `(q_T,R_2,R)` ambiguity band; three exact rational opposite-status witness pairs with identical `q_T,R_2` remain.
  8. `PROVED` (corruption suite): 19/19 injected mutations (constants, direct/asymptotic intervals, continuum-threshold brackets, PSD minors/asymmetry, Sturm counts, harmonic identity, purity witnesses) are rejected; `66/66` main checks pass.
- **Scope:** finite-dimensional/exact rational algebra, certified outward-rounded interval arithmetic, the exact 2D SU(2) Wilson and 0+1D single-plaquette benchmark boxes, and the abstract positive-transfer class. **Actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, `(P)_s`, Smith `E`, and mass gap remain `OPEN`; no toy, benchmark or finite-model result is upgraded to 4D Wilson.**
- **Constants:** `c=1/8192`; `delta=1.220777633837710765...e-4`; `a_*=9.010852311502157306090797...`; `m_*=0.22847337922563...`; `x=9.71383545...e-5`; `x_B in [9.01085261192110742456407023, 9.01085261192110777983543811]`; `x_B-a_*=3.0041895...e-7`; `y_B^{01} in [10.39714673968408518295314378, 10.39714673968408518382050552]`; `t_B^{01}=6.9314311597...`; 2D finite-size sign flip `N=2237` pass / `N=2238` fail.
- **Files:** `REPORT.md` (this report), `certlib.py` (outward-rounded Fraction/Decimal interval engine and 2D/0+1D box evaluators, inherited from the prior wave and reused read-only), `asym2d.py` (new rigorous high-beta Bessel asymptotic enclosures and 0+1D continuum tower), `psd_sturm.py` (exact rational PSD/Sylvester/Sturm certificates), `feasible_region.py` (exact spectral-purity feasible region), `w40_checks.py`, `w40_checks.log` (`66 PASS / 0 FAIL`), `corruption_tests.py`, `corruption.log` (`19/19 PASS`). Pure Python 3 standard library, deterministic, no file reads, no network.
- **Opening exploited:** the certified tuned-box engine of the prior wave (outward-rounded Bessel enclosures, 2D SU(2)/0+1D boxes, 70-check baseline); the entropic reduction and obstruction classification for `q_T-log M_eff >= a_*`; the two-sided Wilson compression bound; and the exact spectral-purity feasible region `[M_min(R_2,R), M_max(R_2,R)]`.
- **Ledger item moved:** the tuned-box multiplicity-gap criterion `q_T - log M_eff >= a_*` along a principal/post-asymptotic-freedom sequence moves from a purely qualitative obstruction classification to an OPEN actual-Wilson target equipped with (i) a rigorous high-beta certified engine and finite-size sign-flip certificate for the 2D SU(2) benchmark, (ii) an exact continuum threshold `x_B` to 16 digits and a certified 0+1D continuum threshold `y_B^{01},t_B^{01}`, (iii) exact PSD/Sturm/entropic certificates for the obstruction boundary, and (iv) a quantified purity-bandwidth vs strict-margin obstruction.

---

# Certified interval, Sturm and asymptotic certificates for the tuned-box criterion

## 1. Criterion and exact identity

For a normalized positive transfer spectrum `1=r_0>=r_1>=...`, put `theta_T=sum_{j>=1} r_j^T`, `X_T=log(1+theta_T)`, `q_T=-T log r_1`, `M_eff=theta_T/r_1^T`. Then exactly

```
X_T <= c := 1/8192   <=>   theta_T <= delta := e^c - 1   <=>   q_T - log M_eff >= a_* := log(1/delta),
```

because `theta_T = e^{-q_T} M_eff`. The checks verify the equivalence on rational spectra and use the exact Fraction brackets for `delta` and `a_*` (`width ~ 4.4e-97`). The strict-margin upgrade constant from the prior wave is re-certified: `x=u_0^{15/2}/64 < c` with `u_0=32/63` via the exact integer inequality `32^15*2^26 < 64^2*63^15`, and `m_*=log(delta/(e^x-1)) in (0.228473, 0.228474)` with the printed value `0.22847337922563...`.

## 2. Rigorous high-beta asymptotic enclosure

For integer `n>=0` and `beta>0`, Watson's integral representation gives

```
I_n(beta) = e^beta/(2 pi sqrt(beta)) int_{-2sqrt(beta)}^{2sqrt(beta)} e^{-s^2/2} T_n(1-s^2/(2 beta)) (1-s^2/(4 beta))^{-1/2} ds.
```

With `u=s^2/beta` and `F_n(u)=T_n(1-u/2)(1-u/4)^{-1/2}`, expanding `F_n` at `u=0` to degree `K` and integrating Gaussian moments gives

```
I_n(beta) = e^beta/sqrt(2 pi beta) * A_n^{(K)}(1/beta) + Rem,
A_n^{(K)}(h) = sum_{j=0}^K (-1)^j a_j(n) h^j,
a_j(n) = prod_{i=1}^j (4n^2-(2i-1)^2)/(j! 8^j).
```

The remainder is bounded explicitly in `asym2d.py::rel_err_bound`: writing `g(x)=(1-x)^{-1/2}=sum_j C_j x^j`, `C_j=binom(2j,j)/4^j` (decreasing), for `x=u/4 in [0,1)` one has `|g(x)-P_L(x)| <= x^{L+1}(1-x)^{-1/2}`, hence

```
|F_n(u)-P_{n,K}(u)| <= A_n C_{K-n+1} (u/4)^{K+1} (1-u/4)^{-1/2},   A_n = sum_i |[u^i]T_n(1-u/2)| 4^i.
```

Splitting the `s` integral at `|s|=sqrt(2 beta)` and using the Gaussian tail yields the relative bound

```
eps_n(K,beta) = A_n C_{K-n+1} 4^{-(K+1)} beta^{-(K+1)} [ sqrt(2) (2K+1)!! + O(sqrt(beta) e^{-beta}) ] + O(e^{-2 beta}).
```

The code evaluates this bound with exact Fractions (no floating point), converts each `eps_n` outward to Decimal, and propagates the resulting relative intervals through `r_1=I_2/I_1`, `q_T=-P log r_1`, `b_m/b_1=(I_{m+1}/I_2)^P`, and `M_eff=1+sum_{m=2}^M b_m/b_1` with the geometric tail bound `sum_{m>M}(I_{m+1}/I_2)^P <= rho^M/(1-rho)` where `rho=q_2^P=(I_3/I_2)^P` (`q_j=I_{j+1}/I_j` is decreasing, so `I_{m+1}/I_2 <= q_2^{m-1}`). All interval operations use directed rounding; at `K=16`, `M=10`, precision 80-85 digits the asymptotic margin interval widths at `N=6,8,12,16,24,32` are `5.7e-23, 5.7e-27, 1.3e-32, 1.3e-36, 3.1e-42, 3.1e-46` respectively, and every one encloses the independent direct interval logarithm/Bessel computation.

## 3. Certified 2D SU(2) post-AF benchmarks

The 2D SU(2) Wilson box has `r_m(beta)=I_{m+1}(beta)/I_1(beta)`, `b_m=r_m^{2T^2}`, `T=N s`, `beta=3T^2/x`. At `x=a_*` and `s=3`:

- Direct interval certificates: `X<c` and margin `q_T-log M_eff-a_*>0` for `N=1,2,3,4,6,8,12,16,24,32,40` (margins `1.1855, 0.38112, 0.16842, 0.094433, 0.041861, 0.023524, 0.010448, 0.0058751, 0.0026105, 0.0014682, 0.00093951`).
- Continuum `X_cont(a_*)>c` fails with margin `-3.00419...e-7`. The continuum threshold computed by certified bisection is

```
x_B in [9.01085261192110742456407023, 9.01085261192110777983543811],   width 3.55e-16,
x_B - a_* in (3.004e-7, 3.005e-7)   (printed 3.004189501e-7).
```

- The rigorous asymptotic enclosure gives

```
N=2237:  margin in [ 5.444381e-11,  5.444381e-11]   CERTIFIED PASS (q_T-log M_eff > a_*)
N=2238:  margin in [-2.140159e-10, -2.140159e-10]   CERTIFIED FAIL (q_T-log M_eff < a_*)
```

and grid signs `N=1000` pass, `N=2500` fail. Thus the finite-`N` pass region along this post-AF 2D sequence is bounded, with a certified sign flip between consecutive `N=2237` and `N=2238`; the sign flip is a benchmark statement, not a 4D Wilson theorem.

## 4. Certified 0+1D single-plaquette threshold

The 0+1D single-plaquette Wilson convolution box has continuum tower `w_m=(m+1)^2 exp(-y m(m+2)/3)` with `S=sum_{m>=0}w_m`, `X=log S`, `q_T -> y`, `M_eff=(S-1)/(4e^{-y})`. Certified bisection gives

```
y_B^{01} in [10.39714673968408518295314378, 10.39714673968408518382050552],
y_B^{01} - a_* in (log 4, log 4 + 1e-6),   printed 1.386294428182  (log 4 = 1.386294361120),
t_B^{01} = 2 y_B^{01}/3 in (6.9314, 6.9315),  printed 6.93143115978939012...
```

The prior probe `t=6.92` is certified strictly below `t_B^{01}`; its finite-beta crossover is re-certified at `t=6.92`: pass at `beta=200`, fail at `beta=400`, consistent with approach to the continuum value below threshold.

## 5. Exact algebraic, PSD/Sturm and entropic certificates

- **Sharp two-state compression:** `a=4,b=3,M=1`, `rho=4/5`, `q=2/5`, `K=[[1/5,2/5],[2/5,4/5]]`, PSD and `I-K` PSD by all principal minors; `T-B` characteristic polynomial `(x-48/5)(x+12/5)`, two distinct Sturm roots, norm `48/5 = M a^2 b/(2a-b)`.
- **Exact rational spectra:** rank-1 `[1,1/10000]`, harmonic two-level `[1,1/10000,1/40000]`, four-fold `[1,(1/12000)x4]` diagonal transfer operators are PSD with exact Sturm counts; the same-`q_T` pair passes for rank-1 (`theta=1e-4<delta`) and fails for the harmonic two-level (`theta=5/4*1e-4=1.25e-4>delta`, margin `-log(5/4)=-0.22314355...`).
- **Fixed-margin Markov kernel:** `T_3(1/12000)` is symmetric, nonnegative, row-stochastic, PSD, `I-T` PSD, charpoly `(x-1)(x-r)^2` with Sturm distinct roots 2 and gcd degree 1; `-log r > a_*+3/10` by exact Fraction log interval and `(d-1)r=2r>delta_hi` certifies `X>c`.
- **Entropic dual / saturation / non-liftability:** Gibbs-KL identity `V(mu)-d_B=D(mu||mu*)>=0` on rational spectra and profiles; exact harmonic bound `4(k-1)^{k-1} >= k^{k-1}` for `2<=k<=600`; boundary `+-` shifts `theta_pm=delta e^{-/+ s kappa/N}` flip the pass/fail sign for `N=10,100,1000,10^6`.
- **Purity bandwidth vs strict margin:** for `(R=3,R_2=2)` the exact feasible endpoints are `M_min=3/2`, `M_max=2`, so `log(M_max/M_min)=log(4/3)=0.287682... > m_*=0.228473...`: the strict-margin budget does not overpower the `(q_T,R_2,R)` ambiguity band. Three exact rational witness pairs (`R=3,R_2=2`; `R=10,R_2=2`; `R=10,R_2=5`) with identical `q_T` and `R_2` but opposite status remain certified.

## 6. Corruption tests

`corruption_tests.py` (log `corruption.log`) runs 19 clean/corrupt pairs: constants (shifted `delta`, stale 12-digit `a_*`, swapped endpoints), direct 2D record (X above `c`, negative margin), asymptotic crossover (swapped `N=2237/2238`, zero-straddling bracket), 0+1D threshold brackets (wrong bracket, reversed bracket), PSD (negative minor, asymmetry, `I-K` negative minor), Sturm (`x^2+1`, cubic with 3 real roots), harmonic identity (perturbed `theta`, corrupted `4 theta=5b` relation), and purity witnesses (wrong `b`, changed purity, non-normalized spectrum). All 19 corruptions are rejected and all clean certificates accepted.

## 7. Scope verdict and ledger change

Certified results here are exact rational/outward-rounded interval statements and benchmark computations in 2D SU(2) and 0+1D Wilson boxes plus abstract positive-transfer spectra. They move the tuned-box multiplicity-gap ledger item to `OPEN` with: a rigorous high-beta certified enclosure engine; a certified finite-size sign flip `N=2237/2238` for the 2D post-AF benchmark; a 16-digit continuum threshold `x_B`; a certified 0+1D continuum threshold `y_B^{01}` and probe explanation; exact PSD/Sturm certificates for the obstruction boundary; and a quantified purity-bandwidth obstruction. The actual 4D SU(2) Wilson criterion `q_T - log M_eff >= a_*` along a principal/post-asymptotic-freedom sequence, `(B_tun)`, `(B°)`, `(P)_s`, Smith `E` and mass gap remain **OPEN**.

## 8. Reproducibility

```
python3 w40_checks.py        # 66 PASS / 0 FAIL; log in w40_checks.log; exit 0
python3 corruption_tests.py  # 19 PASS / 0 FAIL; log in corruption.log; exit 0
```

Pure Python 3 standard library; deterministic; no file reads; no network; no third-party code. All floating-point-looking printed values are diagnostics only; every certificate uses exact Fraction arithmetic or directed-rounding Decimal intervals.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
