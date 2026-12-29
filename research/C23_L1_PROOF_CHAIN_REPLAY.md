# Independent rational/interval proof-chain replay of the beta=1 fixed-slice Wilson ceiling and its consumer constants

## Integrator card

- **Exact claims / labels.**
  1. **PROVED** (finite-slice exact interval certificate, independently replayed end-to-end): on the actual untruncated 4D SU(2) Wilson transfer operator `T = D^{1/2} K D^{1/2}` of the fixed spatial `(1,1,1)` slice at the pinned coupling `beta = 1`,
     `L_lo = 12.643831475282... <= Tr T`, `lambda_max(T) <= U_hi = 6.27960633192891...`,
     `L_lo > e^c U_hi` with margin `6.36345854306... > 0`, hence
     `X(1) := log Tr T - log lambda_max(T) > 0.699862173313987... = 5733.270923788... c > 0.699 > c = 1/8192`.
     Every load-bearing link was recomputed from definitions with a new pure-stdlib engine: exact sphere moments `m000`, `m100` for `k=0..6` (including the previously stored `k=5,6` entries), the 15-state Gram/first-moment table, the degree-6 Chebyshev-Bessel envelope and tail `0.000548070599279...`, `E_000`, `E_100`, the PSD-index/tail inequalities and all sector bounds `U_e`, and the final `L_lo`, `U_hi`, `X(1)` arithmetic. A concurrent independent Decimal-engine referee confirms the same endpoints.
  2. **PROVED** (downstream consumer / testbed constants, independently replayed): `delta`, `a_*`, `Phi_*(c)`, `Phi_vol(c)`, the `x_*` and `x_crit_vol` root brackets, `R_*` bracket, `C_*`, `q_max`, the floor-safe inequality `8(32/63)^{19/2} < 2/137`, `delta_10^max`, `delta_11^max`, `L = (1/2)log(63/32)`, the rate table `F(R)`, `g(R)` for `R = 6,8,10,16,20,32,64,128`, direct/generic rates, the canonical fixed-box thresholds `C_3`, `V_3`, `V_3^(3)` and `V_3 < 1/8 < V_3^(3)`, and the 2D SU(2) comparator root bracket `x_B` with shift `x_B - a_*` all reproduce. Total **69 PASS / 0 FAIL** including six corruption controls (`verify_chain.log`; CPU time ~1 s).
  3. **ERRATUM** (line-locked, non-load-bearing): the sharpened fixed-slice report prints `c_3 = 2I_4(1) = 0.005823...`; the true value is `2I_4(1) = 0.005474240442093732...` (reports/checks of the concurrent referee already use the correct value). `c_3` is not used in the certificate; its only neighbouring use recomputes `c_n(3,1)` directly. No proof step or bound changes.
  4. **ERRATA confirmed** (display-only, already flagged in the concurrent referee's errata register): the consumer-card report still prints `R_* = 2 log(64 x_*)/log(63/32)` missing the minus sign (correct: `R_* = 2 log(1/(64 x_*))/log(63/32) = -2 log(64 x_*)/log(63/32) in (5.17078165417502, 5.17079254257175)`); the sharpened fixed-slice report prints `U_hi = 6.279606331...` (floor of the certified upper endpoint `6.279606331928911...`; valid outward 9-decimal decimal is `6.279606332`) and rounds `X(1)` lower `0.699862173313987...` up to `...314`. All exact rational endpoints are valid; only displayed decimals are affected.
- **Scope:** exact finite-slice transfer-operator certificate at the fixed spatial `(1,1,1)` torus and pinned `beta = 1`, plus finite exact/interval constants feeding the consumer card. This is a finite-slice theorem only. The moving principal/growing-box tuned-box criterion `X_N(s) <= 1/8192`, `(B_tun)`, `(FL_princ)`, `(B°)`, `(P)`, `(P)_s`, the thermodynamic/continuum limit, Smith `E`, mass gap, `(H2)`, and the Clay problem all remain **OPEN**.
- **Constants:** `c = 1/8192 = 1.220703125e-4`; `e^c = 1.000122077763...`; `delta = e^c - 1 = 1.220777633837710765...e-4`; `a_* = log(1/delta) = 9.010852311502157306...`; at `beta=1`: `c_0 = 2I_1(1) = 1.13031820798497...`, `c_1 = 2I_2(1) = 0.271495339534077...`, `c_2 = 2I_3(1) = 0.044336849848664...`, **correct `c_3 = 2I_4(1) = 0.005474240442094...`**, `e^3 = 20.085536923188...`; moments `m000 = [1, 9/8, 25/16, 1895/768, 5453/1280, 16107/2048, 2194473/143360]`, `m100 = [1, 7/8, 95/96, 1007/768, 14917/7680, 6413/2048, 442341/81920]`; `E_000 in [0.176173221662287, 0.177269362860846]`, `E_100 in [0.252448107853446, 0.253544249052004]`; `L_lo = 12.643831475281984...`, `U_hi = 6.279606331928911...`, `L_lo/U_hi = 2.013475177734...`, `X(1) lower = 0.699862173313987... = 5733.270923788... c`; `Phi_*(c) = 2.7942523523224948...e-5`; `Phi_vol(c) = 2.3014909716850123...e-4`; `x_* = 2.7115718183142349...e-3`; `x_crit_vol = 9.5442790265896...e-4`; `R_* = 5.170790562716...`; `C_* = 1708/25`, `q_max = 3416/3425`; `L = 0.338699411795903...`; `C_3 = 5.953120627257...`, `V_3 = 0.1101991896717749...`, `V_3^(3) = 0.1390957956910239...`; `x_B = 9.01085261192110745...`, `x_B - a_* = 3.0041895e-7...`.
- **Files:** `CLAIM.md`; `moments_indep.py` (compressed exact polynomial moment engine) → `moments_indep.log`, `moments_indep_result.json`; `state_moments_indep.py` (12-variable Gram/first-moment table) → `state_moments_indep.log`; `verify_chain.py` (180-bit outward rational interval engine + all checks) → `verify_chain.log`; `REPORT.md`.
- **One-line public summary:** A from-scratch rational/interval replay certifies every link of the beta=1 fixed `(1,1,1)` Wilson ceiling `X(1) > 0.699862 = 5733.27 c` and its consumer constants (69 PASS / 0 FAIL), confirms the stored fifth/sixth moments exactly, and records one new non-load-bearing erratum (`c_3`) while all moving-box targets remain open.
- **Opening exploited:** the sharpened beta=1 fixed-slice proof chain (quaternion/sphere moments up to `S'^6`, degree-6 Chebyshev-Bessel envelope, PSD-index compression, sectorwise bounds) where the `k=5,6` moments were stored constants checked only against themselves unless a slow recompute was run, and no single C23 proof-chain replay tied the chain to its downstream consumer constants; the consumer-card constants, canonical fixed-box threshold tables, and 2D SU(2) comparator root.
- **Ledger item moved:** **C23-L1** - from `OPEN` to **partially closed (PROVED for the load-bearing fixed-slice proof chain and the listed consumer/testbed constants)**: independent rational/interval replay passes 69/69 checks, confirms `k=5,6` moments, and records one new line-locked erratum (`c_3`) plus confirmation of display-only errata. No load-bearing constant failed; the broad earlier working reports constant census and all actual-Wilson moving/continuum statements remain `OPEN`.

---

## 1. Opening -> result -> ledger status change

| Opening / seed | Result delivered | Ledger status change |
|---|---|---|
| Sharpened beta=1 fixed-slice chain (`X(1) > 0.699862... = 5733.27 c`): `k=5,6` moments stored, checked against themselves unless a slow recompute is run; no C23 proof-chain replay | Independent integer-packed exact moment engine recomputes `m000`, `m100` for `k=0..6` from scratch; independent interval engine replays envelope, PSD-index/tail bounds and final arithmetic | C23-L1 load-bearing fixed-slice chain **PROVED by independent replay** |
| Downstream consumer constants and comparator thresholds carried across reports | Independent replay of `Phi_*`/`Phi_vol` values and roots, `R_*`, `C_*`, floor-safe inequality, dilation maxima, rate table, `L`, `V_3`, `V_3^(3)`, `x_B` (69 checks, 6 corruption controls) | C23-L1 consumer subset **PROVED**; no constant failure |
| Printed `c_3 = 2I_4(1) = 0.005823...` | Exact `2I_4(1) = 0.005474240442093732...` | **ERRATUM** line-locked (non-load-bearing) |
| Consumer-card `R_*` formula missing minus; fixed-slice display rounding (`U_hi`, `X(1)`, 9-decimal expectations) | Confirmed numerically/exactly; correct positive formula certified; exact endpoints valid | **ERRATA confirmed** (display-only) |

No actual 4D SU(2) Wilson moving-box, continuum, mass-gap, or Clay statement is proved, strengthened, or implied.

---

## 2. Independent engines and method

All code is pure Python 3 standard library, deterministic, no network, no file reads of author code, no author imports. Arithmetic decisions use exact integers/Fractions only.

### 2.1 Exact moment engine (`moments_indep.py`)

With unit quaternions `q_i = s_i + v_i` (`i=1,2,3`, `v_i` the imaginary part), the quaternion commutator identity gives
`Re(q_i q_j q_i^{-1} q_j^{-1}) = 1 - 2|v_i x v_j|^2`, so the kernel is `K = e^{3 beta} e^{-2 beta S'}`, `S' = sum_{i<j} |v_i x v_j|^2 in [0,3]`. The engine builds `S'` as 27 integer monomials in the 9 vector coordinates of the three links, expands `S'^k` (`k=0..6`, `230,883` terms at `k=6`) with packed integer exponents, and integrates every monomial exactly over `(S^3)^3` using
`E[x_0^{e0} x_1^{e1} x_2^{e2} x_3^{e3}] = prod_i (e_i-1)!! / (2^P (P+1)!)`, `P = (sum e_i)/2` (zero if any `e_i` odd), accumulated over a common integer denominator (runtime `<1` s). The `(100)` state is weighted by `|2x_{0,0}|^2 = 4x_{0,0}^2`; its norm is exactly `1`.

**Result:** exact values for all `k=0..6` reproduce the stored/closed moments, including the previously unverified `k=5,6` entries:
`m000 = [1, 9/8, 25/16, 1895/768, 5453/1280, 16107/2048, 2194473/143360]`,
`m100 = [1, 7/8, 95/96, 1007/768, 14917/7680, 6413/2048, 442341/81920]`.
Hand check of the first moment: `E|v_i x v_j|^2 = (3/4)^2 - 3(1/4)^2 = 3/8`, times three pairs `= 9/8`.

### 2.2 State first-moment table (`state_moments_indep.py`)

A separate 12-variable exact polynomial engine (quaternion multiplication table, Gram matrix and `S'`-moment matrix, rational Gram-Schmidt) reconstructs the gauge-invariant `N=1` basis from trace words. Ranks are `1, 1, 2, 5` per pattern (full centre-sector state count `1 + 3*1 + 3*2 + 5 = 15`), and the `r = <S'>` values are exactly
`(000): 9/8`; `(100): 7/8`; `(110): 2/3, 10/9`; `(111): 1/2, 5/6, 5/6, 5/6, 5/3` - PASS.

### 2.3 Independent outward interval engine (`verify_chain.py`)

- All endpoints are `Fraction`s at fixed scale `2^180`; `+ - * /` round outward by exact floor/ceil.
- `exp(x)` uses range reduction by repeated halving to `y <= 8`, a 45-term Taylor sum with geometric tail bound, and repeated interval squaring; for `x < -200`, `0 <= e^x < e^{-200} < 2^{-180}` is returned as a certified `[0,1]`-ulp enclosure. `exp(-x)` uses reciprocal intervals.
- `ln(x)` reduces `x = 2^k m`, `m in [1,2)`, sets `y=(m-1)/(m+1) in [0,1/3)`, and evaluates `2 sum_{j=0}^{N-1} y^{2j+1}/(2j+1)` in exact integer fixed-point arithmetic with tail `<= 2 y^{2N+1}/((2N+1)(1-y^2))` (`N=60`); `ln 2` is certified the same way at `y=1/3`.
- Bessel `I_n(x)` uses the positive power series through `K=80` with tail ratio `r=(x/2)^2/((K+2)(n+K+2))` and tail bound `term_{K+1}/(1-r)`.
- Chebyshev polynomials `T_n((2s-3)/3)` are built exactly in `s`; tail and coefficient intervals are formed from positive Bessel intervals and an `e^{-3}` enclosure.
- `Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)`; `Phi_vol(x) = 2 sum_{i=0}^3 2^{3-i} log(1+(e^{2^{3+i}x}-1)^2)`; evaluated by monotone interval composition.
- The 2D SU(2) comparator `F(x) = sum_{m>=1} e^{-x m(m+2)/3}` uses 30 terms plus geometric tail bound `e^{-x a_{31}}/(1-e^{-x(2M+5)/3})` and exact integer comparisons.

---

## 3. Proof-chain audit (link by link)

### 3.1 Degree-6 Chebyshev-Bessel envelope

With `x = (2s-3)/3` (`s in [0,3]` maps to `x in [-1,1]`), the generating function gives the exact identity
`e^{-2s} = e^{-3}[I_0(3) + 2 sum_{n>=1} (-1)^n I_n(3) T_n(x)]`.
Termwise positive-series comparison gives `I_{n+1}(3) <= (3/2)/(n+1) I_n(3)`, hence for `n>=7`, `I_{n+1} <= (3/16) I_n`, so truncation at `n=6` has remainder
`<= 2 e^{-3} sum_{n>=7} I_n(3) <= 2 e^{-3} I_7(3) * 16/13 = 0.000548070599279...`.
Independent checks: `I_8(3) <= (3/16) I_7(3)` certified (PASS B1); tail `0 < tail < 6e-4` (PASS B2) and matches `0.000548071`; the resulting polynomial interval contains `e^{-2s}` at `s = 0, 1/2, 1, 3/2, 2, 5/2, 3` (PASS B4). Expectations from exact moments:
`E_000[e^{-2S'}] in [0.176173221662287, 0.177269362860846]`, `E_100[e^{-2S'}] in [0.252448107853446, 0.253544249052004]`.

### 3.2 PSD-index compression and sector bounds

For positive `T` and orthogonal projection `P` (`Q=1-P`), write `T = [[A,B],[B*,C]]` with `A=PTP`, `C=QTQ`. Since `T>=0`, `B=A^{1/2} K C^{1/2}` with `||K||<=1`, so for any unit `(x,y)`:
`< (x,y), T (x,y) > <= a||x||^2 + 2 sqrt(ac)||x||||y|| + c||y||^2 <= (a+c)(||x||^2+||y||^2)`
with `a=lambda_max(A)`, `c=||C||`, using `(sqrt(c)||x|| - sqrt(a)||y||)^2 >= 0`. Hence `lambda_max(T) <= lambda_max(PTP) + ||QTQ||` (valid also at `k=0`; a concurrent referee gives the same via Weyl's inequality). For `T_e = D^{1/2} K D^{1/2}`, `||Q_e T_e Q_e|| <= e^3 max_{n in Q_e} D_n =: mu_e`; the maximum is at the smallest parity-allowed exceedance of the cutoff because `c_n(1)` is strictly decreasing. Independent values:

| sector | `lambda_B` upper | `mu_e` upper | `U_e = lambda_B + mu_e` |
|---|---:|---:|---:|
| `(000)` | `5.14184878231` | `1.13775754962` | **`6.279606331929`** |
| `(100)` | `1.76644872673` | `0.273282222703` | `2.03973094943` |
| `(110)` | `3.34687060965` | `0.065640674739` | `3.41251128439` |
| `(111)` | `2.00974328761` | `0.008104609090` | `2.01784789670` |

`U_hi = max_e U_e = 6.279606331928911... < 9.508` (prior bound). Tail-candidate validity `mu_e >= e^3 prod c_{n_i}` checked for all four sector classes (PASS C7).

### 3.3 Trace lower bound and final certificate

On the 15-dimensional cutoff `P_1` (`n_i <= 1`), trace contributions use exact `E[e^{-2S'}]` intervals on the `(000)` and `(100)` blocks (weights `c_0^3`, `c_1 c_0^2`, three copies of `(100)`) and Jensen `E[e^{-2S'}] >= e^{-2<S'>}` on the `(110)` and `(111)` blocks (weights `c_1^2 c_0`, `c_1^3`). With independently certified `c_0,c_1,c_2,c_3` and `e^3`, this gives
`L_lo = 12.643831475281984...`, `U_hi = 6.279606331928911...`, `L_lo/U_hi = 2.013475177734...`, `margin = L_lo - e^c U_hi = 6.36345854306... > 0`, and `X(1) > log(L_lo/U_hi) = 0.699862173313987... = 5733.270923788... c > 0.699 > c`. All exact endpoints agree with the originating certificate and with the concurrent Decimal referee to all printed digits (`L_lo = 12.643831475281984...`, `U_hi = 6.279606331928911...`, `X = 0.699862173313987...`, `X/c = 5733.270923788...`).

### 3.4 Downstream consumer constants and comparator thresholds

| Quantity | Independently replayed value / certificate | Verdict |
|---|---|---|
| `delta = e^c - 1` | `1.2207776338377108e-4`; `c < delta < 2/137 < 1/2` | PASS |
| `a_* = log(1/delta)` | `9.0108523115021573...` | PASS |
| `Phi_*(c)` | `2.79425235232249e-5 < 2/137` (factor `522.4`) | PASS |
| `Phi_vol(c)` | `2.30149097168501e-4 > 8 Phi_*(c)` (legacy, distinct function) | PASS |
| `x_*` bracket | `Phi_*(271157/1e8) < 2/137 < Phi_*(271158/1e8)` → `x_* = 2.7115718183...e-3` | PASS |
| `x_crit_vol` bracket | `Phi_vol(954427/1e9) < 2/137 < Phi_vol(954428/1e9)` | PASS |
| `R_*` | `2 log(1/(64x_*))/log(63/32) in (5.17078165417502, 5.17079254257175)`; printed `2 log(64x_*)` formula is negative (erratum confirmed) | PASS / ERRATUM |
| `C_*`, `q_max` | `C_* = 1708/25`, `C_*(2/137) = 3416/3425 < 1`; `C_* 1870/4096 = 31.191015625` exact | PASS |
| floor-safe `8(32/63)^{19/2} < 2/137` | exact integer form `16*32^19*18769 < 63^19` (squared ratio `0.7725743...`, ratio `0.87896207...`) | PASS |
| `delta_11^max`, `delta_10^max` | `delta_11^max = 6.68612138e-5 < c < delta_10^max = 9.89266265e-4 < x_*` | PASS |
| `L = (1/2)log(63/32)` | `0.338699411795903...`; `g(R) < L` for all `R` and `g(R) > 0` | PASS |
| rate table `R = 6,8,10,16,20,32,64,128` | every `F(R)` and `g(R)` matches to 12 decimals (`F(6)=0.578667049812`, `g(128)=0.325261403622`, etc.) | PASS |
| direct / generic rates | `log(1/(C_* Phi_*(c))) = 6.261158339363...`; `log(3425/3416) = 0.002631195787865...` | PASS |
| `R = 26/5` works, `R = 5` fails | exact integer comparisons `(32/63)^{13/5}/64 < x_* < (32/63)^{5/2}/64` | PASS |
| `C_3`, `V_3`, `V_3^(3)` | `C_3 = 5.953120627257...`, `V_3 = 0.1101991896717749...`, `V_3^(3) = 0.1390957956910239...`, `V_3 < 1/8 < V_3^(3)` | PASS |
| 2D SU(2) root `x_B` | `F(9.0108526119211074515233) > delta > F(...34)`; `x_B - a_* = 3.0041895e-7... in [3.0e-7, 3.01e-7]` | PASS |

### 3.5 Errata (line-locked; no load-bearing constant or bound changes)

| ID | Locator | Printed / defective | Corrected / evidence | Impact |
|---|---|---|---|---|
| E-1 (new) | sharpened fixed-slice report, Constants line | `c_3 = 2I_4(1) = 0.005823...` | `2I_4(1) = 0.005474240442093732...` (independent Bessel interval; `I_4(1)=0.002737120221...`; also the correct value `0.0054742...` is used in the concurrent referee report/checks) | Non-load-bearing: `c_3` is unused in the certificate; tail validity uses `c_n(3,1)` recomputed directly. Fix the display constant. |
| E-2 (inherited, persists) | consumer-card report, §2.2 item 3 | `R_* = 2 log(64 x_*)/log(63/32)` (missing minus; evaluates negative) | `R_* = 2 log(1/(64x_*))/log(63/32) = -2 log(64x_*)/log(63/32) in (5.17078165417502, 5.17079254257175)`; bracket/table correct; public version avoids wrong formula | Display-only; already in the referee errata register, still present in the working report line. |
| E-3 (inherited, display-only) | sharpened fixed-slice report lines 7/11/14 and §3 | `U_hi = 6.279606331...` is below the certified upper endpoint `6.279606331928911...`; `X(1)` lower rounds `0.699862173313987...` up to `...314`; 9-decimal expectation intervals round some endpoints inward | Valid outward decimals: `U_hi = 6.279606332`; `X(1) > 0.699862173313`; `E_000 in [0.176173221, 0.177269363]`, `E_100 in [0.252448107, 0.253544250]` | Display-only; exact rational endpoints are correct and the theorem survives. |

---

## 4. Corruption controls (all PASS)

1. Tampering `m000[5]` by `+1` is detected by the exact moment check.
2. Setting the Chebyshev tail to `0` breaks the upper envelope at `s=0` (`coef_hi[0] = 0.999458... < 1`).
3. Halving `mu_000` violates the minimal tail-candidate dominance bound.
4. Mixing `Phi_vol` for `Phi_*` in the consumer inequality gives `C_* Phi_vol(c) = 0.0157238 > 2/137 = 0.0145985` and fails the required `C_* Phi_* < 2/137`.
5. Inflating the threshold to `c=1` rejects the certified `L_lo > e^c U_hi` bound.
6. Testing `Phi_*` at `271157/1e8` fails to exceed `2/137`, confirming the root-bracket sign check is non-vacuous.

---

## 5. Reproduction

From the work directory:

```sh
python3 moments_indep.py          # exact m000/m100 k=0..6; writes moments_indep_result.json; ~1 s
python3 state_moments_indep.py    # 15-state Gram/first-moment table; ~30 s
python3 verify_chain.py           # 69 PASS / 0 FAIL; writes verify_chain.log; ~1 s CPU
```

All three are pure Python 3 standard library, deterministic, no network, no third-party packages. `verify_chain.py` loads `moments_indep_result.json` produced by the first command and reads `state_moments_indep.log` for the state-table verdict; when the result file is absent it runs the moment engine itself.

---

## 6. Scope guard and remaining OPEN items

- Certified: the fixed spatial `(1,1,1)` actual-Wilson transfer operator certificate at `beta=1` (`X(1) > 5733.2709 c`) and the finite consumer/testbed constants listed above. Also confirmed: the stored `k=5,6` moments are exact; the `c_3` printed constant erratum; the `R_*` sign erratum in prose; display-rounding errata.
- **OPEN:** moving principal tuned box `(B_tun)`, unscaled `(FL_princ)`, `(B°)`, `(P)`, `(P)_s`, thermodynamic/continuum limits, Smith `E`, 4D continuum mass gap, `(H2)`/`BP_loc`, broad earlier working reports constant census (other lane), and the Clay problem. No finite-slice, model-class, 2D comparator, or conditional statement here proves or refutes any actual-Wilson moving-box or continuum target.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
