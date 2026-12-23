# report - X2 Red-Team 2: tuned-box transfer ratios, effective multiplicity, and adaptive-truncation transport for `B°/(B_tun)`

**Slot:** report · **Campaign:** C05 (zero-free to `B°`/tuned-box criterion for actual Wilson) · **Role:** X2 Adversarial/Red-Team 2 (independent replication/referee)
**Scope:** every result below is finite-spectrum algebra, certified computation for explicit testbeds, or an abstract/conditional stability theorem. Nothing here proves or refutes actual 4D SU(2) Wilson `(B_tun)`, `E`, `(H2)`, the mass gap, or any Clay statement; no actual-Wilson counterexample is asserted. Labels are collected once in §7.

---

## 0. Verdict card (X2 independent replication and red-team)

| Item | Verdict | Locator |
|---|---|---|
| Exact tuned-box identity `B° ⇔ τ m_phys ≥ a_* + log κ`, with `κ` the effective multiplicity | `PROVED` finite-spectrum algebra; exact pinned-box translation `PROVED-CONDITIONAL` on the quoted Wilson transfer normalization | Thm 1 (§1), `checks.py` B/C |
| Sharp multiplicity-budget envelope `κ ≤ e^{g-a_*}` and attainability; global sharp threshold `g ≥ a_* + log(d−1)` | `PROVED`; fixed-`ε` edge criterion refuted | Thm 1 corollaries (§1.2) |
| Multiplicity-gap budget `log κ` for exact/solvable principal-box testbeds (2D Z2, 2D SU(2) heat kernel, 3+1D free boson gas) | `PROVED` formulas + certified intervals (`NUMERICAL` arithmetic endorsement) | §2, `checks.py` D/E |
| C06 adaptive-truncation → `B°` transport lemma and explicit certified-fail application on the 4D `(1,1,1)` slice | `PROVED` lemma; conditional finite-matrix application (`PROVED-CONDITIONAL` on exact truncated matrix) | Thm 2 (§3), `checks.py` F |
| Independent replication of inherited Opening 6/7/8 results and C05 inputs | confirmed (constants, κ identity, 15-state/R=10 counterexamples, `N_pos`, tuning slope, Lemma T2, Θ_max tables); one minor numeric erratum and one nomenclature clarification found | §4, `checks.py` C/G/H/I |
| Actual 4D SU(2) Wilson `(B_tun)` / `B°` | `OPEN` | §5 |

**Headline X2 finding.** The tuned-box criterion is not an edge-gap statement: `B°` is exactly `τ m_phys ≥ a_* + log κ`, where `κ = Σ_{j≥1} e^{-s(E_j-E_1)} ≥ 1` is the effective multiplicity. The "multiplicity gap" `log κ` is made quantitative below: it can be as small as `3.0×10^{-7}` in the 2D SU(2) heat-kernel testbed, but is `log(25.19)=3.2266` for one free 3+1D scalar on the principal `(2s)^3×s` box and `log(252.7)=5.5323` for six zero-mode-excluded species - so any Wilson proof must control this gap at the tuned box, not merely the lowest excitation.

---

## 1. Exact tuned-box algebra: `τ m_phys`, effective multiplicity, and the multiplicity gap

### 1.1 Setup and Theorem 1 (`PROVED` finite-spectrum/pinned algebra)

At a pinned principal box with cutoff `N`, physical time `s = T_0/N`, spatial side `2s`, normalized positive self-adjoint Wilson transfer operator `R_{N,s}` with spectrum `1 = r_0 ≥ r_1 ≥ r_2 ≥ … ≥ 0`, put
\[
E_j^{(N,s)} := -N\log r_j,\qquad
g := -\log b_1 = s E_1^{(N,s)} = \tau m_{\rm phys}\ \text{(lowest edge exponent)},\qquad
b_j := r_j^{T_0}=e^{-sE_j^{(N,s)}},
\]
where `τ m_phys` denotes the dimensionless product of Euclidean box time and physical lowest mass gap (in the pinned scaling `E_1^{(phys)}=E_1^{(N,s)}`). Define the **effective multiplicity**
\[
\kappa := \frac{M(s)}{b_1} = \sum_{j\ge 1} e^{-s(E_j^{(N,s)}-E_1^{(N,s)})}\ \ge 1,
\qquad M(s):=\sum_{j\ge1} b_j = \operatorname{Tr}'(R_{N,s}^{T_0}).
\]
Then for every finite-`N` pinned box,
\[
\boxed{\ X_{(2T_0)^3}(T_0;\beta_N)=\log(1+M(s)),\qquad
X\le\frac1{8192}\iff M(s)\le\delta:=e^{1/8192}-1
\iff \tau m_{\rm phys}=g\ \ge\ a_*+\log\kappa\ }
\tag{1.1}
\]
with `a_*:=log(1/δ)=9.010852311502157306…`. Moreover, writing `D_r := -log M(rs)` (the `r`-time B-degree) and `κ_r := Σ_j e^{-rs(E_j-E_1)}`, one has the exact decomposition
\[
D_r = r g - \log\kappa_r,\qquad
\frac{D_r}{r}=g-\frac{\log\kappa_r}{r}=:F(r),
\tag{1.2}
\]
and for any trace-class positive spectrum with finite edge multiplicity, `F(r)` is **nondecreasing** in `r≥1` with `F(r)↑g`; `κ_r≤κ` and `logκ_r→log m_edge`. In particular `g≥D_1/r?` - equivalently `g≥D_1`, with equality iff `κ=1` - and `logκ = g-D_1` is exactly the **multiplicity gap** between the edge exponent and the `B°` degree.

**Proof.** `M(s)=b_1 κ`, so `log M(s)=log b_1+logκ=-g+logκ=-D_1`; hence `D_1=g-logκ`, proving the `r=1` identity. For general `r`, `M(rs)=Σ_j e^{-rsE_j}=b_1^r κ_r=e^{-rg}κ_r`, giving (1.2). `b_j∈(0,1]` gives `w_j:=b_j/b_1∈(0,1]`, so `κ_r=Σ w_j^r ≤ Σ w_j =κ`; `κ_r→#\{j:E_j=E_1\}` if the edge multiplicity is finite. Monotonicity of `F(r)`: with `φ(r)=log M(r)=log Σ e^{-r x_j}` (`x_j=sE_j≥g`), `φ` is convex and `φ(0)=log(\text{rank})≥0`, so `φ(r)≥φ(0)+rφ'(r)≥rφ'(r)` and `F'(r)=(φ(r)-rφ'(r))/r²≥0`. Finally `X≤1/8192 ⇔ log(1+M(s))≤1/8192 ⇔ M(s)≤e^{1/8192}-1=δ ⇔ -log M(s)≥log(1/δ)=a_* ⇔ g≥a_*+logκ`. ∎

The pinned form of `(B_tun)` is equivalent (up to fixed `t_0` rescaling and integer rounding, `QUOTE` v4 Thm 13(a)/`B_ALONG_TUNING`) to requiring (1.1) for some fixed `s>0` and all large `N`; under the open continuum spectral limit `(P)` at that box, `E_j^{(N,s)}→E_j(s)`, so the same identity holds in the continuum with `g=sE_1(s)` and `κ=Σ e^{-s(E_j-E_1)}`.

### 1.2 Sharp multiplicity-budget envelope and no-go for edge-only criteria (`PROVED`/`COUNTEREXAMPLE`)

For fixed edge exponent `g`, (1.1) is equivalent to
\[
1\le \kappa\le e^{\,g-a_*},
\qquad\text{so necessarily }g\ge a_*+\log\kappa\ge a_*.
\tag{1.3}
\]
The envelope is **sharp**: for every `g≥a_*` and every `κ∈[1,e^{g-a_*}]`, choose one edge state `b_1=e^{-g}` and extra states with relative weights `w_j∈(0,1]` summing to `κ-1` (possible for every `κ≥1` with enough states; e.g. `m=⌈κ-1⌉` equal states), energies `E_j=E_1-(1/s)\log w_j≥E_1`; then `M(s)=e^{-g}κ≤δ`, so `B°` holds with the prescribed `(g,κ)` and fails whenever `κ>e^{g-a_*}`. In particular:
- **Fixed rank `d`**: `κ≤d-1`, so the sharp universal edge threshold is `g≥a_*+\log(d-1)` (equality at `d-1` equal excited levels; reproduces report/055/056 and repairs the naive `a_*+ε` claim, which fails for every `ε>0` once `d>1+e^ε`).
- **Growing dimension/unbounded multiplicity**: any fixed `ε>0` in `g≥a_*+ε` is defeated (report Thm 3.3; explicitly `T_N=(1-r_N)J_{d_N}/d_N+r_N I`, `r_N=e^{-A/N}`, `d_N=2^N`, `A=a_*+ε`), and at the tuned box the missing quantity is exactly `logκ≤g-a_*`.
- **Moment/profile data cannot replace the budget**: the BTUN 15-state spectrum (replicated in `checks.py` C1-C5) has `g=E_1=10.3003399055`, `D_1=-log M(1)=8.7893321573` and `g-D_1=logκ=1.5110077480`, so `g` exceeds `a_*` by `1.28949` yet `g-(a_*+\logκ)=-0.22152<0`: fails `B°` despite gap, profile, all higher moments, strict positivity and all-twist identity. Its effective multiplicity is `κ=4.531295`.

---

## 2. Certified transfer ratios and effective multiplicities in exact/solvable few-box testbeds

These are exact principal-box formulas or certified enclosures from `checks.py` D/E; they quantify `τ m_phys` and `logκ` and show that "multiplicity gap" can be negligible or decisive depending on the model.

### 2.1 2D Z2 gauge (`PROVED`, exact)

The principal-box trace is `X(s)=log(1+e^{-g})` with `g=2σs²`; there is one excited weight, hence
\[
\kappa=1,\qquad g_{\rm th}=a_*,\qquad s_{\rm th}=\sqrt{a_*/2}/\sqrt{\sigma}=2.122598915422\ldots/\sqrt{\sigma}.
\tag{2.1}
\]
Here `τ m_phys=g` exactly and the edge criterion is exact.

### 2.2 2D SU(2) heat kernel (`PROVED` series; certified bracket)

With `u:=2κs²=sE_1` (the lowest `m=1` exponent),
\[
X(s)=\log Z(u),\qquad Z(u)=\sum_{m\ge0}e^{-(u/3)m(m+2)},\qquad
g=u.
\tag{2.2}
\]
Directed-rounding bisection with a positive-term tail bound gives (`checks.py` E)
\[
u_B\in[9.010852611920654,\ 9.010852611922019],\qquad
g=u_B,\qquad \log\kappa=u_B-a_*=3.00419\times10^{-7},\qquad \kappa=1.0000003004.
\tag{2.3}
\]
This reproduces the report certified bracket `[9.01085261192105,9.01085261192111]` (their `x_B` is our `u_B`) and report `x_D=4.505426305960` (our `κs²=u/2=4.505426305960`). The multiplicity gap is tiny because the next representation is suppressed by `e^{-(u/3)\cdot 8}\approx3.67\times10^{-11}`.

### 2.3 3+1D free boson gas on the principal box `(2s)^3×s` (`PROVED` monotone formula; certified brackets)

For `n` bosonic species of mass `m` on spatial side `2s`, time `s`, with `y:=ms` and dimensionless momenta `ε_n(y)=√(y²+π²|n|²)` (`n∈Z³`), the principal-box trace is
\[
\log Z_n(y)=\sum_{\text{species}}\sum_{n\in\mathbb Z^3}-\log\!\bigl(1-e^{-\sqrt{y^2+\pi^2|n|^2}}\bigr),
\tag{2.4}
\]
strictly decreasing in `y`. The threshold `y_*` where `log Z_n(y_*)=c` was enclosed by bisection over the exact finite shell sum `|n_i|≤13` plus the explicit tail majorant `≤10^{-13}` per species (`|n|≥14 ⇒ ε_n≥14π`, shell count `≤(2k+3)^3`); endpoint signs were re-verified with interval arithmetic. Results:

| testbed | certified `y=ms` bracket at `B°` threshold | `g=-log b_1` | `log κ` | `κ` |
|---|---|---:|---:|---:|
| 1 scalar, zero mode included | `[12.237453098642, 12.237453100330]` | `12.237453` | **3.226600788** | **25.1939** |
| 3 scalars, zero modes included | `[13.4666952491, 13.4666969776]` | `13.466696` | **4.455843802** | **86.1288** |
| 6 species, zero mode excluded | `[14.1997347828, 14.1997347896]` | `14.543111` (lowest `|n|=1` mode) | **5.532258511** | **252.714** |

For the one-scalar gas, `b_1=e^{-y_*}` (one zero-momentum state) and `M(s)=δ` at threshold, so `κ=δ e^{y_*}=e^{y_*-a_*}`; the edge-only criterion `y≥a_*` would predict `9.010852` vs the true `12.237453` (factor `1.3581`); at `y=a_*`, `log Z_1(a_*)=2.04266×10^{-3}=16.73 c` (reproduces report). The six-species no-zero-mode model has a 36-fold degenerate lowest one-particle level (`6 momenta × 6 species`), with `logκ=5.5323`, so `logκ≥log36` checks the multiplicity interpretation. The 3-scalar bracket is conservatively `1.7×10^{-6}` wide (extra `1/10^8` tail slack at the root); central value `13.4666961` agrees with earlier working reports.

**Consumer takeaway:** in weak-coupling/free-field testbeds, the edge threshold `s m_phys ≥ a_*` is off by `Δ = log κ = 3.23-5.53` in the exponent, i.e. the physical box must be `1.36-1.85×` larger than the naive single-state estimate. In actual Wilson theory `κ` is unknown; any bound on `(B_tun)` must supply a finite upper bound on this multiplicity gap at some `s`.

---

## 3. Integrating C06 adaptive truncation: exact `B°` transport and certified failure on the 4D `(1,1,1)` slice

### 3.1 Theorem 2 (`PROVED`): one-sided transfer of `X_t` under a positive truncation

Let `T` be positive self-adjoint with `λ_0=||T||`, and `T^{(N)}:=P T P` a compression (`B:=PTP`, `0≤B≤T`) with top eigenvalue `λ_0^B=||B||`. For integer `t≥1` define
\[
X_t:=\log\frac{\operatorname{Tr}T^t}{\lambda_0^t},\qquad
X_t^B:=\log\frac{\operatorname{Tr}B^t}{(\lambda_0^B)^t},
\]
and suppose `ε≥||T-B||` (`op`) and `E_t≥\operatorname{Tr}T^t-\operatorname{Tr}B^t≥0`. Then
\[
\boxed{\ X_t^B-t\log\!\left(1+\frac{\varepsilon}{\lambda_0^B}\right)\ \le\ X_t\ \le\ X_t^B+\log\!\left(1+\frac{E_t}{\operatorname{Tr}B^t}\right).\ }
\tag{3.1}
\]
**Proof.** Weyl gives `|λ_0-λ_0^B|≤ε`; `0≤B≤T` gives `λ_0≥λ_0^B`, so `λ_0^B≤λ_0≤λ_0^B+ε`. Upper: `Tr T^t≤Tr B^t+E_t` and `λ_0≥λ_0^B` imply `X_t≤log(Tr B^t+E_t)-t\logλ_0^B = X_t^B+\log(1+E_t/Tr B^t)`. Lower: `Tr T^t≥Tr B^t` and `λ_0≤λ_0^B+ε` imply `X_t≥log Tr B^t-t\logλ_0^B-t\log(1+ε/λ_0^B)=X_t^B-t\log(1+ε/λ_0^B)`. ∎

**Certified pass/fail corollary.** (i) If `X_t^B+\log(1+E_t/\operatorname{Tr}B^t)≤c`, then the full box is certified `B°`; (ii) if `X_t^B-t\log(1+ε/λ_0^B)>c`, then the full box is certified to **fail** `B°`. Thus adaptive truncation can certify failure whenever the truncated trace already exceeds `c` by more than the error, but **cannot manufacture vacuum dominance**: if `X_t^B\gg c`, no truncation cutoff can make the full trace pass.

### 3.2 Explicit application to the 4D SU(2) `(1,1,1)` slice (report / report tail theorem)

earlier working reports prove for `T=D^{1/2}KD^{1/2}` (`||K||≤e^{3β}`, `c_n=2I_{n+1}(β)/β`) the exact bounds `||T-P_NTP_N||≤δ_N`, `Tr T^t-Tr(P_NTP_N)^t≤t||T||^{t-1}e^{3β}Tr(DQ_N)`. At `β=0.5, N=4`: `rel δ_N/||T||≤2.30×10^{-3}` and the conditional truncated interval is `X_1^B∈[0.490034,0.512735]`; the tail table reaches relative error `7.69×10^{-5}` at `N=6`. Inserting into (3.1):
\[
X_1\ge 0.490034-\log(1+2.30\times10^{-3})=0.48774\gg c=1.2207\times10^{-4}
\]
so the full `(1,1,1)` trace is certified `>0.487` (`>3990 c`), hence **fails `B°`** (conditional only on exact evaluation of the truncated matrix, as flagged in report; entries are floating quadrature there). The relative accuracy needed to resolve `c` if `X^B\approx0.5` is `<2.44×10^{-4}`, already attained by `N=6`; thus the character-tail truncation is **not** the limiting obstruction on this slice. The `(1,1,1)` trace stays `O(1)` for every `β≥0.05` (report table; even the `β=0.05,N=4` interval `[0.038962,0.038979]` is `≈320 c`), so adaptive truncation cannot turn it into a passing principal box. For actual 4D SU(2) at the tuned crossover, the needed C06 input remains a volume-uniform additive Lemma T for the non-Wilson intermediate laws (`T1/T2` of report are single-plaquette/2D-trial statements; `T3` shows no β-independent fixed-`N` additive constant exists), i.e. `OPEN`.

---

## 4. Independent red-team replication and errata on inherited C05/C06 claims

All checks in `checks.py` are pure stdlib and deterministic (`checks.log`: **53 PASS / 0 FAIL**). Confirmed/replicated:
- **Constants:** `δ=1.2207776338377107650…×10^{-4}`, `a_*=9.010852311502157306090797389…`, `13\log 2-a_*=6.1035777×10^{-5}`, `a_*/2=4.505426155…`, `√(a_*/2)=2.122598915…`; report's 70-digit `δ` value reproduces.
- **BTUN 15-state counterexample (earlier working reports):** `E_1=10.3003399054547`, `E_15=12.4649876108254`, `M(1)/δ=1.24797239972`, `b_1=3.3621665×10^{-5}`, `b_15=3.8594433×10^{-6}`, `κ=4.53129489777`, `logκ=1.51100774805`, deficit `E_1-(a_*+logκ)=-0.22152015409`, profile max `0.474219446`, `M(2)/δ²=0.166921702`, `M(3)/δ³=0.0318195767`; the known typo `b_j∈(1.66×10^{-5},3.36×10^{-5}]` in `research/BTUN_ALGEBRA.md` line 154 is confirmed (`b_15=3.85944×10^{-6}`; headlines unaffected).
- **R=10 equal-state:** `M(1)/δ=√10`, gap `-log b_1=a_*+½log10=10.162144858`, fails `B°`.
- **report adaptive truncation:** independent high-precision backward Miller recurrence reproduces strict thresholds `N_pos(10)=22`, `N_pos(50)=112`, `N_pos(100)=224` via `q_{N-1}(π)<0` (`-1.228765×10^{-7}`, `-1.540772×10^{-41}`, `-1.101944×10^{-84}`) and tail `δ_N<1` upper bounds (`0.8307`, `0.6413`, `0.5433`). Tuning balance `g(α)+1=-3π²/11` gives `α_tower=3.7263014077`, slope `α_tower·s_tune=0.9595666083` (confirms report erratum `1.0242` → `0.9596`); Lemma T2 constant `R(2)=122/35` and `R(n)≤122/35` for `2≤n≤200` confirmed.
- **BTUN_SUFFICIENT constants (report):** `Θ_max(Δ=δ,k=2,g=10,12,14,16)=(0.0190686,0.0494066,0.1339561,0.3639409)` with `M_*=(2,19,146,1084)`; `η_max(A^*=0)=1.39500414×10^{-4}`; `δ^{1/k}` for `k=2,4,8,16,32` reproduce `0.0110489,0.1051137,0.3242124,0.5693965,0.7545837`.

**Errata / statement-fidelity findings:**
1. **Minor numeric erratum (report §5.4):** the free-scalar threshold is printed as `ms=12.2374523`; the true value is `12.2374530995…` (off by `8.0×10^{-7}`; an earlier working report/an earlier working report `12.2374531` is correct). The same section's `2.043×10^{-3}≈16.73 c` at `ms=a_*` is correct.
2. **Nomenclature conflict:** report line 3 says "`B-degree` … there is no separate degree invariant", whereas report defines an auxiliary `B`-degree `d_B(N)=-log Σ_j r_j^N` and edge degree `d_edge`. This is harmless if explicit, but public text should state once: `B°` is the principal-box trace bound; `d_B,d_edge` are auxiliary exponents; the exact relation is `d_B=d_edge-log(1+R_N)`.
3. **report `a_*` rounding note** is a one-digit prose slip only; correct value `9.0108523115021573…`; `δ` and all threshold comparisons reproduce.
4. **No error found** in report Joukowski 2×2, report/055/056 κ criterion/threshold/counterexample proofs, report certificate claims `N_pos(20,50,100)=(44,112,224)`/T2, or report constants. All quoted actual-Wilson boundaries remain respected (no overclaim found in those reports).
5. **Conditional status flagged:** the earlier working reports 4D `(1,1,1)` combined intervals are conditional on floating quadrature evaluation of the truncated matrix (report §2); our certified-fail application inherits exactly that condition. The tail/truncation half is exact rational.

---

## 5. Consumer bridge and explicit remaining OPEN input

- **For C05/C02/C03 (tuned-box spectral criterion):** the exact target at a pinned box is (1.1):
  \[
  \exists s>0\ \forall N\gg1:\quad sE_1^{(N,s)}\ge a_*+\log \kappa_{N,s},
  \qquad \kappa_{N,s}=\sum_{j\ge1}e^{-s(E_j^{(N,s)}-E_1^{(N,s)})}.
  \]
  Equivalently in trace form `Σ_j e^{-sE_j}≤δ`. Proving only a gap lower bound `sE_1≥a_*+ε` is insufficient without a uniform bound `logκ≤ε` on the effective multiplicity; a finite-`d` bound `ε≥log(d−1)` is volume-divergent for a 4D box (`log(d−1)≳T_0^3` in crude truncation counts), and the growing-dimension counterexample kills every fixed `ε`.
- **For C06 (adaptive truncation):** Theorem 2 converts any certified truncated trace bracket and relative norm/trace error into a certified full-box pass/fail when the margin exceeds `log(1+ρ_t)` or `t log(1+ε/λ_0^B)`. The remaining requirement is a volume-uniform additive Lemma T for 4D non-Wilson laws; single-plaquette T1 and 2D-trial T2 do not supply it (T3 proves the fixed-`N` β-independent additive bound is impossible). The `(1,1,1)` slice illustrates the limit: tail error is affordable (`N=6` at `β=0.5` for relative `10^{-4}`) but the trace is `O(1)≫c`, so truncation cannot rescue it.
- **For C16/C17/existence chain:** `(B_tun)` plus MAC(2) remains the route to `E`; the new content here is only the exact multiplicity decomposition and certified testbed numbers, not a proof of `(B_tun)`.
- **OPEN:** for actual 4D SU(2) Wilson along the weak-coupling tuning: (O1) any lower bound on `sE_1^{(N,s)}` (or `τ m_phys`) at a tuned box; (O2) any volume-uniform upper bound on `logκ_{N,s}`/effective rank/tail; (O3) construction/convergence of `(P)` at fixed `s`; (O4) a 4D volume-uniform additive truncation Lemma T; (O5) the actual continuum mass gap. No actual-Wilson counterexample is known; Clay remains OPEN per report external survey (an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, existence only; Alpöge-Sussman cite only; no external 4D weak-coupling input).

---

## 6. Reproducibility

`the working archive` (pure Python 3 stdlib: `decimal`, `fractions`, `math`, `os`) writes `checks.log`; result **53 PASS / 0 FAIL**. It independently computes: constants; Fraction deficit identity; 15-state/R=10 counterexamples; certified free-boson shell sums with explicit tail majorants and endpoint interval certification; certified 2D SU(2) heat-kernel root; adaptive-truncation lemma random tests and `(1,1,1)` arithmetic; backward-Miller Bessel replication of `N_pos(10,50,100)`, tuning slope, Lemma T2; BTUN_SUFFICIENT threshold constants; and the errata comparisons. Interval arithmetic uses 55-digit Decimal endpoints widened by `10^{-32}` relative (safety far above 55-digit rounding; exp/ln correctly rounded to 80 digits in the stdlib model), with explicit analytic truncation tails; labels on computed enclosures are stated in §7.

---

## 7. Label ledger (stated once)

- **`PROVED`:** exact finite-spectrum identity (1.1), decomposition (1.2), monotonicity `F(r)↑g`, sharp multiplicity-budget envelope (1.3), fixed-`d` threshold `a_*+log(d-1)`, free-boson monotone threshold formula (2.4), 2D Z2 exact threshold (2.1), 2D SU(2) series formula (2.2), truncation transport lemma (3.1) and its corollaries, 15-state/R=10/deficit algebra, Lemma T2 rational monotonicity, tuning-slope algebra.
- **`PROVED-CONDITIONAL`:** pinned-box transfer from quoted Wilson normalization/`(P)`; earlier working reports `(1,1,1)` combined intervals and our certified-fail lower bound (on exact truncated matrix evaluation).
- **`NUMERICAL`:** high-precision/certified-bracket arithmetic values (`u_B`, free-boson brackets, 15-state decimals, `Θ_max`, Bessel `N_pos` signs), reproductions of quoted constants; interval endpoints computed in pure stdlib directions with explicit widening/tail bounds.
- **`COUNTEREXAMPLE` (abstract/model class only):** equal-multiplicity fixed-`ε` failure, growing-dimension `d_N=2^N` family, 15-state spectrum, free/massless/Maxwell/rotor/deconfined testbed obstructions (quoted); none is actual 4D SU(2) Wilson.
- **`OPEN`:** actual 4D SU(2) Wilson `(B_tun)`/`B°`, `(P)`, mass gap, volume-uniform `logκ`/rank/tail bound, 4D additive Lemma T, `E`-no actual-Wilson proof or counterexample is claimed here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
