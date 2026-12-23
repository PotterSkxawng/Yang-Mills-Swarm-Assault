# report - R2 Referee/Replication: Opening 8 (R4 adaptive certified character truncation)

**Slot:** report (R2 Referee/Replication) · **Wave:** report · **Date:** 2026-12-23
**Scope:** independently replicate and referee Opening 8 (R4 adaptive certified character truncation) of `NEXTGEN_SWARM_W37.md`, arising from report Opening 5 / R4: rigorize the linear positivity law `N_pos(β) ~ α_* β`, test/prove an additive truncation Lemma T, produce high-precision crossing thresholds and tail majorants, and check statement fidelity and labels of report/039/041/042/043/044/045/046.

**Labels used on mathematical claims:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every result below is about the **single-plaquette SU(2) Wilson character density**, the **2D planar exact RG**, or a **formal one-step / reduced model**. **No actual 4D SU(2) Wilson `(H2)`, `E`, principal-box sign, or mass-gap statement is proved here** (Clay problem remains `OPEN`; report survey confirms no external input changes this).

---

## 0. Verdict card

| Question | Verdict | Label |
|---|---|---|
| Exact strict thresholds `N_pos` at β=10, 50, 100 | **Exact rational certificates:** `N_pos(10)=22`, `N_pos(50)=112`, `N_pos(100)=224` (negativity witness `q_{N-1}(π)<0` + tail certificate `δ_N<1`, exact dyadic intervals; two independent checkers; 3/3 corruption tests rejected). | **PROVED** (exact rational, finite β) |
| `N_pos(20)` | Exact rational bracket `44 ≤ N_pos(20) ≤ 45` (`q_43(π)<0`, `δ_45<1`); high-precision `q_44>0` (`min q_44 = +4.021e-16`) gives `N_pos(20)=44`. | bracket **PROVED**; value 44 `NUMERICAL` |
| Tolerance-defined `N_pos` at β=20,50,100 (`36,56,78`) | **COUNTEREXAMPLE to strict positivity:** high-precision minima are `-1.3588e-11`, `-1.7259e-11`, `-4.4668e-11` (<0). True strict thresholds `44,112,224`; earlier tables' `N_pos~0.8-1.1β` reading is a tolerance artifact. | **COUNTEREXAMPLE** / replicated `NUMERICAL` |
| Leading positivity law `N_pos(β) ~ α_* β`, `α_*=2.233423063746441595…` root of `g(α)=√(1+α²)−α asinh α=−1` | Replicated to 70 digits (`α_*` exact rational bracket `[2.233423063746441, 2.233423063747441]` proved by `g(lo)>−1>g(hi)`). Derivation uses classical uniform Debye expansion + boundary-layer estimate; report labels mixed (`PROOF SKETCH WITH GAPS` vs `PROVED leading`). | **PROVED-CONDITIONAL** (on classical Debye bounds); exact algebra/finite certificates **PROVED** |
| Refined asymptotics with log term and constants | Derived and numerically confirmed: with `s=1/(2 asinh α_*)=0.3239591145…`, `C_tail=2α_*²(1+α_*²)^{-1/4}/(√(2π)(1−λ))=3.23552`, `λ=√(1+α_*²)−α_*=0.21365245`: `N_tail(β)=α_*β+s logβ−1.2392+o(1)`; even-parity continuous threshold `N_even=α_*β+s logβ−2.5096+o(1)`; odd parity `N_odd=α_*β+s logβ−1.5204+o(1)`; `N_pos` = smallest admissible integer (even asymptotically); `N_tail−N_pos ∈ {0,1,2}` asymptotically with continuous gap `1.2704`. Confirmed by `β_fail(N)` even thresholds `N=32..512` (residuals converge to `C_even+1=-1.5096` within 0.004 at N=512; log slope `-0.14746` vs theory `-0.14505`) and `N_tail` up to β=8000. | **PROOF SKETCH WITH GAPS** + **NUMERICAL** |
| Additive truncation Lemma T | Proved two precise single-plaquette/2D-model forms: **T1** additive Fourier-exactness (`E_{q_N}[χ_m]=E_q[χ_m]` exactly for `m≤N`; error `Σ_{n>N}(n+1)r_n \hat f_n`, `≤Σ_{n>N}(n+1)|\hat f_n|` independent of β) and **T2** adaptive multiplicative→additive `O(1/n)` certificate in 2D trial sector (`δ_N≤1/(4n) ⇒ n(C_B^{exact}−1)≤122/35<3.49`). No uniform-across-f β-independent η exists (T3). **Full 4D non-Wilson volume-uniform Lemma T remains OPEN.** | T1,T2,T3 **PROVED** (T2 conditional on 2D trial `C_B^{trunc}≤ρ_n`); 4D `OPEN` |
| Tuned schedule `β_k=s k`, relative error `≤2^{-k}` | **ERRATUM to report §3:** linearised `N≈α_*s k+k log2/asinh(α_*)=1.0242k` is wrong because `log(1/ε)/β=log2/s=3π²/11` is O(1) along tuning. Exact nonlinear balance gives `α_tower` solving `g(α)+1=−3π²/11`, `α_tower=3.7263014`, slope `α_tower s=0.959567k` (confirmed: `N_delta(2^{-k})/k=0.9625` at k=160; report §3.2 got 0.9596 correctly). Positivity alone needs `N_pos≈0.57513k`. | Exact arithmetic **PROVED**; numerical convergence `NUMERICAL`; report slope **COUNTEREXAMPLE/ERRATUM** |
| External comparators (Yi Yu Zenodo 25530047; rStation #2/#11) | **Adapted workflow only:** exact rational certificates + two independent checkers + corruption tests (Yi Yu format; no licence, cite only; no SU(3) content used). rStation #2/#11 fixed-spacing strong-coupling LSI/forced-Hessian claims are unrefereed/no explicit licence and are **not** used or independently verified; neither supplies 4D weak-coupling input. report survey verified no external theorem closes `E/H1/H2/P`. | External `CLAIMED`, no bearing on R4 theorems |
| top-tier / a breakthrough? | **NO.** Finite-q and single-plaquette rigorous certification + asymptotic/errata; all actual 4D Wilson targets remain `OPEN`. | - |

---

## 1. Setup, conventions, and source audit

SU(2) class angle `θ∈[0,π]` has normalized measure `(2/π) sin²θ dθ`; characters `χ_n(θ)=sin((n+1)θ)/sinθ=U_n(cosθ)`, `d_n=n+1`, orthonormal `∫χ_nχ_m dg=δ_nm`. With `c_n(β)=2I_{n+1}(β)/β>0`, `c_0=2I_1/β`, `r_n=I_{n+1}/I_1=c_n/c_0`,
\[
q(\theta)=\frac{e^{\beta\cos\theta}}{c_0(\beta)}=\sum_{n\ge0}(n+1)r_n\chi_n(\theta),\qquad
q_N(\theta)=\sum_{n=0}^{N}(n+1)r_n\chi_n(\theta).
\]
`q_N≥0` is tested on `[0,π]` (equivalently `P_N(x)=Σ a_n U_n(x)≥0` on `[-1,1]`). Following the source convention, `N_pos(β):=min{N≥1:q_N≥0}` (q_0=1 is positive; the N≥1 convention matters at β≤1: `N_pos(1)=1`). Tail certificate:
\[
\delta_N(\beta):=e^\beta\sum_{n>N}(n+1)^2 c_n(\beta),\qquad q_N>0\ \text{if}\ \delta_N<1;
\]
proof: `c_{n+1}/c_n=Σ` termwise `≤β/(2(n+2))` (from the positive Bessel series), `|χ_n|≤n+1`, and `q≥e^{-β}/c_0`. This gives the multiplicative Lemma 2.1 comparison `[(1−δ)/(1+δ),(1+δ)/(1−δ)]`.

**Source audit (read-only):**
- report (B1): first high-precision `N_pos~α_*β` scan; labels `PROOF SKETCH WITH GAPS + NUMERICAL`; contains **wrong** linearised tuning slope `1.024k` and stale series/pair quotes (already flagged by report); its `N_tail=N_pos+{0,1,2}` observation for β≤60 is independently confirmed and here explained asymptotically.
- report (B2): strict table `44,66,112,134,224` at β=20,30,50,60,100 (all independently replicated); Gauss-SU(2) positive quadrature (single-plaquette closure; high-character tail uncontrolled).
- report (B3): double-precision `β_fail(N)` wrong for N≥35 (report); our high-precision even thresholds agree with report and extend to N=512.
- report (E1): Bernstein positivity certificate for `N_pos(20)=44` (not re-run; our exact bracket {44,45} + high-precision `q_44>0` agrees).
- report (E2): quantifier/consumer/circularity audit; Prop. 1 `K_N(2π/(N+2))=−(N+2)/(4 sin²(π/(N+2)))<0` (verified analytically; fixed-N failure). Its blanket "multiplicative cannot certify `O(1/n)`" needs the fixed-N qualifier - see §5 errata.
- report (E3): strict thresholds, asymptotic `a_*=0.447743204694303=1/α_*`, even/odd threshold slope, adaptive schedules, nonlinear tower slope `0.9596` (correct), non-Wilson mismatch, two-loop remainder. We replicate its numbers and correct a ≤1-index discrepancy in its `N(δ≤1/(4n))` table.
- report (R1): strict-vs-tolerance audit; its strict `N_pos(50)=110` was wrong (`q_110/q_111` missed); report corrected to 112, our exact certificate confirms 112.
- report (R2): referee card; corrected series `E[χ_1]` etc and refuted pair `t^8/288`; labels Opening 5 `OPEN`.
- report (S): synthesis; `N_pos` tolerance correction; Lemma T/Lemma P open targets.
- report R4 card; report survey (external state; no new 4D input).

---

## 2. Exact rational certificates (finite β, rigorous; Yi Yu-style workflow)

External workflow credit: **Yi Yu, Zenodo 25530047** (2026-12-22; no licence listed → cite only; SU(3) plaquette β=6 bounds; exact rational certificates, two checkers, corruption tests). We adapt only the certificate/checker packaging to SU(2) character truncation; no SU(3) data or code copied. **rStation #2/#11** (AI-generated preprints, no explicit licence, unrefereed) are cited only as external comparators; their LSI/forced-Hessian claims are not used or replayed.

**Certificate design (`make_certificates.py`, `certificates.json`, `verify_certificates.py`):**
1. Exact rational bracket for `α_*`: `lo=2233423063746441/10^15`, `hi=2233423063747441/10^15`; exact Fraction `sqrt/ln/asinh` interval arithmetic proves `g(lo)>−1>g(hi)`; `g'(α)=−asinh α<0` gives uniqueness.
2. Backward dyadic fixed-point interval recursion for `t_n=I_{n+1}/I_n=1/(2(n+1)/β+t_{n+1})` starting from the rigorous crude bracket
   `1/(2(M+1)/β+β/(2(M+2))) ≤ t_M ≤ β/(2(M+1))`, outward-rounded to denominator `2^B`; products give `r_n∈[lo_n/2^B, hi_n/2^B]`. Convergence of the backward interval recursion is rigorous (monotone contraction; verified widths ~1e-122 relative at B=700).
3. **Negativity witness:** exact interval evaluation of `q_{N-1}(π)=Σ_{n≤N-1}(−1)^n(n+1)^2 r_n` (odd `N-1` minima occur at `θ=π`; for even N-1 in β=20 we use N-1=43 odd too) proves `q_{N-1}(π)<0 ⇒ N_pos≥N`.
4. **Positivity certificate:** exact rational upper bound
   `δ_N ≤ e^β c_{N+1}[(N+2)^2 + Σ_{j≥1}(N+2+j)^2 q^j]`, `q=β/(2(N+3))`, with exact rational positive-series bounds for `c_0`, `e^β` and closed-form geometric sums. `δ_N<1 ⇒ q_N>0 ⇒ N_pos≤N`.

**Results (`certificates.log`, `verify.log`; 11/11 checks PASS, 3/3 corruptions rejected):**

| β | `N_pos` | `q_{N-1}(π)` interval upper | `δ_N` exact upper | Lemma T/δ margins |
|---:|---:|---:|---:|---|
| 10 | **22** | `-1.2287650281633715e-07` (<0) | `0.8306972277` (<1) | exact `N_pos(10)=22` |
| 50 | **112** | `-1.5407721569939551e-41` (<0) | `0.6412889195` (<1) | exact `N_pos(50)=112` |
| 100 | **224** | `-1.101943921212612e-84` (<0) | `0.5433315640` (<1) | exact `N_pos(100)=224` |
| 20 | **44** (bracket) | `q_43(π)=-2.26e-15` (<0) | `δ_45≤0.4077` (<1) | exact `44≤N_pos(20)≤45`; `min q_44=+4.021e-16` (`NUMERICAL`) ⇒ 44 |

Checker 1 re-derives the `r_n` intervals from scratch in exact dyadic integer arithmetic and verifies the two inequalities exactly; Checker 2 independently computes `r_n` by 160-300-digit Miller recurrence/Clenshaw and verifies every stored interval contains the Decimal value and signs agree. Corruptions (`β:10→11`, `N:112→110`, flipped `q_upper` sign) are all rejected (`verify.log`). **`N_pos(10)=22, N_pos(50)=112, N_pos(100)=224` are therefore `PROVED` without floating-point dependence** (to the stated roundoff-free rational inequalities, with the standard Bessel/character identities).

*Limitation:* for β=20, exact rational positivity of `q_44` (min ~4e-16, degree-44 polynomial) was not converted to an exact SOS/Bernstein certificate in this slot; bracket {44,45} is exact and 44 is high-precision. For general β, `N_pos` is decided by interval recursion/minimisation (`NUMERICAL`), not rational-certified.

---

## 3. Refined asymptotics: same log coefficient for `N_pos` and `N_tail`, constant gap `∈{0,1,2}`

Let
\[
g(\alpha)=\sqrt{1+\alpha^2}-\alpha\,\mathrm{arsinh}\,\alpha,\quad g(\alpha_*)=-1,\quad
\alpha_*=2.23342306374644159516994816130063588996142905713926455457\ldots,
\]
\[
\lambda=\sqrt{1+\alpha_*^2}-\alpha_*=e^{-\mathrm{arsinh}\,\alpha_*}=0.213652452390\ldots,\quad
s:=\frac{1}{2\,\mathrm{arsinh}\,\alpha_*}=0.32395911451480137480\ldots
\]
and `c_0=4.493409457909064…` the first positive root of `tan c=c` (`|sin c_0|/c_0=0.217102…`).

**Derivation (Debye + boundary-layer Abel; `PROOF SKETCH WITH GAPS`).** Uniform Debye asymptotics (classical, real positive argument/order):
`I_ν(β)~(2πβ)^{-1/2}(1+α²)^{-1/4} exp(β g(α))`, `α=ν/β`, with `O(1/β)` relative error. Then:
- `q(π)=e^{-β}/c_0≈√(π/2) β^{3/2}e^{-2β}`.
- **Tail `δ_N`:** dominated by first term `e^β(N+2)^2 c_{N+1}≈ C_tail β^{1/2}e^{β(g(α)+1)}` with `α=(N+2)/β` and
  `C_tail=2α_*²(1+α_*²)^{-1/4}/(√(2π)(1−λ))=3.235518…`. Setting `δ_N=1` and using `g'(α_*)=−asinh α_*` gives
  `N+2=α_*β+s logβ+log(C_tail)/asinh α_*+o(1)`, hence
  \[
  N_{\rm tail}(\beta)=\alpha_*\beta+s\log\beta-1.23922\ldots+o(1)
  \]
  (`N_tail` is the ceiling; so `N_tail−α_*β−s logβ∈[−1.239,−0.239]+o(1)`).
- **Even N boundary layer:** `q_N`'s negative dip for even N occurs at `θ=π−c_0/N`, where `T_N(θ)=Σ_{n>N}(n+1)r_nχ_n(θ)` has magnitude
  `N² r_N |sin c_0|/c_0·λ/(1+λ)` with `r_N=I_{N+1}/I_1`, `ν=N+1`. Balancing with `q(π)` gives prefactor
  `C_e=α_*²(1+α_*²)^{-1/4}(|sin c_0|/c_0)λ/((1+λ)√(π/2))=0.0972969…` and
  \[
  N_{\rm even}^{\rm cont}(\beta)=\alpha_*\beta+s\log\beta-2.50964\ldots+o(1)
  \]
  (since `N+1=α_*β+s logβ+log C_e/asinh α_*`).
- **Odd N:** `q_N(π)` is negative for odd N when `T_N(π)>q(π)`; first alternating term `(N+2)^2 r_{N+1}/(1+λ)` (ν=N+2) gives
  `C_o=α_*²(1+α_*²)^{-1/4}/((1+λ)√(π/2))=2.096351…` and
  \[
  N_{\rm odd}^{\rm cont}(\beta)=\alpha_*\beta+s\log\beta-1.52041\ldots+o(1).
  \]
- Since `N_odd^cont−N_even^cont→0.9892∈(0,2)`, the smallest admissible integer is asymptotically the smallest **even** integer above `N_even^cont`; therefore
  \[
  N_{\rm pos}(\beta)=\alpha_*\beta+s\log\beta-2.50964\ldots+o(1)
  \]
  with the O(1) error absorbed in rounding to the next even integer, and `N_pos(β)` is even for all sufficiently large β (observed: `N_pos(20)=44`, 50→112, 100→224, 200→446, 500→1118, 1000→2234, 2000→4468, 4000→8934).
- `N_tail−N_pos`: `N_tail=ceil(t_tail)`, `N_pos` is the smallest even integer `>t_even`; since `t_tail−t_even→1.2704`, necessarily `N_tail−N_pos∈{0,1,2}` for all large β (and by direct table for all tested β≤2000). Thus report's finite-β observation is an asymptotic theorem-level phenomenon (under the boundary-layer asymptotics), not a finite coincidence.

**Numerical confirmation (`run_highprec.py` → `highprec.log`, `run_betafail.py` → `betafail.log`, `check_beta4000.py`):**

1. `β_fail(N)` for even N (continuous threshold where `min_θ q_N=0`, high precision):
   | N | 32 | 64 | 128 | 256 | 512 |
   |---:|---:|---:|---:|---:|---:|
   | `β_fail` | 15.09294423 | 29.30622402 | 57.85430230 | 115.06147945 | 229.58152821 |
   | `N+1−α_*β−s logβ` | −1.58823 | −1.54747 | −1.52774 | −1.51830 | −1.51381 |
   | theory `log C_e/asinh=−1.5096` | - | - | - | - | converges |
   Last-two log slope in `β_fail−N/α_*` = `−0.14746` vs theory `−1/(2α_* asinh α_*)=−0.14505` (LS over last 3: `−0.14872`, pre-asymptotic). New values N=256,512 extend report's N≤128 table.
2. `N_tail` residual `N_tail−α_*β−s logβ`: β=200 `−0.401`, 500 `−0.725`, 1000 `−0.661`, 2000 `−0.309`, 4000 `−0.379`, 8000 `−0.296`; all lie in the predicted ceiling interval `[−1.239,−0.239]` (`checks.py` PASS).
3. `N_pos` residual `N_pos−α_*β−s logβ`: β=200 `−2.401`, 500 `−0.725`, 1000 `−1.661`, 2000 `−1.309`, 4000 `−2.379` (N=8934: computed `q_8932<0<q_8934`), all bounded in `[−2.510,−0.510]` as predicted; 500 is `N_pos=N_tail`, 4000 `N_pos=8934,N_tail=8936` (`diff=2`).
4. Table of strict thresholds (replicated): `N_pos(1,2,3,5,8,10,15,20,30,50,60,100)=(1,2,4,10,16,22,32,44,66,112,134,224)`; `N_tail=(2,4,6,11,18,22,34,45,67,112,135,224)`; differences `∈{0,1,2}` all tested β≤2000 (`checks.py` PASS). Tolerance-defined `N_pos(20,50,100)=(36,56,78)` have strictly negative minima (`−1.3588e-11, −1.7259e-11, −4.4668e-11`).
5. Tuning (`s_tune=11ln2/(3π²)=0.2575118068`): `α_tower=3.726301407656` solves `g(α)+1=−3π²/11`; `α_tower s_tune=0.959567`. At k=10,20,40,80,160, `N_δ(2^{-k})=(64,69,79,98,154)` → `N/k=6.40,3.45,1.975,1.225,0.9625` converging to `0.9596`, NOT `1.0242`; `N_pos(β_k)/k=(0.400,0.500,0.550,0.575,0.575)→α_*s_tune=0.57513`.

**Label caution:** the leading identity `N_pos/N_tail ∼ α_*β` is `PROVED-CONDITIONAL` on classical uniform Debye bounds (not re-proved with explicit error constants here); the refined second-order law with explicit `s logβ` and constants is `PROOF SKETCH WITH GAPS` (boundary-layer Hessian/Abel uniform-error treatment not written in full) plus strong `NUMERICAL` confirmation. report's "PROVED leading" should be read as "leading constant from classical Debye + saddle balance", not as a fully unconditional theorem; report's `PROOF SKETCH WITH GAPS` label was the more honest one.

---

## 4. Additive truncation Lemma T

**T1 (Fourier-exact additive truncation; `PROVED`).** For a class function `f(θ)=Σ_{n≥0}\hat f_nχ_n(θ)` with absolutely convergent character expansion, `\hat f_n=∫fχ_n dg`:
\[
E_q[f]=\sum_{n\ge0}(n+1)r_n\hat f_n,\qquad E_{q_N}[f]=\sum_{n=0}^{N}(n+1)r_n\hat f_n,
\]
\[
E_{q_N}[f]-E_q[f]=-\sum_{n>N}(n+1)r_n\hat f_n,\qquad
\big|E_{q_N}[f]-E_q[f]\big|\le \sum_{n>N}(n+1)r_n|\hat f_n|\le \sum_{n>N}(n+1)|\hat f_n|.
\]
Consequences: (i) for every character polynomial of degree `≤N` (`f∈span{χ_0,…,χ_N}`), the truncation error is **exactly zero** (all character moments up to degree N are reproduced exactly, not merely within `1±δ_N`); (ii) the additive constant `C(f)=Σ_{n>N}(n+1)|\hat f_n|` is independent of `β` and decays faster than any power for smooth `f`; (iii) this is genuinely additive, not the multiplicative `O(δ_N)` of Lemma 2.1. **Scope:** single-plaquette functional; for multi-plaquette/4D block laws the analogous statement is blocked by the non-Wilson/multi-plaquette tail (`OPEN`).

**T2 (adaptive multiplicative→additive `O(1/n)` certificate in 2D trial sector; `PROVED` conditional on `C_B^{trunc}≤ρ_n`).** If the trial bound `C_B^{trunc}(n)≤ρ_n=4n(n+2)/(4n²−1)` holds and `δ_N≤1/(4n)`, then Lemma 2.1 gives
\[
C_B^{\rm exact}(n)\le \frac{1+\delta}{1-\delta}\rho_n=\frac{4n+1}{4n-1}\cdot\frac{4n(n+2)}{4n^2-1},\qquad
n(C_B^{\rm exact}-1)\le R(n):=\frac{40n^3+12n^2-n}{16n^3-4n^2-4n+1}.
\]
Exact algebra: `R(2)=122/35=3.485714<3.49`, `R(n)→5/2`, and `R'(n)` has numerator `−352n^4−288n^3+68n²+24n−1<0` for all `n≥1`; hence `R(n)≤122/35` for all `n≥2` (`checks.py` PASS). Thus **allowing `N` to grow with `n`** lets the multiplicative Lemma 2.1 itself certify an additive `O(1/n)` excess; at β=10 the minimal `N` for `δ_N≤1/(4n)` is `24,25,27,28,30,31` at `n=2,8,256,4096,65536,1048576` (`adaptive_schedule.log`), and for the `3/(16n²)` budget of report: `24,25,26,27,28,29,30,31,33` at powers of two up to 4096 (matches report exactly). At β=10,N=25: `δ_25=6.497922e-3`; `C_B^0(16)=0.99740260`; multiplicative interval `[0.984524,1.010449]` width `2.59e-2` vs signal `2.60e-3` (fixed N fails).

**T3 (no uniform-in-f, β-independent additive η at fixed N; `PROVED`).** For `f=χ_{N+1}`, `E_{q_N}[f]=0` and `|E_q[f]|=(N+2)r_{N+1}→N+2` as `β→∞` (`r_n→1` for fixed n). Hence no constant `η_N` independent of `f,β` works; Lemma T must carry an `f`-dependent `C(f)` and/or adaptive `N=N(β,n)`. This is consistent with the fixed-N positivity obstruction `K_N(2π/(N+2))<0`.

**What remains `OPEN`:** an additive Lemma T for the **actual 4D non-Wilson intermediate block laws**, uniform in torus volume and along the dyadic tower (the ULBL/fibre-gap target `C_{B,j}^{min}−1≤K/n_{j-1}`); T1/T2 are single-plaquette/2D-trial statements and do **not** imply `(H2)_diag`, terminal landing, or a mass gap. In particular replacing `q` by the exact coarse non-Wilson law at `β_eff=O(1)` still lacks a positive tail majorant (the `χ_2` mismatch `19β^8/884736` reaches `x_*` at `β=1.8309`; report/045).

---

## 5. Errata and statement-fidelity findings (for integrator)

1. **report §3 tuning slope `1.024k` is wrong (COUNTEREXAMPLE/ERRATUM).** Along `β_k=s k` with relative error `2^{-k}`, the exact leading balance is nonlinear: `g(α_tower)+1=−ln2/s=−3π²/11`, `α_tower=3.7263014`, giving `N≈α_tower s k=0.959567k`, not `α_*s k+kln2/asinh(α_*)=1.024236k`. report §3.2/§0 item 3 already had the correct `0.95957`; public text should cite 0.9596 (and note fixed-ε positivity cost 0.5751k).
2. **Asymptotic labels:** report calls the leading asymptotic `PROVED`; report/039 call it `PROOF SKETCH WITH GAPS`/`NUMERICAL`. The honest reconciliation: classical uniform Debye expansion makes the leading saddle balance rigorous modulo standard Debye error bounds (`PROVED-CONDITIONAL`); the boundary-layer lower bound and the explicit log term/constants derived here are `PROOF SKETCH WITH GAPS` + `NUMERICAL`. Do not cite `N_pos~α_*β` as an unconditional `PROVED` theorem without naming the Debye input.
3. **Multiplicative-vs-additive blanket claim:** report §0/§6, report §3, report §2 say "multiplicative `(1±δ_N)` cannot resolve `O(1/n)`". Qualify: true at **fixed N**; with adaptive `N` (R4 itself), `δ_N≤1/(4n)` suffices in the 2D trial sector (`T2`, `N=O(β+log n)`/nonlinear tower). report §3.2 already makes this correction; public summaries should adopt it.
4. **report §3.2 `N(δ≤1/(4n))` table:** exact-sum values at `n=2,8,256,4096,65536,1048576` are `24,25,27,28,30,31`, vs quoted `23,24,26,28,29,31` (≤1 difference at four entries; likely surrogate/rounding). report's `3/(16n²)` values match exactly; conclusions unchanged.
5. **`N_pos` tolerance vs strict:** values `36,56,78` at β=20,50,100 are strictly negative densities; correct strict values `44,112,224` (`20` exact bracket + high precision; `50,100` exact rational certificates). report's strict `N_pos(50)=110` is wrong (report corrected to 112; our exact certificate confirms 112).
6. **`N_tail=N_pos+{0,1,2}`:** supported; now given an asymptotic explanation (`N_tail−N_pos∈{0,1,2}` from `t_tail−t_even→1.2704` and parity rounding). No log-growing gap: both `N_pos` and `N_tail` carry the **same** `+s logβ` term (`s=0.3239591`). Earlier internal conjecture of a growing `0.648logβ` gap is refuted by the corrected factor `(n+1)` in `χ_n` and by `β_fail(N)` data.
7. **earlier working reports odd/even slope:** even-parity `β_fail(N)=N/α_*−(s/α_*)logN+O(1)` with `−s/α_*=−0.14505`; observed slope over N=256→512 `−0.1475`. Mixed-parity fits (report fit `−0.1882` over N≥16) average opposite-parity constants/slopes and should not be quoted as the asymptotic log coefficient without separating parity.
8. **External:** rStation #2/#11 fixed-spacing LSI/forced-Hessian windows (`β_W<1/8`, `9/56`) are unrefereed/no explicit licence; no independent verification in this slot; not used. Yi Yu Zenodo 25530047 used only as certificate-workflow template; no SU(3) bounds or files copied (no licence). report survey: no new external 4D input; all actual-Wilson `E/H1/H2/P` remain `OPEN`.

---

## 6. What would close Opening 8 / remaining OPEN items

1. **Rigorous boundary-layer theorem (`OPEN` for full `PROVED`):** write explicit uniform Debye/Laplace error bounds and uniform Abel summation for `T_N(π−c/N)` and `T_N(π)` for both parities to convert the `PROOF SKETCH` of §3 into an explicit-error `PROVED` theorem (`N_pos`, `N_tail`, constants `C_e, C_o, C_tail`). Also prove the exact rational/Bernstein positivity certificate for `q_44(20)` (currently exact bracket {44,45}).
2. **Lemma T for actual 4D (`OPEN`):** volume-uniform additive truncation/positivity for the exact non-Wilson intermediate coarse laws along the dyadic tower (ULBL + non-Wilson tail majorant), plus uniform fibre gap `λ_perp,j`; without this, R4 remains a single-plaquette/2D-model certification method, not an actual-Wilson closure.
3. **General adaptive no-go (`OPEN`):** extend fixed-N positivity failure (`PROVED`, `K_N(2π/(N+2))<0`) to arbitrary adaptive finite-dimensional closures (not only character cutoffs) with error `< x_*`/`1/8192` along tuning, or show the non-Wilson tail forces failure.
4. **Gauss-SU(2) closure scope (`OPEN`):** `M`-node quadrature is positive and exact through character degree `2M−1` (report; replicated conceptually) but high-character/non-Wilson tail error is uncontrolled; no uniform coupled tensor-RG theorem.
5. **Actual 4D Wilson `(H2)_diag`, `(CB0)/(TL)`, `(B_tun)`, `E`, mass gap:** all remain `OPEN`; this slot proves no actual-4D input.

---

## 7. Files, reproducibility, and public submission

All files under `the working archive` (pure Python 3 stdlib):
- `su2_core.py` - Decimal Miller/Clenshaw high-precision core; exact dyadic fixed-point interval recursion; exact rational `sqrt/ln/asinh/g` bounds and `δ_N` upper bounds.
- `make_certificates.py` → `certificates.json`, `certificates.log` - exact rational certificates (α bracket; `N_pos(10)=22`, `50=112`, `100=224`; β=20 bracket {44,45}).
- `verify_certificates.py` → `verify.log` - independent exact checker, arbitrary-precision Decimal checker, 3 corruption tests (`11/11 PASS`, `OVERALL: PASS`).
- `run_highprec.py` → `highprec.log`, `tables_highprec.json` - constants, strict/tolerance table, tail/N_pos residuals, large-β targeted sign checks, tuning schedule.
- `run_betafail.py` → `betafail.log`, `betafail.json` - high-precision even `β_fail(N)` for N=32..512 and log-slope fit.
- `check_beta4000.py` → `beta4000.log` - N=4000 sign check (`N_pos=8934`, `N_tail=8936`).
- `adaptive_schedule.py` → `adaptive_schedule.log` - β=10 adaptive `δ_N≤1/(4n)`, `3/(16n²)` schedules and multiplicative interval example.
- `checks.py` → `checks.log` - **27/27 PASS**: constants, tuning slope, Lemma T2 rational algebra/monotonicity, asymptotic-constant checks, `β_fail` residuals, ceiling intervals, `N_tail−N_pos∈{0,1,2}`, tolerance values, T1/T3 statements, certificate log gate.

Commands (from `the working archive`): `python3 make_certificates.py && python3 verify_certificates.py`; `python3 run_highprec.py` (~27 s); `python3 run_betafail.py` (~17 s); `python3 checks.py`; `python3 adaptive_schedule.py`.

**Public submission:** `submit_public.py --wave report --slot report --theme block --src the working archive --dest research/ADAPTIVE_CHAR_TRUNCATION_W37-074.md` (see `public_submission.log` / integrator inbox; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; `the public repository` untouched).

### Credits
- Internal: report/039/040/041/042/043/044/045/046, report, report, report; report external survey.
- External: Yi Yu, Zenodo `25530047` (2026-12-22; no licence; cite only; exact rational certificate workflow adapted); rStation papers #2/#11 (`https://rstation.ai/problems/yang_mills/papers`, AI-generated, unrefereed, no explicit licence; cite only, unverified, no input); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, unlicensed); KITP statements 3-4; CMI Clay page (`Unsolved`, fetched in report snapshot). No external theorem supplies an actual 4D Wilson step; all external claims remain `CLAIMED`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
