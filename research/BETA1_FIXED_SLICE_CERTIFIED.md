# Certified actual-Wilson finite-slice ceiling at the pinned beta = 1 box: X(1) > 1794 c

## Integrator card

- **Exact claims / labels.**
  1. `PROVED / CERTIFIED` exact quaternion commutator identity `Re(q1 q2 q1^{-1} q2^{-1}) = 1 - 2|u x v|^2` on rational unit quaternions, and exact gauge-invariant `N=1` Gram/first-moment table (15 states; ranks `1,1,2,5`; `r = <S'>` values `(000):9/8`, `(100):7/8`, `(110):2/3,10/9`, `(111):1/2,5/6,5/6,5/6,5/3`).
  2. `PROVED / CERTIFIED` exact rational degree-4 polynomial envelopes on `[0,3]`:
     `Q(s) = P_rat(s) - 2/125 <= e^{-2s} <= P_rat(s) + 2/125 = P(s)`,
     with `P_rat(s) = 246379/250000 - (1752021/1000000)s + (1244147/1000000)s^2 - (199883/500000)s^3 + (23919/500000)s^4`; the enclosure `|P_rat(s)-e^{-2s}| <= 2/125` is verified by exact rational interval subdivision over `[0,3]` (2277 leaves, max depth 29; certified range inside `[-0.014484, 0.0128091]`).
  3. `PROVED` (finite exact theorem + rational-interval certificate): on the **actual untruncated** 4D SU(2) Wilson transfer operator `T = D^{1/2} K D^{1/2}` of the fixed spatial `(1,1,1)` slice at the pinned coupling `beta = 1`,
     `L_lo = 11.836057684... <= Tr T`, `lambda_max(T) <= U_hi = 9.508011197...`,
     and `L_lo > e^c U_hi` with `c = 1/8192` (margin `L_lo - e^c U_hi = 2.32688577... > 0`). Therefore
     `X(1) := log Tr T - log lambda_max(T) > 0.219015881... = 1794.18... c > 1/5 > c = 1/8192`.
  4. `CERTIFIED` negative control: an inflated threshold `e^{1.01 X_lower} U_hi` is rejected by the exact intervals.
- **Scope.** The theorem concerns the actual untruncated fixed spatial `(1,1,1)` slice at the single pinned coupling `beta = 1` only. It is a finite-box impossibility / exact finite-slice ceiling `> c`, not a statement about the principal/growing-box criterion `X_cont <= 1/8192`, `(B_tun)`, `(P)`, thermodynamic/continuum limits, Smith `E`, or any 4D continuum mass gap; those remain `OPEN`.
- **Constants.** `c = 1/8192 = 1.220703125e-4`; `e^c = 1.000122077763...`; at `beta=1`: `c_0 = 2I_1(1) = 1.13031820798497...`, `c_1 = 2I_2(1) = 0.27149533953407...`, `c_2 = 2I_3(1) = 0.04433684984866...`, `e^3 = 20.085536923187668...`; `L_lo = 11.836057684...`, `L_hi = 13.433079177...`, `U_hi = 9.508011197...`, `X_lower = 0.219015881...`. Exact dyadic rational endpoints (180-bit outward rounding) are produced by `checks.py`; printed decimals are display only.
- **Files.** `CLAIM.md`, `checks.py` (pure Python 3 standard library, deterministic, no file reads, no third-party packages), `checks.log` (exit 0, `ALL CHECKS PASS`), this `REPORT.md`; the public accompanying script is `research/beta1_fixed_slice_checks.py`.
- **One-line public summary.** At the pinned beta=1 coupling the actual untruncated fixed (1,1,1) Wilson transfer slice has a certified trace defect `X(1) > 0.219 = 1794/8192`, so the fixed box fails the 1/8192 trace criterion by a certified factor above 1794.
- **Opening exploited.** The prior exact quaternion/sphere-moment `N=1` fixed-slice certificate (which proves actual untruncated `X(1) > c` only on `beta in [0.05,0.80]` and admits it loses margin at `beta >= 0.82` because of crude block and positivity bounds), together with the sharpened quadratic positive-block compression lemma and the exact rational Bessel/dyadic interval engine.
- **Ledger item moved.** Actual untruncated fixed-slice exact-ceiling sub-status at the pinned tuned box `beta=1` (the campaign's `beta~1` fixed-box trace criterion item); it upgrades the fixed-slice verdict at pin `beta=1` from conditional/floating brackets and block-class-only no-go to an unconditional exact rational certificate. The principal/growing-box actual-Wilson trace target remains `OPEN`.

---

## 1. Opening -> result -> ledger status change

On the spatial `(1,1,1)` torus of three self-loop links `U,V,W` with simultaneous-conjugation gauge invariance, the normalized Wilson transfer operator is `T = D^{1/2} K D^{1/2}` with `K = omega([U,V]) omega([V,W]) omega([W,U])`, `omega(g) = exp(beta cos theta_g)`, and `D` acting with eigenvalue `prod_i c_{n_i}(beta)`, `c_n(beta) = 2 I_{n+1}(beta)/beta`, on link representation labels `n_i`. `X(1)` is `log Tr T - log lambda_max(T)`.

A prior exact `N=1` quaternion-moment certificate (branch report opening) proved `X(1) > 13.86 c` uniformly on `beta in [0.05,0.80]` using Jensen for `Tr T`, crude positive-trace block bounds for `lambda_max(B_1)`, and a quadratic compression tail. It explicitly failed at `beta >= 0.82` because (i) Jensen sharply underestimates `<K> = e^{3beta} E[e^{-2beta S'}]`, and (ii) the positive trace bound for the `(100)` block is far above its actual expectation.

Here we keep the same exact quaternion/sphere-moment engine and remove both slacks at the pinned coupling `beta=1` by exploiting the exact low-degree moments of `S' = |u x v|^2 + |v x w|^2 + |w x u|^2 in [0,3]`:

- Exact degree-4 rational polynomial minorant `Q` and majorant `P` for `e^{-2s}` on `[0,3]` (certified by interval derivative subdivision) replace Jensen on the dominant `(000)` and `(100)` states and replace the crude `e^3` block bounds there.
- This raises the certified trace lower bound from `8.9466` (Jensen only at `beta=1`) to `L_lo = 11.8361`, and lowers the certified `lambda_max(B_1)` upper bound from `7.32` to `5.5653`, giving `U_hi = 9.5080`.
- Result: `L_lo > e^c U_hi` at `beta=1`, hence `X(1) > 0.2190 = 1794.18 c > 1/5 > c = 1/8192`.

**Ledger status change.** The fixed `(1,1,1)` slice at the pinned `beta=1` box now has an unconditional exact rational certificate `Tr T / lambda_max(T) > e^{1/5}`, i.e. `X(1) > c` by a certified factor `> 1638` (`> 1794` at the sharper computed lower endpoint). This is a finite-slice actual-Wilson ceiling theorem (fixed-box failure), not a principal/growing-box result; actual principal targets stay `OPEN`.

---

## 2. Exact quaternion reduction and moments

Identify `SU(2)` with unit quaternions `q = a + b i + c j + d k in S^3`; Haar measure is normalized uniform measure on `S^3`, and `Tr D^{1/2}(q_1)...D^{1/2}(q_m) = 2 Re(q_1...q_m)`. For unit quaternions `q_1,q_2` with vector parts `u,v in R^3`,

```
Re(q_1 q_2 q_1^{-1} q_2^{-1}) = 1 - 2 |u x v|^2.
```

With `omega(g) = exp(beta cos theta_g)` and `cos theta_g = (1/2) Re Tr g`, this gives

```
K = e^{3 beta} e^{-2 beta S'},    S' = |u x v|^2 + |v x w|^2 + |w x u|^2 in [0, 3].
```

The upper bound `S' <= 3` follows from `|u x v|^2 <= |u|^2 |v|^2 <= 1` for every pair, since unit quaternions have vector-part norms `<= 1`; `S' >= 0` is immediate.

For normalized sphere `S^3` with uniform measure, even moments are

```
E[x_1^{2p_1} x_2^{2p_2} x_3^{2p_3} x_4^{2p_4}]
  = prod_i (2p_i-1)!! / (2^P (P+1)!),   P = sum_i p_i,
```

and odd moments vanish; all `SU(2)^3` integrals of the multilinear trace states reduce to exact rationals.

The `N=1` gauge-invariant space has 15 states in four parity patterns `(000),(100),(110),(111)` of ranks `1,1,2,5` and `D`-eigenvalues `c_0^3`, `c_1 c_0^2`, `c_1^2 c_0`, `c_1^3` respectively. `checks.py` reconstructs the exact rational Gram matrices and first moments from the quaternion polynomial engine and asserts:

| pattern | rank | exact `r = <S'>` values |
|---|---:|---|
| `(000)` | 1 | `9/8` |
| `(100)` | 1 | `7/8` |
| `(110)` | 2 | `2/3, 10/9` |
| `(111)` | 5 | `1/2, 5/6, 5/6, 5/6, 5/3` |

Exact higher moments computed and asserted by `checks.py`:

| state | `E[S'^k]`, `k=0,1,2,3,4` |
|---|---|
| `(000)` uniform | `1, 9/8, 25/16, 1895/768, 5453/1280` |
| `(100)` normalized `(2a_0)^2` state | `1, 7/8, 95/96, 1007/768, 14917/7680` |

---

## 3. Exact polynomial envelopes for `e^{-2s}` on `[0,3]`

Define the rational polynomial

```
P_rat(s) = 246379/250000 - (1752021/1000000) s + (1244147/1000000) s^2
           - (199883/500000) s^3 + (23919/500000) s^4,
MARGIN = 2/125 = 0.016,
Q(s) = P_rat(s) - MARGIN,    P(s) = P_rat(s) + MARGIN.
```

`checks.py` verifies exactly (Fraction arithmetic, outward-rounded 180-bit dyadic intervals, no floating point in the proof) that `-MARGIN <= P_rat(s) - e^{-2s} <= MARGIN` for all `s in [0,3]` by recursive interval subdivision with derivative sign certificates `h'(s) = P_rat'(s) + 2 e^{-2s}`; the run terminates with 2277 leaves, max depth 29, certified `h` range inside `[-0.014484, 0.0128091]`, strictly inside `[-0.016, 0.016]`. Consequently

```
Q(s) <= e^{-2s} <= P(s)   for every s in [0,3].
```

Since `S' in [0,3]`, for every normalized state `psi` in the `(000)` or `(100)` pattern,

```
E_psi[e^{-2S'}] >= E_psi[Q(S')] = sum_{k=0}^4 q_k E_psi[S'^k],
E_psi[e^{-2S'}] <= E_psi[P(S')] = sum_{k=0}^4 p_k E_psi[S'^k],
```

where `q_k,p_k` are the rational coefficients of `Q,P`. All expectations on the right are exact rationals.

---

## 4. Trace lower bound `L <= Tr T` at `beta = 1`

Let `P_1` project onto link labels `n_i <= 1`. Positivity of `T` gives `Tr T >= Tr(P_1 T P_1)`. In each parity pattern, `D` is scalar with weight `w`; choosing the orthonormalized finite-state bases from Section 2,

```
<psi|K|psi> = e^3 E_psi[e^{-2S'}].
```

For `(000)` and `(100)` states we use the certified `Q` lower bound; for the `(110)` and `(111)` states we use Jensen `E_psi[e^{-2S'}] >= e^{-2 r_psi}` with the exact `r_psi` table (valid for all `psi` since `s -> e^{-2s}` is convex). With `beta=1`, exact weights and multiplicities (`3` copies of each single and pair parity pattern), this gives

```
L = e^3 [ c0^3 E_Q(000)
        + 3 c1 c0^2 E_Q(100)
        + 3 c1^2 c0 sum_{r in {2/3,10/9}} e^{-2r}
        + c1^3 sum_{r in {1/2,5/6,5/6,5/6,5/3}} e^{-2r} ].
```

Exact interval evaluation at `beta=1`:

| component | certified lower contribution |
|---|---:|
| `(000)` term | `4.637097` |
| `(100)` term | `4.941619` |
| `(110)` term | `1.867379` |
| `(111)` term | `0.389963` |
| **`L_lo`** | **`11.836057684`** (`L_hi = 13.433079177`) |

For reference, the envelopes for the two dominant expectations are
`E_000[e^{-2S'}] in [0.159867633, 0.191867633]` and
`E_100[e^{-2S'}] in [0.236429009, 0.268429009]`.

---

## 5. Top-eigenvalue upper bound `lambda_max(T) <= U` at `beta = 1`

Fix the cutoff `P = P_1`, `Q = I - P`, and write `T = [[B, C], [C*, E]]` with `B = P T P >= 0`. For every unit `(u,v) in P H + Q H`,

```
< (u,v), T (u,v) > <= lambda_B ||u||^2 + 2 ||C|| ||u||||v|| + ||E|| ||v||^2
```

(`lambda_B = lambda_max(B)`, `||E|| = ||Q T Q||` since `T >= 0`), whose maximum over `||u||^2+||v||^2=1` is the larger eigenvalue of `[[lambda_B, ||C||],[||C||, ||E||]]`:

```
lambda_max(T) <= lambda_+(lambda_B, ||C||, ||E||)
  = (lambda_B + ||E|| + sqrt((lambda_B - ||E||)^2 + 4||C||^2))/2.
```

**`lambda_B` upper bound.** `K` preserves the four centre-parity sectors `(000),(100),(110),(111)`, so `B` is block diagonal over these sectors and `lambda_B <= max_e Tr(B|_e)`.
- `(000)` block is one-dimensional: `Tr = lambda = c0^3 e^3 E_000[e^{-2S'}] <= c0^3 e^3 E_P(000)`.
- `(100)` block is one-dimensional per parity sector: `<= c1 c0^2 e^3 E_P(100)`.
- `(110)` block dimension 2: positive trace `<= 2 c1^2 c0 e^3`.
- `(111)` block dimension 5: positive trace `<= 5 c1^3 e^3`.

Exact interval upper bounds at `beta=1`:

| block | certified upper bound |
|---|---:|
| `(000)` | `5.565284045` |
| `(100)` | `1.870151195` |
| `(110)` | `3.346870610` |
| `(111)` | `2.009743288` |
| **`lambda_B` upper** | **`5.565284045`** |

**Tail bounds.** Because `c_n(beta)` is strictly decreasing in `n` (`I_{n+1}(beta)` decreasing in `n` for `beta>0`), `||D^{1/2} P_1||^2 <= c_0^3`, `||D^{1/2} Q_1||^2 <= c_2 c_0^2`. Since `||K|| <= e^3` (`S' >= 0`),

```
||C|| = ||P_1 T Q_1|| <= e^3 c_0^{3/2} sqrt(c_2 c_0^2) =: cC_hi = 5.744704198...,
||E|| = ||Q_1 T Q_1|| <= e^3 c_2 c_0^2 =: eE_hi = 1.137757550....
```

Applying the compression formula with upper endpoints gives

```
lambda_max(T) <= U_hi = 9.508011197...  <  L_lo = 11.836057684....
```

---

## 6. Certificate conclusion

At `beta = 1`, `c = 1/8192`, exact interval endpoint comparison (`checks.py`) gives

```
L_lo = 11.836057684...  >  e^c_hi * U_hi = 9.508011197... * 1.000122078... = 9.509171813...,
margin L_lo - e^c_hi U_hi = 2.32688577... > 0,
L_lo / U_hi = 1.244851046...,
log(L_lo/U_hi) > 0.219015881... = 1794.178... c > 1/5 > c.
```

Hence on the actual untruncated fixed spatial `(1,1,1)` Wilson slice at pinned coupling `beta=1`:

```
X(1) = log Tr T - log lambda_max(T) > 0.219015881... > 1/5 = 0.2 = 1638.4 c > c = 1/8192.
```

This is far above the fixed-box criterion `X(1) <= 1/8192`: the fixed `(1,1,1)` slice fails by a certified factor exceeding `1638` (and exceeding `1794` at the sharper endpoint `0.219015881/c`). It is consistent with the earlier conditional floating-quadrature brackets on the same slice (`X(1) >> c`) and with the prior exact certificate on `beta in [0.05,0.80]`, now extended at the single pinned coupling `beta=1` with an exact rational certificate independent of quadrature entries.

**Scope limitation (explicit).** This is a fixed `(1,1,1)` finite-slice theorem at `beta=1` only. It does not prove or refute the principal/growing-box criterion `X_cont(s) <= 1/8192`, `(B_tun)`, `(P)`, thermodynamic/continuum limits, Smith `E`, mass-gap route/II, or any 4D continuum mass gap; those remain `OPEN`.

---

## 7. Reproducibility, checks, and scope labels

Run the accompanying public script (same source as authoring `checks.py`):

```sh
python3 beta1_fixed_slice_checks.py > checks.log
```

`checks.py` / `beta1_fixed_slice_checks.py` is pure Python 3 standard library (deterministic, no file reads, no third-party packages, no seed imports). It exits 0 iff all checks pass; the authoring `checks.log` records the complete run and ends with `ALL CHECKS PASS`. Checks performed:
1. exact quaternion commutator identity on rational unit quaternions;
2. exact rational block-wise verification of `Q(s) <= e^{-2s} <= P(s)` on `[0,3]` (interval derivative subdivision; 2277 leaves, max depth 29);
3. exact reconstruction of the 15-state Gram ranks and `r=<S'>` moments, and exact moments up to `S'^4` for `(000)` and `(100)`;
4. exact interval evaluation of `L_lo`, block bounds, tail bounds, `U_hi`, `L_lo > e^c U_hi`, and `X(1) > 1/5`;
5. negative control: an inflated threshold `1.01 * X_lower` is rejected by the exact intervals.

**Labels (final).** Quaternion identity, exact Gram/moment tables, exact degree-4 envelopes and their global verification, and the bound `X(1) > 0.219015881... > 1/5 > c` on the actual untruncated fixed `(1,1,1)` slice at `beta=1`: **PROVED / CERTIFIED** (exact finite algebra plus exact rational interval arithmetic). Actual principal/growing-box 4D SU(2) Wilson `X_N(s) <= 1/8192` at one pinned tuned box, `(B_tun)`, `(P)`, Smith `E`, continuum, and mass gap: **OPEN**.

**Credits.** Internal prior results used read-only: the exact quaternion/sphere-moment `N=1` fixed-slice certificate (rank/moment engine and compression lemma) and the exact Bessel/dyadic interval framework from the prior sharp-tail certification line. All new polynomial envelopes, moment evaluations to `S'^4`, interval verification, and the `beta=1` certificate were produced for this report. No external files, network, or third-party packages were used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
