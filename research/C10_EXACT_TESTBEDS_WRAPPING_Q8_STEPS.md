# Exact testbeds for constructive-RG wrapping, cumulant norms, and uniform step control: positive transfer-matrix sharpness, Q8 crossing, and uniform-step witnesses

## Integrator card

| Field | Content |
|---|---|
| **Exact claims / labels** | (1) **PROVED** exact finite certificate + **PROVED** analytic limit: the sharp wrapping profile constant `16(1+u)` and the uniform ceiling `32` are realized by actual positive finite-state partition functions `Z_n=Tr(T^n)` of a 3-state rational strictly positive circulant transfer matrix; explicit `T=circ(17/48,1/1000,3869/6000)` with rational `u=997/1000` gives certified profile factor `|16 log Z_1 - log Z_2|/(C u) > 31.95` (and `>17`; refutes unqualified `17C`), while a rational two-state control gives same-sign factor `<16`. Family limit `32` as `b→0+`, `a→3^{-17/18}`. (2) **PROVED** finite-group exact: on `Q_8` class functions, `phi=(-1,1,-1,0,1)` and `eps=61/1000`, `a=1`, the positive density `f=1+eps phi` has activity norm `theta=e^a||eps phi||_1=0.24872279<1/4` but cumulant norm `kappa=e^a||log(1+eps phi)||_1=0.25283208>1/4`, a genuine nonabelian realization of the same-budget cumulant/activity crossing; sharp `F(kappa)`, `G(theta)` bounds hold with strict gap. (3) **PROVED** exact audit of inherited C10-L3 constants and unresolved check logs: two prior-wave P3 failures (`A.route_order_16`, `B.inverse_value_bracket`) are assertion bugs (`(16,exact,17,32)=(1,1,2,1)` at `(C,c,a)=(1/1000,1,2)`; `0.26225` vs `2.62` decimal slip), not false claims; the prior-wave E3 suite current rerun is `75 PASS / 0 FAIL` (stale B4 failure not reproduced) and its exact `2/pi` partial/tail formulas check. (4) **PROVED** exact uniform-step testbed: product-class `lambda=1/20000`, `eps*=1/4097` has `|c| in [1.66655555e-5,...]` with `14|c|<eps*<15|c|`; nonnormal rational matrices `A,B` have spectral radius `1/2` while `AB` has dominant eigenvalue `(3+2sqrt2)/4>1` and `(AB)^k v0 >= (5/4)^k v0`. |
| **Scope** | Exact algebra/rational-interval computation in finite-state 1D transfer-matrix, finite-group `Q_8` class-function, scalar sequence-profile, product, and `2x2` nonnormal classes only. **No actual 4D SU(2) Wilson theorem is claimed.** The 1D transfer testbed is embedded as an admissible profile in the formal wrapping-bound class `|eps_n|<=C n^4 e^{-can}`; the `n^4` volume exponent is inherited from the abstract 4D-format lemma and is NOT a 4D torus free-energy computation. `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, spin-network global sign, mass gap and Clay remain `OPEN`. |
| **Constants** | `T=circ(17/48,1/1000,3869/6000)`; `Z_1=17/16`; `Z_2=4562053/12000000`; `r^2=3742411/12000000`; `u=997/1000`; `C in [0.06081018307441,...]`; `D in [1.937127857345,...]`; certified factor `>31.951`; limiting `a*=3^{-17/18}≈0.354317`, `u→1`, factor `→32`; `16`, `17` iff `u<=1/16`; Q8 `theta≈0.24872279<1/4<0.25283208≈kappa`; product `|c|=1.666555554e-5`, `14|c|=2.33317778e-4<1/4097=2.44081035e-4<15|c|=2.49983333e-4`; nonnormal `rho(A)=rho(B)=1/2`, `rho(AB)>29/20>1`. |
| **Files** | `checks.py` (pure stdlib, deterministic, reads no files), `checks.log` (`SUMMARY: PASS=86 FAIL=0`), `REPORT.md`. |
| **One-line public summary** | Exact low-dimensional and finite-group testbeds show the sharp wrapping 17/32 envelope is achieved by genuine positive finite-state partition functions (certified >31.95, limit 32), realize the cumulant/activity budget crossing on Q8, and certify uniform-step and nonnormal obstructions. |
| **Opening exploited → result → ledger status change** | Accepted prior-wave C10-L3 sharp constants plus unfinished prior-wave check suites → clean-room finite-state positive transfer-matrix realization (>31.95, limit 32), Q8 finite-group norm crossing, exact classification of all inherited unresolved checks, and exact product/JSR witnesses → **C10-L3** advances from abstract sharp constants to exact model-class realizations/certificates with all inherited check failures classified; **C10-L7** gains exact finite-state/finite-group checks; actual-Wilson C10-L3 targets remain `OPEN`. |

---

## 1. Inherited constants and prior-wave check-suite audit

The accepted C10-L3 algebra (prior-wave Theorem 1 and §2) is: for any sequence obeying `|eps_n|<=C n^4 e^{-c a n}` with `u=e^{-c a n_0}`, `|16 eps_{n0}-eps_{2n0}|<=16(1+u) C n_0^4 u`; the bound is sharp at each `u in (0,1)` in the sequence class; `17` is valid iff `u<=1/16`; `32` is the least uniform constant (`sup_{u<1}16(1+u)=32`, not attained at finite `u`); same-sign defects obey ceiling `16` (prior-wave P3; verified in `checks.py` A1). `checks.py` A2 independently re-certifies the canonical `n0^crit` values with exact rational `exp` enclosures: `(C,c,a)=(1,1,1)` gives exact/17/32 thresholds `19/19/20`; `(1,1,1/4)` gives `102/103/106`.

**Prior-wave P3 unresolved failures (captured rerun log: `PASS=117 FAIL=2`).**

1. `A.route_order_16` asserted `16-route <= exact <= 17 <= 32` on a table including `(C,c,a)=(1/1000,1,2)`. At that point the exact sharp envelope already passes at `n=1` (`16 C e^{-2}(1+e^{-2})<2/137`), the `32-route` also gives `n=1` (`32 C e^{-2}<2/137`), but the `17-route` is invalid at `n=1` because `u=e^{-2}>1/16` (exact criterion) and first becomes admissible at `n=2` (`17 C 16 e^{-4}<2/137`). The tuple is `(exact,16,17,32)=(1,1,2,1)`; only the asserted global ordering `17<=32` fails. This is a check-definition bug (comparing a restricted-domain `17` route to an unrestricted `32` route), not a false C10-L3 claim; `checks.py` A3 certifies each comparison with rational intervals.
2. `B.inverse_value_bracket` tested `F(262,100)=2.62 < G(1,1/4) < F(263,1000)=0.263`; the true value is `G(1,1/4)=-e log(1-1/(4e))=0.2622535989...`. The scale `2.62` is a decimal slip; with `F(262,1000)` the bracket passes. `checks.py` A4 certifies the corrected bracket, `0.262<G(1,1/4)<0.263`, and strict domination over the prior-wave bound `theta/(1-theta e^{-a})`.

**Prior-wave E3 unresolved failure (captured rerun log).** The inherited log recorded `PASS=74 FAIL=1` (`B4.partial K=100 at old lower`). Re-running the current script gives `SUMMARY: PASS=75 FAIL=0`: the failure was a stale comparison against a rounded old lower endpoint. Independently, for `K=100`, the exact partial weighted norm is `W_100=(2/pi)(200/201)` and exact tail is `2/(201 pi)`, so `W_100+tail=2/pi`; with `333/106<pi<355/113`, `W_100>0.633452`, `W_100<0.639836` and the tail is half the loose inherited bound `2/(pi K)`. `checks.py` A5 certifies these rational inequalities.

## 2. Finite-state positive transfer-matrix wrapping testbed

Let `T(a,b,c)` be the `3x3` row-stochastic circulant with first row `(a,b,c)`, `a,b,c>0`, `a+b+c=1`, and `Z_n=Tr(T^n)` the partition function of the periodic `n`-site 3-state chain. Its eigenvalues are `1` and `lambda, lambdabar` with `|lambda|^2=r^2=a^2+b^2+c^2-ab-ac-bc`. Writing `t1=3a=Z_1`, `Z_2=3(a^2+2bc)`, the sequence obeys the exact rational recurrence
`Z_m = t1 Z_{m-1} - (t1-1+r^2) Z_{m-2} + r^2 Z_{m-3}`, `Z_0=3` (verified against direct matrix powers for `m<=5`).

**Certified witness (`checks.py` B).** Take `a=17/48`, `b=1/1000`, `c=3869/6000` (all strictly positive, sum 1). Then exactly
`Z_1=17/16>1`, `Z_2=4562053/12000000 in (0,1)`, so `eps_1=log Z_1>0` and `eps_2=log Z_2<0` have opposite signs. With rational `u=997/1000`, exact rational log intervals over `m=1,...,24` plus the rigorous tail bound `|log Z_m|<=4 r^m` for `m>=25` (certified by `r^2< (14/25)^2`, `2(14/25)^25<=1/2`, `4((14/25)/u)^25/25^4<C_lo`) prove
`C := sup_{m>=1}|log Z_m|/(m^4 u^m) in [0.0608101830744, 0.0608101830745]`, dominated by `m=2`,
and `|16 eps_1-eps_2| in [1.937127857345, 1.937127857346]`, hence the sharp-profile factor satisfies
\[
\frac{|16\varepsilon_1-\varepsilon_2|}{C\,1^4 u} > 31.95 \quad (>17,\ <16(1+u)\approx31.952).
\]
Thus an actual positive rational finite-state partition function violates the unqualified `17C` bound by nearly a factor 2 and nearly saturates the sharp `16(1+u)` envelope. A two-state positive control `T_0=[[2/3,1/3],[1/6,5/6]]` (`Z_1=3/2,Z_2=5/4`, both `>1`) gives same-sign defects with factor `<16` at `u=1/2`, confirming the sign-coherent ceiling.

**Approach to `32` (elementary analytic limit).** At `a*=3^{-17/18}` (`Z_1=3a*=3^{1/18}`, `t=log Z_1=(ln3)/18`) and `b→0+`, `c=1-a-b`, one has `Z_2=3(a^2+2bc)→3a*^2=3^{-8/9}=e^{-16t}`, so `|log Z_2|/log Z_1→16`. Taking rational `a→a*` and `u→1` (or `u=|log Z_2|/(16 log Z_1)→1`), the profile maximum is attained at `m=1,2` with equal value `log Z_1/u` (the `m>=3` tail is uniformly below by the `r<=0.57` exponential decay), and the factor tends to `16+16u→32`. Hence `32` is not merely an abstract sequence supremum: it is the limit of actual positive finite-state partition-function profiles.

**Scope guard.** This is a 1D finite-state transfer model embedded in the formal four-dimensional-format wrapping class; the exponent `n^4` is inherited from the abstract lemma, not a 4D torus volume. It proves sharpness of the sequence constants inside genuine positive partition functions; it does not construct a 4D Wilson torus realization and does not replace the missing actual-Wilson KP wrapping input.

## 3. Nonabelian `Q_8` class-function cumulant/activity testbed

On `Q_8` (classes `{1},{-1},{±i},{±j},{±k}` of sizes `1,1,2,2,2`), take the conjugation-invariant class function `phi=(-1,1,-1,0,1)`. Exact character orthogonality and character coefficients give `a_phi=(0,-1/2,0,1/2,-1/2)`, character `l1` norm `3/2`, Plancherel norm squared `3/4` (the seed prose `1/2` is a known erratum), and `phi^2=(1,1,1,0,1)` with `l1(phi^2)=3/4`, `phi^3=phi`. For rational `eps=61/1000`, `f_eps=1+eps phi` is a strictly positive normalized class function; set `a=1`, activity `w=eps phi`, cumulant `K=log(1+eps phi)`. Since odd/even powers alternate exactly, the closed form
`||K||_1 = (3/2)atanh(eps) - (3/8)log(1-eps^2)`
is exact (cross-checked against the partial series through `k=40` plus geometric tail). Certified intervals:
`theta := e^a||w||_1 in [0.248722787304,0.248722787305] < 1/4`,
`kappa := e^a||K||_1 in [0.252832074039,0.252832074040] > 1/4`.
This is a genuine nonabelian gauge-invariant finite-group realization of the same-budget crossing (activity norm inside `a/4`, cumulant norm outside) complementing the scalar witnesses `K=1/11`, `w=-1/11`. The sharp finite-`a` bounds hold with strict gap: `theta <= F(kappa)=e^a(e^{kappa e^{-a}}-1)`, `kappa <= G(theta)=-e^a log(1-theta e^{-a})` (`checks.py` C2). Scope: class-function single-site density only; no actual-Wilson `(CF)_SN` claim.

## 4. Uniform step control: product-class threshold and nonnormal JSR witness

- **Product-class threshold (`checks.py` D1).** With reference `(2/3,1/3)`, observable `f=±1`, residual `W_r=lambda f`, `lambda=1/20000`, the exact one-step free-energy drift is `c(lambda)=log((2/3)e^{-lambda}+(1/3)e^{lambda})`. Rational exp/log intervals give `|c| in [1.666555554e-5, 1.666555555e-5]`, hence `14|c| < 1/4097 < 15|c|` (certified to 12 digits). So 14 independent steps fit the `(CB1)` `psi`-budget and 15 violate it, while `||W_r||_infty=lambda` is uniform and `K|c|→∞`: uniform residual norm alone is not summable.
- **Finite-horizon, geometric, affine tolerances (`checks.py` D2).** `eps*/57=1/233529`, `eps*/811=1/3322667`, `(1-rho)eps*=1/8194` at `rho=1/2`, and the affine contraction threshold `delta=(1-rho)eps*/C` saturates exactly for `K=0..20`.
- **Nonnormal spectral-radius/JSR witness (`checks.py` D3).** `A=[[1/2,1],[0,1/2]]`, `B=[[1/2,0],[1,1/2]]` both have characteristic polynomial `(lambda-1/2)^2` (spectral radius `1/2`), yet `AB=[[5/4,1/2],[1/2,1/4]]` has trace `3/2`, determinant `1/16` and dominant eigenvalue `(3+2sqrt2)/4 > 29/20 > 1`; `v0=(2,1)` satisfies `(AB)^k v0 >= (5/4)^k v0` for `k=1..8` (exact rational induction). Thus per-step spectral radius `<1` does not give uniform step control; a common adapted norm/condition-number hypothesis is required.

## 5. Ledger impact and toy-to-Wilson overclaim flags

- **C10-L3:** inherited sharp constants re-audited; new certified finite-state positive partition-function realization of the wrapping envelope (`factor>31.95`, limit `32`, unqualified `17` refuted) and Q8 finite-group cumulant/activity crossing; prior-wave unresolved check failures classified as assertion bugs/stale log, not theorem failures. No actual-Wilson input claimed.
- **C10-L7:** exact finite-group/finite-state/truncation checks supplied; `W_100=(2/pi)(200/201)`, tail `2/(201 pi)` exact.
- **Toy-to-Wilson flags:** (i) the `3x3` transfer matrix is a 1D finite-state Markov testbed; its `n^4` profile normalization is formal, not a 4D torus partition function; (ii) the `Q_8` testbed is a single-site class-function model, not a lattice spin-network `(CF)_SN` estimate; (iii) the raw KP composition budget `theta_R->0` and nonnormal matrices are abstract algebra, not a no-go for Wilson RG; (iv) all actual 4D SU(2) Wilson targets `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap, Clay remain `OPEN`.

## 6. Reproduction and files

From the report's working directory:
```
python3 checks.py > checks.log
```
→ `SUMMARY: PASS=86 FAIL=0`, exit 0; pure Python 3 stdlib (`fractions`, `math`), exact rational interval arithmetic, deterministic, reads no files. Read-only reruns of the two prior-wave suites are captured as auxiliary logs (`PASS=117 FAIL=2`, both assertion bugs classified; `PASS=75 FAIL=0`). Files in the working directory: `CLAIM.md`, `checks.py`, `checks.log`, `REPORT.md`.

**Final labels:** exact rational-interval finite certificates and audits `PROVED`; analytic limit `32` `PROVED` (elementary); positive transfer/Q8/product/nonnormal realizations and obstructions in their stated finite/model classes `PROVED` finite / `COUNTEREXAMPLE` (unqualified `17`, spectral-radius-only step control); actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap, Clay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
