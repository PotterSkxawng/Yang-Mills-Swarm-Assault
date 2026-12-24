# Floor-compatible principal sequences: variable-block classification, endpoint discontinuities, and an analytic-in-`s` ray-only counterexample

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact arithmetic, all `s>0`): for `T_N=floor(Ns)`, `theta={Ns}`, and any integer block factors `L_j>=2`, `N_{j+1}=L_j N_j`, `P_K=N_K/N_0`, exact `K` consecutive block-spin steps hold iff `P_K theta<1`; the maximal exact-chain length from `N_0` is `<= ceil(-log_2 theta)-1` (attained by `L_j=2`). An infinite exact chain exists iff `N_0 s in Z` (rational `s=p/q` and `q|N_0`); no variable-`L` chain rescues irrational or non-lattice bases.
  2. `PROVED` (exact arithmetic): fixed-`L` *eventual* incremental compatibility holds iff the reduced denominator of `{N_0 s}` is a power of `L`. This differs both from all-`K` cumulative compatibility (`N_0 s in Z`) and from cumulative-defect growth: `s=7/10,L=2,N_0=5` has `T_5=3,T_10=7 != 2T_5` at step 0 but `T_{20}=14=2T_{10}`, `T_{40}=28=2T_{20}`, ... for all later steps, while the cumulative defect `D_K=2^{K-1}` grows and `D_K/T_{N_K}->1/7`.
  3. `PROVED` (topology/rational arithmetic): for fixed `(N_0,L,K)`, the compatible set `{s:{N_0 s}<L^{-K}}` is a union of left-closed/right-open intervals with jump discontinuities at every `s=(m+L^{-K})/N_0`; at the endpoint the defect is exactly `1`. The witness `s=7/10` is precisely the endpoint `m=3,N_0=5,L=2,K=1`, while `s=699/1000` is exact (`T_5=3,T_10=6`). For irrational `s`, exact chains of every finite length exist (density `L^{-K}` bases), but no infinite or eventually-compatible chain exists.
  4. `COUNTEREXAMPLE` (abstract positive trace-class/spectrum family; real-analytic in `s`; **not** actual 4D Wilson): `E_{N,1}(s)=1+sin^2(pi N s)`, `E_{N,j}(s)=log N+j-2` (`j>=2`) satisfies uniform `(U)` for all `t>0`, converges along every floor-compatible exact ray (all-`K` and eventually-exact) to the common limit `e^{-t}` for every `s>0`, yet fails full `(CTL)_s` at every non-integer `s` (all `t>0`); it satisfies `(CTL)_s` at integer `s`. Rational `s=p/q` has a finite cluster set `{exp(-t(1+sin^2(pi r/q))):r<q}`; irrational `s` has the full cluster interval `[e^{-2t},e^{-t}]`.
  5. `PROVED` (real analysis): box-time/floor correction `s_N=T_N/N->s` preserves limits under all-`t` trace convergence (monotonicity + continuity of the positive-Laplace limit). Single-time or `[s,infinity)` convergence is insufficient: the boundary-layer family at `s=1/2` with odd `N`, `E_N=2N log N`, multiplicity `M_N=N^{N-1}`, has `M_N e^{-s_N E_N}=1` at floor time and `M_N e^{-E_N/2}=1/N` at nominal time (even-`N` completion gives floor-time limits differing by `1`).
  6. `PROVED` analysis + exact checks (reduced 2D `Z_2` benchmark): `X_N^floor(s)=log(1+exp(-2 sigma s_N^2))` obeys `0 <= X_N^floor-X_cont <= 2 sqrt(sigma) e^{-1/2}/N` for every real `s>0`, uniformly in rational/irrational `s`; asymptotic `N(X_N^floor-X_cont)->theta K(s)` with `K(s)=4 sigma s e^{-2 sigma s^2}/(1+e^{-2 sigma s^2})`. Inherited 2D `Z_q`/`SU(2)` tuned floor boxes have the same `s_N` time shift.
- **Scope:** exact floor arithmetic for principal floor boxes `T_N=floor(Ns)` (all models), abstract positive trace-class spectra, real-analysis floor-time lemma, and exact reduced 2D solvable gauge benchmarks. No actual 4D `SU(2)` Wilson theorem or counterexample; actual-Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E` remain `OPEN`.
- **Constants:** `c=1/8192=2^{-13}=1.220703125e-4`; `delta=e^c-1 in [1.2207776338377108e-4, ...]` with rational Taylor enclosure `delta_low < delta < delta_high`, `delta>c`, `delta<c/(1-c)`; rational lower bound `log 2 >0.693146 > c`; 2D `Z_2` `X_cont(1)=log(1+e^{-2})=0.313261687518...`; endpoint defect `1`; defect ratio limits `1/3` (`s=1/2,L=2,N_0=3`) and `1/7` (`s=7/10,L=2,N_0=5`).
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib; deterministic; no file reads; SUMMARY `PASS=21029 FAIL=0`).
- **One-line public summary:** Exact classification of floor-compatible block-spin chains and jump endpoints, a floor-time continuity lemma, and an analytic-in-`s` positive-spectrum counterexample showing ray convergence plus tightness does not imply the full principal-floor trace limit.
- **Opening exploited → result → ledger status change:** Prior-wave floor-compatibility lemma (`T_{LN}=L T_N` iff `{Ns}<1/L`; all-`K` ray iff `N_0 s in Z`), all-ray prime obstruction, shifted-time continuity, and floor witness `s=7/10,L=3,N_0=2` → variable-block and eventual-ray classification, endpoint discontinuities, analytic-in-`s` counterexample, and sharp floor-time lemma → floor-compatible/floor-correction lane moves from `OPEN` to exact sub-results closed (`PROVED` arithmetic/analysis; `COUNTEREXAMPLE` abstract); actual-Wilson target remains `OPEN`.

---

## 0. Setup and verdict at a glance

For `s>0`, `N>=1`, define
\[
T_N(s):=\lfloor Ns\rfloor,\qquad \theta_N:=\{Ns\}=Ns-T_N\in[0,1),\qquad s_N:=\frac{T_N}{N}=s-\frac{\theta_N}{N}\in[s-1/N,s).
\tag{0.1}
\]
A straight-path block step from `N` to `LN` (`L>=2`) is exact on the torus side precisely when `T_{LN}=L T_N`, i.e. `{Ns}<1/L`. A `K`-step cumulative identity requires `T_{L^K N}=L^K T_N`; an RG ray `N_K=L^K N_0` requires the *incremental* steps `T_{L^{k+1}N_0}=L T_{L^k N_0}` for each `k`, which is weaker than the cumulative identity from the base (Section 1.3). The principal floor box evaluates the trace/time parameter at `s_N` rather than `s`; Section 4 isolates when this shift is harmless.

**Main new conclusions beyond the prior-wave single-step criterion and all-`K` ray lemma (each proved and checked below):**

1. **Variable block factors cannot escape the floor obstruction (Section 1, `PROVED`).** For arbitrary `L_j>=2` and `N_{j+1}=L_j N_j`, `K` exact consecutive steps hold iff `(N_K/N_0) theta_0<1`. Hence exact chain length from `N_0` is at most `ceil(-log_2 theta_0)-1`, and an infinite exact chain exists iff `N_0 s in Z`. For irrational `s` arbitrarily long finite chains exist, but no infinite chain and no eventually-compatible ray exists.
2. **Eventual compatibility differs from both all-`K` and cumulative-defect statements (Section 1.3, `PROVED`).** Along a fixed-`L` ray, steps are exact for all sufficiently large `k` iff the reduced denominator of `{N_0 s}` is a power of `L`. The ray `s=7/10,L=2,N_0=5` is the sharp illustration: step 0 fails (`T_5=3,T_10=7 != 6`), all later steps are exact, the box scale `s_{N_k}=7/10` is exact for `k>=1`, yet the cumulative defect `D_K=floor(2^K/2)=2^{K-1}` grows exponentially and `D_K/T_{N_K}->1/7`. Thus growing cumulative defect does not obstruct eventual exact RG steps once the ray reaches an integer base phase.
3. **Floor compatibility jumps at explicit endpoints (Section 2, `PROVED`).** For fixed `(N_0,L,K)`, `s -> 1[T_{L^K N_0}=L^K T_{N_0}]` equals `1[{N_0 s}<L^{-K}]`, left-closed/right-open on `[m/N_0,(m+L^{-K})/N_0)`, with defect exactly `1` at the right endpoint. The known witness `s=7/10,L=3,N_0=2` is not the only face; `s=7/10` is exactly an endpoint for `(N_0,L,K)=(5,2,1)` while `699/1000` just below is exact.
4. **An analytic-in-`s` counterexample repairs and sharpens the ray-only obstruction (Section 3, `COUNTEREXAMPLE`, abstract).** The trigonometric family `E_{N,1}(s)=1+sin^2(pi N s)`, `E_{N,j}(s)=log N+j-2` is entire in `s` for every fixed `N`, has uniform `(U)`, and has a common ray limit `e^{-t}` along every floor-compatible exact ray for every `s>0`; yet full `(CTL)_s` fails at every non-integer `s` for all `t>0` (and holds at integer `s`). It yields a sharp rational/irrational dichotomy: finite cluster set for rational `s`, full interval `[e^{-2t},e^{-t}]` for irrational `s`.
5. **The floor-time correction lemma is valid under left-neighborhood/all-`t` convergence and sharp without it (Section 4).** Convergence for all fixed `t>0` forces `L_N(s_N)->L(s)`; single-time convergence at nominal `t=s` does not control the moving floor point `s_N` (exact boundary-layer example at `s=1/2`, `E_N=2N log N`, `M_N=N^{N-1}`). Reduced 2D `Z_2` bounds are explicit and uniform (`0<=X_N^floor-X_cont<=2 sqrt(sigma)e^{-1/2}/N`).
6. **Actual 4D `SU(2)` Wilson status unchanged: `OPEN`.** No actual-Wilson limit theorem, counterexample along principal tuning, or Wilson-specific uniform floor-smoothing bound is proved here.

---

## 1. Exact floor-chain classification

### 1.1 Cumulative `K`-step identity and defect (`PROVED`)

**Lemma 1.1.** Let `theta={N s}`. For every integer `L>=2` and `K>=1`,
\[
T_{L^K N}-L^K T_N=\lfloor L^K\theta\rfloor\in\{0,\dots,L^K-1\}.
\tag{1.1}
\]
Hence `T_{L^K N}=L^K T_N` iff `L^K theta<1`. More generally for `K` consecutive exact incremental steps `N_0->N_1->...->N_K` with `N_{j+1}=L_j N_j`, `L_j>=2`, and `P_K=N_K/N_0=prod_{j<K}L_j`:
\[
T_{N_{j+1}}=L_j T_{N_j}\ \text{for all }j<K
\quad\Longleftrightarrow\quad P_K\theta_0<1,\qquad \theta_0=\{N_0 s\}.
\tag{1.2}
\]
*Proof.* Write `N_j s=Q_j+x_j` with `Q_j=T_{N_j}` and `x_j=theta_{N_j} in [0,1)`. The step at `j` is exact iff `x_j<1/L_j`; in that case `x_{j+1}={L_j x_j}=L_j x_j`. Inductively all first `K` steps are exact iff `x_j=(N_j/N_0)theta_0` for `j<=K` and `x_{j+1}<1` for all `j<K`, which is equivalent to `P_K theta_0<1` by monotonicity of the partial products. For fixed `L`, `P_K=L^K`. `∎`

**Corollary 1.2 (no variable-`L` escape).** If `theta_0>0`, an exact chain from `N_0` has length at most the largest `K` with `2^K theta_0<1`, i.e. `ceil(-log_2 theta_0)-1` (with value `0` when `theta_0>=1/2`). This bound is attained with `L_j=2` for all `j`. If `theta_0=0`, every chain is exact. Consequently an infinite exact chain from `N_0` exists iff `N_0 s in Z`; for rational `s=p/q` in lowest terms this is `q|N_0`, and for irrational `s` no base admits one.

Exact arithmetic checks verify (1.1)-(1.2) over rational and quadratic-irrational `s` (`sqrt 2, sqrt 3, phi, (3+sqrt2)/7`), `L=2,3,5`, `K<=4`, and all variable block tuples from `{2,3,5}` of length `<=3` (Section 1 of `checks.py`).

### 1.2 Irrational `s`: finite chains of every length, no ray (`PROVED`/`NUMERICAL`)

For irrational `s`, `{N_0 s}` is equidistributed mod `1`. Hence for each fixed `L,K`, the density of bases `N_0` with `K` exact cumulative steps is `L^{-K}>0`. Thus `sup_{N_0} K_max(N_0)=infinity` (there are arbitrarily long finite exact block chains), while Corollary 1.2 gives `K_max(N_0)<infinity` for every fixed `N_0`. Exact floor checks for `s=sqrt2, L=2` produce maximal chains of lengths `K=1,...,6` at explicit bases, and finite counts over `N_0<=4000` track `2^{-K}` (e.g. `0.500`/`0.250`/`0.125`/`0.0625` within sampling error). This resolves the apparent tension between exact finite block chains and the absence of an infinite floor-compatible ray for irrational `s`.

### 1.3 Eventual fixed-`L` incremental rays (`PROVED`)

**Proposition 1.3.** Fix `s>0`, `L>=2`, `N_0>=1`, `theta={N_0 s}`. There exists `K_0` such that
\[
T_{L^{k+1}N_0}=L\,T_{L^k N_0}\qquad\text{for all }k\ge K_0
\tag{1.3}
\]
iff `theta` is rational with reduced denominator a power of `L` (including `theta=0`). In that case `K_0` can be taken as the least `j>=0` with `L^j theta in Z`; and for `k>=j` one has `{L^k N_0 s}=0`, hence `s_{L^k N_0}=s` exactly.

*Proof.* Put `x_k={L^k theta}`. Condition (1.3) at step `k` is `x_k<1/L`. Whenever this holds, `x_{k+1}=L x_k`. If `x_{K_0}>0`, then as long as the conditions hold we get `x_k=L^{k-K_0}x_{K_0}`, which eventually reaches `>=1/L` (indeed `>=1`), contradiction. Thus `x_{K_0}=0`, i.e. `L^{K_0}theta in Z`; the reduced denominator of `theta` divides `L^{K_0}`, so it is a power of `L`. Conversely if the reduced denominator is `L^j`, then `L^j theta in Z` and `x_k=0` for all `k>=j`, so every step is exact. `∎`

This is the exact criterion behind the "eventual" ray phenomenon; it is strictly broader than the all-`K` cumulative criterion `N_0 s in Z` of Lemma 1.1. **Sharp examples (all verified exactly):**
- `s=7/10`, `L=2`, `N_0=5`: `theta={3.5}=1/2` (denominator `2=2^1`), so `K_0=1`. `T_5=3`, `T_10=7` (step 0 fails: `7 != 2*3`), but `T_20=14=2*7`, `T_40=28=2*14`, etc. all exact. The cumulative defect from the base is `D_K=T_{5*2^K}-2^K T_5=floor(2^K/2)=2^{K-1}` for `K>=1`, so `D_K/T_{N_K}->(1/2)/(5*7/10)=1/7`, while `s_{N_K}=7/10=s` exactly for every `K>=1`.
- `s=7/10`, `L=5`, `N_0=2`: `theta=2/5` (denominator `5`), so `K_0=1`. `T_2=1,T_10=7 != 5`, but `T_50=35=5*7`, `T_250=175=5*35`, ... all exact.
- `s=7/10`, `L=3`: every `q/gcd(q,N_0)` with `q=10` is a divisor of `10` (`1,2,5,10`), and the only power of `3` among these is `1`; hence no nonzero-`theta` ray is eventually exact for `L=3` (only `N_0` divisible by `10`, with `theta=0`, is). Thus rational `s` does not imply eventual exactness for every `L`; it depends on the prime factors of the reduced denominator and `L`.
- `s=1/2`, `L=2`, `N_0=3`: `theta=1/2`, `T_3=1,T_6=3 != 2`, but all later steps exact; `D_K=2^{K-1}`, `T_{N_K}=3*2^{K-1}`, `D_K/T=1/3`, and `s_{N_K}=1/2` for `K>=1`. The prior-wave Example B used the degenerate base `N_0=1` (coarse side `0`); this nondegenerate example makes the same point with positive coarse side.

**Red-team consequence for cumulative-defect statements.** The identity `D_K=floor(L^K theta)` and its limit `D_K/T_{L^K N_0}->theta/(N_0 s)` describe the discrepancy between the fine floor box and `L^K` times the **base** floor box. They do not by themselves prove that exact blocking fails along the ray: once `L^k theta in Z` for some `k`, the defect `D_K` for `K>=k` equals `L^{K-k}` times its value at `k` and grows exponentially even though every incremental step `N_k->N_{k+1}` is exact and the fine box sits at `s_{N_K}=s` exactly. Conversely, before `x_k` becomes integral, the no-wrap dynamics `x_{k+1}=L x_k` forces finite exact-chain length. The correct obstruction criterion is the fractional phase `x_k={L^k theta}`, not the cumulative defect size.

---

## 2. Endpoint jump of floor compatibility in `s`

For fixed `N_0,L,K` and integer `m>=0`, on the half-open interval
\[
s\in\Bigl[\frac{m}{N_0},\frac{m+L^{-K}}{N_0}\Bigr)
\tag{2.1}
\]
one has `{N_0 s}<L^{-K}`, hence `T_{L^K N_0}=L^K T_{N_0}` and defect `0`. At the right endpoint `s_*=(m+L^{-K})/N_0`, `theta_{N_0}=L^{-K}` and
\[
T_{L^K N_0}-L^K T_{N_0}=\lfloor L^K\cdot L^{-K}\rfloor=1,
\tag{2.2}
\]
so the exact-blocking indicator jumps from `1` (as `s` approaches `s_*` from below) to `0` at `s_*` and immediately above. The jump points `s=(m+L^{-K})/N_0` are dense as `N_0` varies. This is a topological discontinuity of the floor-compatible set in the real box parameter, independent of any analytic smoothness in `s`.

**Exact endpoint checks.** For `(N_0,L,K) in {(5,2,1),(3,2,1),(2,3,1),(2,2,2),(7,2,3)}` and `m=0,1,2,3`, `checks.py` verifies at `s_*` that the defect is `1`, just below `s_*` (by `1/(10 N_0 L^K)`) it is `0`, and just above it is `1`. In particular:
- `s=7/10` is exactly the endpoint `m=3,N_0=5,L=2,K=1` (the witness `s=7/10,L=3,N_0=2` from the prior-wave floor note is a different incompatible point); at `s=7/10` the `L=2,N_0=5` step has defect `1`, while at `s=699/1000` just below it is exact (`T_5=3,T_10=6`).
- The same `s=7/10` is **not** an endpoint for `L=3,N_0=2,K=1`: there `theta=2/5`, defect `floor(3*2/5)=1`, but `theta` is strictly between `1/3` and `1`.

This endpoint discontinuity is the arithmetic source of the floor-phase oscillation in Section 3; it also shows that any statement of the form "all sufficiently nearby box parameters are floor-compatible" is false.

---

## 3. Analytic-in-`s` counterexample to the ray-only route (`COUNTEREXAMPLE`, abstract)

### 3.1 Construction

For every real `s>0` and integer `N>=1`, define nonnegative finite-multiplicity energies
\[
E_{N,1}(s):=1+\sin^2(\pi N s),\qquad E_{N,j}(s):=\log N+(j-2)\quad(j\ge2),
\tag{3.1}
\]
with the excited trace (all levels above the simple top eigenvalue `1` of a positive diagonal trace-class transfer operator `R_N(s)`)
\[
L_N^{(s)}(t)=\sum_{j\ge1}e^{-tE_{N,j}(s)}
=e^{-t(1+\sin^2(\pi N s))}+N^{-t}\frac{e^{-t}}{1-e^{-t}},\qquad t>0.
\tag{3.2}
\]
For each fixed `N`, `E_{N,1}(s)` is a trigonometric polynomial (entire) in `s`, and the tail is independent of `s`; the diagonal positive trace-class family is norm-analytic in `s` on bounded `s`-intervals.

### 3.2 Verified properties

1. **Uniform exponential tightness `(U)` (`PROVED`).** Since `1<=E_{N,1}<=2` and `N^{-t}<=1`, for all `N,s,t>0`
   \[
   0<L_N^{(s)}(t)\le e^{-t}+\frac{e^{-t}}{1-e^{-t}}=:C(t)<\infty.
   \tag{3.3}
   \]
   Also `L_N^{(s)}(t)>=e^{-2t}`. Uniform Schatten-`p` bounds follow similarly for every `p>0`.
2. **Convergence along every floor-compatible exact ray (`PROVED`).** Let `N_K=L^K N_0` be an all-`K` floor-compatible ray for `s` (Lemma 1.1: `N_0 s in Z`) or an eventually exact incremental ray (Proposition 1.3: `L^{K_0}N_0 s in Z`). Then for all sufficiently large `K`, `N_K s in Z`, so `sin^2(pi N_K s)=0`, hence
   \[
   L_{N_K}^{(s)}(t)=e^{-t}+N_K^{-t}\frac{e^{-t}}{1-e^{-t}}\longrightarrow e^{-t}\qquad(\forall t>0).
   \tag{3.4}
   \]
   The limit is `e^{-t}`, independent of `s`, and is attained along **all** exact rays for every `s`.
3. **Integer `s`: full `(CTL)_s` holds (`PROVED`).** If `s in Z_{>=1}`, then `N s in Z` for every `N`, so `sin^2=0` and `L_N^{(s)}(t)->e^{-t}` for every `t>0`.
4. **Non-integer rational `s=p/q`: fails full `(CTL)_s` (`PROVED`).** Take `N=q m -> infinity` (residue `0`): `L_N->e^{-t}`. Take `N=q m+1` (residue `p mod q !=0`): `sin^2(pi p/q)>0`, so
   \[
   L_N^{(s)}(t)\to e^{-t(1+\sin^2(\pi p/q))}<e^{-t}
   \quad\text{for every }t>0.
   \tag{3.5}
   \]
   The cluster set is the finite set `{exp(-t(1+sin^2(pi r/q))):r=0,...,q-1}`, of cardinality `>=2` (because `sin^2(pi p/q)>0` for `q>=2` and `gcd(p,q)=1`).
5. **Irrational `s`: fails full `(CTL)_s` (`PROVED`).** By Weyl equidistribution, `{N s}` has subsequences tending to `0` and to `1/2`; by continuity the cluster set of `sin^2(pi N s)` contains `0` and `1`. Hence along those subsequences `L_N^{(s)}(t)` tends to `e^{-t}` and `e^{-2t}` respectively (in fact the cluster set is the full interval `[e^{-2t},e^{-t}]`), so no convergence for any `t>0`.

**Interpretation and sharpness.** This single family is real-analytic in `s` for each `N`, uniformly tight in `(N,s,t)`, converges along every floor-compatible ray for every `s>0` to the same limit function `e^{-t}`, yet `(CTL)_s` holds only at integer `s` and fails for every non-integer `s` (rational and irrational). Therefore none of the following is a valid route to full principal-floor `(CTL)_s`:
- convergence along all floor-compatible exact rays (even with a common limit and `(U)`);
- analyticity/continuity of the finite-`N` spectral data in the box parameter `s`;
- treating rational and irrational `s` uniformly without a uniform-in-`N` modulus over non-compatible boxes.

The failure is precisely the floor phase `{Ns}` (and `sin^2(pi N s)`), which vanishes exactly on the `N s in Z` loci used by the rays and oscillates elsewhere. The rational/irrational difference is quantitative in the cluster set: finite for rational `s`, a full interval for irrational `s`.

### 3.3 Audit of the companion floor-only obstruction and the "`C^infinity` in `s`" wording

A companion certification note (floor-compatibility census report, §3.3) constructs a fixed-`s` family with `a_N=1` iff `q|N` and `N/q` is prime (for `s=p/q`), showing ray limits `e^{-t}` versus full-sequence limits `e^{-2t}` and `e^{-t}`. As a **fixed-`s`** abstract family this is valid (the finitely many `K=1` prime hits along a ray do not affect the limit). However, two points require correction when the family is promoted across `s`:
1. `q` is a function of `s`; the definition `a_N=1[q|N and N/q prime]` is **not independent of `s`** in the sense of being constant in the box parameter (e.g. at `N=6`: `s=1/2` gives `q=2`, `N/q=3` prime, `a_6=1`; `s=1/6` gives `q=6`, `N/q=1` not prime, `a_6=0`). Hence the stated "`C^infinity`, even constant, in `s`" justification does not hold for that definition as written.
2. The construction can be repaired to be genuinely `s`-independent by replacing the `q`-dependent condition with the denominator-free `a_N=1` iff `N=2p` with `p` an odd prime; our exact ray scan confirms that every floor-compatible ray (for every rational `s`) has only finitely many `a_N=1` terms because `L^K N_0/2` is eventually composite (for odd `L` and odd base it is never `2p`). Alternatively, the analytic `sin^2(pi N s)` family of §3.1 gives a genuinely `C^infinity`-in-`s` family on principal floor boxes and covers all real `s`, including irrationals where no all-`K` ray exists.
3. The companion report's monotone floor-time lemma (its Lemma 3 under left-neighborhood convergence to a left-continuous limit) is correct; our Section 4 gives an independent all-`t` proof and a sharp boundary-layer counterexample, confirming the lemma and delimiting its hypotheses. The `s=1/2` boundary-layer family there is also valid on odd `N`; for a full sequence one may extend the same cloud to even `N`, which makes the floor-time trace alternate between `e^{-1/2}+1` and `e^{-1/2}` at `s_N` while nominal `L_N(1/2)->e^{-1/2}`. Note `(U)` fails below `1/2`, so this counterexample does not contradict any left-neighborhood hypothesis.

---

## 4. Floor-time continuity lemma and sharp endpoint

### 4.1 Lemma (`PROVED`)

**Lemma 4.1.** Let `s>0`, let `L_N(t)=sum_j e^{-tE_{N,j}}` be finite positive Laplace transforms, and suppose `L_N(t)->L(t)` for all fixed `t>0`, with `L(t)<infinity`. Then `L` is continuous on `(0,infinity)` and for any `s_N->s`, in particular `s_N=T_N(s)/N<=s`, one has `L_N(s_N)->L(s)`.

*Proof.* By Bernstein's theorem (pointwise limit of completely monotone functions on `(0,infinity)`), `L` is completely monotone and hence real-analytic on `(0,infinity)`; in particular continuous at `s`. Given `eps>0`, choose `0<delta<s` with `|L(s+-delta)-L(s)|<eps`. For large `N`, `s-delta<=s_N<=s+delta`. Each `L_N` is nonincreasing in `t`, so
\[
L_N(s+\delta)\le L_N(s_N)\le L_N(s-\delta).
\]
Letting `N->infinity` gives `L(s+\delta)<=liminf L_N(s_N)<=limsup L_N(s_N)<=L(s-\delta)`, and both outer values are within `eps` of `L(s)`. `∎`

The same squeeze works if convergence holds only on a left neighborhood `(s-delta,s]` to a finite left-continuous limit; in particular convergence for all `t>0` (the `(CTL)_s` all-time hypothesis) makes the floor correction free.

### 4.2 Sharp boundary layer without a left neighborhood (`COUNTEREXAMPLE`, abstract)

At `s=1/2`, for odd `N>=3`, `T_N=(N-1)/2`, `s_N=(N-1)/(2N)`. Take one excited level `E_N=2N log N` with multiplicity `M_N=N^{N-1}`, plus a fixed level `E=1`:
\[
L_N(t)=e^{-t}+N^{N-1-2Nt}.
\tag{4.1}
\]
Then:
- at the floor point `s_N`: `M_N e^{-s_N E_N}=N^{N-1} N^{-(N-1)}=1`, so `L_N(s_N)->e^{-1/2}+1`;
- at nominal `t=1/2`: `M_N e^{-E_N/2}=N^{N-1}/N^N=1/N->0`, so `L_N(1/2)->e^{-1/2}`;
- for every fixed `t>1/2`: exponent `N-1-2Nt<0`, so `L_N(t)->e^{-t}`; for fixed `t<1/2` the cloud diverges (`L_N(t)->infinity`).

Extending the same cloud to even `N` (where `s_N=1/2` exactly and the cloud contributes `1/N`) gives a full-sequence family with `L_N(1/2)->e^{-1/2}` but `L_N(s_N)` alternating between `e^{-1/2}+1` and `e^{-1/2}`. This is a boundary-layer atom whose energy scales like `N log N` and whose multiplicity is exactly tuned to the `1/N` floor shift; it shows Lemma 4.1 fails if convergence is assumed only at `t=s` or on `[s,infinity)`. Because `L_N(t)->infinity` for all `t<1/2`, `(U)` fails below `s`, so this is not a counterexample to the left-neighborhood lemma.

### 4.3 Reduced-model floor correction is continuous (`PROVED` for 2D `Z_2`; inherited for `Z_q`/`SU(2)`)

For the tuned 2D `Z_2` Wilson principal floor box with parameter `sigma>0` (exact transfer eigenvalue `r=(tanh beta_N)^{2T_N}`, `tanh beta_N=e^{-sigma/N^2}`, so `E_1=2 sigma s_N`),
\[
X_N^{\mathrm{floor}}(s)=\log\bigl(1+e^{-2\sigma s_N^2}\bigr)=\log\bigl(1+e^{-2\sigma T_N^2/N^2}\bigr),
\qquad
X_{\mathrm{cont}}(s)=\log\bigl(1+e^{-2\sigma s^2}\bigr).
\tag{4.2}
\]
Let `f_sigma(x)=log(1+e^{-2 sigma x^2})`. For `x>=0`, `f_sigma` is strictly decreasing with derivative
\[
f_\sigma'(x)=-\frac{4\sigma x e^{-2\sigma x^2}}{1+e^{-2\sigma x^2}},\qquad
|f_\sigma'(x)|\le 4\sigma x e^{-2\sigma x^2}\le 2\sqrt{\sigma}\,e^{-1/2}.
\tag{4.3}
\]
Since `0<=s-s_N<=1/N`, the mean-value theorem yields, for every real `s>0` (rational and irrational alike),
\[
0\le X_N^{\mathrm{floor}}(s)-X_{\mathrm{cont}}(s)\le \frac{2\sqrt{\sigma}\,e^{-1/2}}{N},
\tag{4.4}
\]
and the sharp first-order bias is `N(X_N^floor-X_cont)->theta_N K(s)` with `K(s)=4 sigma s e^{-2 sigma s^2}/(1+e^{-2 sigma s^2})`. Thus the concrete 2D benchmark has no rational/irrational discontinuity and a uniform `O(1/N)` floor correction; the obstruction of §3 lives entirely in abstract spectra that are not tied to a smooth transfer family in the box parameter. The same `s_N` time shift gives `E_m^floor=4 s_N(1-cos(2pi m/q))+O(N^{-2 delta_q})` for 2D `Z_q` and `E_{1/2}=2 sigma s_N` exactly for tuned 2D `SU(2)` (inherited exact identities), with all-`t` traces converging to the nominal-`s` limit by continuity/dominated convergence.

---

## 5. Ledger movement, consumers, and remaining OPEN items

| Item | Before | After | Evidence | Scope |
|---|---|---|---|---|
| Variable-`L` exact chains and maximal length | not recorded | `PROVED`: `P_K theta<1` iff `K` exact steps; max length `ceil(-log_2 theta)-1`; infinite chain iff `N_0 s in Z` | §1.1; `checks.py` §1 | exact floor arithmetic, all models |
| Eventual incremental ray compatibility vs cumulative defect | partially conflated | `PROVED` Prop. 1.3: iff reduced denominator of `{N_0 s}` is an `L`-power; explicit `s=7/10,L=2,N_0=5` and `s=1/2,L=2,N_0=3` examples with growing `D_K` but exact incremental steps | §1.3; `checks.py` §1 | exact floor arithmetic / RG hypothesis |
| Endpoint discontinuity of floor compatibility | single witness only | `PROVED`: left-closed/right-open intervals, defect `1` at endpoints; `s=7/10` endpoint for `(5,2,1)`, exact at `699/1000` | §2; `checks.py` §2 | exact floor arithmetic |
| Ray-only obstruction with `C^infinity` in `s` | fixed-`s`/constant wording | `COUNTEREXAMPLE` (abstract): analytic-in-`s` family, uniform `(U)`, all exact-ray limits `e^{-t}`, fails `(CTL)_s` at every non-integer `s`; rational finite vs irrational full cluster sets | §3.1-3.2; `checks.py` §3 | abstract positive trace-class, not 4D Wilson |
| Audit of `s`-dependent ray-only family | claimed `s`-independent | erratum: `q=s` denominator makes `a_N` depend on `s`; denominator-free repair `a_N=1[N=2p odd prime]` works; analytic family repairs smoothness | §3.3; `checks.py` §3 | audit/repair |
| Floor-time continuity `s_N->s` | informal shifted-time | `PROVED` under all-`t` / left-neighborhood convergence; sharp boundary-layer counterexample without it | §4.1-4.2; `checks.py` §4 | real analysis / abstract spectra |
| Reduced-model floor correction | numerical tables | `PROVED` exact `0<=X_N^floor-X_cont<=2 sqrt(sigma)e^{-1/2}/N` for 2D `Z_2`, all real `s`; inherited `Z_q`/`SU(2)` time shift | §4.3; `checks.py` §4 | exact 2D solvable models only |
| Actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E` | `OPEN` | **`OPEN`** (unchanged) | throughout | actual 4D Wilson |

**Consumers.**
- *Exact-block-spin / RG*: variable-`L` chains cannot produce an infinite floor-compatible sequence off `N_0 s in Z`; eventual incremental exactness is characterized by `L`-power reduced denominators, not by cumulative defect size. Any coarse-action identity along a generic principal-floor ray carries a non-vanishing fractional phase `x_k={L^k theta}`; the cumulative floor error is multiplied by `L^K`.
- *Full-sequence `(CTL)` / tightness*: the floor-time lemma makes `s_N` harmless once convergence on a left neighborhood of `t=s` (or all `t>0`) holds; the analytic-in-`s` counterexample shows that ray convergence + `(U)` + analyticity in `s` is not enough-uniformity over non-compatible/primitive boxes is indispensable. The rational/irrational cluster-set split shows floor-phase control must be uniform in `s`.
- *Reduced benchmarks*: 2D `Z_2` floor correction is provably continuous at `O(1/N)`; failure of floor-correction continuity is a feature of arbitrary abstract spectra, not of the solvable tuned models.

**Remaining OPEN.**
1. Actual 4D `SU(2)` Wilson principal-floor `(CTL)_s`/`(P)`/`(FV-LIM)`/`(RG-LIM)` and a Wilson-specific floor-smoothing/derivative or Schatten bound uniform in non-compatible boxes.
2. A Wilson-specific approximate-blocking comparison that controls the floor phase `{N_k s}` (or the fraction `theta/(N_0 s)`) for non-compatible boxes; exact floor-compatible rays alone do not provide full-sequence convergence.
3. Whether any floor-compatible cofinal family other than integer-phase rays can exist for irrational `s`; Proposition 1.3 and Corollary 1.2 answer this negatively for exact straight-path block steps.

---

## 6. Reproducibility

All assertions are in `checks.py` (pure Python 3 stdlib: `math`, `fractions`; deterministic; reads no files). Run in the report directory:

```
python3 checks.py > checks.log
```

The script covers: rational Taylor enclosures of `delta=e^c-1` and `log 2>c`; exact floor identities and `K`-step/variable-`L`/eventual-ray classifications over rational and quadratic-irrational `s`; endpoint jump tests; the analytic-in-`s` counterexample (exact `sin^2` values for `q=2,3,4,6`, cluster checks for `q<=12`, subsequence traces, uniform `(U)` bounds, ray limits for all-`K` and eventually-exact rays, irrational Pell/scan witnesses); floor-time lemma numerics and the exact boundary-layer identities; and 2D `Z_2` sign/Lipschitz/asymptotic floor-bias checks for `sigma=1,2`. Final line of the logged run: `SUMMARY: PASS=21029 FAIL=0`. No external data or unlicensed material is used; the single-step/all-`K` floor criteria, shifted-time continuity, and solvable 2D benchmark identities are credited to prior-wave records, and Weyl equidistribution is used as a standard theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
