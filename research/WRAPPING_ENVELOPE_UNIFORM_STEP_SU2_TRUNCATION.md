# earlier report (E3) - Sharp wrapping envelope, dyadic uniform-step control, depth-dependent KP budgets, and SU(2) class-function truncation/tail exact checks

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED`** (exact algebra + rational certificates): sharp pointwise wrapping envelope `|16ε_n − ε_{2n}| ≤ 16(1+u) C n^4 e^{−ca n}` with `u=e^{−ca n}`, sharp for every `u∈(0,1)`; `17C` is a valid uniform bound iff `u≤1/16`; `32C` is the sharp uniform sup as `u↑1`; in the monotone tail `n>4/(ca)` one automatically has `u<e^{−4}<1/16`, so `17C` is valid and exact `16(1+u)C<17C` is strictly tighter. Canonical `C=c=a=1`: exact/17 threshold `n=19`, 32-threshold `n=20` against `2/137`. Tail-threshold table shows exact envelope saves up to 4 RG steps over the lazy `32C` (e.g. `ca=1/4`: `n_ex=102`, `n_17=103`, `n_32=106`). Early-n counterexample: at `C=1/500, ca=1, n=1`, the `17C` test passes numerically (`0.012508<2/137`) while the true sharp bound fails (`0.016103>2/137`), so `17C` must not be used outside `u≤1/16`.
  2. **`PROVED`** (exact algebra + rational certificates): dyadic multi-step wrapping telescope. For `n_r=2^r n_0`, `T_r=C n_r^4 e^{−ca n_r}`, ratios obey `T_{r+1}/T_r = 16 e^{−ca 2^r n_0} ≤ q := 16e^{−ca n_0}`. If `q<1` (equivalently `ca n_0>ln 16`), then `Σ_{r=0}^{R−1} T_r ≤ T_0/(1−q)` for every depth `R`; at canonical `n_0=19`, `q≈8.964e−8` and the uniform-in-`R` 17-budget is `0.01241276<2/137`. The exact amplification `G(u)=Σ_{r≥0}16^r u^{2^r−1}` is finite for every `u∈(0,1)` but unbounded as `u↑1`, and at `u=1/16` equals `2.062515…`; there is no `u`-uniform first-term constant. At `ca=1`, a `(CB1)`-type summed error with total coefficient 1 meets budget `1/4097` uniformly in depth from `n_0=21`.
  3. **`PROVED`** finite algebra + **`COUNTEREXAMPLE`** (model-class bookkeeping, abstract activity product rule): composite KP budget `θ_tot=θ_0+θ_W+θ_0θ_W` (independently confirming the `u=v=9/200` witness: `9e/100<1/4<(3681/40000)e`). For `R` equal worst-case single-site weights at fixed `a`, the sharp depth-`R` per-step budget is `θ_R=(1+a/4)^{1/R}−1` (exact table `R=1,2,3,4,10,100,1000`; e.g. `θ_2=(√5−2)/2≈0.118034`), so raw multiplicative composition gives **no positive per-step budget uniform in depth** (`θ_R→0`, `θ_R~ln(1+a/4)/R`). The naive additive budget `a/(4R)` fails already at `R=2` (`(9/8)^2−1=17/64>1/4`).
  4. **`PROVED`** finite/exact: SU(2) class-function truncation/tail and weight-admissibility checks. For conjugation-invariant class functions on SU(2) with characters `χ_j` orthonormal in `L²`, the weighted norm `Σ_{j>0} w_j|a_j|` has sharp `L²→ℓ¹` constant `C_w=(Σ_{j>0}w_j²)^{1/2}`. For `w_j=1/d_j` (`d_j=2j+1`) the exact constant is `C_w=π/√24=0.64127497<1`, independently confirming and sharpening the `w_d=c/d` example of the sibling C10-L1 claim (constant 1 was loose). Partial spin-cutoff constants `C_M²=H_M^{(2)}/4↑π²/24` are tabulated (`M=1,2,3,5,10,100`). Power weights `w_j=c d_j^{−α}` are admissible iff `α>1/2` (at `α=1/2`, `Σ1/(2k)` diverges with exact dyadic lower bounds). For `φ=sign(cos θ)`, exact coefficients `|a_{2k}|=(2/π)(1/(2k−1)+1/(2k+1))` give certified diverging unweighted partial `ℓ¹` sums `S_10∈[2.10984,2.10990]`, `S_100∈[3.54830,3.54840]`, `S_1000∈[5.01132,5.01146]`, `S_10000∈[6.47691,6.47708]`; the `1/d`-weighted norm is finite (`∈[0.63345,0.63984]<1`); the truncated `L²` tail is `≤4/(π²K)` (`0.04053` at `K=10`, `0.004053` at `K=100`). Finite-group normalized weights `w_ρ=(m−1)^{−1/2}` verify constant 1 exactly for `Q_8,S_3,A_4`.
- **Scope:** exact arithmetic, finite algebra, finite-group/class-function truncation checks only. Sharpness profiles are abstract profiles inside the wrapping-bound class, not torus free-energy errors of an actual partition function; the KP composition lemma is algebra of the activity product rule, not an actual-Wilson RG no-go; SU(2) computations are for class functions with spin cutoffs, not 4D lattice spin-network `(CF)_SN`. **No actual 4D SU(2) Wilson theorem is claimed; `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap and Clay remain `OPEN`.**
- **Constants:** `16(1+u)`; `17` iff `u=e^{−ca n_0}≤1/16`; `32` sharp as `u↑1`; `e^{−4}=0.0183156<1/16`; `2/137=0.014598540146`; canonical `n_ex=n_17=19`, `n_32=20`; tail table `(C,ca)→(n_ex,n_17,n_32)` = `(1,1)→(19,19,20)`, `(1,1/2)→(45,45,47)`, `(1,1/4)→(102,103,106)`, `(1,2)→(8,8,9)`, `(1,3)→(5,5,5)`, `(10,1)→(22,22,23)`, `(1/10,1)→(16,16,17)`, `(100,1)→(25,25,26)`; `ln16=2.7725887…`; `q(19)<1e−7`; `1/4097`; `θ_2=(√5−2)/2=0.11803398875`; `θ_10≈0.0225651`, `θ_100≈0.0022339`, `θ_1000≈0.0002231`; `π²/24=0.41123` (`C_w=0.64127497`); `π⁴/1440=0.0676452`; `1/8192,1/8194,1/16781312,1/33562624`.
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (`SUMMARY: PASS=96 FAIL=0`; deterministic, pure stdlib, no file reads), `the working archive report/REPORT.md`.
- **One-line public summary:** Exact sharp-envelope and dyadic-telescope proofs settle the wrapping `17` vs `32` question, give depth-uniform step control, expose the shrinking per-step KP budget under raw composition, and certify SU(2) class-function weight/truncation constants.
- **Opening exploited (seed → result → ledger):** earlier report §2 wrapping lemma + earlier report §F thresholds → sharp `16(1+u)` envelope, exact `17/32` thresholds, monotone-tail corollary, dyadic telescope and `(CB1)` depth-uniform minimum `n_0=21`; earlier report §3 composite budget → sharp `R`-fold budget `θ_R→0`; earlier report weighted contraction → exact `SU(2)` class-function constant `π/√24`, admissibility threshold and tail tables; earlier report/earlier report constants re-audited. **Ledger status change:** C10-L3 advances from `OPEN` seed statement to certified sharp constants, uniform step lemma and budget obstruction; C10-L7 advances with exact finite-group/SU(2) truncation-tail checks and a concrete class-vs-matrix scope guard. Actual-Wilson components of C10-L3/L7 remain `OPEN`.
- **Ledger item moved:** **C10-L3** (primary: cumulant/norm specification, wrapping sharp constants 17 vs 32, uniform step control) and **C10-L7** (secondary: truncation/tail integration and finite-group/SU(2) exact checks).

---

## 1. Result card (opening exploited → result)

| # | Result | Label | Evidence |
|---|---|---|---|
| 1 | Sharp pointwise envelope `|16ε_n−ε_{2n}|≤16(1+u)C n^4u`, equality profile; `17` iff `u≤1/16`; `32` sharp sup; monotone-tail `17` validity | `PROVED` | checks A1-A4, A6; §2.1 |
| 2 | Exact canonical thresholds `n_ex=n_17=19`, `n_32=20`; parameter table; early-n `17` counterexample | `PROVED` / `COUNTEREXAMPLE` (abstract profile) | checks A5, A7, A8; §2.2-2.3 |
| 3 | Dyadic telescope `Σ_{r<R}T_r≤T_0/(1−16e^{−x})` for `x>ln16`; exact `G(u)`; `n_0=19` uniform-in-`R` 17-budget; `n_0=21` uniform `(CB1)` budget | `PROVED` | checks B1-B4; §3 |
| 4 | Composite KP budget `θ_0+θ_W+θ_0θ_W`; depth-`R` sharp budget `θ_R=(1+a/4)^{1/R}−1→0`; no depth-uniform positive fixed budget under raw composition | `PROVED` algebra / `COUNTEREXAMPLE` (naive budget) | checks C1-C4; §4 |
| 5 | SU(2) class-function weighted norm constant `π/√24<1` for `w=1/d`; partial cutoff constants; admissibility `α>1/2`; `φ` tail and weighted norm; finite-group constants | `PROVED` finite/exact | checks D1-D6; §5 |
| 6 | Inherited constants / sibling claim audit and toy-to-Wilson scope guards | audit | checks E1-E2; §6 |

---

## 2. Wrapping lemma: exact sharp envelope, `17` vs `32`, and critical thresholds

### 2.1 Exact theorem (`PROVED`)

Let `C,c,a>0`, `x:=ca n`, `u:=e^{−x}∈(0,1)`, and let `(ε_m)_{m≥1}` be any sequence satisfying the KP wrapping profile bound
```
|ε_m| ≤ C m^4 e^{−ca m} = C m^4 u^{m/n}      (all m≥1).
```
Then
```
|16 ε_n − ε_{2n}| ≤ 16 C n^4 e^{−ca n} + C (2n)^4 e^{−2ca n}
                  = 16 C n^4 u + 16 C n^4 u^2
                  = 16(1+u) C n^4 e^{−ca n}.                                  (W)
```
This is the exact evaluation of earlier report §2's `16(1+e^{−ca n_0})` envelope. It is **sharp at every `u∈(0,1)`**: take `n=1`, `C=1`, `γ=−ln u`, `ε_1=u`, `ε_2=−16u²`, `ε_m=0` for `m≥3`. Then `|ε_m|≤C m^4 e^{−γm}` for all `m` and `|16ε_1−ε_2|=16u(1+u)` exactly (checks A2: `u=1/16→17/16`, `u=1/15→256/225`, `u=1/2→12`, `u=31/32→30.515625`, `u=63/64→31.25390625`). Consequently:

- **`17` condition:** `16(1+u)≤17 ⇔ u≤1/16`. At `u=1/16` equality `16(1+1/16)=17` holds; at `u=1/15`, `16(1+1/15)=256/15>17`, and the equality profile violates the claimed `17C` bound. Thus `17C` is valid uniformly over a profile class with `u≤r` iff `r≤1/16`.
- **`32` sharpness:** for every finite `u<1`, `16(1+u)<32`; nevertheless `sup_{0<u<1}16(1+u)=32`, approached as `x=ca n↓0`. Any constant `<32` fails for `u` close enough to `1` (e.g. `16(1+1023/1024)>31.9`), by the equality profile. `32` is not attained at any positive `x`.
- **Monotone-tail corollary:** for `n>4/(ca)` one has `ca n>4`, hence `u<e^{−4}=0.0183156<1/16` (check A6). Therefore on the entire monotone tail of `n^4e^{−ca n}` (which is exactly where a consumer should place `n_0`), **`17C` is automatically valid and the exact envelope `16(1+u)C<17C` is strictly tighter**. The universal `32C` is only needed if one insists on admitting non-monotone/small `n_0≤4/(ca)` outside the feasible tail.

*Proof of sharpness and monotone statement:* the bound (W) is the triangle inequality term-by-term for `16ε_n−ε_{2n}`; the profile attains equality; `n^4e^{−x n}` has derivative `n^3e^{−xn}(4−xn)<0` for `n>4/x`, and `1+e^{−xn}` is also decreasing in `n`, so the product is strictly decreasing for `n>4/x`. ∎

### 2.2 Canonical thresholds at `C=c=a=1` (checks A5)

Using exact rational Taylor bounds for `e` (`exp_interval`), with target `δ=2/137=0.014598540146`:

| bound | value at `n=18` | value at `n=19` | value at `n=20` | threshold |
|---|---:|---:|---:|---:|
| exact `16 n^4 e^{−n}(1+e^{−n})` | `0.0255805 > δ` | `0.0116826 < δ` | - | **19** |
| `17 n^4 e^{−n}` | `0.0271793 > δ` | `0.0124128 < δ` | - | **19** |
| `32 n^4 e^{−n}` | - | `0.0233652 > δ` | `0.0105531 < δ` | **20** |

Because the functions are strictly decreasing for `n>4`, the single failure/success certificates bracket the full tail. This certifies and explains the earlier report §F values `n_crit(17)=19`, `n_crit(32)=20`: the lazy `32C` route costs one extra RG step at canonical constants. The sharp `16(1+u)` route and `17` agree at `n=19`.

### 2.3 Tail-threshold table and early-`n` hazard (checks A7-A8)

For general `C` and `x=ca`, define `n_ex,n_17,n_32` as the least `n≥⌊4/x⌋+1` with respectively `16(1+u)C n^4 u≤δ`, `17C n^4 u≤δ`, `32C n^4 u≤δ`; monotonicity on `n>4/x` makes each a permanent threshold. Exact rational certificates give:

| `C` | `x=ca` | `n_ex` | `n_17` | `n_32` | `u(n_ex)` | steps saved by exact vs 32 |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 19 | 19 | 20 | `5.603e−9` | 1 |
| 1 | 1/2 | 45 | 45 | 47 | `1.692e−10` | 2 |
| 1 | 1/4 | **102** | **103** | **106** | `8.423e−12` | **4** |
| 1 | 2 | 8 | 8 | 9 | `1.125e−7` | 1 |
| 1 | 3 | 5 | 5 | 5 | `3.059e−7` | 0 |
| 10 | 1 | 22 | 22 | 23 | `2.789e−10` | 1 |
| 1/10 | 1 | 16 | 16 | 17 | `1.125e−7` | 1 |
| 100 | 1 | 25 | 25 | 26 | `1.389e−11` | 1 |

Observations: (i) at every tail threshold the monotone-tail corollary holds (`u<1/16` indeed); (ii) at `x=1/4` the exact envelope even beats `17C` by one step (`102` vs `103`), because the exact factor approaches `16` from above only as `u→0`; (iii) a lazy `32C` can waste up to 4 dyadic steps.

**Early-`n` hazard (`COUNTEREXAMPLE`, abstract profile class; check A8).** Take `C=1/500`, `x=1`, `n=1` (`u=e^{−1}>1/16`). The `17C` test gives `17 C u = 0.0125079 < 2/137`, but the sharp exact bound is `16 C u(1+u)=0.0161029 > 2/137`, and the explicit profile `ε_1=C u`, `ε_2=−16 C u^2` attains `0.0161029`. Thus using the `17C` bound outside `u≤1/16` can falsely certify a profile that violates `2/137`; consumers must either enforce `u≤1/16` or (better) use the exact `16(1+u)` constant and stay in the monotone tail `n>4/(ca)`.

**Scope guard.** These are exact statements about the formal wrapping error class `|ε_m|≤C m^4e^{−ca m}`, not about a specific 4D Wilson torus partition function; the equality profiles need not be realized by any partition function. No actual-Wilson threshold is claimed.

---

## 3. Multi-step dyadic wrapping telescope (uniform step control; `PROVED`)

### 3.1 Lemma (dyadic wrapping telescope)

Let `n_r=2^r n_0`, `T_r:=C n_r^4 e^{−ca n_r}=C n_0^4 16^r u^{2^r}` with `u=e^{−ca n_0}=e^{−x}`, `x=ca n_0>0`. Then
```
T_{r+1}/T_r = 16 e^{−ca 2^r n_0} = 16 u^{2^r} ≤ 16u =: q.
```
Hence if `x>ln 16` (equivalently `q=16e^{−x}<1`), for every depth `R≥1`
```
Σ_{r=0}^{R−1} T_r ≤ T_0/(1−q) = C n_0^4 e^{−x}/(1−16e^{−x}).                        (T)
```
The bound is exact for the ratio majorant `T_r≤T_0 q^r`; it is uniform in `R`. Checks B1 verify `Σ_{r<R}16^r(1/32)^{2^r}≤2` for `R=2,3,5,6` and the tail majorant; the ratios fall from `q=1/2` to `7.49e−96` by `r=6`, so the bound is extremely conservative (actual infinite sum `≈0.047119144`).

More generally, for every `u∈(0,1)` the exact amplification is
```
G(u) := Σ_{r=0}^∞ 16^r u^{2^r−1} ∈ (1,∞),
```
since the `r`-th root/ratio test is superexponential; `G(u)` is the sharp first-term ratio for the full sequence. At `u=1/16` (`x=ln16`, `q=1`), terms `16^r(1/16)^{2^r−1}=16^{r+1−2^r}` give `G(1/16)=2.062515258…` (exact partial sum + tail majorant; check B3). As `u↑1`, `G(u)≥1+16u+256u^3→∞` (`u=1/2`: `≥41`; `u=9/10`: `≥202.024`; `u=99/100`: `≥265.237`), so there is **no `u`-uniform (hence no `n_0`-uniform) positive constant** for the multi-step sum. The geometric first-term bound (T) is valid exactly on `x>ln16`; for `x≤ln16` the true sum `G(u)` is still finite for each `u<1`, but the simple `1/(1−q)` majorant fails.

### 3.2 Canonical and `(CB1)`-type certificates (checks B2, B4)

- At `C=c=a=1`, `n_0=19`: `q=16e^{−19}<1e−7` (`q≈8.96447e−8`), `u=e^{−19}=5.60280e−9<1/16`, and
  `17 T_0/(1−q)=17·19^4·e^{−19}/(1−q)≈0.01241276 < 2/137=0.01459854`.
  Since also `16(1+u)≤17` at every scale `n_r`, the summed wrapping error of the exact `D_r=16ε_{n_r}−ε_{2n_r}` over **any depth `R`** is `<2/137`. Thus the canonical `n_0=19` gives depth-uniform step control at the exact budget.
- **(CB1)-type sum:** for a summed error `Σ_{r=0}^{R−1}(2^r n_0)^4 e^{−2^r n_0}` (per-step total coefficient 1, e.g. two error classes) with target `1/4097`, exact scan gives `n_0=20` failing and `n_0=21` succeeding via `n_0^4e^{−n_0}/(1−16e^{−n_0})<1/4097`; hence `n_0=21` is the least depth-uniform admissible tail threshold at `ca=1`.

**Scope guard.** Lemma (T) is an exact analytic bound on the formal error sequence `T_r`; it does not assert that an actual 4D RG tower's errors realize `T_r`, nor does it replace the actual-Wilson proof of KP wrapping. It supplies the exact depth-uniform control once per-scale bounds `|ε_{n_r}|≤C n_r^4e^{−ca n_r}` are given.

---

## 4. Cumulant/norm budget under composition and depth-uniform step control (`PROVED` algebra)

### 4.1 Composite budget

The product rule for local activities is `u^{tot}=u+v+uv`. The KP triangle bound gives `‖u^{tot}‖_{KP,a}≤‖u‖_{KP,a}+‖v‖_{KP,a}+‖u‖_{KP,a}‖v‖_{KP,a}` when the pointwise product obeys the KP exponential weight (single-site/same-support worst case attains equality). Checks C1 independently reproduce the earlier report §3 witness `u=v=9/200`: `‖u‖+‖v‖=9e/100≈0.244645<1/4`, while `u+v+uv=3681/40000` has norm `≈0.250150>1/4` (with certified rational brackets for `e`). So the linear budget `θ_0+θ_W≤a/4` is not preserved; the quadratic term `θ_0θ_W` is required, confirming earlier report.

### 4.2 Depth-`R` sharp per-step budget and no depth-uniform fixed budget

For `R` successive worst-case single-site factors, `∏_{i=1}^R(1+θ_i)−1≤a/4`; equal `θ_i=θ` saturates it at `(1+θ)^R=1+a/4`. Hence the sharp equal per-step budget is
```
θ_R(a) = (1+a/4)^{1/R} − 1,                ∏_{i=1}^R (1+θ_R) − 1 = a/4.
```
Exact integer-power brackets (checks C2, C4; `a=1`):

| `R` | 1 | 2 | 3 | 4 | 10 | 100 | 1000 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `θ_R` bracket | `[0.25, 0.2500001]` | `[0.1180339, 0.118034]` | `[0.0772173,0.0772174]` | `[0.0573712,0.0573713]` | `[0.0225651,0.0225652]` | `[0.0022339,0.002234]` | `[0.0002231,0.0002232]` |

At `R=2`, `θ_2=(√5−2)/2=0.11803398875…` (exact since `(1+θ_2)^2=5/4`; `22360²<5·10⁸<22361²`). The naive additive budget `θ=a/(4R)` fails already at `R=2`: `(1+1/8)^2−1=17/64=0.265625>1/4` (check C3). Since `θ_R→0` like `ln(1+a/4)/R`, **raw multiplicative activity composition at fixed exponent `a` and fixed KP ball radius `a/4` admits no positive per-step budget uniform in depth**: e.g. fixed `θ=1/1000` fails by `R=1000` because `(1+1/1000)^1000≥2.4995>5/4` (exact binomial lower bound; check C3).

**Scope guard.** This is an exact algebraic statement about repeated product-rule composition of KP activities at fixed exponent. It does not assert that an actual-Wilson RG construction must compose activities at fixed exponent or that Wilson RG fails; it says any multi-step tower using that raw rule must shrink `θ_r` with depth (or lose exponent), whereas additive free-energy comparison bookkeeping (as in `(CB1)`) avoids this multiplicative ball inflation.

---

## 5. SU(2) class-function truncation/tail and weight admissibility (`PROVED` finite/exact)

### 5.1 Finite-group sanity and SU(2) class-function Plancherel

For finite groups `Q_8` (dims `1,1,1,1,2`, `m=5`), `S_3` (`1,1,2`, `m=3`), `A_4` (`1,1,1,3`, `m=4`), `Σd_ρ²=|G|` and the normalized weights `w_ρ=(m−1)^{−1/2}` satisfy `Σ_{ρ≠1}w_ρ²=1` (constant `C_w=1`; checks D1).

For SU(2) class functions `f(θ)=Σ_{j∈½ℕ₀} a_j χ_j(θ)`, `χ_j(θ)=sin((2j+1)θ)/sinθ` are orthonormal under Haar `dg=(2/π)sin²θdθ` (class functions have multiplicity one per irrep). Exact checks: the SU(2) character ring `χ_aχ_b=Σ_{c=|a−b|,2}^{a+b}χ_c` (doubled spins) gives `∫χ_aχ_b dg=δ_{ab}` for all `0≤a,b≤20`; and `∫χ_1^{2m}dg` equals the Catalan numbers `1,1,2,5,14,42,132,429,1430,4862` for `m≤9` (check D2). Hence Plancherel is `‖f‖_2²=Σ_j|a_j|²`, `a_j=∫f\barχ_j dg`.

### 5.2 Weight admissibility and sharp constant for `w_j=1/d_j`

For weights `w_j≥0` on `j>0`,
```
Σ_{j>0} w_j|a_j| ≤ (Σ_{j>0} w_j²)^{1/2} ‖f‖_2,
```
sharp by Cauchy-Schwarz (attained by finite truncations with `a_j∝w_j`). Therefore admissible weights on SU(2) class functions are exactly `w∈ℓ²(½ℕ)`. Consequences (checks D4):

- `w_j=c/d_j` (`d_j=2j+1=2k`, `k≥1`) is **admissible** with exact constant `C_w=c(Σ_{k≥1}(2k)^{−2})^{1/2}=cπ/√24`. For `c=1`, `C_w²=π²/24∈[0.41121173,0.41123359]` (certified from `333/106<π<355/113`), `C_w=0.64127497<1`. This independently confirms the sibling earlier report/C10-L1 example `w_d=c/d` gives a constant `≤1`, and sharpens it to the exact constant `π/√24`.
- Partial spin cutoffs `d=2,…,2M` give `C_M²=H_M^{(2)}/4`: `M=1: 0.25`; `2: 0.3125`; `3: 0.3402778`; `5: 0.3659028`; `10: 0.3874419`; `100: 0.4087460`; increasing to `π²/24` (checks D4).
- Power weights `w_j=c d_j^{−α}`: `Σ_jw_j²=c²Σ_{k≥1}(2k)^{−2α}` converges iff `α>1/2`. At the critical `α=1/2`, `Σ_{k≤M}1/(2k)=H_M/2` diverges; exact dyadic lower bounds `H_{2^m}≥1+m/2` (hence `H_{2^m}/2≥1/2+m/4`) give `H_16/2≥1.6904`, `H_256/2≥3.0622`, `H_4096/2≥4.4476` (checks D4). Thus `w=1/√d` is **not** admissible, while `w=1/d` (`α=1`) is; at `α=2`, `C_w²=c²π⁴/1440≈0.0676452` (`π⁴/1440` exact).

### 5.3 Exact tail/truncation checks for `φ=sign(cos θ)`

The class function `φ(θ)=sign(cosθ)` (values `±1`, mean 0) has `a_j=0` for integer spins and, for `d=2k` (`j=k−1/2`, `k≥1`),
```
a_{2k} = (8/π)(−1)^{k−1} k/(4k²−1),   |a_{2k}| = (2/π)(1/(2k−1)+1/(2k+1)).
```
Hence the unweighted partial `ℓ¹` sum is exactly
```
S_K := Σ_{k=1}^K |a_{2k}| = (2/π) R_K,   R_K = 2H_{2K} − H_K − 1 + 1/(2K+1) ∈ ℚ.
```
Certified rational brackets (`333/106<π<355/113`; checks D3):
`S_1∈[0.848826,0.848849]`, `S_2∈[1.188357,1.188388]`, `S_3∈[1.406626,1.406664]`, `S_10∈[2.109841,2.109897]`, `S_100∈[3.548302,3.548396]`, `S_1000∈[5.011321,5.011454]`, `S_10000∈[6.476906,6.477078]`; `S_K→∞` (unweighted character `ℓ¹` divergence). In contrast:
- With `w_j=1/d_j`, the weighted norm of `φ` is finite: `Σ_{k≤100}|a_{2k}|/(2k)=(2/π)Q_{100}` with exact `Q_K=Σ_{k≤K}[1/(2k−1)+1/(2k+1)]/(2k)`, tail `≤(2/π)/K`, bracketed `∈[0.633452,0.639836]<1 = ‖φ‖_2` (checks D5). Thus finite weighted norm for one smooth function does not contradict the operator-norm threshold `α>1/2`; it reflects coefficient decay of `φ`.
- `L²` truncation tail after `K` spins: `Σ_{k>K}|a_{2k}|² ≤Σ_{k>K}4/(π²k²) ≤4/(π²K)`; certified `≤0.0405307` (`K=10`) and `≤0.00405307` (`K=100`) (checks D6).

**Scope guard (class functions vs general Peter-Weyl sectors).** All SU(2) constants above are for conjugation-invariant class functions (one character coefficient per irrep), matching the finite-group class-function theorem of earlier report and the norm specification used in the C10-L1 weight example. For general matrix-valued functions/open-edge spin-network tensors, each irrep appears with multiplicity `d_j²`/edge indices; there the Cauchy-Schwarz constant becomes `(Σ_j w_j² m_j)^{1/2}` with `m_j` the multiplicity, and `w_j=1/d_j` would fail if `m_j=d_j` (`Σ1/d_j=∞`). Consumers must state which basis/norm they use; this is a scope flag, not a refutation of the class-function result.

---

## 6. Audits, inherited constants, and overclaim flags

1. **earlier report composite budget:** independently reproduced exactly (`9e/100<1/4<(3681/40000)e`); its repair `θ_0+θ_W+θ_0θ_W≤η` is correct at one step. Our §4 adds the iteration consequence: iterating the repaired inequality at fixed `a=1` requires `θ_R=(5/4)^{1/R}−1→0`; a positive constant `η` per step cannot survive arbitrarily many raw compositions.
2. **earlier report portal `n_crit=783`:** with `r_*=9/200`, `r_*·783=7047/200=35.235>35>ln16`; exact rational check `e^{35}>(27/10)^{35}>16` gives `u=e^{−35.235}<1/16`, so the `17` wrapping bound is applicable at that portal threshold (no `17/32` conflict there).
3. **earlier report §F thresholds:** reproduced exactly (`n_crit(17)=19`, `n_crit(32)=20`, `q≈8.96e−8` at `n=19`, `2/137=0.01459854`). New: exact envelope `16(1+u)` gives threshold 19 and the monotone-tail corollary; `32` is not needed on the monotone tail.
4. **earlier report (C10-L1) weight example:** confirmed for SU(2) class functions: `w_j=c/d_j` is admissible with sharp constant `cπ/√24`; at `c=1`, `0.641275<1`. Flag the class-function/matrix-multiplicity distinction in §5.3 for any consumer generalizing beyond characters.
5. **Inherited constants:** `1/8192<1/4097<1/4096`, `2/8192−1/4097=1/16781312`, `1/8192−1/8194=1/33562624`, `2/137` all re-verified exact (check E1).
6. **Toy-to-Wilson overclaim flags:** (i) wrapping extremal profiles are abstract bound-class profiles, not partition functions; (ii) KP composition `θ_R` is abstract activity algebra, not a Wilson RG theorem; (iii) SU(2) truncation/tail checks are class-function/finite-spin-cutoff checks, not 4D lattice spin-network `(CF)_SN`; (iv) no result here establishes actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap or Clay. All such remain `OPEN`.

---

## 7. Reproduction and files

From the repository root:
```
python3 the working archive report/checks.py > the working archive report/checks.log
```
Output: `SUMMARY: PASS=96 FAIL=0`, exit 0; pure Python 3 stdlib (`fractions`, `math`, `functools`), deterministic, reads no files (`exp_interval` uses exact rational Taylor bounds with geometric remainder; all comparisons exact `Fraction`; printed decimals are display only).

| file | contents |
|---|---|
| `the working archive report/CLAIM.md` | lane claim, overlap record, close criterion |
| `the working archive report/checks.py` | sections A (wrapping envelope/thresholds), B (dyadic telescope), C (KP budget), D (SU(2)/finite-group truncation), E (audit constants) |
| `the working archive report/checks.log` | captured `PASS=96 FAIL=0` log |
| `the working archive report/REPORT.md` | this report (Integrator card first) |

**Final labels:** wrapping envelope/sharpness, `17`/`32` thresholds, monotone-tail corollary, exact threshold table, early-`n` counterexample (abstract profile class only): `PROVED` exact algebra/arithmetic; dyadic telescope, `G(u)`, canonical/CB1 depth-uniform bounds: `PROVED`; composite KP budget, `θ_R` sharp table, depth-nonuniformity and naive-budget failure: `PROVED` finite algebra / `COUNTEREXAMPLE` (bookkeeping/model class); SU(2) class-function orthogonality, Catalan moments, `π/√24` constant, cutoff table, `α>1/2` threshold, `φ` partial sums/tails: `PROVED` finite/exact. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap, Clay: **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
