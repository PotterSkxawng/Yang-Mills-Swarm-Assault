# Certified Computation 4 audit: high-precision N_pos, t^16 series, and Borel data

**Slot:** report (support: certified computation / arbitrary precision) · **Wave:** report · **Snapshot:** 2026-12-23
**Audited primary inputs:** report (Opening 8 red-team, R4 high-precision `N_pos`/`β_fail`), report + report (Opening 9, `m_4/t^16`, `β^10` pair, `μ_n`), report + report + report (Opening 10, `β^16` series / Borel), report (Opening 36, Borel `t=2` exponents / thresholds), and baseline report, report, report, report, report, `research/BOREL_SADDLES.md`.

**Labels (strict):** `PROVED` = exact algebra/formal series verified here in exact `Fraction`/`Decimal` arithmetic or rigorous outward-rounded intervals; `PROVED-CONDITIONAL` = exact reduction with a named unproved input; `NUMERICAL` = high-precision non-interval scan/root; `COUNTEREXAMPLE` = explicit refutation (of a finite numerical claim or of a certificate direction); `OPEN` = unresolved; `AUDIT` = reconciliation. **No actual 4D SU(2) Wilson theorem is claimed below; the actual-Wilson targets and the Clay problem remain `OPEN`.**

**Reproducible code/logs (pure Python 3 stdlib):**
- `audit_exact.py` → `audit_exact.log` (**77 PASS / 0 FAIL**): exact `Fraction` formal-series/cumulant/character/Borel/Hessian checks.
- `audit_highprec.py` → `audit_highprec.log` (**79 PASS / 0 FAIL**): independent positive-series `Decimal` Bessels, broad `s`-scan minima, `N_tail`, `β_fail(N)`, directed-rounding interval certificates.
- `check_betafail.py` → `check_betafail.log`: tight `β_fail(20)` precision comparison.
- `probe_npos.py`: independent full-`θ` grid probes (no negatives at `N_pos` up to `θ = π−1`).
- `rerun_W37-093_verify_reduce.log`, `rerun_W37-093_kp_borel.log`: read-only reruns of report's exact spin-network reducer and KP/Borel script (`PYTHONDONTWRITEBYTECODE=1`).

---

## 0. Verdict at a glance

1. **report (Opening 8 high-precision `N_pos` block) independently replicated; no false values found.** All 38 sampled positivity/negativity signs (table rows, contested values, `N_pos−1` witnesses, non-monotone pairs) match independent positive-series `Decimal` Bessels with a broad `s=(N+1)(π−θ)` scan (`audit_highprec.log`). The second-order constants (`α_*`, `A`, `γ`, `s_0`, `κ`, `ρ`, `C_even`, `C_odd`, `b`, `c_even`, `c_odd`) reproduce to >35 digits; `β_fail(N)` table reproduces to my bisection resolution `≤4.1e-8`; `N_tail` table reproduces exactly at 10 sampled `β`; the `β=2.25` `N_tail−N_pos=3` counterexample is confirmed (`PROVED` finite signs + `NUMERICAL` minimum).
2. **report's `q_110(50)>0` was a grid-bracket miss, not a precision effect; corrected threshold is `N_pos(50)=112` (`COUNTEREXAMPLE` to report line §0 item 5 / its `positivity_audit.py`).** Independent directed-rounding interval evaluation proves `q_110(x=−0.9992; β=50) < 0` (enclosure `[−1.4988e−41, −1.4988e−41]`), with true minimum `−1.498989e−41` at `x=−0.9991961508`. At the two bracketing `ngrid=1000` grid points `x=−1` and `x=−0.998`, `q_110` is **positive** (`+1.652e−40`, `+3.329e−41`), so the single golden-section bracket `[x_{i0−1}, x_{i0+1}]` (`[−0.998,−0.996]` when `i0=1`) never sees the narrow negative dip. report's printed `β_pos(N)` values also overstate their precision: its 28-step bisection has half-width `2.08e−8`; at `N=20`, true `β_fail = 9.804773255618` (our 42-step check), report `9.8047732557` (diff `−8.2e−11`), report `9.8047732472` (diff `+8.42e−9`). report's `β_fail` value is accurate to `~8e−11` (inner golden search, not the `1e−12` bisection stop).
3. **report / report exact `m_4/t^16` and cumulant arithmetic verified exactly (`PROVED` arithmetic).** `[t^16] m_4 = c_4 = 1/41472000`; `μ_1…μ_4 = 1/8, −19/3456, 31/82944, −43339/1492992000`; alternating nonzero `μ_n` for `n=2..30`; `N=3` closure prediction `347/11943936`, mismatch `43339/1492992000`, ratio `43375/36`; `6r_1^{10} = 3β^{10}/524288` (report's factor-1024 flag retracted; report correct); `(2/3)^{b^2−1}` ratios and monotonicity verified for `b=2..8`. report's planar amplitude lemma `J_j(b)=d_j^{1−b^2}` removes report's `A_4` conditionality; my audit confirms all resulting exact arithmetic (`PROVED-CONDITIONAL` only if one does not accept the geometric amplitude proof; report labels it `PROVED`).
4. **report / report / report `β^16` and Borel coefficients verified independently (`PROVED` exact).** Exact `β`-series through `β^16`: `1/128, −1/768, 1/1536, 509/1105920, −165277/849346560, 1515833/11890851840, −3427667/11415217766400`. Decomposition verified: all-half `−4103867/11415217766400` + mixed A `5/169869312` + mixed B `1/33554432` = full. Area sums/distributions through 16 verified in exact arithmetic; rerun of report's exact reducer passes all 433 orbit reps + case A `1/648` / case B `1/2048`. Borel `t=2` leading-log numerators: `16, 512, 13440, 14784, 637952, 7683584` (all-half areas 4..16) + `11520` (A) + `10752` (B); cumulative area≤14 + mixed = `688976/π`, full cost≤16 = `8372560/π`, with `C_log = −E_lim` and product-rule finite value `+1` checked numerically/exactly via `E_k(R)→+2/π`, `E_k(Q)→0`, `E_k(R^4)→+8/π` (`NUMERICAL` convergence + `PROVED` coefficient identity).
5. **report (Opening 36) finite claims verified; one baseline certificate direction bug found in report (`COUNTEREXAMPLE` to its outward-bound formula, numerically tiny).** report: exact characteristic polynomial of the `C_3` 6×6 quadratic-form matrix is `x^2(x+1)^2(x+1/4)(x+3/4)` (eigenvalues `{0,0,−1/4,−3/4,−1,−1}`, transverse nondegenerate; `s=2` orbit ⇒ pole at `t=9/2`); `k_pass = 7, 19, 61, 27` for the four quoted thresholds; `m=6` margins `E_60=1.0553>1`, `E_61=0.9910<1`; `C_m` equal-action minima and `c_*=3π²/11` crossing at `m=7` reproduced; `C(S_ν)=−1/(Γ(ν+1/2)Γ(1/2−ν))=(-1)^{ν+1}/π` and `C(R_j)=((−1)^{2j}−1)/π` verified; corrected `G_{\le10}` numbers `G(1)=706`, `G'(1)=6984`, `C_num=−13968` verified, and `research/BOREL_SADDLES.md` lines 213/215 still print stale `−5008/π`. **report bug:** `root_modulus_bounds`/`beta_modulus_bounds` use `±2 max(|Re z0|,|Im z0|) r ± r²` instead of the true `(|z0|±r)²`; for a complex center with `|Re|≈|Im|` the claimed lower bound exceeds the true lower bound and the claimed upper bound falls below the true upper bound (synthetic `z0=1+i, r=1e−12`: errors `8.28e−13` in `|x|²`). For report's actual near-imaginary-axis roots the error is only `~4-7e−15` in `|x|²`, so its quoted 9-decimal radii are numerically unchanged, but the bounds are not outward as claimed; repair is `(|z0|−r)², (|z0|+r)²` with directed sqrt.
6. **Actual 4D SU(2) Wilson status:** unchanged, **`OPEN`**. All results audited here are finite-instance high-precision/series/Borel statements; none is an actual-Wilson `(H2)`, `(B_tun)`, or mass-gap theorem.

---

## 1. High-precision `N_pos` / `β_fail` audit (report vs report / report)

### 1.1 Independent method
`audit_highprec.py` uses positive-series `I_n(β)=Σ_k (β/2)^{n+2k}/(k!(n+k)!)` at `prec = 1.25β+120` digits (independent of report's Miller recurrence), `x=−cos(s/(N+1))` evaluated by a Decimal cosine series, Chebyshev recurrence for `q_N`, and a grid scan over `s∈[0,12]` (plus s=0) with a golden refinement around the best grid point. (Given `r_n≈exp(−β(1−g(α)))` with `α=N/β`, `s` spans the oscillatory near-`θ=π` region; `probe_npos.py` additionally scanned full `θ∈[0,π]` on 64 points and `s∈[0,60]` step 0.25 for `(β,N)=(100,224),(50,112),(40,88),(20,44)`: no negative points, minima at `s≈4.25-4.5`.)

### 1.2 Contested strict positivity signs (all confirmed)
`PROVED` negative sign at a point (or directed interval, §1.4); `NUMERICAL` positive minimum from the scan.

| β | N | independent min `q_N` | argmin `s` | expected / note |
|---:|---:|---:|---:|---|
| 20 | 44 | `+4.02146e−16` | 4.2539 | `N_pos` |
| 40 | 88 | `+4.29267e−35` | 4.4304 | `N_pos` |
| 50 | 112 | `+1.57540e−41` | 4.2769 | `N_pos=112` (refutes report `110`) |
| 60 | 134 | `+3.90406e−50` | 4.378 | `N_pos` |
| 80 | 178 | `+1.45405e−67` | 4.452 | `N_pos` (new in report) |
| 100 | 224 | `+1.64310e−84` | 4.3645 | `N_pos` |
| 1, 1.5, 2, 3, 5, 10, 15, 30 | 1,2,2,4,10,22,32,66 | positive | - | all `N_pos` rows confirmed |
| 20 | 36 | `−1.3588e−11` | 4.400 | contour/tolerance stale value negative |
| 20 | 35 | `−2.3764e−10` | 0 | |
| 40 | 89 | `−1.9358e−34` | 0 | non-monotonicity `q_88>0, q_89<0, q_90>0` confirmed |
| 40 | 90 | `+5.7581e−33` | 4.062 | |
| 50 | 56 | `−1.7259e−11` | 4.438 | report “q_56 positive at β=50” refuted |
| 50 | 110 | `−1.49899e−41` | 4.45097 | refutes report `+7.4e−42` |
| 100 | 78 | `−4.4668e−11` | 4.456 | report q_78 negative confirmed |
| 100 | 222 | `−1.1057e−84` | 4.471 | |
| all `N_pos−1` (2..100 rows) | odd | negative at `s=0` | 0 | `q_N(π)<0` |

### 1.3 report `q_110(50)` bug - root cause and certified witness
- Independent refined minimum: `q_110(β=50)` minimum `−1.498989e−41` at `s=4.45097`, i.e. `x=−cos(s/111)=−0.9991961508` (`NUMERICAL` location).
- Values at report's `ngrid=1000` grid (`x_i=−1+0.002 i`): `q_110(x=−1)=+1.6516e−40`, `q_110(x=−0.998)=+3.3294e−41`, `q_110(x=−0.9992)=−1.4988e−41` (all high-precision Decimal/interval). The true minimum sits between grid points `i=0` and `i=1`; both endpoint values are positive, the more negative-looking grid point is `x=−0.998` (`i0=1`), and `min_on_x`'s single golden bracket `[x_{i0−1},x_{i0+1}]=[−0.998,−0.996]` excludes the dip. Hence `positivity_audit.py` reported `min=+7.4e−42` and `strict_N(50)=110`; the correct strict threshold is `112`. (report's `strict_N(5,10,20)=10,22,44` are confirmed.)
- **Directed-rounding interval certificates (`PROVED`, pure Decimal, integer `β` ⇒ `h=β/2` exact; outward-rounded series tail with geometric bound):**
  - `β=20,N=36,x=−0.9929`: `q_N ∈ [−1.3587e−11,−1.3587e−11] < 0`
  - `β=20,N=43,x=−1`: `q_N ∈ [−2.2588e−15,−2.2588e−15] < 0`
  - `β=40,N=89,x=−1`: `q_N ∈ [−1.9358e−34,−1.9358e−34] < 0`
  - `β=50,N=56,x=−0.997`: `q_N ∈ [−1.7255e−11,−1.7255e−11] < 0`
  - `β=50,N=110,x=−0.9992`: `q_N ∈ [−1.4988e−41,−1.4988e−41] < 0`
  - `β=50,N=111,x=−1`: `q_N ∈ [−1.5408e−41,−1.5408e−41] < 0`
  - `β=100,N=78,x=−0.9984`: `q_N ∈ [−4.4664e−11,−4.4664e−11] < 0`
  - `β=100,N=222,x=−0.9998`: `q_N ∈ [−2.9356e−79,−2.9356e−79] < 0`
  - `β=100,N=223,x=−1`: `q_N ∈ [−1.1019e−84,−1.1019e−84] < 0`
  These reproduce report's `interval_cert.py` certificates; note its `bessel_interval` uses integer `β` (exact `h`, so directed roundings are sound; for non-integer `β` its `h=b/2` would need directed rounding too - a repair note for reuse).
- **Certification status of positivity at `N_pos`:** `N_pos=N_tail` at `β=0.5,10,50,100` (from report's table and our `N_tail` values `22,112,224` for `10,50,100`), where `δ_N<1` gives an analytic proof `q_N>0` once `δ_N` is rigorously bounded; at `β=15,20,30,40,60,80`, `N_pos<N_tail` and positivity of `q_{N_pos}` rests on high-precision scan (`NUMERICAL`), not on an interval global-min certificate. No counterexample to any row was found.

### 1.4 Second-order constants and `β_fail(N)`
- Independent high-precision constants (80-digit Decimal) agree with report: `α_*=2.2334230637464415951699481613006358…`, `γ=0.3239591145148013748010306290569852…`, `C_even=−2.509641847296550661662675046930917…`, `C_odd=−1.520412037508686379359647432511392…`, `b=−0.145050492122785809…`, `c_even=1.240228290686510256…`, `c_odd=0.797307365472956266…`. Identities `C_odd−C_even=log(1/κ)/A`, `c_even−c_odd=log(1/κ)/(Aα)`, `c_even=(γ ln α−C_even)/α` verified to `<1e−60` (`PROVED` algebra in exact arithmetic).
- Independent `β_fail(N)` recomputation (Decimal positive series, broad `s`-scan, 22 bisection steps; bracket resolution `~1e−8`) reproduces report's table within `≤4.1e−8` for `N=16,20,24,32,48,64` (even) and `31,63` (odd). Tight 42-step check at `N=20`: `β_fail(20)=9.804773255618027`; report value `9.8047732557` (diff `−8.2e−11`); report value `9.8047732472` (diff `+8.42e−9`); report's 28-step bisection half-width upper bound is `2.08e−8`, explaining its stale last digits.
- Doc nit: `[internal archive]` line 17 still prints `predicted log(1/kappa)/alpha = 0.683606` (missing `/A`); the current `audit.py` line 189 prints `/(A*alpha)`, which gives the correct `0.44292…` matching `c_even−c_odd`. Stale log only.

### 1.5 `N_tail` and the `β=2.25` offset-3 counterexample
- Independent `N_tail` (smallest `N` with `δ_N=e^βΣ_{n>N}(n+1)²r_n<1`, positive-series ratios, tail through `L=N+140`): `β=1→2`, `5→11`, `10→22`, `15→34`, `20→45`, `40→90`, `50→112`, `60→135`, `80→179`, `100→224` - all match report / report's table.
- `β=2.25`: independent minima `q_1=−8.878e−1` (s=0), `q_2=+5.585e−2` (s=3.181), `q_3=−1.219e−1` (s=0), `q_4=+8.125e−2` (s=2.734), `q_5=+4.824e−2` (s=0), and `N_tail=5`. Hence `N_pos=2`, `N_tail−N_pos=3` (`PROVED` finite signs + `NUMERICAL` minima): report's empirical claim `N_tail=N_pos+{0,1,2}` is false as a general law; report's counterexample confirmed.

---

## 2. Exact `t^16` / `β^16` series audit (report, report, report/091/093)

### 2.1 `m_4/t^16`, cumulants, closure kills (`PROVED` exact)
- `c_n=1/((n!)^4(n+1)^3)`: `c_1=1/8`, `c_2=1/432`, `c_3=1/82944`, **`c_4=[t^16]m_4=1/41472000`**. Verified by independent exact `Fraction` FPS Bessel ratios (`r_n=I_{n+1}/I_1`, leading coefficients) and by report's planar amplitude lemma `J_j(b)=d_j^{1−b^2}` (`b=2`: `d_j^{−3}`), which proves `A_4=1/125` unconditionally (report labelled `n=4` conditional; report supplies the proof).
- `C(z)=Σ c_n z^n = _0F_3(;2,2,2;z)`, `μ_n=[z^n] log C(z)`: `μ_1=1/8`, `μ_2=−19/3456`, `μ_3=31/82944`, `μ_4=−43339/1492992000`; all `μ_n` nonzero with alternating sign `(−1)^{n+1}` for `n=2..30` (exact `Fraction` recurrence). `N=1` prediction `1/128` vs `1/432` (ratio `27/8`); `N=2` prediction `−5/13824` vs `1/82944` (ratio `−30`); `N=3` prediction `347/11943936` vs `1/41472000` (ratio `43375/36`, mismatch `43339/1492992000`). General-`n` nonvanishing remains `OPEN`.
- Pair covariance: `r_1=β/4−β^3/96+…`, `t=2r_1=β/2+O(β^3)`; `6r_1^{10}=3β^{10}/524288+O(β^{12})`; two-plaquette `E` and `(1/2)a_1²` agree at `β^8` and differ by `3/524288` at `β^10`. report's factor-1024 flag used `r_1~β/2`; **retracted** (report correct).
- All-`b`: `b=2..8` exact/Wilson ratios `(2/3)^{b²−1}` and per-log-scale cost `(b²−1)/ln b` strictly increasing; `b=2` optimal (`PROVED` leading-germ algebra + monotonicity; report notes the all-`b≥3` minimal-support lemma has an honest gap, while `b=2` is proved).

### 2.2 `E_c1(β)` through `β^16` (`PROVED` exact, independently recomposed)
Independent construction of `t_j(β)=(2j+1)I_{2j+1}/I_1` as exact `Fraction` series through `β^16`, plus the area distributions below, gives:

| power | coefficient |
|---:|---|
| `β^4` | `1/128` |
| `β^6` | `−1/768` |
| `β^8` | `1/1536` |
| `β^10` | `509/1105920` |
| `β^12` | `−165277/849346560` |
| `β^14` | `1515833/11890851840` |
| `β^16` | `−3427667/11415217766400` |

- Area totals from distributions (counts, sums): `4: 1×1/8=1/8`; `8: 16×1/128=1/8`; `10: 16×1/512+80×1/128=21/32`; `12: 308×1/2048=77/512`; `14: 800×1/8192+2600×1/2048+24×1/1024=89/64`; `16: 7160×1/32768+3136×1/8192+6272×1/2048=15007/4096`; counts `1,16,96,308,3424,16568`.
- `β^16` decomposition: all-half `−4103867/11415217766400`; mixed A `10/81` × `[β^16](t_1^4 t_2^6) = 5/169869312`; mixed B `3/256` × `[β^16](t_1^{13} t_3) = 1/33554432`; sum `= −3427667/11415217766400`. Confirms report corrected value, closes report's OPEN, refutes report's old value. (report supplies independent exact DSU evaluation of all 16,568 supports and all mixed orbits; report supplies C matching; report supplies character reduction; our rerun of report's `verify_reduce.py` passes 433/433 orbits and case A `1/648` / case B `1/2048`.)
- KP roots (`NUMERICAL`, float, not certified): report/090 values reproduced (`1.210644709` exact-Bessel cost≤16 full; cost≤14 corrected `1.217070194`; Taylor order-16 `1.206712010`; all-half cost≤16 `1.210651917`; old BL series `1.210242022`).

### 2.3 Borel `t=2` leading-log coefficients (exact)
`C(S_ν)=−1/(Γ(ν+1/2)Γ(1/2−ν))=(−1)^{ν+1}/π`; `C(R_j)=C(S_{2j+1})−C(S_1)=((−1)^{2j}−1)/π` (`−2/π` half-integer, `0` integer). `E_k(f)=k2^k[z^k]f/k!→−C_{\log}(f)`; exact `Fraction` series to `K=100` show `E_k(R)→+2/π`, `E_k(Q)→0`, `E_k(R^4)` rising to `+8/π` (so `C_log(R^4)=−8/π`, product-rule finite value `+1`). With `2N_{\rm odd}·amp·∏d_f`, the terms are `16, 512, 13440, 14784, 637952` (areas 4..14), `11520` (A), `10752` (B), `7683584` (area-16 all-half); sums `688976/π` (≤14+mixed16), **`8372560/π` (full cost≤16)**, every finite term nearest singularity `t=2<c_*=2.691710`. This matches report `−8372560/π` and report `−(688976)/π` / `−(8372560)/π` exactly; rerun of `verify_kp_and_borel.py` passes (exit 0).

---

## 3. Borel singularity / Opening 36 audit (report, report, stale constants)

- **report finite checks (`PROVED` finite algebra / `NUMERICAL` arithmetic):** exact characteristic polynomial of the `C_3` 6×6 quadratic-form matrix over `Q(√3)` is `x^6+3x^5+(51/16)x^4+(11/8)x^3+(3/16)x^2 = x^2(x+1)^2(x+1/4)(x+3/4)` → eigenvalues `{0,0,−1/4,−3/4,−1,−1}` (2 orbit zero modes, 4 nondegenerate negative transverse modes, `s=2` ⇒ simple pole at `t=9/2`). `k_pass` values with `c_*=3π²/11`, `s=log2/c_*`, `n0=2,K=1/4,c=1`: `t=4,p=0→7`; `m=5 (p=1)→19` (`p=0→11`); `m=6 (p=1)→61` (`p=0→27`; `E_60=1.0553>1`, `E_61=0.9910<1`); `6π²/11→4`, `12π²/11→2`, `12→1`, `2π²→1`, `t=2` fails all `k`. Equal-action values `C_2..C_9`: `4, 4.5, 4, 3.454915028, 3, 2.635571387, 2.343145751, 2.105600012` (nearest positive values `m=2..6` exceed `c_*`, `m≥7` below; `C_3`'s `t=4` isolated point is separate from equal-action `4.5`, per report). Gamma product recurrence `P(ν+1)=−P(ν)`, `P(1)=−π` verified. `C_4` family `U=(M,M,−M^{-1},−M^{-1})` has product `I` and action `4` exactly (checked on deterministic `S^3` samples). Stale `G_{\le10}`: corrected `706, 6984, 13968` vs stale `258, 2504, 5008`; `research/BOREL_SADDLES.md` lines 213 and 215 still display `C=−5008/π` (stale; update to `−13968/π`, with area-14 cumulative `−666704/π` and mixed cost-16 `−688976/π`; report already logs this).
- **report root-modulus bound defect (`COUNTEREXAMPLE` to outward direction; numerically minor):** in `cert_series_singularity.py`, `root_modulus_bounds(center,r)` computes
  `lo = x0 − 2 max(|Re z0|,|Im z0|) r − r²`, `hi = x0 + 2 max(...) r + r²` (`x0=|z0|²`).
  True enclosure of `|x|²` for `|x−z0|≤r` is `[(|z0|−r)², (|z0|+r)²] = [x0−2r|z0|+r², x0+2r|z0|+r²]`. For complex centers with `max(|Re|,|Im|)<|z0|`, the claimed `lo` is **larger** than the true lower bound and the claimed `hi` is **smaller** than the true upper bound. Synthetic exact check `z0=1+i, r=1e−12`: claimed `lo` exceeds true `lo` by `8.28e−13`, claimed `hi` is below true `hi` by `8.28e−13`. For report's actual roots (near imaginary axis, e.g. `0.113763+2.574563i`), the error is `+4.4e−15` / `−7.1e−15` in `|x|²`, far below the quoted 9-decimal precision and harmless to the reported `R=1.62±0.04` claim, but the reported intervals are not strictly outward-rounded. **Repair:** use `x0 ± 2 r sqrt(x0) + r²` with directed rounding (or Cauchy-Schwarz bound) and outward-directed sqrt. The `rouche_cert` inequalities themselves are valid sufficient conditions (comparing `p` with `b1 w` using `|b0|+Σ_{j≥2}|b_j|r^j < max(|Re b1|,|Im b1|) r ≤ |b1|r`); logs confirm actual radius `10−12` for the printed roots.

---

## 4. Stale thresholds / errata ledger (all independently checked)

| item | stale value | audited correct value | label |
|---|---|---|---|
| report strict `N_pos(50)` | `110` (`q_110` min `+7.4e−42`) | `112`; `q_110` min `−1.49899e−41` at `x=−0.999196`; `q_111(π)=−1.54e−41` | `COUNTEREXAMPLE` |
| report `β_pos(20)` printed 10 digits | `9.8047732472` | `9.804773255618` (28-step half-width `2.08e−8`) | `AUDIT` |
| report empirical `N_tail−N_pos∈{0,1,2}` | general law | false at `β=2.25`: offset `3` (`q_1<0,q_2>0,q_3<0,q_4>0,N_tail=5`) | `COUNTEREXAMPLE` |
| report `q_56(β=50)` positive | positive | `min=−1.7259e−11` | `COUNTEREXAMPLE` |
| report §4.6 pair factor-1024 | `3β^{10}/512` | `3β^{10}/524288`; flag retracted | `AUDIT` |
| `research/BOREL_SADDLES.md` L213/215 | `C=−5008/π` | `−13968/π` (area≤10), `−666704/π` (≤14), `−688976/π` (+mixed16) | `AUDIT` stale |
| report complex bound formula | `±2 max r` | `±2r|z0|` (true `(|z0|±r)²`); errors `~1e−14` actual, `8.3e−13` synthetic | `COUNTEREXAMPLE` (direction) |
| report `constants_contested.log` line 17 | pred `0.683606` | correct `log(1/κ)/(Aα)=0.44292…` (`audit.py` source already fixed) | `AUDIT` stale log |
| report / report old series, β^16, area counts | old fractions | report/082/090/091/093 corrected values (see §2) | `AUDIT`/`COUNTEREXAMPLE` inherited |

---

## 5. External credit and scope

- External context is taken from report's verified survey; **no external theorem or file is used as an input to the finite computations above.** Credits required when public text mentions external context: Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) (<https://shoal.club/shoal/yang-mills-mass-gap>); OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment` (cite only; unlicensed, do not copy files); Clay / KITP statements; rStation (AI-generated, unrefereed, cite URLs only); Yi Yu Zenodo 25530047 (no licence, cite only). No third-party code was copied; all code in this slot is pure Python 3 stdlib written here.
- Every `PROVED` label in this report refers to finite exact arithmetic/formulas or exact generated-series checks in the named scripts; `NUMERICAL` labels refer to Decimal/float scans and roots; none is a 4D SU(2) Wilson proof.

## 6. OPEN / blockers

- Actual 4D SU(2) Wilson targets (`E`, `(B_tun)`, `(H2)_diag`, `(B0)`, mass gap) remain `OPEN`; nothing here changes them.
- `N_pos` positivity for rows with `N_pos<N_tail` (`β=15,20,30,40,60,80`) remains `NUMERICAL` scan evidence, not an interval-certified global minimum; a rigorous Chebyshev/interval global positivity certificate at those `N` is `OPEN` (straightforward but not done here).
- report / report / report / report may update later in report; if their values change, re-run `audit_exact.py`, `audit_highprec.py`, and `rerun_W37-093_*.log` comparisons. Current outputs already include report's full red-team report and report full computation report.
- All-`n` nonvanishing of `μ_n` (`_0F_3(;2,2,2;z)` log coefficients) remains `OPEN` (exact `n≤30` verified); planar minimal-support lemma for `b≥3` remains `PROOF SKETCH WITH GAPS` (report); no 4D Wilson claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
