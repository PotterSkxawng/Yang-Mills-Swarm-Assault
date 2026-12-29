# Boundary Analysis of the OPE Density-Floor Leaf: Fixed-Truncation Obstruction, Uniformity Thresholds, and Counterexamples

**Theme:** principal · Wave report · Boundary cases and counterexamples for the minimal OPE/reconstruction density-floor leaf

## 1. Result summary

The shortest open route from the weighted OPE/subtraction chain to the Ward/F3 and scalar Wightman-reconstruction consumer passes through a minimal named leaf, `FLOOR-kappa`: an atom-wise density floor `w_j >= c s_j^kappa (log(1/s_j))^K` with `kappa < 1` on receiving atoms at dyadic scales `s_j = a L^j`, `a = L^{-N}`. We give an exact boundary analysis of that leaf and its nearest assumptions in the deterministic channel model and in explicit finite/abstract model classes.

Main results:

1. **Fixed-truncation frontier (`PROVED`, exact channel algebra).** If all OPE channels of dimension `d_C <= m` (integer `m >= 5`) are subtracted in the first-order `w=6` scenario, the worst remaining exponent is `sigma(m,kappa) = max(1, 6 + kappa - m)`, and a uniform `(IB_eta)` bound exists for some fixed `eta in (0,1)` iff `kappa < m - 4`. At the endpoint `eta = m - 4 - kappa` the window is closed iff the net log power `P - K <= 0`; no log power rescues `kappa >= m - 4`.
2. **No uniform adaptive escape (`PROVED` obstruction).** The minimal adaptive cutoff is `m_min(kappa) = 5 + floor(kappa)`, with `sigma_adapt = 1 + frac(kappa)`, dropping discontinuously to 1 at each integer `kappa`. For every fixed finite cutoff `m`, the finite exponent `kappa = m - 3` fails; hence no single fixed finite truncation covers all finite `kappa`. Since the extended OPE input requires a fixed finite dictionary/truncation uniform in `a,N,volume`, adaptive subtraction of higher channels cannot uniformly discharge an unknown or unbounded floor exponent. At fixed subtraction of `d_C <= 5`, the leaf remains exactly `kappa < 1`.
3. **Exact uniformity threshold at `kappa = 1` (`PROVED`, channel model).** With fixed subtraction `d_C <= 5`, `Q=0` and `kappa=1`, no fixed `eta in (0,1)` works (`E_{N,0}=N eta -> infinity`), but the N-dependent choice `eta_N=1/N` gives the exact exponent `E_{N,j}=(N-j)/N - j <= 1` with supremum 1 at `j=0`, hence a uniform ratio bound `R <= (C'/q_0)L`. For any positive N-dependent `eta_N`, `kappa=1+delta` still diverges (`E_{N,0} >= N delta`), while `kappa<1` works with `eta=(1-kappa)/2`. Thus the fixed-eta threshold is exactly `kappa<1`; the N-dependent-eta threshold is exactly `kappa<=1`. The exclusion at `kappa=1` is purely uniformity in `eta`.
4. **Strict positivity and all moments do not imply the floor (`COUNTEREXAMPLE`, abstract).** On atoms `p_m=2^{-m}` with weights `w_m=2^{-m^2}`, every `p_m,w_m>0`, every finite moment satisfies `sum p_m w_m^q <= 1` for all real `q >= 1`, and `sum p_m e^{t w_m} <= e^t`; yet `w_m/[p_m^kappa (log(1/p_m))^K] -> 0` for every finite `kappa` and fixed `K`, so the floor exponent is infinite and the channel ratio diverges as `2^{N^2-N(1-eta)}` for every `eta in (0,1)`. No averaged finite-moment or strict-positivity estimate can substitute for the atom-wise floor.
5. **Subsequence `E` is insufficient (`COUNTEREXAMPLE`, positive torus-system spectator).** For `Z_N(S)=g_N exp((S/a_N)^4 c_N)` with `S`-independent `c_N>0`, `g_N=1` for even N and `g_N=2` for odd N, the Smith defect is exactly `D_N=15 log g_N`: it equals 0 for even N and `15 log2 > 2/137` for odd N. Normalized Gibbs expectations and any spectral gap are unchanged by `g_N`; yet the subsequence statement `D_N <= 2/137` holds infinitely often while `E` fails and `q = C_* sup_{N>=K} D_N > 1`. The eventual-all-N quantifier in `E` cannot be weakened to infinitely-many-N.
6. **Exact boundary arithmetic.** `C_* = 1708/25`; `C_* (2/137) = 3416/3425 < 1` with `1 - q = 9/3425`; the algebraic `q=1` wall `D = 1/C_* = 25/1708` exceeds `2/137` by exactly `9/233996 > 0`; `15 log2 > 10 > 2/137` using `log 2 > 2/3`, and `C_* (15 log2) > 3416/5 > 1`.

All actual 4D SU(2) Wilson inputs - the density floor, OPE subtraction, Ward/F3, scalar and frame reconstruction, and the mass gap - remain open. The counterexamples are strictly abstract or positive-torus-system model-class results; none refutes an actual-Wilson statement.

## 2. Deterministic channel model and fixed-cutoff frontier

Let `L >= 2`, `a = L^{-N}`, `s_j = a L^j = L^{-(N-j)} = L^{-m}` for `j=0,...,N-1` and physical scale `m=N-j in {1,...,N}`. In the `sigma=1` scenario (first-order `d_C=6` channel present) with residual order `w=6`, angle `theta=0`, floor exponent `kappa>=0`, floor log power `K`, channel log power `P>=0`, net log power `Q=P-K`, and producer `q_j>=1` with `q_0` bounded, the `(IB_eta)` ratio is `R_j(eta) = (C'/q_j) L^{E_{N,j}(eta)}` with

```
E_{N,j}(eta) = m (sigma + eta - 2) + Q log_L(1 + m log L) - j.
```

The channel exponent is `sigma(w,d;kappa,theta) = max(7-w-theta, 7-d+kappa-theta)`. At `w=6`, `theta=0`, after subtracting every channel of dimension `d_C <= m`, the remaining channels have `d >= m+1`, so the worst remaining exponent is

```
sigma(m,kappa) = max(1, max_{d>=m+1}(7-d+kappa)) = max(1, 6+kappa-m).
```

**Theorem 1 (`PROVED`).** For every integer `m >= 5` and `kappa >= 0`, there exists `eta in (0,1)` with `sup_{N,j} R_j(eta) < infinity` iff `kappa < m-4`. The exact window is:

| regime | window in eta | endpoint rule |
|---|---|---|
| `kappa < m-5` | all `eta in (0,1)` | linear term `eta-1 < 0`, bounded for every fixed `Q` |
| `kappa = m-5` | all `eta in (0,1)` | same, bounded for every fixed `Q` |
| `m-5 < kappa < m-4` | `0 < eta < m-4-kappa` | endpoint included iff `Q <= 0` |
| `kappa >= m-4` | empty | diverges for every `eta in (0,1)` and every fixed `Q` |

Proof sketch. For `kappa >= m-5`, `sigma=6+kappa-m`, so `E_{N,j} = m(kappa+eta-(m-4)) + Q log_L(1+m log L) - j`. If `delta = m-4-kappa-eta > 0`, then `E <= -m delta + Q log_L(1+m log L)` is bounded above because the negative linear term dominates the logarithm. If `delta = 0`, then `E = Q log_L(1+m log L) - j` at `j=0`, bounded iff `Q <= 0`. If `delta < 0`, then at `j=0,m=N` the positive linear term `N(-delta)` dominates the logarithm, so `E -> +infinity`. For `kappa < m-5`, `sigma=1` and `E = m(eta-1) + Q log_L(1+m log L) - j`, again bounded because `eta-1<0`. QED.

**Adaptive cutoff and discontinuity.** The minimal integer satisfying `kappa < m-4` is `m_min(kappa)=5+floor(kappa)`. Then `sigma_adapt = 6+kappa-m_min = 1+frac(kappa) in [1,2)`, with a downward jump to 1 at every integer `kappa=n`, while approaching from below with cutoff `n+4` gives `sigma -> 2`. Example: at `kappa=7/8`, `sigma(5,7/8)=15/8`; at `kappa=1`, `m_min=6` gives `sigma(6,1)=1`.

**Obstruction to adaptive escape.** For every fixed `m >= 5`, the finite exponent `kappa=m-3` gives `sigma=3>=2` and fails for all `eta in (0,1)`. Therefore no single fixed finite cutoff covers all finite floor exponents. The extended OPE requirement of a fixed finite dictionary and truncation uniform in `a,N,volume` means that assigning a different cutoff `m_min(kappa)=5+floor(kappa)` per unknown exponent is not a uniform closure: for subtraction of `d_C<=5`, the leaf is exactly `kappa<1`; for `kappa in [1,2)` one must instead subtract through `d_C<=6`, and so on. This is an obstruction in the deterministic channel/model logic, not an actual-Wilson theorem.

## 3. The `kappa=1` uniformity threshold

Fix subtraction at `d_C<=5`, `Q=0`, producer `q_j=1`. At `kappa=1`, `sigma(5,1)=2`, so

```
E_{N,j}(eta) = m eta - j ,   m = N-j.
```

- For any fixed `eta in (0,1)`, at `j=0,m=N`: `E_{N,0}=N eta -> infinity`; no uniform bound exists.
- For `N >= 2` take `eta_N = 1/N` (and `eta_1=1/2`). Then for every `j`,

```
E_{N,j}(1/N) = (N-j)/N - j = 1 - j/N - j <= 1,
```

with equality at `(N,j)=(2,0)` and at `j=0` for every `N>=2`; so `sup E=1` and `R_j <= (C'/q_0)L`.
- For `kappa=1+delta` with `delta>0`, every positive sequence `eta_N` gives `E_{N,0}=N(delta+eta_N) >= N delta -> infinity`. For `kappa<1`, the fixed choice `eta=(1-kappa)/2` gives `E=m(kappa+eta-1)-j = -m(1-kappa)/2 - j <= 0`.

Thus the fixed-`eta` threshold is exactly `kappa<1`, while the N-dependent-positive-`eta` threshold is exactly `kappa<=1`. The critical exclusion is purely uniformity in `eta`; proving a scale-dependent version would be new input at `kappa=1`, while all finite `kappa` still require adaptive subtraction of higher channels.

## 4. Strict positivity and all moments are not a floor

Let the probability space have atoms `m=1,2,...` with masses `p_m=2^{-m}` (sum 1) and weights `w_m=2^{-m^2}>0`. Then for every real `q>=1`,

```
sum_m p_m w_m^q = sum_m 2^{-m-q m^2} <= sum_m 2^{-m} = 1,
```

so all finite moments are uniformly bounded; since `0<w_m<=1/2`, all exponential moments are finite too (`sum p_m e^{t w_m} <= e^t`). Nevertheless, for every finite `kappa` and fixed `K`,

```
w_m / [p_m^kappa (log(1/p_m))^K] = 2^{-m^2+m kappa} (m log 2)^{-K} -> 0
```

because `-m^2 + O(m log m) -> -infinity`. No positive constant supplies a `kappa`-floor; the floor exponent is infinite. In the channel model at `N=m`, `j=0`, `s_0=a=2^{-N}` and the inverse floor is `g=1/w_N=2^{N^2}`, so

```
R_0(eta) = (C'/q_0) a^{1-eta}/w_N = (C'/q_0) 2^{N^2 - N(1-eta)} -> infinity
```

for every fixed `eta in (0,1)`. This strengthens the earlier finite-q averaged-norm separator: even strict positivity plus all finite and exponential moments cannot imply an atom-wise power floor. It is an abstract countably atomic model, not a Wilson measure.

## 5. Subsequence `E` counterexample

Let `Z_N(S) = g_N exp((S/a_N)^4 c_N)` with `c_N>0` independent of `S`, `g_N=1` for even N and `g_N=2` for odd N. Then for `S=ell_0` and `2 ell_0`,

```
D_N = 16 log Z_N(ell_0) - log Z_N(2 ell_0)
    = 16[log g_N + (ell_0/a_N)^4 c_N] - [log g_N + (2 ell_0/a_N)^4 c_N]
    = 15 log g_N.
```

Thus `D_N=0` for even N and `D_N=15 log2` for odd N. Since `log 2 = 2 atanh(1/3) > 2/3`, `15 log2 > 10 > 2/137 = 0.01459854...`; and `q = C_* sup_{N>=K}D_N >= (1708/25)(15 log2) > (1708/25)*10 = 3416/5 > 1` for every `K`. The factor `g_N` cancels from all normalized Gibbs expectations at each `(N,S)`, so any spectral-gap property of the normalized system is unchanged. Hence the subsequence property `D_N <= 2/137` infinitely often holds while the eventual-all-N condition `E` fails; the quantifier `forall N >= K` is essential.

**Algebraic boundary constants.** `q = (1708/25)(2/137) = 3416/3425 < 1`, `1-q = 9/3425`. The algebraic wall `q=1` is `D = 25/1708`, which exceeds `2/137` by exactly `25/1708 - 2/137 = 9/233996 > 0`; this is a margin of the deterministic constant only and does not close the actual Wilson seed.

## 6. Scope, replicability, and files

The deterministic channel results are exact finite rational algebra plus elementary real-log domination; the all-moments counterexample is an abstract countably atomic probability family; the subsequence-E spectator lies in the positive torus-system class. None is an actual 4D SU(2) Wilson theorem or counterexample. In particular, the actual-Wilson `FLOOR-kappa`, OPE subtraction, `(I2)`, `E`, Ward/F3, scalar/frame reconstruction, and mass gap remain open.

The companion pure-Python standard-library checker (`checks.py`, deterministic, no file or network reads) writes its sibling log and prints **TOTAL PASS=1522 FAIL=0**, covering exact channel exponents on `L in {2,3,4,5,7,13,16,81}`, the fixed-cutoff frontier and endpoint rules, the no-uniform-cutoff witness, adaptive minimality and discontinuity, the `kappa=1` N-dependent-eta bound through N=200, the all-moments counterexample, and the subsequence-E rational bounds. No external or unlicensed material is used; all credits are to the internal campaign archive read-only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
