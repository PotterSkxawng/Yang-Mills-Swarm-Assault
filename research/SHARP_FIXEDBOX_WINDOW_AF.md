# earlier report - Sharp fixed/sub-principal box window and asymptotic-freedom survival for actual 4D SU(2) Wilson

## Integrator card

- **Ledger item moved:** C01-L3 (Fixed/sub-principal box obstruction `16 T^4 eps <= 3/32` and the asymptotic-freedom window; decide whether actual Wilson tuning survives).
- **Opening exploited -> result:** earlier report §3 quantitative fixed/slow-box obstruction (from quoted v4 Theorem 10 / FIXEDBOX_ASYMPTOTICS §2) and its window `T <= Theta((log N/log log N)^{1/4})` -> exact sharp threshold `T^4 eps < V_T = (3/16) d_T/(d_T+6/T^2)`, `d_T=1-e^{-a_*/T}`; 69 PASS / 0 FAIL certified checks; exact AF window constant `(c_1/128)^{1/4}`; `3/32` is non-sharp by factor 32 in `v=T^4 eps` (factor `32^{1/4}=2.3784...` in `T`).
- **Claims / labels:**
  1. Sharpened fixed-box obstruction with exact threshold `V_T`, sharpness/optimality inside the quoted v4 Theorem 10 chain, and E-failure ceiling `V_T^{(E)}` - **PROVED** (elementary algebra and exact rational interval arithmetic, conditional only on the quoted v4 Theorem 10; same quoted input as earlier report). Exact rational witnesses that `16T^4 eps <= 3/32` is sufficient but far from necessary - **PROVED**.
  2. Certified critical-coupling and `T_max(beta)` tables - **PROVED** certified rational brackets / exact integers (decimal display rounded).
  3. Asymptotic-freedom window theorem: along every tuning `ell(beta_N)=log N+C(h)+o(1)`, `beta_N ~ (11/(3 pi^2)) log N`, the sharp window is `T <= [(c_1 log N)/(128 log log N)]^{1/4}(1+o(1)) = o(N^alpha)` for every `alpha>0` - **PROVED** (from quoted v4 Theorem 10 and the tuning definition).
  4. Decision on actual Wilson tuning: the principal tuned box `T_N=Ns` (and every super-principal box) lies outside the obstruction by a diverging factor `16 T_N^4 eps(beta_N/2) ~ 16 N^4 s^4 * 24 log log N/(c_1 log N) -> infinity`, so **actual Wilson principal tuning survives the fixed/sub-principal obstruction** - **PROVED** as a non-implication/vacuity statement. Actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, `(P)`, `E`, mass gap remain **OPEN**.
- **Scope:** actual 4D SU(2) Wilson transfer operator on the cube `(2T)^3 x T` only through the quoted v4 Theorem 10 lower bound; no toy/finite-model result is promoted. The residual sub-principal region `T_max^sharp(N) << T_N << N` (outside the quoted theorem) is explicitly **OPEN** rigorously; the reduced toron sketch in FIXEDBOX_ASYMPTOTICS §4 is not promoted to a theorem.
- **Constants:** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.220777633837710765...e-4`; `a_*=log(1/delta)=9.010852311502157306090797...`; `c_1=11/(3 pi^2)=0.371511006688571828...`; `V_T=(3/16)d_T/(d_T+6/T^2)`, `d_T=1-e^{-a_*/T}`; inherited window `16T^4 eps <= 3/32` is `v=T^4 eps <= 3/512`; `32^{1/4}=2.378414230005...`.
- **Files (workdir `the working archive report/`):** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`.
- **One-line public summary:** Exact threshold and asymptotic-freedom window for the quoted fixed-box lower bound on the 4D SU(2) Wilson trace, showing `3/32` is non-sharp and that the principal tuned box survives the obstruction while remaining open.

---

## 1. Setup and inherited constants (audited)

Fix `c=1/8192`, `delta=e^c-1`, `a_*=log(1/delta)`. For `beta>=264` (so `c_p:=beta/2>=132`) and integer `T>=3`, put

```
eps(c_p) := 12 (log c_p + 5.42) / c_p,        v := T^4 eps(beta/2),
Delta_T  := 32 T^2 eps(beta/2) / (1 - 16 T^4 eps(beta/2)/3)
          = 32 v / (T^2 (1 - 16v/3))          (requires 16v<3).
```

The quoted v4 Theorem 10 (re-quoted in `research/FIXEDBOX_ASYMPTOTICS.md` Theorem 2.1; same input as earlier report §3) states: if `16v<3`, then the normalized Wilson transfer operator on `(2T)^3 x T` has `0 <= 1-r_1 <= Delta_T`, hence

```
X_{(2T)^3}(T;beta) = log Tr R^T >= log(1 + r_1^T) >= log(1 + (1-Delta_T)^T).
```

The inherited earlier report constants are correct: under `16T^4 eps <= 3/32`, i.e. `v <= 3/512`, one has `Delta_T <= 2/93` at the worst case `T=3`, `T Delta_T <= 2/31`, `q_T := -T log r_1 <= 186/2821 = 6/91 = 0.065934...`, and `X >= log(60/31)=0.660357... > 2/137`. Our checks recertify all of these exactly (`Delta_T=2/93`, `log(60/31)>c`, `6/91`). Also `E => b_3 <= 2/137 => X_{(2S)^3}(S;beta) <= 2/137` (FIXEDBOX (1.1)); the inherited window has `X > 2/137`, hence kills `E` there.

What is new is that `3/32` is very far from the exact threshold of this chain.

## 2. Theorem 1 (sharp fixed-box obstruction; PROVED from quoted v4 Thm 10)

For `T>=3`, define

```
d_T := 1 - e^{-a_*/T},            V_T := (3/16) d_T / (d_T + 6/T^2).
```

Note `0 < V_T < 3/16`. Let `beta>=264`, `T>=3` be an integer, and assume

```
v := T^4 eps(beta/2) < V_T.
```

Then `16v < 3` and:

1. `1 - r_1 <= Delta_T`;
2. `Delta_T < d_T`, equivalently `(1-Delta_T)^T > delta` (and equivalently `v < V_T`);
3. `X_{(2T)^3}(T;beta) >= log(1+(1-Delta_T)^T) > log(1+delta) = 1/8192 = c`, so the pinned box fails the tuned-box criterion `X <= c`;
4. `q_T = -T log r_1 <= -T log(1-Delta_T) < a_*`.

**Proof.** (1) is the quoted v4 Theorem 10. For (2), since `16v<3`, `Delta_T = 32v/[T^2(1-16v/3)]`. The inequality `Delta_T < d_T` is equivalent to

```
32v < d_T T^2 - (16/3) d_T T^2 v
  <=> v (32 + (16/3) d_T T^2) < d_T T^2
  <=> v < d_T T^2/(32 + (16/3) d_T T^2)
       = (3/16) d_T/(d_T + 6/T^2) = V_T.
```

Next `Delta_T < d_T = 1 - e^{-a_*/T}` gives `1-Delta_T > e^{-a_*/T}`, hence `(1-Delta_T)^T > e^{-a_*}=delta`. For (3), `r_1^T >= (1-Delta_T)^T` (with `0<1-Delta_T<1`), so `X_T >= log(1+r_1^T) >= log(1+(1-Delta_T)^T) > log(1+delta)=c`. For (4), `r_1 >= 1-Delta_T` gives `-T log r_1 <= -T log(1-Delta_T) < a_*`. QED.

### 2.1 Sharpness and optimality inside the v4 chain (PROVED)

For `V_T < v < 3/16`, the inequality `Delta_T < d_T` reverses, so `1-Delta_T < e^{-a_*/T}` and the v4 lower bound satisfies

```
log(1 + (1-Delta_T)^T) < log(1+delta) = c.
```

Thus `V_T` is the exact point where the quoted Theorem 10 bound's implied lower estimate crosses `c`; no improvement using only `r_1 >= 1-Delta_T` and the displayed lower bound can enlarge the window. The threshold overshoots the inherited `3/512` by `V_T/(3/512)`, increasing monotonically from `18.8073` at `T=3` to `32` as `T -> infinity`; the fourth root (box-size gain) increases from `2.0825` at `T=3` to `32^{1/4}=2.378414230005...`.

**Explicit rational witnesses (PROVED).**

- *Inherited condition fails, conclusion still holds:* `T=3`, `eps=1/810`, so `v=81/810=1/10` and `16T^4 eps=8/5=1.6`, which lies in `(3/32, 3)` and violates `16T^4 eps <= 3/32`. Yet `v=1/10 < V_3=0.110199...`, `Delta_T=16/21` exactly, `(1-Delta_T)^3=125/9261 > delta`, and `-T log(1-Delta_T)=3 log(21/5) in [4.30525, 4.30526] < a_*`. Hence `X>c` and `q_T<a_*` hold even though `3/32` fails.
- *Just above threshold, the bound falls below `c`:* `T=3`, `v=1/9=0.111111... > V_3` and `16v=16/9<3`. Then `Delta_T=32/33` exactly and `(1-Delta_T)^3=1/35937 < delta`, so the quoted bound gives only `< c`.

### 2.2 E-failure ceiling (PROVED)

Put `r_E := 2/137`, `delta_E := e^{r_E}-1` and `d_T^{(E)} := 1 - delta_E^{1/T}`, `V_T^{(E)} := (3/16) d_T^{(E)}/(d_T^{(E)}+6/T^2) < V_T`. Repeating the algebra with `delta` replaced by `delta_E` shows: if `v < V_T^{(E)}`, then `(1-Delta_T)^T > delta_E = e^{2/137}-1`, hence `X_{(2T)^3}(T;beta) > log(e^{2/137}) = 2/137` and `E` fails at that box (using `E => b_3 <= 2/137 => X <= 2/137`). For `T=3`, `delta_E=0.014705619...`, its cube root lies in `[0.2449, 0.2450]` (exact rational cube checks) and `V_3^{(E)} in [0.099568, 0.099589] > 3/512` (certified in `checks.log`). Hence the inherited `v <= 3/512` window indeed forces `E` failure (as earlier report stated), and the E-failure window is enlarged by the same sharp threshold `V_T^{(E)}`.

## 3. Certified computations (`checks.py` -> `checks.log`, 69 PASS / 0 FAIL)

Pure Python 3 standard library; exact `Fraction` rational interval arithmetic: positive/alternating Taylor series for `exp`, atanh series for `ln`, Machin series for `pi`, and cancellation-free alternating series for `1-e^{-x}`. No third-party packages, no network. All thresholds are certified by outward-rounded rational endpoints; displayed decimals are rounded.

### 3.1 Constants and threshold table

`delta in [0.000122077763383771076503..., 0.000122077763383771076504...]`; `a_* = 9.010852311502157306090797...`; `pi = 3.141592653589793238462643...`; `c_1 = 11/(3 pi^2) = 0.371511006688571828627...`.

| `T` | certified `V_T` (12 dp) | `V_T/(3/512)` | `(V_T/(3/512))^{1/4}` |
|---:|---:|---:|---:|
| 3 | 0.110199189672 | 18.8073 | 2.0825 |
| 4 | 0.132130871635 | 22.5503 | 2.1792 |
| 5 | 0.145641851594 | 24.8562 | 2.2328 |
| 6 | 0.154394072481 | 26.3499 | 2.2657 |
| 10 | 0.170294779945 | 29.0636 | 2.3219 |
| 30 | 0.182802807058 | 31.1983 | 2.3634 |
| 100 | 0.186203438936 | 31.7787 | 2.3743 |
| 1000 | 0.187374671029 | 31.9786 | 2.3780 |
| 10000 | 0.187487510261 | 31.9979 | 2.3784 |

### 3.2 Critical coupling `beta_crit(T)` (obstruction holds for `beta > beta_hi`)

Root of `T^4 eps(beta/2)=V_T`; certified rational brackets (width in last column):

| `T` | `beta_crit(T)` |
|---:|---:|
| 3 | 306225.092544122657 (width 6.13e-17) |
| 4 | 854919.198839227785 (width 1.71e-16) |
| 5 | 1980079.941150718136 (width 3.96e-16) |
| 10 | 30970384.103472679853 (width 6.19e-15) |
| 100 | 405428337536.425720214844 (width 8.11e-11) |
| 1000 | 5.241551139851429e15 (width 1.05e-6) |

At `T=3`, the sharp window begins only at `beta > 306225.09`. Along the AF tuning this corresponds to `log N ~ beta/c_1 ~ 8.24e5`, i.e. `N ~ 10^{3.58e5}`: for all practical `N` the rigorous v4 window contains no `T>=3` at all.

### 3.3 Maximal obstructed box `T_max(beta)` (certified exact integers)

`T_max^sharp` = largest integer `T>=3` with `v(T,beta)<V_T`; `T_max^report` = largest with `v<=3/512`.

| `beta` | `T_max^sharp` | `T_max^report` | ratio |
|---:|---:|---:|---:|
| `264` | `<3` | `<3` | - |
| `10^4` | `<3` | `<3` | - |
| `10^6` | 4 | `<3` | - |
| `10^12` | 124 | 52 | 2.3846 |
| `10^20` | 11137 | 4682 | 2.3787 |
| `10^100` | 759341796013980761886214 | 319263897110236884664603 | 2.3784 |

The `beta=10^20` value 11137 cross-checks the `16T^4 eps<3` threshold recorded in FIXEDBOX_ASYMPTOTICS.

## 4. Theorem 2 (exact asymptotic-freedom window; PROVED)

Let `ell(beta) = beta/c_1 - (51/121) log(1+beta/4)`, `c_1=11/(3 pi^2)`, and let `beta_N -> infinity` be any tuning with

```
ell(beta_N) = log N + C(h) + o(1).
```

Then `ell(beta)/beta -> 1/c_1`, so `beta_N/log N -> c_1`. Define

```
T_max^sharp(N) := max { T>=3 integer : T^4 eps(beta_N/2) < V_T }.
```

Since `d_T = a_*/T + O(T^{-2})`, we have `V_T = (3/16)(1 - 6/(a_* T) + O(T^{-2}))`, so

```
(T_max^sharp(N))^4 = (3/16)/eps(beta_N/2) * (1+o(1))
 = (beta_N/2)/[64 (log(beta_N/2)+5.42)] * (1+o(1)),
```

and therefore

```
T_max^sharp(N) = [ beta_N / (128 (log(beta_N/2)+5.42)) ]^{1/4} (1+o(1))
 = [ c_1 log N / (128 log log N) ]^{1/4} (1+o(1)) = o(N^alpha)  for every alpha>0.
```

Compare the inherited earlier report window `T_max^{report}(N)=[3/(512 eps(beta_N/2))]^{1/4} = [c_1 log N/(4096 log log N)]^{1/4}(1+o(1))`: the exact asymptotic gain factor is `(4096/128)^{1/4}=32^{1/4}=2.378414230005...` (PROVED). Consequently the sharp window kills every fixed box and every sub-principal trajectory with

```
T_N <= c (log N / log log N)^{1/4},      c < (c_1/128)^{1/4} = 0.23211...,
```

for all large `N`; in particular every polynomial sub-principal trajectory `T_N=N^alpha` (`0<alpha<1`) is far outside the v4 window (the window is only polylogarithmic in `N`).

## 5. Decision: actual Wilson principal tuning survives the obstruction (PROVED non-implication; target OPEN)

For every fixed `s>0`, the principal tuned box `T_N=floor(Ns)` satisfies

```
16 T_N^4 eps(beta_N/2) = T_N^4 * 192 (log(beta_N/2)+5.42)/(beta_N/2)
 ~ 16 N^4 s^4 * 24 log log N / (c_1 log N) -> infinity,
```

while `16 V_{T_N} < 3`; the ratio diverges as `Theta(N^4 log log N/log N)`. Thus the hypothesis of the quoted v4 Theorem 10 fails at the principal box for all large `N`, not marginally but by a polynomial factor, and the fixed/sub-principal obstruction gives no contradiction to `(B_tun)`, `(B°)` or `E` on the principal tuned trajectory. Super-principal boxes `T_N/N -> infinity` are likewise outside the window. **Actual Wilson principal tuning survives the fixed/sub-principal obstruction.**

Two scope statements are load-bearing:

1. **Actual 4D SU(2) Wilson `(B_tun)/(B°)/(P)/E`/mass gap remain OPEN.** Surviving an obstruction is not evidence that any box satisfies `X<=1/8192`; no positive bound is proved here.
2. **Residual rigorous gap:** boxes with `T_max^sharp(N) << T_N << N` (for example `T_N=N^alpha`, `0<alpha<1`, or `T_N=N/log N`) are not covered by the quoted v4 Theorem 10. The constant-mode/toron EFT in `research/FIXEDBOX_ASYMPTOTICS.md` §4 gives a `PROOF SKETCH WITH GAPS` that all sub-principal boxes fail (`X -> +infinity`); converting that sketch into an actual-Wilson theorem is **OPEN** and is not claimed here. The only rigorous no-go proved in this lane is the sharpened window of Theorem 1 and its exact AF range in Theorem 2.

## 6. Consumer bridge / ledger status change

- **C01-L3 status change:** from a non-sharp sufficient window (`16T^4 eps <= 3/32`, constant `T_max` coefficient `1/4096`) to the exact threshold `v<V_T` with optimality inside the quoted v4 chain, certified critical couplings and `T_max` tables, exact AF constant `(c_1/128)^{1/4}` (factor `32^{1/4}` gain), explicit counterexamples to sharpness of `3/32`, and a decisive PROVED vacuity statement for the principal actual-Wilson tuning. Residual sub-principal gap flagged **OPEN**.
- **Consumers:** C01 campaign ledger C01-L3 and live verdict card (earlier report); report live ledger G1 scope boundary (principal-box targets untouched by fixed-box no-go); C02/C03/C05 trajectory and floor consumers; C13/exploitation should quote `V_T` and the exact window rather than `3/32`. Label discipline: the only actual-Wilson input is the quoted v4 Theorem 10 and the transfer trace dictionary; all new algebra and interval checks are elementary/certified. No toy, finite-group, or adjacent-dimension result is presented as actual 4D Wilson.

## 7. Reproduction and credits

`python3 checks.py` in `the working archive report/` (pure Python 3 stdlib, deterministic, ~1 minute on the campaign host) writes `checks.log`, **69 PASS / 0 FAIL**. Seeds/credits: earlier report §3 (quantitative fixed/slow-box obstruction and inherited constants), earlier report §5 (fixed-box no-go scope), `research/FIXEDBOX_ASYMPTOTICS.md` / earlier report Theorem 2.1-2.2 and §4 (quoted v4 Theorem 10 and trajectory map), earlier report/025 (rational-interval certification style; no code copied). No external sources or code copied; no network.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
