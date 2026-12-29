# Sharpened exact fixed-slice ceiling at beta = 1 for the 4D SU(2) Wilson `(1,1,1)` slice

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact rational / outward-rounded interval certificate): on the **actual untruncated** 4D SU(2) Wilson transfer operator `T = D^{1/2} K D^{1/2}` of the fixed spatial `(1,1,1)` slice at the pinned coupling `beta = 1`,
     `L_lo = 12.643831475... <= Tr T`, `lambda_max(T) <= U_hi = 6.279606331...`, and `L_lo > e^c U_hi` with `c = 1/8192` and margin `L_lo - e^c U_hi = 6.363458543... > 0`. Therefore
     `X(1) := log Tr T - log lambda_max(T) > 0.699862173... = 5733.2709... c > 0.699 > c = 1/8192`.
     This strictly sharpens the prior certified fixed-slice ceilings `X(1) >= 0.002811964... = 23.0356c` and `X(1) > 0.219015881... = 1794.18c`; the new lower bound is a factor `3.195` above the latter.
  2. `PROVED` (exact finite-dimensional PSD-index argument): replacing the 2x2 block-matrix compression by the positive PSD-index compression bound `lambda_max(T_e) <= lambda_max(P_1 T_e P_1) + ||Q_e T_e Q_e||` removes the crude cross-term `||P_1 T Q_1|| = 5.7447...` entirely. The sectorwise bound is `U_hi = max_e (lambda_max(P_1 T_e P_1)^up + mu_e^{(1)}) = 6.279606332...`, attained at the neutral sector `(000)`: `5.141848782... + 1.137757550...`.
  3. `PROVED` (exact rational analytic envelope): the degree-6 Chebyshev truncation of `e^{-2s}` on `[0,3]` with a proved Bessel tail bound `<= 0.000548071` gives certified expectation intervals `E_000[e^{-2S'}] in [0.176173222, 0.177269363]` and `E_100[e^{-2S'}] in [0.252448108, 0.253544249]`, replacing the prior degree-4 envelope with `0.016` uniform error.
  4. `PROVED` (exact rational moments): the moments `E[s'^k]` for `k = 0..6` in the `(000)` and `(100)` parity states are exact rationals; the `k = 0..4` entries reproduce the prior closed values, and `k = 5,6` are `(16107/2048, 2194473/143360)` and `(6413/2048, 442341/81920)` respectively.
- **Scope:** fixed spatial `(1,1,1)` 4D SU(2) Wilson slice at the single pinned coupling `beta = 1` only. This is a finite-slice exact-ceiling theorem, not a statement about the moving principal/growing-box criterion `X_N(s) <= 1/8192`, the asymptotic-freedom window, `(B_tun)`, `(B°)`, thermodynamic/continuum limits, Smith `E`, or any 4D continuum mass gap; those remain `OPEN`.
- **Constants:** `c = 1/8192 = 1.220703125e-4`; `e^c = 1.000122077763...`; at `beta = 1`: `c_0 = 2I_1(1) = 1.130318207985...`, `c_1 = 2I_2(1) = 0.271495339534...`, `c_2 = 2I_3(1) = 0.044336849849...`, `c_3 = 2I_4(1) = 0.005823...`, `e^3 = 20.085536923188...`; `L_lo = 12.643831475...`; `U_hi = 6.279606331...`; `L_lo/U_hi = 2.013475177734...`; `X(1) lower = 0.699862173314... = 5733.2709... c`. The stored truncated numerical spectrum gives `X(1) ~ 1.137080947` (truncated floating reference only, not used in the certificate).
- **Files:** `CLAIM.md`, `sharpen.py` (pure Python 3 standard library, deterministic, exact `Fraction` and 180-bit outward dyadic intervals, no third-party packages), `checks.log` (`17 PASS / 0 FAIL`, exit 0), this `REPORT.md`.
- **One-line public summary:** An exact rational certificate at the pinned beta=1 coupling sharpens the actual untruncated fixed `(1,1,1)` Wilson transfer trace defect to `X(1) > 0.699862 = 5733.27 c`, a 3.195x improvement over the previous 1794.18 c fixed-slice ceiling, by replacing a crude block compression with the PSD-index bound and a degree-6 Chebyshev-Bessel envelope.
- **Opening exploited:** the prior exact quaternion/sphere-moment fixed-slice certificate (exact quaternion commutator identity, exact `N=1` Gram/moment table, exact rational polynomial envelope, and 180-bit interval arithmetic), whose `lambda_max(T)` bound was dominated by the crude cross-term `||P_1 T Q_1|| = 5.7447...` and whose degree-4 envelope had uniform error `0.016`.
- **Ledger item moved:** the actual-Wilson fixed-slice exact-ceiling constant on the tuned-box transfer campaign is sharpened from `X(1) > 0.219015881... = 1794.18c` to `X(1) > 0.699862173... = 5733.2709c`, with the PSD-index compression step and the degree-6 Chebyshev-Bessel envelope certified. The moving principal-box target remains `OPEN`.

---

## 1. Opening exploited -> result -> ledger status change

At the fixed spatial `(1,1,1)` slice, the normalized Wilson transfer operator is `T = D^{1/2} K D^{1/2}` with `K = omega([U,V]) omega([V,W]) omega([W,U])`, `omega(g) = exp(beta cos theta_g)`, and `D` acting with eigenvalue `prod_i c_{n_i}(beta)`, `c_n(beta) = 2 I_{n+1}(beta)/beta`, on link representation labels `n_i`. The trace defect is `X(1) = log Tr T - log lambda_max(T)`.

Two exact inputs existed for the pinned coupling `beta = 1`:

- A quaternion/sphere-moment certificate proves `Tr T >= Tr(P_1 T P_1) >= L = 11.836057...` and bounds `lambda_max(T)` by a block-matrix compression `lambda_+ (lambda_B, ||P_1 T Q_1||, ||Q_1 T Q_1||) <= 9.508011...`, giving `X(1) > 0.219015881... = 1794.18c`. Its upper bound is dominated by the crude cross-term `||P_1 T Q_1|| <= 5.744704...`.
- A positive PSD-index compression lemma: for every positive operator `T` and orthogonal projection `P`, `lambda_k(T) <= lambda_k(P T P) + ||Q T Q||` (`Q = 1 - P`). This contains no cross-term.

Result of this work: applying the PSD-index lemma sectorwise with `P = P_1`, tightening the polynomial envelope to degree 6, and computing the needed exact moments up to `S'^6` yields `L_lo = 12.643831475...` and `U_hi = 6.279606331...`, hence

```
L_lo > e^c U_hi,   margin = 6.363458543... > 0,
X(1) > log(L_lo/U_hi) = 0.699862173314... = 5733.2709... c.
```

**Ledger status change.** The fixed `(1,1,1)` beta=1 actual-Wilson ceiling constant moves from `1794.18c` (prior certified) and `23.0356c` (two-sided bound) to `5733.2709c`; the `||P_1 T Q_1||` dependence is removed from the certified proof; the exact expectation intervals and exact moments `k=5,6` are added. All moving principal/growing-box, continuum, and mass-gap targets remain `OPEN`.

---

## 2. PSD-index compression and sectorwise top-eigenvalue bound

For `P = P_1` (projection onto link labels `n_i <= 1`), split by centre parity `e in Z_2^3`. `T` commutes with centre flips, so `T = direct_sum_e T_e`, `P = direct_sum_e P_e`, and `Q = direct_sum_e Q_e`. The PSD-index lemma gives, for each sector,

```
lambda_max(T_e) <= lambda_max(P_e T_e P_e) + ||Q_e T_e Q_e||.
```

Since `K` is multiplication by a positive function bounded by `e^{3 beta}` and `T_e = D^{1/2} K D^{1/2}`, the omitted block obeys

```
||Q_e T_e Q_e|| <= ||D^{1/2} Q_e||^2 ||K|| <= e^3 max_{n in Q_e} D_n =: mu_e^{(1)}.
```

Because `c_n(1)` is strictly decreasing in `n`, the maximum is attained at the smallest parity-allowed exceedance of the cutoff in one coordinate and minimal parity labels elsewhere. Rigorous upper intervals at `beta = 1`:

| sector `e` | candidate tail products | `mu_e^{(1)}` upper |
|---|---|---:|
| `(0,0,0)` | `(2,0,0)` | `1.137757550` |
| `(1,0,0)` | `(3,0,0)` or `(1,2,0)` | `0.273282223` |
| `(1,1,0)` | `(3,1,0)` or `(1,1,2)` | `0.065640675` |
| `(1,1,1)` | `(3,1,1)` | `0.008104609` |

(Each of the three single and three pair sectors has the same bound by axis permutation.) On the retained `P_1` blocks (`000` dim 1, `100` dim 1 per sector, `110` dim 2 per sector, `111` dim 5):

| block | certified `lambda_max(P_1 T P_1)` upper | `mu_e^{(1)}` | sector `U_e = lambda_B + mu` |
|---|---:|---:|---:|
| `(0,0,0)` | `5.141848782...` | `1.137757550` | **`6.279606332...`** |
| `(1,0,0)` | `1.766448727...` | `0.273282223` | `2.039730949` |
| `(1,1,0)` | `3.346870610...` | `0.065640675` | `3.412511284` |
| `(1,1,1)` | `2.009743288...` | `0.008104609` | `2.017847897` |

Here the `(000)` and `(100)` block bounds use the new Chebyshev envelope upper expectations below; the `(110)` and `(111)` blocks use positive trace bounds `2 e^3 c_1^2 c_0` and `5 e^3 c_1^3`. Hence `lambda_max(T) <= U_hi = 6.279606331... < 9.508011197...` (the prior 2x2 compression bound). The trace lower bound uses `Tr T >= Tr(P_1 T P_1)` with the `(000)` and `(100)` lower expectations, Jensen `E[e^{-2S'}] >= e^{-2 E[S']}` on the `(110)` and `(111)` basis states, and exact weights; it rises from `11.836057684...` to `L_lo = 12.643831475...`.

---

## 3. Degree-6 Chebyshev-Bessel envelope and exact moments

Write `x = (2s - 3)/3`, so `s in [0,3]` maps to `x in [-1,1]` and

```
e^{-2s} = e^{-3} e^{-3x} = e^{-3} [ I_0(3) + 2 sum_{n>=1} (-1)^n I_n(3) T_n(x) ].
```

Truncate at `n = 6`. For the tail, the positive series for `I_n(3)` gives the termwise ratio bound `I_{n+1}(3) <= (3/2)/(n+1) I_n(3)`, hence for `n >= 7`, `I_{n+1}(3) <= (3/16) I_n(3)`, so

```
|e^{-2s} - R_6(s)| <= 2 e^{-3} sum_{n>=7} I_n(3) <= 2 e^{-3} I_7(3) (16/13) <= 0.000548071.
```

Each coefficient of `R_6` in the power basis in `s` is enclosed by exact rational interval arithmetic from positive-series Bessel enclosures `I_n(3)` (`n = 0..7`) and an exp-series enclosure of `e^{-3}`. For any state with positive exact moments `m_k = E[S'^k]`, `k = 0..6`, this gives rigorous lower/upper expectation intervals by summing coefficient lower/upper endpoints times `m_k` and adding/subtracting the tail bound. The exact moments were computed from the sphere-moment integral `E[x_1^{2p_1} x_2^{2p_2} x_3^{2p_3} x_4^{2p_4}] = prod_i (2p_i-1)!! / (2^P (P+1)!)`:

```
m000 = [1, 9/8, 25/16, 1895/768, 5453/1280, 16107/2048, 2194473/143360],
m100 = [1, 7/8, 95/96, 1007/768, 14917/7680, 6413/2048, 442341/81920].
```

The resulting intervals are

```
E_000[e^{-2S'}] in [0.176173221..., 0.177269362...],
E_100[e^{-2S'}] in [0.252448107..., 0.253544249...].
```

They replace the prior degree-4 envelopes `[0.159867633, 0.191867633]` and `[0.236429009, 0.268429009]`. The envelope is checked at `s = 0, 1, 3` against exact interval exponentials; the tail-zero corruption breaks the upper envelope at `s = 0`.

---

## 4. Exact certificate and checks

`python3 sharpen.py` exits 0 and writes `checks.log` with **17 PASS / 0 FAIL**:

- exact moments `m000`, `m100` match closed values `k = 0..4`; stored exact `k = 5,6` values confirmed;
- degree-6 tail bound `0.000548070599...` positive and `< 6e-4`;
- envelope contains `e^{-2s}` at `s = 0, 1, 3`;
- expectations `E000`, `E100` printed as above;
- prior degree-4 expectations `[0.159867633, 0.191867633]`, `[0.236429009, 0.268429009]` reproduced;
- `mu_e` validity against exact minimal tail candidates for all four sector classes;
- all sector `U_e` values printed; `U_hi < 9.508`;
- `L_lo = 12.643831475...`, `U_hi = 6.279606331...`, ratio `2.013475177734...`, `X(1) lower = 0.699862173314... = 5733.2709... c`;
- `L_lo > e^c U_hi` (margin `6.363458543... > 0`), `X_lower > 0.699`, `X_lower > 5730 c`;
- four corruption / negative controls pass: inflated threshold `c = 1` rejects the bound; setting the tail to zero fails the `s = 0` envelope; shrinking coefficient uppers by 5% fails the `s = 0` envelope; setting `mu_000 = 0` fails the tail-candidate validity check.

All arithmetic uses Python `Fraction` with 180-bit outward dyadic rounding; no floating point enters any certificate assertion. The `k = 0..6` moments can be recomputed from scratch with `python3 sharpen.py --recompute-moments` (pure-stdlib sphere-moment polynomial engine, runtime approximately 2-3 minutes).

---

## 5. Scope guard and what is not claimed

This note proves only a fixed spatial `(1,1,1)` slice ceiling at the pinned coupling `beta = 1`: `X(1) > 0.699862... > c`. It does not prove or refute the moving principal/growing-box criterion `X_N(s) <= 1/8192`, `(B_tun)`, `(B°)`, the unscaled weak-coupling failing lemma, the asymptotic-freedom window, thermodynamic/continuum limits, Smith `E`, `(H2)`, or any 4D continuum mass gap. Those remain `OPEN`. The stored truncated spectrum value `X(1) ~ 1.137080947` is quoted only as a non-certified numerical reference.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
