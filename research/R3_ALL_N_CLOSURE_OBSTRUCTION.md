# report - Opening 9 (B2 Breach-Independent): R3 all-N closure impossibility and block-factor trade-off

**Slot:** report (B2 Breach-Independent, Opening 9 / R3) · **Date:** 2026-12-23
**Scope:** every mathematical result here concerns the exact one-step/blocked single-plaquette **character series** at `β=0` (formal analytic germs), finite-support surface enumeration, or exact finite-dimensional algebra. **No actual 4D SU(2) Wilson measure theorem, no crossover claim, and no top-tier/a breakthrough is claimed.** Actual 4D SU(2) coarse-action membership and the Clay mass gap remain `OPEN`.

---

## 0. Verdict at a glance

1. **All-`N` closure impossibility (`PROVED`, with one cited classical entire-function lemma).** For every finite `N≥1`, no `N`-coupling single-plaquette exponential family
   `q_λ ∝ exp(Σ_{k=1}^N λ_k U_k)` can match the exact blocked single-plaquette character moments `m_k=E[χ_k]`. First mismatch occurs at `m_{N+1}` at order `t^{4(N+1)}` (`t=2r_1`), and its coefficient is
   `m_{N+1}^{exact} − m_{N+1}^{pred} = γ_{N+1}/(N+1)`,
   where `Γ(s)=Σ γ_r s^r = s C'(s)/C(s)` and `C(s)=Σ_{n≥0} c_n s^n = ₀F₃(;2,2,2;s)` with `c_n=1/[(n+1)^3(n!)^4]`. The function `C` lies in the Laguerre-Pólya class with all zeros simple negative real (`C(s)=∏_j(1+a_j s)`, `a_j>0`), so `γ_n=(−1)^{n+1}Σ_j a_j^n ≠ 0` for **every** `n≥1`. This replaces the conjectural "Hankel/cumulant rank" angle in report with an exact Toeplitz/log-derivative theorem.
2. **Exact `m_4/t^{16}` and `N=3` closure kill (`PROVED` formal germ).** The exact leading coefficient is `m_4[t^{16}]=c_4=1/41472000` (planar `2×2` disk integral `I_4=1/125`, weight `(4!)^{−4}`). Matching `exp(λ_1U_1+λ_2U_2+λ_3U_3)` to the corrected exact `m_1,m_2,m_3` through `t^{12}` forces
   `λ_1=⅛t^4+⅛t^8+(21/32)t^{10}+(2093/13824)t^{12}`, `λ_2=−(19/3456)t^8+(1/1296)t^{10}−(2399/155520)t^{12}`, `λ_3=(31/82944)t^{12}`,
   and predicts `m_4[t^{16}]=347/11943936`; **pred/exact `=43375/36≈1204.86`**, exact/pred `=36/43375`, mismatch `=43339/1492992000>0`. This completes the pattern `N=1: pred/exact 27/8` (`exact/pred 8/27`), `N=2: pred/exact −30`, `N=3: 43375/36`.
3. **Exact `β^{10}` connected bent-pair term and flag resolution (`PROVED` formal germ; independent exact enumeration).** For adjacent orthogonal coarse plaquettes `P_1=(0,1),P_2=(0,2)` (block `b=2`), independent boundary-XOR enumeration finds `{area 8: 1, area 10: 3}` supports, all link-degree 2 including the boundary insertion, amplitudes `1/128` and `3×1/512`. Hence
   `E[χ_{1/2}(W_{∂P_1+∂P_2})]−(1/2)a_1² = (3/512)t^{10}+O(t^{12}) = 6r_1^{10}+O(r_1^{12}) = 3β^{10}/524288+O(β^{12})`.
   **report's "factor 1024" flag is a false alarm:** `r_1=I_2/I_1∼β/4` (not `β/2`), so `6(β/4)^{10}=3β^{10}/524288`, agreeing with report. The coplanar adjacent pair has only the area-8 flat surface (no area-10 term). This bent-loop `χ_{1/2}` cumulant is **distinct** from the adjacent `χ_1χ_1` covariance, which is zero through `t^{12}` (earlier working reports/report) and starts at cost `≥14` (`OPEN`).
4. **All-`b` trade-off settled (`PROVED` formal germ/algebra + `NUMERICAL` table).** For block factor `b≥2`, `a_2^{exact}/a_2^{Wilson}=(2/3)^{b²−1}` strictly decreases to 0 in `b`, the defect `1−(2/3)^{b²−1}` strictly increases (`b=2: 19/27=0.7037`, `b=3: 6305/6561=0.9610`, `b=4: 0.9977→1`), the bump/leading ratio `4b²r_1(β)^4` increases and is already `0.744` at `b=2,β=2.2` and `>1` for `b≥3`, and 2D UV landing cost `β_fine∼b²` and positivity rank `N_pos(β_UV)` grow quadratically. **No `b≥3` helps any closure/positivity/UV-cost criterion; `b=2` is uniquely optimal.** Only the unweighted step count `m=⌈log_b S⌉` falls (logarithmically); the per-step mismatch exponent grows as `b^{2j}−1`, cumulative exponent at fixed exact `S` is `∼S²b²/(b²−1)` (bounded between `(4/3)S²` and `S²`), and overshoot for non-divisible `S` can reverse even that.
5. **Series reconciliation (`PROVED` arithmetic; `QUOTE` audited amplitude inputs).** Corrected all-half sums are `(1/8,1/8,21/32,77/512,89/64,15007/4096)` at areas `(4,8,10,12,14,16)`. report's old sums `(235/1536,1651/1152,137023/36864)` and old `β^{12}/β^{14}/β^{16}` coefficients are wrong. Corrected `E[χ_1](β)` through `β^{16}`:
   `β⁴/128−β⁶/768+β⁸/1536+509β¹⁰/1105920−165277β¹²/849346560+1515833β¹⁴/11890851840−3427667β¹⁶/11415217766400+O(β¹⁸)`
   (the `β¹⁶` term uses report's mixed cost-16 terms `(10/81,3/256)` as corroborated by report; all-half-only gives `−4103867/11415217766400` as in report; old report mixed terms would give `+5126635471/24965081255116800`). `β_eff` through `β¹⁴` is `β⁴/64−β⁶/384+β⁸/768+509β¹⁰/552960−330419β¹²/849346560+3030721β¹⁴/11890851840`. All checks pass.
6. **External context (from report, read-only):** the global survey finds no external 4D weak-coupling input closing `E/H1/H2/P`; no external result is used here as a premise. Clay remains **Unsolved**; Shoal issues #8/#11, an external public claim package pin `319ecd5` (Apache-2.0), Alpöge-Sussman (cite only, no licence), Goldstein-Guevara `qed3-mass-gap` (Apache-2.0) and the other surveyed items are recorded in report and do not bear on this finite-series obstruction.

---

## 1. Exact planar-disk integral and leading single-plaquette moments (`PROVED`)

### 1.1 Temporal-gauge factorization (`gaugefix2.py`, `planar_integral.py`)

For the `2×2` fine lattice on the disk, choose a spanning tree (edges `e0,e3,e6,e7,e8,e9,e10,e11`) and set tree links to `I`. The free variables are `e1,e2,e4,e5`; the exact gauge-fixed words are
- plaquettes: `e1^{−1}`, `e1e2^{−1}`, `e4^{−1}`, `e4e5^{−1}`;
- boundary: `e5^{−1}e2^{−1}`.

For `f=χ_n` (the `(n+1)`-dimensional SU(2) character), the character convolution identities (Schur orthogonality; sanity-checked by class-angle quadrature for `n=1..4` in `planar_integral.py`) are
`∫ f(U) f(UA) dU = f(A)/(n+1)`, `∫ f(A)f(B)f(AB)dAdB = 1/(n+1)`.
Integrating `e1` and `e4` gives `f(e2)/(n+1)` and `f(e5)/(n+1)`; the remaining `e2,e5` integral gives `1/(n+1)`; hence
**`I_n := ∫ χ_n(∂P)∏_{4 faces}χ_n(U_f)dU = 1/(n+1)^3`** (`I_1=1/8`, `I_2=1/27`, `I_3=1/64`, `I_4=1/125`). For general `b×b` blocks the same induction gives `I_n(b)=(n+1)^{1−b²}` (quoted for `n=1` from report and used in §5).

### 1.2 Leading moments `c_n=1/[(n+1)^3(n!)^4]` (`PROVED`)

Write the fine plaquette expansion as `1+Σ_{k≥1}(k+1)r_k U_k`, `r_k=I_{k+1}/I_1`, and `t=2r_1`. Then `(k+1)r_k = t^k/k!·(1+O(t²))`. Consider a connected fine-plaquette support with boundary the `2×2` coarse loop and face character indices `k_f≥1`. At each of the 8 boundary links `e`, a nonzero SU(2) invariant with boundary character `U_n` requires the incident face spins to contain `n`, hence `c_e:=Σ_{f∋e}k_f ≥ n` and `c_e≡n (mod 2)`. Every unit fine plaquette has at most `b_f=2` boundary links (at most a corner face of the `2×2` square); therefore
`2 Σ_f k_f ≥ Σ_f b_f k_f = Σ_e c_e ≥ 8n ⇒ Σ_f k_f ≥ 4n`.
Equality forces every face to have `b_f=2` (exactly the four planar corner faces), `c_e=n` at every boundary link, and no extra/internal faces; thus each of the four faces carries `k_f=n`. Only this planar configuration contributes at `t^{4n}`:
**`m_n(t) = c_n t^{4n} + O(t^{4n+2})`, `c_n = I_n/(n!)^4 = 1/[(n+1)^3 (n!)^4] = 1/[(n+1)!^3 n!]`.**
Values: `c_1=1/8, c_2=1/432, c_3=1/82944, c_4=1/41472000, c_5=1/44789760000`. The `t^{4n}`-only dominance is why `m_4[t^{16}]=c_4` needs no area-16 enumeration.

---

## 2. All-`N` moment/Toeplitz/log-derivative obstruction (`PROVED` with cited Laguerre-Pólya lemma)

### 2.1 Fourier ODE of a finite-`N` exponential family

Let `q(θ)=exp(P(cosθ))/Z` with `P(x)=Σ_{k=1}^N L_k U_k(x)`, `x=cosθ`, and let `b_k` be the Laurent coefficients `q(θ)=Σ_{k∈Z} b_k e^{ikθ}` (`b_{−k}=b_k`, `b_0=a_0`). With `z=e^{iθ}`,
`z q'(z)/q(z) = ((z−z^{−1})/2) P'(x) = Σ_{r=1}^N γ_r(t)(z^r−z^{−r})`.
Equating coefficients gives the **banded recurrence**
`k b_k = Σ_{r=1}^N γ_r (b_{k−r}−b_{k+r})`.
At leading order in `t` (`m_k∼c_k t^{4k}`, `b_k=a_k/2∼c_k t^{4k}` for `k≥1`, `b_0=1+O(t^8)`), writing `γ_r(t)=γ_r s^r+O(s^{r+1})` with `s=t^4`, the positive-`k` recurrence becomes the unit lower-triangular Toeplitz moment system
**`Σ_{r=1}^k γ_r c_{k−r} = k c_k` (`k≥1`, `c_0=1`).**
For a closure matching `m_1,…,m_N`, the first `N` equations determine `γ_1,…,γ_N` uniquely; its predicted `(N+1)`-th moment is `c_{N+1}^{pred}=(1/(N+1))Σ_{r=1}^N γ_r c_{N+1−r}`, while the exact sequence has `γ_{N+1}=(N+1)c_{N+1}−Σ_{r=1}^N γ_r c_{N+1−r}`. Hence
**`c_{N+1}−c_{N+1}^{pred}=γ_{N+1}/(N+1)`, and `pred/exact = 1−γ_{N+1}/((N+1)c_{N+1})`.**

### 2.2 `C(s)=₀F₃(;2,2,2;s)` and nonvanishing of every `γ_n`

Since `c_n=1/[(n+1)^3(n!)^4]=1/[(n+1)!^3 n!]`, the generating function is `C(s)=Σ_{n≥0} c_n s^n = ₀F₃(;2,2,2;s)` (the `n=0` term is 1). The recurrence is `Γ(s)C(s)=sC'(s)` with `Γ(s)=Σ_{r≥1}γ_r s^r`, i.e. **`Γ(s)=s C'(s)/C(s)=s d/ds log C(s)`**. By the classical Laguerre/Richards theorem, every generalized hypergeometric function `₀F_q(;b_1,…,b_q;s)` with all `b_j>0` lies in the Laguerre-Pólya class and has only real negative zeros (for `q=3`, `b_j=2`); see A. Baricz & S. Singh, "Zeros of some special entire functions", Proc. AMS 146 (2018) 2207-2216, arXiv:1702.00626v2, §1.2 and Theorem 2 (quoting Richards 1990); we use it as a cited theorem. The zeros are simple: at a nonzero zero `s_0`, the ODE `θ(θ+1)^3 C=sC` (equivalently standard hypergeometric ODE at `s_0≠0` with analytic coefficients) would force `C≡0` if `C(s_0)=C'(s_0)=0`. `C` is entire of order `1/4<1`, so its Hadamard product is genus 0: `C(s)=∏_j(1+a_j s)` with `a_j=1/|s_j|>0`. Therefore
`Γ(s)=Σ_j a_j s/(1+a_j s)=Σ_{n≥1}(−1)^{n+1}(Σ_j a_j^n)s^n`, so
**`γ_n=(−1)^{n+1}Σ_j a_j^n ≠ 0` for every `n≥1`** (all terms positive, and `C` has infinitely many zeros; nearest `s_0≈−9.634270`, `a_1≈0.103796136`). Consequently every finite-`N` closure fails at `m_{N+1}` at order `t^{4(N+1)}`. This also implies the exact moment generating function is not `exp(polynomial)` of any finite degree and has infinite Hankel rank (no finite constant-coefficient recurrence / finite atomic support). Exact `γ_n` for `n=1..20` are nonzero with strict alternating signs (`R3_obstruction.py`); `γ_k a_1^{−k}→±1` confirms the nearest-zero asymptotics (`k=1..10` table in `logs/R3_obstruction.log`).

---

## 3. Explicit `N=1,2,3` closure kills, `m_4/t^{16}` (`PROVED` formal germs)

Inputs (corrected, audited): `m_1(t)=⅛t⁴+⅛t⁸+(21/32)t^{10}+(77/512)t^{12}` (earlier working reports/earlier working reports corrected all-half sums `1/8,1/8,21/32,77/512`); `m_2(t)=3r_2(t)^4=(1/432)t^8+(1/1296)t^{10}+(31/155520)t^{12}+…` (planar-only through `t^{12}`; report/023/028/045); `m_3(t)=4r_3(t)^4=(1/82944)t^{12}+…`. `R3_obstruction.py` solves `exp(Σ_{k=1}^N λ_k U_k)` order-by-order in exact Fractions (`exp_char` character algebra; verified matching through `t^{12}`) and confirms `M_4[t^{16}]` is invariant under arbitrary `λ_k[t^{14}],λ_k[t^{16}]` perturbations (no higher-coefficient dependence):

| `N` | `λ_1` / `λ_2` / `λ_3` through needed order | predicted next moment | exact | pred/exact | mismatch |
|---:|---|---|---|---|---|
| 1 | `λ_1=⅛t⁴+⅛t⁸+(21/32)t¹⁰+(463/3072)t¹²` | `m_2[t^8]=1/128` | `1/432` | `27/8` (`exact/pred=8/27`) | `+19/3456` |
| 2 | `λ_1=⅛t⁴+⅛t⁸+(21/32)t¹⁰+(2093/13824)t¹²`; `λ_2=−(19/3456)t⁸+(1/1296)t¹⁰−(2399/155520)t¹²` | `m_3[t^12]=−5/13824` | `1/82944` | `−30` | `−31/82944` |
| 3 | add `λ_3=(31/82944)t¹²` | `m_4[t^16]=347/11943936` | `1/41472000` | `43375/36` | `+43339/1492992000` |

- The `N=3` leading recurrence check: `γ_1=⅛`, `γ_2=2λ_2[t^8]=−19/1728`, `γ_3=3λ_3[t^{12}]=31/27648`; `(γ_1c_3+γ_2c_2+γ_3c_1)/4=347/11943936` exactly reproduces the full exponential solver (and `γ_1c_2+γ_2c_1=−5/13824·3` for `N=2`). Next values from the exact recurrence: `N=4` pred/exact `=−215855/2`; `N=5` `=5532933343/288`.
- **report erratum confirmed:** earlier working reports/report's printed `λ_1[8]=15/128, λ_1[10]=3/16, λ_1[12]=943/6912, λ_2[12]=−4483/311040` are stale; corrected values are `λ_1[8]=1/8, λ_1[10]=21/32, λ_1[12]=2093/13824, λ_2[12]=−2399/155520`. Both `N=1` (`8/27`) and `N=2` (`−30`, mismatch `−31/82944`) kills are unchanged; `N=3` is new.
- Scope: formal analytic germs at `t=0` for the exact one-step blocked single-plaquette marginal. No statement about `β≈2.2` or actual Wilson membership is made.

---

## 4. Exact `β^{10}` pair term and covariance distinctions (`PROVED` / `QUOTE`)

Independent boundary-XOR enumeration (`pair_checks.py`; window `[−2,4]^4`, core DFS + cube-toggle closure, exact Fractions) reproduces:
- **Bent orthogonal pair** `P_1=(0,1)@0`, `P_2=(0,2)@0`: boundary 12 links; cores nodes `17830`; counts `{8:1, 10:3}` both core and full; all supports have max link degree 2 including the boundary insertion; amplitudes `2^{1−F}`: area 8 `1/128`, area 10 sum `3/512`. Thus `E_bent(t)=1/128 t^8+3/512 t^{10}+O(t^{12})`; single-plaquette product `(1/2)a_1(t)^2=1/128 t^8+0·t^{10}+O(t^{12})`; connected term `3/512 t^{10}=6r_1^{10}+O(r_1^{12})`. β-series `t=β/2+…`, `r_1(β)=I_2/I_1=β/4−β³/192+…`, so `6r_1(β)^{10}=3β^{10}/524288+O(β^{12})` (exact `r1b` series in `pair_checks.py`). **Resolves report §4 item 6 factor-1024 flag as a referee arithmetic slip** (`r_1∼β/4`, not `β/2`).
- **Coplanar adjacent pair** `P=(0,1)@0`, `Q=(0,1)@(2,0,0,0)`: boundary 12 links; cores nodes `17445`; full count `{8:1}` only (flat surface amplitude `1/128`); no area-10 surface. This confirms the report anisotropy statement.
- **Distinction:** the above is the connected `χ_{1/2}` **bent-loop** cumulant `E[χ_{1/2}(W_{∂P_1+∂P_2})]−(1/2)a_1²` at `t^{10}`. The adjacent/diagonal two-coarse-plaquette `χ_1(V_P)χ_1(V_Q)` **covariance** is a different observable and vanishes through `t^{12}` (`PROVED` exact enumeration report §4.2 / report `check_pair.py` / report `referee_pair.py`: joint sums equal products `t^8/64+t^{12}/32`); its first connected term starts at cost `≥14` (`OPEN`; not computed here). report's `t^8/288` remains retracted; `H2_INTERMEDIATE`/`H2_LINKED_CLUSTER`/report/040/046 quotes must stay corrected.

---

## 5. All-`b` block-factor trade-off (`PROVED` germs/algebra + `NUMERICAL` arithmetic)

From the planar `b×b` disk integral `I_n(b)=(n+1)^{1−b²}` and spin-1 leading block `a_2^{exact}=3r_2(β)^{b²}+O(β^{2b²+2})`, while `a_1=2r_1(β)^{b²}+8b²r_1(β)^{b²+4}+O(r_1^{b²+8})`:
matching `a_1=2r_1(β_eff)` gives `r_1(β_eff)=r_1(β)^{b²}`, `β_eff=4^{1−b²}β^{b²}+…`, and
`a_2^{Wilson}=3r_2(β_eff)=β_eff²/8=2^{1−4b²}β^{2b²}+…`, hence
**`a_2^{exact}/a_2^{Wilson}=(2/3)^{b²−1}(1+O(β²))`**, `a_2^{Wilson}−a_2^{exact}=2^{1−4b²}(1−(2/3)^{b²−1})β^{2b²}+…`.
For `b=2` this is `8/27` and `19β^8/884736`; for `b=3`, `256/6561`; `b=4`, `(2/3)^{15}`. Exact checks in `block_tradeoff.py` verify strict monotonicity of defect for `b=2..39`, and the table:

| `b` | `(2/3)^{b²−1}` | defect | `4b²r_1(2.2)^4` (bump/leading) |
|---:|---:|---:|---:|
| 2 | 0.296296 (`8/27`) | 0.703704 (`19/27`) | 0.744 |
| 3 | 0.039018 (`256/6561`) | 0.960982 (`6305/6561`) | 1.674 |
| 4 | 2.284×10⁻³ | 0.997716 | 2.975 |
| 5 | 5.94×10⁻⁵ | 0.999941 | 4.649 |
| 6 | 6.08×10⁻⁷ | ≈1 | 6.696 |
| 8 | 2.62×10⁻¹⁰ | ≈1 | 11.91 |

Settlement at fixed terminal box/scale `S=b^m`:
- **Closure/positivity/UV criteria:** `b=2` is uniquely optimal. Per-step defect increases with `b`; bumped/leading ratio increases and is `>1` for `b≥3` at `β=2.2` (surface expansion not ordered); 2D exact landing fine coupling grows `∼b²` (`b=2:8.30, b=3:18.10, b=4:31.79, b=8:125.69` at `β_eff=2.2` from report) and `N_pos(β_UV)∼2.25β_UV` grows `∼b²`. No `b≥3` helps.
- **Step count only:** `m=⌈log_b S⌉` falls, but the mismatch exponent at rung `j` is `b^{2j}−1`, so at the terminal rung `(2/3)^{b^{2m}−1}`→0 for every `b≥2`, and the cumulative exponent `E(b,S)=Σ_{j=1}^m(b^{2j}−1)` at exact `S=b^m` is `S²b²/(b²−1)+O(1)` (decreases only from `(4/3)S²` at `b=2` toward `S²` as `b→∞`; overshoot for non-divisible `S` can reverse it). Table in `logs/block_tradeoff.log` (`S=256`: `b=2,m=8,E=87372`; `b=4,m=4,E=69900`; `b=8,m=3,E=266301` overshoot). Unweighted rung count reduction is logarithmic versus exponential `b²` growth of every per-step obstruction.

---

## 6. Reconciliation: report vs earlier working reports/earlier working reports (`PROVED` arithmetic)

`reconcile_series.py` rebuilds all series from exact `Fraction` Bessel coefficients:

| power | corrected (report mixed) | all-half-only | old report |
|---:|---|---|---|
| `β^4,β^6,β^8,β^10` | `1/128, −1/768, 1/1536, 509/1105920` | same | same |
| `β^12` | `−165277/849346560` | same | `−164737/849346560` |
| `β^14` | `1515833/11890851840` | same | `1542923/11890851840` |
| `β^16` | `−3427667/11415217766400` | `−4103867/11415217766400` | `−10111943129/24965081255116800` |

- **report evaluator defect (`PROVED` exact check):** its `spinint_exact`/`eval_fundamental_loops` returns `∫χ_{1/2}^4=86/27` instead of `2`; this corrupts 52 branched orbits (area 12: `5/6144→1/2048` on 8 supports; area 14: `1651/1152→89/64`; area 16: `137023/36864→15007/4096`), and its mixed cost-16 terms `(612010/531441, 263/2304)` should be report's `(10/81, 3/256)`.
- **report vs report `β^{16}` discrepancy resolved:** report's `−3427667/11415217766400` includes the two report mixed-spin cost-16 terms `(10/81)t_1^4t_2^6+(3/256)t_1^{13}t_3`; report's `−4103867/11415217766400` is all-half-only. report's quaternion-`S³` tensor evaluator and 20M-sample MC corroborate report's mixed values (case A z=+0.32 vs wrong −55.9σ; case B compatible); full `β^{16}` is `PROVED` conditional on those audited report amplitudes, while an entirely self-contained pure-Python Gram re-evaluation of the two mixed terms remains `OPEN` (pure-Python Chebyshev expansion timed out; documented in report). Using old report mixed terms with corrected all-half would give `+5126635471/24965081255116800` and is wrong.
- `β_eff` reversion through `β^{14}`: `1/64, −1/384, 1/768, 509/552960, −330419/849346560, 3030721/11890851840` (reproduces report; report's `β^{10}/β^{12}` and `β^{14}` were stale). All-half sums through 16 and corrected `Q2=5/16 n'^2+1/2n'`, `Q4lead=1/64`, staircase `C_∂→β²/8` (earlier working reports) agree with report.
- **Not used:** earlier working reports stale coefficients (`3/16`, `235/1536`, `1651/1152`, `11/4423680`, `−3277/849346560`, etc.) are never used in our closure or pair calculations.

---

## 7. Reproducibility, files, logs

All files under `[redacted]/yang-mills/the working archive` (pure Python 3 stdlib, deterministic; `run_all.sh` reproduces):
- `series_tools.py` - exact `Fraction` power series, Bessel `c_n`/`r_n`, `β↔t` reversion, SU(2) character algebra (`U_aU_b=ΣU_c`), exponential-family series.
- `gaugefix2.py` - temporal-gauge tree/free links and exact boundary/plaquette words.
- `planar_integral.py` → `logs/planar_integral.log`/`.out` - planar integral identity and numerical quadrature check.
- `R3_obstruction.py` → `logs/R3_obstruction.log`/`.out` - all `N=1,2,3` closures, `m_4/t^{16}`, general-`N` `γ_k`, Toeplitz/moment table, Hankel-rank statement; **ALL R3 OBSTRUCTION CHECKS PASSED**.
- `reconcile_series.py` → `logs/reconcile_series.log`/`.out` - β-series through `β^{16}`, `β_eff`, report vs earlier working reports/report reconciliation; **ALL SERIES RECONCILIATION CHECKS PASSED**.
- `block_tradeoff.py` → `logs/block_tradeoff.log`/`.out` - all-`b` ratio/defect/bump/step table; **ALL BLOCK TRADEOFF CHECKS PASSED**.
- `pair_checks.py` → `logs/pair_checks.log`/`.out` - independent bent/coplanar support enumeration, `β^{10}` coefficient, report flag resolution; **ALL PAIR CHECKS PASSED**.
- `closure_checks.py`, `find_zeros.py`, `zeros_C.py`, `gaugefix.py`, `run_all.sh`, `logs/` - exploratory/verification scripts and captured outputs.

**Claims ledger:**

| Claim | Label | Evidence |
|---|---|---|
| `I_n=1/(n+1)^3` planar `2×2` integral; leading `c_n=1/[(n+1)^3(n!)^4]` | `PROVED` | §1; `planar_integral.py`, `gaugefix2.py` |
| No finite-`N` `q_λ∝exp(Σ_{k≤N}λ_kU_k)` matches exact marginal; first mismatch `m_{N+1}` at `t^{4(N+1)}` with `γ_{N+1}≠0` | `PROVED` (uses cited Laguerre-Richards theorem for `C=₀F₃(;2,2,2;s)` having only simple negative real zeros) | §2; `R3_obstruction.py` |
| Exact `m_4[t^{16}]=1/41472000`; `N=3` pred `347/11943936`; pred/exact `43375/36`; mismatch `43339/1492992000` | `PROVED` formal germ | §3; `R3_obstruction.py` |
| Corrected `λ` coefficients and `N=1,2` ratios `27/8`, `−30` | `PROVED` formal germ; erratum to report/023/307 | §3; `R3_obstruction.py` |
| Bent-pair connected `3/512 t^{10}=6r_1^{10}=3β^{10}/524288`; report factor-1024 flag false; coplanar no area-10 | `PROVED` formal germ + exact enumeration | §4; `pair_checks.py` |
| Adjacent/diagonal `χ_1χ_1` covariance zero through `t^{12}`, first `≥t^{14}` | `QUOTE`/`PROVED` prior enumeration (earlier working reports/report); cost-14 `OPEN` | §4; not re-enumerated |
| All-`b` ratio/defect/bump/UV/step trade-off; `b=2` optimal for closure/UV, only step count falls | `PROVED` germs/algebra + `NUMERICAL` table | §5; `block_tradeoff.py` |
| Series correction reconciliation; `β^{16}` full vs all-half | `PROVED` arithmetic given audited report mixed amplitudes (`PROVED-CONDITIONAL` for full `β^{16}` self-contained evaluation) | §6; `reconcile_series.py` |
| Actual 4D SU(2) Wilson coarse-action membership / mass gap | **`OPEN`** (no actual-Wilson theorem or counterexample; no a candidate result) | global scope |

**Credits:** internal reports report, report, 021, 022, 023, 024, 025, 026, 028, 045, 154, 307, 320, 339, report, report (all campaign-internal); external theorem A. Baricz & S. Singh, *Zeros of some special entire functions*, Proc. AMS 146 (2018) 2207-2216, arXiv:1702.00626v2 (Laguerre-Richards zero theorem for `₀F_q`), citing Richards (1990). External survey credits in report (Shoal issues #8/#11, an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpöge-Sussman cite-only no-licence; Goldstein-Guevara Apache-2.0; etc.) are acknowledged but none is used as a premise for the finite-series results here.

**Bottom line:** R3's three target components are resolved at the formal-germ/moment level: (i) the all-`N` closure impossibility follows from the exact `₀F₃(;2,2,2;s)` moment generating function and nonvanishing logarithmic-derivative coefficients; (ii) `m_4/t^{16}=1/41472000` gives the exact `N=3` kill `pred/exact=43375/36`; (iii) the `β^{10}` bent-pair connected coefficient is exactly `3/524288` (report flag was a false alarm), while true `χ_1χ_1` pair covariance remains zero through `t^{12}`; and the all-`b` trade-off is settled with `b=2` uniquely optimal for every closure/UV-cost criterion. Actual 4D SU(2) Wilson membership/mass gap remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
