# report - S Scout: Opening 8 (R4 adaptive certified character truncation)

**Slot:** report · **Role:** S Scout (Opening 8 / R4) · **Snapshot:** 2026-12-23
**Target:** rigorize `N_pos(β) ~ α_* β` (`α_* = 2.233423063746…`), additive truncation Lemma T, high-precision thresholds and tail majorants.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Everything below concerns the **single-plaquette SU(2) Wilson character density** and its toy/model uses unless explicitly stated; **no actual 4D SU(2) Wilson mass-gap, H2, or principal-box statement is proved**.

---

## 0. Verdict at a glance

1. **`N_pos(β)/β → α_*` is now proved, with the first log correction (`PROVED`).** For
   `q_N(θ;β)=Σ_{n=0}^N (n+1) r_n χ_n(θ)`, `r_n=I_{n+1}(β)/I_1(β)`, `χ_n(θ)=sin((n+1)θ)/sinθ`, define `φ(t)=1+t asinh t−√(1+t²)` and let `α_*=2.2334230637464415951699…` be the unique positive root of `φ(α_*)=2` (equivalently `g(α_*)=√(1+α_*)²−α_* asinh α_*=−1`). Then
   \[
   \boxed{\;N_{\rm pos}(\beta)=\alpha_*\beta+\frac{1}{2\,\mathrm{asinh}\,\alpha_*}\log\beta+O(1)\;}
   \qquad\text{as }\beta\to\infty,
   \]
   equivalently `β_fail(N)=a_* N − (1/(2 α_* asinh α_*)) log N + O(1)`, `a_*=1/α_*=0.447743204694302849…`. Constants: `asinh α_*=1.543404638418208448…`, `c_log=1/(2 asinh α_*)=0.323959114514801375…`, `c_beta=−1/(2 α_* asinh α_*)=−0.145050492122785809…`. The proof (§2.1) uses only the classical uniform Debye asymptotics for `I_ν(β)` plus elementary ratio/trigonometric estimates; this upgrades earlier working reports's `PROOF SKETCH WITH GAPS` to a complete proof of the leading law and its `log β` term.
2. **Additive Lemma T: a precise single-plaquette version is `PROVED`; the actual-4D non-Wilson version remains `OPEN`.** For every bounded class function `f`,
   \[
   E_{q_N}[f]-E_q[f]=-\sum_{n>N} f_n\,a_n,\qquad
   |E_{q_N}[f]-E_q[f]|\le \frac{4/\pi}{1-\rho_N}\,\|f\|_\infty\, a_{N+1},\quad
   a_n=(n+1)r_n,\quad \rho_N=\frac{\beta}{2(N+3)}<1,
   \]
   (and a stronger `(n+1)^{-1}` factor for Lipschitz/C¹ `f`). This is additive in `a_{N+1}`, with universal constant `≤2.0`. The seeming conflict between earlier working reports ("multiplicative `(1±δ_N)` cannot certify `O(1/n)`") and earlier working reports ("`δ_N≤1/(4n)` with growing `N` does certify it") is resolved: the negative statement is true **only at fixed `N`**; with `N` growing like `log n/loglog n` at fixed β, or `N=O(s)` along the tuned tower, the multiplicative bound is already enough for `O(1/n)` excess control in the single-plaquette/character model. What remains `OPEN` is the **actual 4D multi-plaquette/non-Wilson additive lemma** with volume uniformity.
3. **Erratum (`COUNTEREXAMPLE` to report's printed tail table/schedules; asymptotic slopes unaffected).** report's `delta_N` routine omitted a factor 2 (`log 2`): it evaluated `e^β Σ (n+1)² I_{n+1}/β = δ_N/2`. Consequently its `δ_N` column and several finite `N_cert`/`N_req` values are wrong (e.g. `δ_25(10)` printed `3.249e-3` instead of exact `6.497922e-3`; `N_cert(5,1e-2)=13` should be `14`, `N_cert(20,1e-2)=47→48`, `N_cert(20,1e-4)=50→51`, `N_cert(50,1e-8)=123→124`, `N_cert(100,1e-8)=235→236`; fixed-`β=10` schedule `23,24,24,25,25,26,27,28,29,31 → 24,24,25,25,26,27,27,28,30,31`). report's exact minimal `N_cert` table (`14,16,21; 25,28,33; 48,51,56; 115,118,124; 227,230,236`) is correct and matches our independent exact-term recomputation. The asymptotic `N_cert` slope and the leading `N_pos` law are unchanged.
4. **New exact rational tail certificates (`PROVED` rational arithmetic) and independent high-precision checks (`NUMERICAL`).** The geometric majorant `Δ_N^{geom}(β)` of §2.3 certifies `δ_N(β)<1` (hence `q_N>0` everywhere) at `(β,N)=(5,11),(10,22),(15,34),(20,45),(30,67),(50,113),(60,135)` with exact rational upper bounds `<1`. Independent 90-130-digit Decimal minimisation reproduces the strict sign flips `N_pos(10)=22`, `N_pos(20)=44`, `N_pos(50)=112` and matches earlier working reports. Fitting the 160-digit report `β_pos(N)` table (N≤280) confirms the predicted log coefficient `−0.14505` (`c_fit≈−0.154` even, `−0.140` odd for N≥128; residual with predicted coefficient nearly constant, drift `−0.0037` from N=128 to 280).
5. **External state (via report survey/handoff).** No external rigorous result closes Opening 8/R4. Yi Yu Zenodo 25530047 (4D SU(3) fixed-`β=6` plaquette bounds, exact rational certificates, two checkers; no licence, cite only) is useful only as a **rational-certificate + independent-checker workflow** model. rStation #2/#11 (AI-generated, unrefereed, no explicit licence, cite only) provide strong-coupling forced-Hessian/LSI claims, not character-truncation additive lemmas. The report global survey found no external 4D weak-coupling character-tail theorem; all actual-Wilson openings remain `OPEN`.

---

## 1. Scout map: what is proved / claimed / open for Opening 8 (R4)

| Item | Prior state (report reports) | State after this scout | Label |
|---|---|---|---|
| Strict positivity thresholds `N_pos(β)` | earlier working reports tolerance table `36,56,78` at β=20,50,100 wrong (hidden negative dips); report/041/043 corrected to `44,112,224`; report Bernstein cert at β=20. | Confirmed correct; independent Decimal min checks at β=10,20,50; tolerance-vs-strict erratum stands. | `NUMERICAL` repro; `COUNTEREXAMPLE` to old table |
| `β_fail(N)` high-precision table | report 160-digit table N=1..280; report thresholds N≤128; report rational brackets N≤24. | Used report table for asymptotic fit; log coefficient confirmed. | `NUMERICAL` + `PROVED` asymptotics |
| Leading slope `N_pos(β)/β→α_*` | report/039: Debye balance + numerics, labelled `PROOF SKETCH WITH GAPS` / `NUMERICAL`; report `PROVED leading constant + NUMERICAL exact`. | **Complete proof of leading law and `+(1/(2 asinh α_*)) log β` term** (§2.1). | `PROVED` |
| Tail certificate `δ_N<1` and `N_tail` | report: `N_tail=N_pos+{0,1,2}` numerically; report rational cert `δ_14(5)<1e-2`; report/038 `δ_N` bound. | Geometric rational majorant certifies `δ_N<1` at seven rational points; proves same leading/log asymptotics as `N_pos`. | `PROVED` bound + exact rational certs |
| Additive Lemma T | report/045/046 call Lemma T `OPEN` (multiplicative vs additive gap). report § (growth) and report §3.2 note growing `N` makes multiplicative certify `1/(4n)`. | **Single-plaquette additive Lemma T `PROVED`**; growing-`N` multiplicative route clarified (`PROVED` in model); actual 4D multi-plaquette version `OPEN`. | `PROVED` single-plaquette; `OPEN` 4D |
| Non-Wilson tail / actual 4D coarse law | report/039/043: exact `χ_2` mismatch `19β^8/884736` crossing `x_*` at β≈1.83; non-Wilson at β^8; no all-order bound; report corrections to series and pair covariance zero through t^12. | Unchanged: no finite single-plaquette closure controls actual 4D coarse law at β_eff=O(1); double-checked caveats. | `PROVED` germ / `OPEN` all-order |
| report `δ_N` schedules / `N_cert` table | `truncation_Ncert.csv`, fixed-β schedule, tower schedule used `δ_N/2`. | **Erratum found and corrected** for `N_cert` and fixed-β schedule; tower schedule should be recomputed using its own exact `β_s` list (leading slope unchanged). report exact table already correct. | `COUNTEREXAMPLE` / `ERRATUM` |
| External survey (report) | No external theorem on character truncation/adaptive positivity. Yi Yu 25530047 rational-cert workflow; rStation #2/#11 unrefereed strong-coupling claims; Shoal/an external public claim no mass gap. | No new external mathematical input; adapt Yi Yu certificate-checker discipline only. | `FACT`/`CLAIMED` external |

---

## 2. Verified mathematics and exact checks

### 2.1 Theorem 1: linear positivity law with logarithmic correction (`PROVED`)

**Setup.** `c_n(β)=2I_{n+1}(β)/β=Σ_{k≥0}(β/2)^{n+2k}/[k!(n+1+k)!]>0`, `c_0=2I_1/β`, `r_n=c_n/c_0=I_{n+1}/I_1`, `a_n=(n+1)r_n>0`, `q(θ)=Σ_{n≥0}a_nχ_n(θ)=e^{βcosθ}/c_0`, `q(π)=e^{-β}/c_0`. Let `φ(t)=1+t asinh t−√(1+t²)` (`φ(0)=0`, `φ'>0`, `φ(α_*)=2`), `g=1−φ=√(1+t²)−t asinh t`.

**Lemma A (ratio bound, `PROVED`; earlier working reports).** From the positive series, each denominator shifts `(n+1+k)!→(n+2+k)!`, so
`c_{n+1}/c_n ≤ β/[2(n+2)]`, hence `a_{n+1}/a_n ≤ β/[2(n+1)]` and for `b_n=(n+1)a_n=(n+1)²r_n`,
`b_{n+1}/b_n = ((n+2)/(n+1))² r_{n+1}/r_n ≤ β(n+2)/[2(n+1)²] =: ρ_n < 1/2` whenever `n+1 > β` (in particular for `n≈α_*β`, `ρ_n→1/(2α_*)=0.2239…`). Also `a_n` and `b_n` are therefore eventually strictly decreasing.

**Lemma D (classical uniform Debye asymptotics; `PROVED` classical input).** For `α>0` in a compact subset of `(0,∞)` and `m=αβ→∞`,
\[
I_m(\beta)=(2\pi\beta)^{-1/2}(1+\alpha^2)^{-1/4}\big(e^{\beta g(\alpha)}\big)\big(1+O(\beta^{-1})\big),
\]
and `I_1(β)=(2πβ)^{-1/2}e^β(1+O(β^{-1}))`; equivalently with `n+1=m=αβ`,
\[
\log a_n=\log(\alpha\beta)-\tfrac14\log(1+\alpha^2)-\beta\varphi(\alpha)+O(\beta^{-1}),\qquad
\log b_n=2\log\beta+\log\alpha-\tfrac14\log(1+\alpha^2)-\beta\varphi(\alpha)+O(\beta^{-1}),
\]
and `log q(π)= (3/2)logβ + ½log(π/2) −2β + O(β^{-1})`. (Standard saddle point at `t=−i asinh α`; explicit error bounds are Olver/Watson Debye bounds; the `O(β^{-1})` term is all that is needed below.)

**Upper bound (`q_N>0` above threshold).** The rigorous tail certificate (`PROVED`, earlier working reports) gives
\[
\sup_\theta \frac{|q(\theta)-q_N(\theta)|}{q(\theta)}\le \delta_N(\beta)=e^\beta\sum_{n>N}(n+1)^2c_n
=\frac{1}{q(\pi)}\sum_{n>N}(n+1)^2r_n=\frac{1}{q(\pi)}\sum_{n>N} b_n.
\]
If `N` is large enough that `ρ_N<1/2`, then `Σ_{n>N}b_n ≤ b_{N+1}/(1−ρ_N)`. Take any `ε>0` and set
`N = ⌈α_*β + (c_log+ε)logβ + C_+⌉`, `c_log=1/(2 asinh α_*)`. Then `α=(N+1)/β=α_*+(c_log+ε)(logβ)/β+O(1/β)`, so by `φ'(α_*)=asinh α_*` and Taylor's theorem,
`β(2−φ(α)) = −asinh(α_*)(c_log+ε)logβ+O((logβ)²/β) = −(1/2+ε asinh α_*)logβ+O(1)`.
By Lemma D, `log(b_{N+1}/(1−ρ_N)) − log q(π) = (2−3/2)logβ + β(2−φ(α)) + O(1) = −ε asinh(α_*) logβ + O(1) → −∞`. Thus `Σ b_n < q(π)` and `δ_N<1`, hence `q_N>0` everywhere. So `N_pos(β) ≤ α_*β + (c_log+ε)logβ + C_+(ε)` eventually.

**Lower bound (`q_N` negative below threshold).** Let `N` with `N+2=αβ` satisfy `N ≤ α_*β + (c_log−ε)logβ − C_-(ε)`, so `α≤α_*− (ε logβ)/(2 asinh α_* β)+O(1/β)` and from Lemma D
\[
\log b_{N+1} - \log q(\pi) = \tfrac12\log\beta + \beta(2-\varphi(\alpha)) + O(1) \ge \varepsilon\log\beta - O(1)\to+\infty.
\]
Let `R_N=q−q_N=Σ_{n>N}a_nχ_n`.
- **N odd.** Then `N+1` is even. At `θ=π`, `χ_n(π)=(−1)^n(n+1)`, so `R_N(π)=Σ_{n>N}(−1)^n b_n = b_{N+1}−b_{N+2}+…`. Since `b_{n+1}/b_n≤ρ_{N+1}<1/2` for all `n>N`, `R_N(π) ≥ b_{N+1}(1−ρ_{N+1}) > b_{N+1}/2 > q(π)` for large β. Hence `q_N(π)=q(π)−R_N(π)<0`.
- **N even.** Then `N+1` is odd. Take `δ=3π/(2(N+2))∈(0,π)` and `θ=π−δ`. For `n=N+1`, `χ_{N+1}(θ)=(−1)^{N+1}sin((N+2)δ)/sinδ=(−1)(−1)/sinδ=+1/sinδ>0`. The remaining terms are bounded by `a_{N+2}+a_{N+3}+… ≤ (ρ/(1−ρ))a_{N+1}` (using `|sin((n+1)δ)|≤1`), so
\[
R_N(\pi-\delta)\ge a_{N+1}\Big(1-\frac{\rho}{1-\rho}\Big)\frac{1}{\sin\delta}
\ge \frac{a_{N+1}(N+2)}{3\pi}(1-2\rho)
=\frac{b_{N+1}(1-2\rho)}{3\pi}>q(\pi-\delta)
\]
for large β, because `q(π−δ)=q(π)e^{β(1−cosδ)}≤e^{βδ²/2}q(π)` and `βδ²=O(1/β)→0`, while `b_{N+1}/q(π)→∞`. Thus `q_N(π−δ)<0`.

Both parities therefore require `N ≥ α_*β+(c_log−ε)logβ−C_-` eventually. Combining upper and lower bounds and sending `ε↓0` gives
\[
N_{\rm pos}(\beta)=\alpha_*\beta+\frac{\log\beta}{2\,\mathrm{asinh}\,\alpha_*}+O(1),\qquad
\beta_{\rm fail}(N)=a_*N-\frac{\log N}{2\alpha_*\,\mathrm{asinh}\,\alpha_*}+O(1).
\]
∎

**Numerical confirmation (`NUMERICAL`).** Constants from 100-digit Decimal bisection (`checks.py` §A): `α_*=2.2334230637464415951699481613…`, `a_*=0.4477432046943028491783242409…`, `asinh α_*=1.5434046384182084479587097400…`, `c_log=0.3239591145148013748010306290…`, `c_beta=−0.1450504921227858092019319267…`; `g(α_*)+1=−1e−99`. Fits of report's 160-digit `β_pos(N)` table (N=1..280, separately by parity) give:
- even N≥128: `a=0.44776748`, `c=−0.154396`, `d=+1.28916`, max abs residual `4.49e−5`;
- odd N≥128: `a=0.44773053`, `c=−0.140164`, `d=+0.77190`, max abs residual `2.15e−5`;
both bracketing the predicted `a_*=0.44774320`, `c_beta=−0.145050`; residual `R(N)=β_pos(N)−a_*N−c_beta logN` for even N is `1.29534,1.26787,1.25391,1.24696,1.24355,1.24326` at N=`16,32,64,128,256,280` (drift `−0.0037` from 128 to 280), confirming the `O(1)` remainder. Raw output: `logs/checks_ab.log`, table `tables/asymptotic_fit.csv`.

### 2.2 Lemma T: additive truncation, what is proved and what is still open

**(T1) Linear additive lemma for the single-plaquette density (`PROVED`).** Let `f` be a bounded class function with character coefficients `f_n=∫ fχ_n dg`. Since `q_N=Σ_{n≤N}a_nχ_n` and `q=Σ_{n≥0}a_nχ_n`,
\[
E_{q_N}[f]-E_q[f]=\int f(q_N-q)\,dg=-\sum_{n>N} f_n a_n.
\]
Using `dg=(2/π)sin²θ dθ` and `|χ_n(θ)|=|\sin((n+1)θ)\sinθ|/sin²θ`, `∫|χ_n|\,dg=(2/π)∫_0^π |\sin((n+1)θ)|\sinθ\,dθ≤4/π`, hence `|f_n|≤(4/π)∥f∥∞`. By Lemma A,
\[
|E_{q_N}[f]-E_q[f]| \le \frac{4/\pi}{1-\rho_N}\,\|f\|_\infty\,a_{N+1},\qquad \rho_N=\frac{\beta}{2(N+3)}<1.
\]
If `f` is C¹ on the class angle with `L_f=sup|f'|`, integration by parts gives `|f_n|≤(2/π)(∥f∥∞+L_f)/(n+1)`, hence
`|E_{q_N}[f]-E_q[f]|≤(2/π)(∥f∥∞+L_f)\,a_{N+1}/[(N+2)(1−\rho_N)]`.
Because `a_{N+1}=(N+2)r_{N+1}` and `r_{N+1}` decays super-exponentially in `N` for fixed β (e.g. `r_{n+1}/r_n≤β/(2(n+2))`), `η_N` can be made arbitrarily small, including `o(1/n)` with `N=O(log n/loglog n)` at fixed β. This is a genuine additive `η_N·C(f)` lemma.

**(T2) Growing-N multiplicative-to-additive eigen-excess control (`PROVED` in the single-plaquette/character model; corrects an overbroad reading of report/046).** Lemma 2.1 (earlier working reports, `PROVED`): if `(1−δ)q≤q_N≤(1+δ)q` with `δ=δ_N<1`, every cube Dirichlet form/conditional variance and every generalized eigenvalue is bracketed within `(1±δ)/(1∓δ)`. Therefore if the truncated model gives `C_B^{trunc}≤ρ_n=1+2/n+1/(4n²)+…` and one imposes `δ_N≤1/(4n)`, then
`C_B^{exact}≤(1+δ)/(1−δ)ρ_n = 1+(5/2)/n+O(n^{-2})`, i.e. absolute `O(1/n)` control of the excess `C_B−1` (report: `n(C_B^exact−1)≤3.49` at n=2, `→2.5`). This requires **growing** `N` (`N=O(log n)` at fixed β, or `N=O(s)` along the tuned dyadic tower); at fixed `N`, `δ_N` is constant and multiplicative bounds indeed cannot resolve `O(1/n)`. report/046 states the obstruction without that qualifier; report and report already contain the growing-N resolution. The corrected exact `δ_N` schedule is in §2.5 (report's printed values used `δ_N/2`).

**(T3) What remains `OPEN` - actual 4D additive Lemma T.** For the actual 4D block pushforward / `(H2)` forms, `q` is not a single Wilson plaquette density: exact coarse laws are non-Wilson already at order `β^8` (`χ_2` mismatch `19β^8/884736`, crossing `x_*` at β≈1.83; `χ_3` ratio `1/27` at `β^12`; connected pair covariance zero through `t^12` per report, so the pair-cumulant route is not the obstruction), and volume uniformity multiplies single-plaquette ratios by `V`. The missing statement is an additive error `η_N→0` for the true truncated-vs-exact 4D coarse forms/eigenvalue excesses (or a multi-plaquette tail majorant uniform in volume and rung along the tuning, together with the ULBL of earlier working reports). No actual-Wilson `(H2)`, `(CB0)/(CB1)`, principal-box sign or mass gap follows from T1/T2 alone. `OPEN`.

### 2.3 Tail majorants and new exact rational certificates (`PROVED` rational arithmetic)

For `N≥1` with `ρ_N=β/[2(N+3)]<1`, the ratio bound of Lemma A yields the **closed-form geometric majorant**
\[
\delta_N(\beta)\le \Delta_N^{\rm geom}(\beta):=e^\beta c_{N+1}\left[\frac{(N+2)^2}{1-\rho_N}+\frac{2(N+2)\rho_N}{(1-\rho_N)^2}+\frac{\rho_N(1+\rho_N)}{(1-\rho_N)^3}\right].
\]
Proof: `c_{N+1+j}≤c_{N+1}\rho_N^j` (`j≥0`) by iterating `c_{n+1}/c_n≤β/[2(n+2)]≤ρ_N`, then sum `(N+2+j)²ρ_N^j` exactly. Every rational `β` makes the right side a rational upper bound (using rational upper bounds for `c_{N+1}` via its positive series and for `e^β` via Taylor with geometric remainder). Implemented in pure `Fraction` arithmetic (`checks.py` §C).

| `β` | `N` | exact rational majorant `Δ_N^{geom}` (decimal) | `δ_N<1` proved? |
|---:|---:|---:|:---:|
| 5 | 11 | `4.698399e−1` | yes |
| 10 | 22 | `8.306972e−1` | yes |
| 15 | 34 | `2.728398e−1` | yes |
| 20 | 45 | `4.076889e−1` | yes |
| 30 | 67 | `8.350481e−1` | yes |
| 50 | 113 | `1.354374e−1` | yes |
| 60 | 135 | `2.497164e−1` | yes |

Hence `q_N>0` everywhere at these `(β,N)`, unconditionally over rationals. (At `(20,44)` this simple majorant gives `1.925>1`, while `q_44>0` is separately confirmed numerically/Bernstein `NUMERICAL`; `N_tail` may exceed `N_pos` by 1-2 as report observed.) Cross-check of report's certificate: `Δ_14^{geom}(5)=2.917403e−3<10^{−2}` (`δ_14(5)` exact interval `[1.95358,1.95491]e−5` from report). Raw outputs: `logs/checks_c.log`, `tables/rational_delta_certificates.csv`.

### 2.4 Independent high-precision sign checks (`NUMERICAL`, 90-130-digit Decimal)

`checks.py` §D recomputes `r_n` by the exact continued fraction `t_k=I_{k+1}/I_k=1/(2(k+1)/β+t_{k+1})` run backwards, forms `q_N(cos x)` by Chebyshev recurrence, scans `x∈[−1,1]`, and refines by golden-section minimisation. Results reproduce the strict threshold table independently:

| β | `N_pos` | `min q_{N_pos}` | `x_min` at `N_pos` | `N_pos−1` | `min q_{N_pos−1}` | `x_min` |
|---:|---:|---:|---:|---:|---:|---:|
| 10 | 22 | `+8.9030e−8` | `−0.98670835` | 21 | `−1.2288e−7` | `−1` |
| 20 | 44 | `+4.0215e−16` | `−0.99553518` | 43 | `−2.2588e−15` | `−1` |
| 50 | 112 | `+1.5754e−41` | `−0.99928383` | 111 | `−1.5408e−41` | `−1` |

Minor numerical note: at β=50 our refined minimum of `q_112` is `+1.5754e−41` at `x≈−0.999284` vs report's report `+1.59e−41`; same sign/scale. Tables: `tables/decimal_sign_checks.csv`. These are `NUMERICAL`, not interval proofs (unlike the rational `δ_N<1` certificates above).

### 2.5 Erratum to report's `delta_N` evaluation (`COUNTEREXAMPLE` / `ERRATUM`)

`the working archive` line 120 computes
`lt = beta + logI(n + 1, beta) - lbeta + 2*log(n+1)`,
which is `log[(n+1)² I_{n+1}/β] = log[(n+1)² c_n / 2]`, not `log[(n+1)² c_n]` (`c_n=2I_{n+1}/β`). Thus every printed `delta_N` in `truncation_Ncert.csv` and the schedules generated by `delta_N()` is exactly `δ_N/2` (e.g. `δ_25(10)=3.249e−3` printed vs exact `6.497922e−3`; ratio exactly 0.5 at all matching entries; report's independent exact table already had `6.497922e−3`). Consequences:
- `N_cert` table mismatches (exact vs report): `(β=5,1e−2): 14 vs 13`; `(20,1e−2): 48 vs 47`; `(20,1e−4): 51 vs 50`; `(50,1e−8): 124 vs 123`; `(100,1e−8): 236 vs 235`; the other 10 entries coincide and all match report's exact table (`14,16,21; 25,28,33; 48,51,56; 115,118,124; 227,230,236`).
- Fixed `β=10`, target `δ_N≤1/(4n)` exact `N_req` for `n=2^j`, `j=1,2,3,4,6,8,10,12,16,20`: `24,24,25,25,26,27,27,28,30,31` (report printed `23,24,24,25,25,26,27,28,29,31`). Corrected CSV: `tables/errata_fixed_beta10.csv`, `tables/errata_Ncert.csv`; full log `logs/errata.log`.
- The tuned-tower table `tower_N_schedule.csv` was generated using a different `β_s` sequence than the simple linear approximation; because its `delta_N` is also halved, its finite `N_tail` entries should be recomputed with the exact `δ_N` at the table's own `β_s` values before reuse. Leading asymptotic `N_s/s→0.9596`, `N_pos≈0.575s`, and all qualitative conclusions of report are unaffected. report triage did not catch the missing factor 2.

---

## 3. Top three concrete attacks (actionable for next slots)

1. **Interval/Lean certificate for the full strict threshold table and Theorem 1 constants.** Extend report's exact rational Bernstein/Markov-Lukács positivity certificate at `β=20,N=44` to `β=30,50,60,100` (positivity of `q_{N_pos}`) and add certified negativity of `q_{N_pos−1}` on a rational bracket around the minimising `x` (Sturm/Bernstein interval). Pair each certificate with an independent checker and corruption test (Yi Yu Zenodo 25530047 workflow, cite-only), plus promote the §2.3 rational `δ_N<1` majorant to a full table at rational `β=1..100`. This would turn the entire `N_pos`/`N_tail` table from `NUMERICAL` to `PROVED` finite rational certificates, and provide a clean benchmark for a Lean formalization of Theorem 1 (Debye bounds + ratio estimates).
2. **Prove or refute the additive Lemma T in the exact 2D planar/toy model, then isolate the 4D obstruction.** Use T1/T2 and the corrected `δ_N` schedules to determine whether `δ_N≤1/(4n)` (growing `N`) closes the toy `C_B−1=O(1/n)` question (pin `K(β)` or only bracket `[C_B^0,ρ_n]`), and test whether a weighted `L²`/Sobolev truncation error composes to `o(1/n)`. Then state explicitly which extra estimate is missing in 4D: multi-plaquette additive tail majorant (starting from exact non-Wilson `χ_2` mismatch `19β^8/884736` and `χ_3` ratio `1/27`), volume-uniform truncation of the actual coarse law, and the fibre gap `λ_{⊥,j}`; verify against report's corrected series (no `t^8/288` pair term; pair covariance zero through `t^12`).
3. **Sharpen the asymptotic theorem to explicit constants and parity.** Our proof gives `O(1)` in `N_pos(β)=α_*β+c_log logβ+O(1)`. Derive explicit `β_0` and constants `C_±` using quantitative Debye error bounds (or eigenfunction bounds for `I_ν`), and compute the even/odd limiting constants `d_even≈1.24`, `d_odd≈0.77` in `β_pos(N)=a_*N+c_beta logN+d_{parity}+o(1)` (fitted from report table). Also optimize the tail majorant (`Δ_N^{geom}` vs exact tail; or use sum of last K terms + geometric tail) to reduce the `N_tail−N_pos` gap and certify `δ_{N_pos}<1` where possible. A successful explicit-constant theorem would supply fully certified thresholds for all `β≥β_0` and close the remaining `PROOF SKETCH` gap in report/039.

---

## 4. Files and reproduction

All files are in `the working archive` (pure Python 3 stdlib; no external packages; no shared files edited):
- `REPORT.md` - this report.
- `checks.py` - independent checks (sections A constants, B asymptotic fit vs report table, C exact rational `δ_N<1` certificates, D Decimal sign checks, E Lemma T constants and schedule comparison). Run e.g. `python3 the working archive c`, `.../checks.py d`, `.../checks.py e`, `.../checks.py ab`.
- `errata_w36043.py` - exact-term `δ_N` recomputation and comparison with report saved tables; writes `logs/errata.log`, `tables/errata_*.csv`.
- `fit_asym.py`, `odd_resid.py` - exploratory fit helpers.
- Logs: `logs/checks_ab.log`, `logs/checks_c.log`, `logs/checks_d.log`, `logs/checks_e.log`, `logs/errata.log`.
- Tables: `tables/asymptotic_fit.csv`, `tables/rational_delta_certificates.csv`, `tables/decimal_sign_checks.csv`, `tables/schedule_fixed_beta10.csv`, `tables/errata_Ncert.csv`, `tables/errata_fixed_beta10.csv`, `tables/errata_tower_schedule.csv`.

**Cross-reference credits (internal):** report/039/040/041/042/043/044/045/046; report R4 card; report/294 triage; report external survey/handoff. **External credits:** Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim/YM package pin `319ecd5`; Yi Yu Zenodo 25530047 (cite-only, no licence); rStation papers #2/#11 (unrefereed, cite-only); as catalogued in report.

**Public submission:** `the working archive` submitted to the private inbox via `submit_public.py --wave report --slot report --theme block` for integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` review (see submission manifest). No direct edits to `the public repository`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
