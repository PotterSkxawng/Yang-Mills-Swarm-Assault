# Principal-box floor compatibility, rational/irrational scale equicontinuity, and principal-box limit campaign verdict

## Integrator card

- **Exact claims / labels:**
  1. **Exact floor-compatibility theorem (`PROVED`, exact arithmetic).** For `T_N=floor(N s)`, `theta={N s}`, `x_0={N_0 s}`, and integer block factors `L_j>=2`, `N_{j+1}=L_j N_j`, `M_K=N_K/N_0`: a single step is exact (`T_{L N}=L T_N`) iff `{N s}<1/L`; `K` consecutive exact variable-block steps hold iff `M_K x_0<1`; an infinite exact chain exists iff `N_0 s in Z`; for rational `s=p/q` exact rays exist iff `q|N_0`, while for irrational `s` no infinite exact ray exists although exact windows of arbitrary finite length exist; along every fixed `L`, eventual incremental exactness holds iff the reduced denominator of `x_0` is `L`-smooth (all prime factors divide `L`).
  2. **Cumulative floor-defect theorem (`PROVED`, exact arithmetic).** `D_K:=T_{L^K N_0}-L^K T_{N_0}=floor(L^K theta)`, `D_K/L^K -> theta`, and `D_K/T_{L^K N_0} -> theta/(N_0 s)` for `theta>0`; verified exactly for rational and quadratic-irrational scales.
  3. **Uniform scale-equicontinuity propagation theorem (`PROVED`, real analysis).** For floor-local principal-box spectral families, convergence of excited traces at every rational scale `sigma>0` together with uniform scale equicontinuity at an irrational `alpha` implies convergence at `alpha`. Equicontinuity is indispensable: without it, dense rational convergence and uniform tightness do not force the irrational limit.
  4. **Sharp floor-scale jump obstruction (`COUNTEREXAMPLE`, abstract positive transfer operator; not 4D Wilson).** An explicit floor-local diagonal positive trace-class transfer family (simple top eigenvalue `1`) converges at every rational `s>0` to the common limit `0` for every `t>0`, satisfies uniform `(U)`, and fails convergence at one irrational `alpha=sqrt(2)-1` because the even/odd subsequential limits are `e^{-t}` and `e^{-2t}`; uniform scale equicontinuity fails at `alpha`.
  5. **Campaign verdict (`PROVED`/`PROVED-CONDITIONAL`/`COUNTEREXAMPLE`/`NUMERICAL`/`OPEN` per item).** All eight principal-box ledger items are adjudicated below. Actual 4D `SU(2)` Wilson principal-tuned `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain `OPEN`. Closed sub-results are exact floor arithmetic, 2D/finite-group benchmarks, abstract positive-spectrum theorems, or conditional consumer bridges.
- **Scope:** exact floor arithmetic valid for all models; abstract positive transfer-operator/spectrum statements; reduced 2D and finite-group testbeds; no actual 4D `SU(2)` Wilson theorem or counterexample along the principal tuning is claimed.
- **Constants:** `c=1/8192=2^{-13}=1.220703125e-4`; `delta=e^c-1=1.220777633837710765e-4`; `a_*=log(1/delta)=9.010852311502157`; `log(3/delta)=10.109464600170`; `2/137=0.0145985401459854`; `C_*D_*=3416/3425`; `log(3425/3416)=0.0026311958`; `1-e^{-2c}=2.44110825e-4<1/4096`; `s*_Z2=2.122598915422...` and `s*_SU2=2.122598950805...` (distinct, gap `3.5383386e-8`); 2D `U(1)` theta threshold `s*=3.1151243141...` at `gamma=1`.
- **Files:** `REPORT.md` (this note); `checks.py` (pure Python 3 standard library, deterministic, no file reads); `checks.log` (**59368 PASS / 0 FAIL**). Reproduce with `python3 checks.py > checks.log`.
- **One-line public summary:** Exact floor-compatibility and floor-defect theorems, a scale-equicontinuity propagation theorem with a sharp floor-scale jump counterexample, and a scope-locked verdict on the principal-box limit campaign.
- **Opening exploited:** prior-wave floor-compatibility witness (`s=7/10, L=3, N_0=2`: `T_6=4 != 3 T_2=3`) and all-ray obstruction; Schatten-tail/UV-tightness exponent theorems; exact 2D `Z_q`/`U(1)`/`SU(2)` principal-box limits; the consumer bridge and arithmetic-progression tightness theorems.
- **Ledger item moved:** floor-compatible principal sequences and rational/irrational floor-correction continuity moved from `OPEN` to closed exact characterization/cumulative-defect theorem plus `PROVED` conditional scale-equicontinuity propagation and matching `COUNTEREXAMPLE` in the abstract positive-transfer class; the eight principal-box ledger items are line-locked in Section 5. Actual-Wilson targets remain `OPEN`.

---

## 0. Verdict at a glance

1. **Floor compatibility is exact arithmetic, not a soft error (`PROVED`).** For `T_N=floor(N s)`, a straight-path block step from `N` to `L N` is exact iff `{N s}<1/L`. For variable block factors `L_0,...,L_{K-1}>=2` with `M_K=prod_j L_j`, all first `K` steps are exact iff `M_K {N_0 s}<1` (Theorem 1). Hence an infinite exact chain from `N_0` exists iff `N_0 s in Z`; rational `s=p/q` has exact all-`K` rays iff `q|N_0`, irrational `s` has none, yet arbitrarily long finite exact windows exist for every `s>0`. Along a fixed `L`, eventual incremental exactness from some step onward holds iff the reduced denominator of `{N_0 s}` is `L`-smooth (not necessarily a power of `L`; witness `L=6, s=1/2, N_0=1`).

2. **Cumulative defect grows exponentially and is not a small error (`PROVED`).** `D_K=T_{L^K N_0}-L^K T_{N_0}=floor(L^K theta)`, so `D_K/L^K -> theta` and `D_K/T_{L^K N_0} -> theta/(N_0 s)`; individual floor errors `<1` multiply by `L^K` under blocking (Theorem 2). The correct obstruction to exact incremental blocking is the fractional phase `{L^k theta}`, while the cumulative defect measures the discrepancy to the base box.

3. **Rational convergence plus uniform tightness does not determine irrational scales; uniform scale equicontinuity does (`PROVED` + `COUNTEREXAMPLE`).** For a floor-local family depending on `s` only through `s_N=T_N/N`:
   - if every rational scale converges and the family `s -> L_N^{(s)}(t)` is uniformly equicontinuous at an irrational `alpha`, then `L_N^{(alpha)}(t)` converges (Theorem 3);
   - without equicontinuity there is an explicit positive trace-class diagonal family with convergence at every rational `s>0` to the same limit `0`, uniform `(U)`, and nonconvergence at `alpha=sqrt(2)-1` (even/odd limits `e^{-t}` and `e^{-2t}`), where equicontinuity fails (Theorem 4).

4. **Campaign result: actual 4D `SU(2)` Wilson principal-box targets remain `OPEN`.** The campaign proves exact floor arithmetic, atom/no-escape dichotomies, exact 2D `Z_q`/`U(1)`/`SU(2)` limits and sharp exponents, certified interval brackets for the 2D single-time thresholds and finite-`N` atom counts, finite-group all-`L` equivariance testbeds, the exact equivalence `(SCH_p) <=> (U)_ray` on the fixed coarse torus, and conditional consumer bridges. It also records sharp obstructions: all-ray convergence with `(U)` fails full `(CTL)` (prime indicator), finite-time convergence fails full `(CTL)`, analytic-in-`s` ray-only families fail non-integer scales, `(ALIM-mod-C)` alone does not imply Schatten bounds, and naive coarse spatial-link transfer-operator equivariance fails in dimension `>=2`.

---

## 1. Setting and exact dictionary

Fix a physical box scale `s>0`, lattice spacing `a_N=1/N`, `T_N=floor(N s)`, `s_N=T_N/N -> s` with `0 <= s-s_N < 1/N`, spatial lattice torus side `2T_N`, and a principal-tuned coupling sequence `beta_N -> infinity`. Let `R_{N,s}=T_{N,s}/||T_{N,s}||` be the normalized positive trace-class Wilson transfer operator on gauge-invariant spatial wavefunctions, with centre decomposition `e in Z_2^3`, `H_{N,s}=-N log R_{N,s}`, ordered excited levels `E_{e,j}^{(N,s)}` (`j>=j_e`, `j_0=1` neutral, `j_e=0` flux), and
`L_{e,N}^{(s)}(t)=sum_{j>=j_e} e^{-t E_{e,j}^{(N,s)}}` (`t>0`), `X_N(s)=log Tr R_{N,s}^{T_N}=log(1+sum_e L_{e,N}^{(s)}(s_N))`.

Targets (all **OPEN** for actual 4D `SU(2)` Wilson along principal tuning): `(CTL)_s` means `forall e,t>0`, `L_{e,N}^{(s)}(t)->L_{e,infty}^{(s)}(t)<infty`; `(P)_s` means ordered finite spectral convergence `E_{e,j}^{(N,s)}->E_{e,j}^{(infty,s)}<infty` in every sector (no escape); `(FV-LIM)_tr` is all-sector trace convergence at all `t>0` on fixed torus shapes (equal to `(CTL)_s` at the cubic box); `(FV-LIM)_inf` is `(CTL)_s` plus infinite atoms sectorwise (equal to `(CTL)_s AND (P)_s`); `(RG-LIM)_s` is trace convergence of the fixed-coarse exact coarse actions `A_K^{(N_0)}=B_L^K A_{W,beta_{N_K}}` on `N_K=L^K N_0`; `(B_tun)` is `exists s>0 forall N>>1: X_N(s)<=c=1/8192`; Smith `E` is `exists ell_0,K forall N>=K: D_N(h;ell_0)<=2/137`.

For abstract spectral statements below, a finite positive excited spectral measure `mu_N^{(s)}=sum_j delta_{E_{N,j}^{(s)}}` with Laplace transform `L_N^{(s)}(t)` is **floor-local** if `mu_N^{(s)}` depends on `s` only through the integer floor box `T_N(s)=floor(N s)`, equivalently only through `s_N=T_N(s)/N` (finite-`N` principal-box geometry with fixed tuning is floor-local).

---

## 2. Floor-compatible principal sequences and cumulative defect

### Theorem 1 (exact `K`-step compatibility; `PROVED`, exact arithmetic)

Let `s>0`, `N_0>=1`, `T_N=floor(N s)`, `x_0={N_0 s}`, integers `L_0,...,L_{K-1}>=2`, `M_j=prod_{i<j}L_i` (`M_0=1`), and `N_j=M_j N_0`.
1. **Single step:** `T_{L m}=L T_m` iff `{m s}<1/L`.
2. **`K`-step variable block:** `T_{N_{j+1}}=L_j T_{N_j}` for all `j=0,...,K-1` iff `M_K x_0<1`.
3. **Infinite chain / ray:** an infinite exact chain `N_{j+1}=L_j N_j` from `N_0` exists iff `N_0 s in Z`; for fixed `L`, `T_{L^K N_0}=L^K T_{N_0}` for all `K>=0` iff `N_0 s in Z`. Thus rational `s=p/q` (lowest terms) has exact rays iff `q|N_0`, and irrational `s` has none.
4. **Finite windows:** for every `s>0` and every finite multiplier word `(L_0,...,L_{K-1})`, there are arbitrarily large `N_0` with all first `K` steps exact; in particular irrational `s` admits exact windows of every finite length.
5. **Eventual incremental exactness:** for fixed `L>=2` and `theta={N_0 s}`, there exists `K_0` with `T_{L^{k+1}N_0}=L T_{L^k N_0}` for all `k>=K_0` iff `theta` is rational with reduced denominator `L`-smooth (all prime factors divide `L`; `theta=0` included). The least `K_0` is the least `j` with `L^j theta in Z`. In particular “power of `L`” is too strong: `L=6, s=1/2, N_0=1` has denominator `2` (not a power of `6`) yet all steps `k>=1` are exact.

**Proof.**
(1) Write `m s=q+u` with `q=T_m in Z`, `u={m s} in [0,1)`. Then `T_{L m}=floor(L q+L u)=L q+floor(L u)`, equal to `L q` iff `floor(L u)=0` iff `u<1/L`.

(2) Write `N_0 s=m+x_0`, `m=T_{N_0}`. Then `N_j s=M_j m+M_j x_0`. Induct on `j`: if the first `j` steps are exact, then `T_{N_j}=M_j m+floor(M_j x_0)` and `{N_j s}={M_j x_0}=:r_j`; step `j` is exact iff `floor(L_j r_j)=0` iff `r_j<1/L_j` iff `M_{j+1}x_0<1` (because if `r_j<1/L_j` then `r_{j+1}=L_j r_j=M_{j+1}x_0`; conversely exactness at all steps forces `r_j=M_j x_0` and `M_{j+1}x_0<1`). Induction gives all first `K` steps exact iff `M_K x_0<1`.

(3) If `x_0=0`, every step is exact. If `x_0>0`, `M_j>=2^j`, so `M_j x_0>=1` for some finite `j`; by (2) the chain stops. The fixed-`L` ray is the special case `M_K=L^K` (or run the same argument at every step); for rational `s=p/q`, `x_0=0` iff `q|N_0`.

(4) For irrational `s`, Weyl equidistribution makes `{N_0 s}<1/M_K` for infinitely many `N_0` (density `1/M_K`); for rational `s`, every multiple of the denominator has `x_0=0`. Existence of arbitrarily large `N_0` follows from periodicity (rational) or equidistribution (irrational).

(5) Put `x_k={L^k theta}`, `N_k=L^k N_0`. Step `k` is exact iff `x_k<1/L`; then `x_{k+1}=L x_k`. If `x_{K_0}=0`, all later `x_k=0` and all steps are exact. Conversely, suppose all steps `k>=K_0` are exact and `x_{K_0}>0`; then as long as conditions hold, `x_{K_0+j}=L^j x_{K_0}` until it reaches `>=1/L`, forcing a failure, contradiction. Hence `L^{K_0} theta in Z`, so the reduced denominator of `theta` divides `L^{K_0}`, i.e. is `L`-smooth. Conversely, if the reduced denominator is `L`-smooth, some `L^j theta` is an integer, and every step `k>=j` is exact. QED.

**Exact checks (Section S1-S3 of `checks.py`).** 8500 single-step instances (`L=2..6`, rationals `p/q`, `q<10`, `N<=25`), 38115 variable-word instances (`K<=4`, `L in {2,3,4}`, `N_0<10`), 9840 rational ray instances and quadratic-irrational `sqrt(2)` instances by exact `isqrt` arithmetic confirm (1)-(3). For `s=sqrt(2)`, `L=2`, the shortest bases with `K` exact cumulative steps for `K=1..12` are `1, 3, 5, 17, 29, 29, 99, 169, 577, 985, 985, 3363`, and the maximal exact prefix over `N_0<=500` is `K=8,5,4,3` for `L=2,3,4,5` (no infinite ray).

### Theorem 2 (cumulative floor defect; `PROVED`, exact arithmetic)

For `theta={N_0 s}` and integers `L>=2`, `K>=1`:
`D_K:=T_{L^K N_0}-L^K T_{N_0}=floor(L^K theta) in {0,...,L^K-1}`, and for `theta>0`, `D_K/L^K -> theta` with `0 <= theta-D_K/L^K < L^{-K}`, and `D_K/T_{L^K N_0} -> theta/(N_0 s) in (0,1]`.

**Proof.** Write `N_0 s=m+theta`; then `T_{L^K N_0}=L^K m+floor(L^K theta)` and `L^K T_{N_0}=L^K m`. The bounds and limits are immediate from `L^K theta-1<floor(L^K theta)<=L^K theta`. The normalized defect identity `s_{L^K N_0}-s_{N_0}=D_K/(L^K N_0)` follows by subtracting `T_{N_0}/N_0` from `T_{L^K N_0}/(L^K N_0)`. QED.

**Checks (S4).** 360 exact instances verify `D_K=floor(L^K theta)`, `D_K/L^K -> theta` bounds, and the normalized defect identity for rational scales and `sqrt(2)`. Note: `D_K` alone does not obstruct eventual exact incremental blocking once `L^j theta` becomes integral; the phase criterion in Theorem 1(5) is the correct one (erratum below).

---

## 3. Scale equicontinuity: propagation theorem and sharp floor-scale jump

### Theorem 3 (rational-to-irrational floor propagation; `PROVED`)

Fix `t>0` and irrational `alpha>0`. Let `L_N^{(s)}(t)` be floor-local finite excited traces. Assume:
- **(A) rational convergence:** for every rational `sigma>0`, `lim_{N->infty} L_N^{(sigma)}(t)=:L_infty(sigma,t)` exists in `R`;
- **(B) uniform scale equicontinuity at `alpha`:** for every `eps>0` there exists `delta>0` such that for all `N>=1` and all rationals `sigma,tau` in a fixed neighborhood of `alpha` with `|sigma-tau|<delta`, `|L_N^{(sigma)}(t)-L_N^{(tau)}(t)|<eps`.

Then `lim_{N->infty} L_N^{(alpha)}(t)` exists in `R` and equals `lim_{sigma->alpha, sigma in Q} L_infty(sigma,t)`.

**Proof.** Hypothesis (B) passes to the pointwise limit: for rational `sigma,tau` close, `|L_infty(sigma)-L_infty(tau)|<=eps`, so the limit function is uniformly continuous near `alpha` and `ell:=lim_{sigma->alpha, sigma in Q}L_infty(sigma)` exists. Fix `eps>0` and take `delta` from (B). Choose a rational `tau` with `|tau-alpha|<delta` and `|L_infty(tau)-ell|<eps`. Let `sigma_N:=T_N(alpha)/N in Q`; then `sigma_N->alpha`, and floor-locality gives `L_N^{(alpha)}(t)=L_N^{(sigma_N)}(t)` because both scales share the integer box `T_N(alpha)`. For `N` large, `|sigma_N-tau|<delta`, so
`|L_N^{(alpha)}(t)-ell| <= |L_N^{(sigma_N)}(t)-L_N^{(tau)}(t)| + |L_N^{(tau)}(t)-L_infty(tau)| + |L_infty(tau)-ell| < 3 eps`. QED.

**Corollary (all-`t` propagation; `PROVED-CONDITIONAL` on (A),(B)).** If (A) and (B) hold for every `t>0`, then `(CTL)_s` at `alpha` holds for all `t>0`. For actual 4D `SU(2)` Wilson neither (A) (rational-scale convergence on the full sequence) nor (B) (a uniform Wilson floor-smoothing/derivative bound) is known; both remain `OPEN`.

**Consistency check (S6).** The smooth floor-local family `L_N^{(s)}(t)=exp(-t(1+s_N))` at `t=1` satisfies (A) and (B), and `L_N^{(alpha)}(1)->exp(-(1+alpha))`; the checks sample `N<=5000` at `alpha=sqrt(2)-1` with `delta=1e-7`, worst oscillation `<0.01`. This shows hypotheses (A)-(B) are non-vacuous even though the functions `s->L_N^{(s)}` are floor step functions.

### Theorem 4 (sharp floor-scale jump counterexample; `COUNTEREXAMPLE`, abstract positive transfer class)

Fix `alpha=sqrt(2)-1` and define `s_N=T_N(s)/N`. Define a one-excited-level diagonal positive trace-class transfer operator `R_N^{(s)}=diag(1,e^{-E_N^{(s)}})` with `L_N^{(s)}(t)=e^{-t E_N^{(s)}}` and
`E_N^{(s)} = 1` if `|s_N-alpha|<1/N` and `N` even; `E_N^{(s)}=2` if `|s_N-alpha|<1/N` and `N` odd; `E_N^{(s)}=1+log N` otherwise.
Then:
1. **Floor-local:** `E_N^{(s)}` depends on `s` only through `T_N(s)=floor(N s)`.
2. **Convergence at every rational scale to a common limit:** for every `s != alpha`, eventually `|s_N-alpha|>1/N`, so `L_N^{(s)}(t)=e^{-t}N^{-t}->0`; in particular for every rational `sigma>0`, `L_N^{(sigma)}(t)->0` for all `t>0`.
3. **Uniform tightness `(U)`:** `E_N^{(s)}>=1`, so `0<L_N^{(s)}(t)<=1` for all `N,s,t>0`.
4. **Nonconvergence at `alpha`:** since `alpha` is irrational, `s_N=alpha-{N alpha}/N` with `0<{N alpha}<1`, hence `|s_N-alpha|={N alpha}/N<1/N` for every `N`. Therefore `L_N^{(alpha)}(t)=e^{-t}` for even `N` and `e^{-2t}` for odd `N`, with two distinct subsequential limits for every `t>0`; ordered spectra also oscillate between `1` and `2`, so `(P)` fails.
5. **Failure of scale equicontinuity at `alpha`:** for large even `N`, put `sigma_N=T_N(alpha)/N` and `tau_N=(T_N(alpha)-1)/N`. Both are rational, `|sigma_N-tau_N|=1/N`, both lie within `2/N` of `alpha`, but `|T_N(tau_N)/N-alpha|=(1+{N alpha})/N>1/N`, so `L_N^{(sigma_N)}(t)=e^{-t}` while `L_N^{(tau_N)}(t)=e^{-t}N^{-t}`; the difference tends to `e^{-t}>0`. Hence (B) fails for any `eps<e^{-t}/2`.

Thus rational convergence, common limits, uniform tightness and even floor-locality do not imply the irrational limit without uniform scale equicontinuity; Theorem 3 is sharp. This is an abstract positive transfer/spectrum example, not an actual 4D Wilson counterexample.

**Checks (S5).** Exact integer arithmetic confirms `T_N(alpha)=isqrt(2 N^2)-N` and `|s_N-alpha|<1/N` for `N<=1500`; exact rational `Fraction` checks confirm eventual exit from the floor window for `s=1,1/3,3/2,7/10,2/5,9/8` (last `N` in window `1,12,1,5,70,1`); the even/odd gaps `e^{-t}-e^{-2t}` are logged at `t=0.25,0.5,1,2,5` (`0.17227, 0.23865, 0.23254, 0.11702, 0.00669`); equicontinuity jumps at `N=100,1000,10000` are bounded away from zero.

---

## 4. Checks and reproducibility

`checks.py` is pure Python 3 standard library, deterministic, reads no files, and prints one final line `ALL CHECKS PASSED (59368) FAIL=0`. Sections:
- **S0:** inherited constants `c, delta, a_*, log(3/delta), 2/137, log 2 > c` (exact and float checks).
- **S1:** 8500 exact single-step floor-criterion cases plus the `s=7/10,L=3,N_0=2` failure witness.
- **S2:** 38115 exact variable-block `K<=4` instances proving `all steps exact <=> M_K x_0<1`.
- **S3:** 9840 rational ray and exact `sqrt(2)` `isqrt` instances; no infinite ray for `sqrt(2)`.
- **S4:** 360 cumulative-defect identity and limit-bound instances for rationals and `sqrt(2)`.
- **S5:** 1520 counterexample instances: floor identity, rational window exit, even/odd trace gaps, `(U)` bound, rational limit `0`, and equicontinuity jump.
- **S6:** smooth family sanity for Theorem 3 (rational convergence, equicontinuity at `delta=1e-7`, irrational convergence).
- **S7:** consumer/bridge constants audit (`1-e^{-2c}=2.44110825e-4`, `2/137>c`, `C_*D_*=3416/3425`, dyadic rate `0.0026311958`, 2D thresholds).

---

## 5. Campaign synthesis: eight principal-box ledger items

| Item | Ledger target | Final status / label | Accepted evidence and scope |
|---|---|---|---|
| 1 | Actual-Wilson `(CTL)_s` for all `s,e,t`, or explicit obstruction | **OPEN** (sharpened) | Exact chain `(CTL)_s <=> (U)_s AND (I)_s`; under `(I)_s`, tightness on `[1,infty)` is automatic, so the unique missing Wilson input is `(U)_{(0,1)}`. Cubic-sector collapse to four Walsh orbits and centre-twist trace dictionary `PROVED`. Time-set determination: under `(U)`, convergence at any unbounded time set (or any set with positive finite accumulation point) already forces full `(CTL)` in the finite-integer-multiplicity trace class (`PROVED`); for arbitrary bounded-mass weighted positive measures the exact criterion is the Blaschke sum `sum z/(1+z^2)=infty`, with Muntz-Szasz counterexamples when finite. Abstract sharp obstruction `t_U=p_0` for every rational `p_0 in (0,1)` with `(I)_s`, `(B_tun)`, convergence for `t>=p_0`, failure on `(0,p_0)`; compensated-swap counterexample shows all-sector quantifier is stronger than total trace convergence. The all-ray prime obstruction survives reflection positivity, entrywise positivity improving, uniform spectral gap `>=1/2`, uniform trace bounds and uniform Schatten bounds for all `p>0` (explicit finite PSD strictly positive Walsh-Hadamard matrices and finite reflection-positive 1D chains). Actual 4D Wilson: OPEN. |
| 2 | Actual-Wilson `(P)_s` / no-escape / infinite-atom alternatives | **OPEN** (sharpened) | Atom dichotomy under `(CTL)_s`: sector atom number `k_e in Z_{>=0} union {infty}`, `(P)_s <=> k_e=infty`, finite-`k` escape, `k_e=lim_{t->0}L_e(infty)(t)`; `(B_tun)+(CTL)_s` allows `k=0`, finite `k`, and `infty`. 2D positive-gauge concentration no-partial-escape: for 2D `U(1)`/`SU(2)` with nonnegative character coefficients, `k_e in {0,infty}`; 2D `Z_q` has exactly `q-1` atoms. Exact finite-time non-identifiability (same trace at sampled times, finite vs infinite atoms) and tensor-product finite-atom witness. Actual 4D `(P)_s`: OPEN. |
| 3 | `(FV-LIM)/(RG-LIM)` and exact coarse actions `A_K` with all-`L` block-spin equivariance | **OPEN** for actual-Wilson `(RG-LIM)`; **adjudicated** | Partition-function/twisted-partition-function identity and aligned-plane centre-sector intertwining for straight-path blocking for every `L>=2` `PROVED`; odd/even-`L` `OPEN` caveat for aligned-plane maps retired. Literal coarse spatial-link transfer-operator spectrum identity is `COUNTEREXAMPLE` in `d>=2` (4D `Z_2`, `L=2,S=1`: fine gauge-invariant dimension `131072` vs coarse `8`; 2+1D `Z_2` recurrence order 11 vs 4). Exact nonabelian `D_4` and `Z_q` testbeds certify `T_{LS}^L=T_S^{L^2}`, explicit fibre coarse kernels `A_1=B_L A`, composition `B_M B_L=B_{LM}`, and a non-straight `Z_5` sector-label break `1->3`. In exact 2D `U(1)`/`SU(2)` Wilson gauge: weight-powering lemma `q -> q^{L^2}` for every `L>=2`; along a compatible ray `N_K=L^K N_0`, `(RG-LIM)` holds iff `gamma_K=N_K^2/beta_{N_K}` converges in `(0,infty]`; tightness exponent obeys `t_U=0` iff `liminf gamma_K>0` and `t_U=infty` iff `liminf gamma_K=0` (no finite positive `t_U`). Positive-density squarefree-cutoff family (`gamma_N=gamma_0` on non-squarefree `N`, `gamma_1 != gamma_0` on squarefree `N`, density `6/pi^2`) has every geometric ray converging to `gamma_0` yet fails full `(CTL)_s`, `(P)_s`, `(FV-LIM)` for every `s>0`: an actual 2D Wilson obstruction, not abstract. Actual 4D Wilson: OPEN. |
| 4 | Leading route `(ALIM-mod-C)+(SCH_p)` Schatten/analytic bounds on fixed coarse torus | **OPEN** for actual Wilson; route sharpened | Exact identity `||R_{K,e}||_p^p=delta_{e,0}+L_{e,N_K}(p/N_0)` gives `(SCH_p) <=> (U)_ray` (ray-restricted uniform tightness). Uniform fixed-tube holomorphic extension `(ANL)` implies uniform Schatten bounds for all `p>0` and `(CTL)_s` along the compatible ray (plus `(P)` if the limit operator is injective). `(ALIM-mod-C)` alone insufficient: 2D `U(1)`/`SU(2)` positive gauge families have uniform `C^r` convergence, `(P)`, HS convergence, injectivity, yet `t_U=c` (`1/4`, `1/10`) exact. Printed uniform-tail inference of prior theorem is `COUNTEREXAMPLE` as written, repaired by Lemma S; strict positivity does not imply injectivity. Actual Wilson `(ALIM-mod-C)`, `(U)_ray`, `(ANL)`, injectivity: OPEN. |
| 5 | Floor-compatible principal sequences and rational/irrational `s` floor-correction continuity | **CLOSED** in floor-arithmetic/abstract scope; actual-Wilson floor smoothing **OPEN** | Theorems 1-4 above: exact single/variable-block/ray criteria, exact finite windows, `L`-smooth eventual criterion, cumulative-defect theorem, monotone floor-time correction lemma, scale-equicontinuity propagation theorem, sharp floor-scale jump counterexample, analytic-in-`s` floor-ray-only counterexample, and exact floor-bias analysis in 2D `Z_2/Z_q/U(1)/SU(2)`. No Wilson-specific uniform floor-smoothing bound is proved. |
| 6 | Single-time `X_cont(s)<=c` decision without full `(CTL)/(P)` | **OPEN** (boundary classified; no dedicated lane) | Strict margin `X_cont(s)<c` under one-box trace convergence implies `(B_tun)` and Smith-type consumer without `(P)`; equality `X_cont(s)=c` is undecided by limits even under all-`s` `(CTL)+(P)` (paired equality families pass/fail `(B_tun)` with identical continuum limits); `X_cont(s)>c` eliminates that scale; surviving zero-energy excited atom forces `X_cont(s)>=log 2>c`; gap floor `E_{(k)}>=log(k/delta)/s`. Actual-Wilson evaluation: OPEN. |
| 7 | Exact 2D `U(1)`/`SU(2)`/finite-group limits and UV-tightness exponents; separators for actual-Wilson transfer | **PROVED** in 2D/testbed scope; actual-Wilson separator **OPEN** | 2D `Z_q`: complete exact large-`N` expansion of all excited levels, exact `N^{-2}` coefficient for generic `(q,m)`, exact `N^{-4}` for exceptional `q=2,4,m=q/2` even `q>=6`, sharp order classification (repairs undefined `delta_q`). 2D `U(1)` critical scaling: exact subleading expansion `E_k=s gamma k^2 + s gamma^2 k^2/(2N^2) + O(N^{-4})`, theta trace threshold `s*=3.1151243141` at `gamma=1`. 2D `SU(2)`: exact `E_{1/2}=2 sigma s` for every `N`, identically vanishing `N^{-2}` level term, exact `N^{-4}` coefficient. Tightness exponents `t_U=h_+=0` with exact counting constants for critical families vs finite atoms for `Z_q` vs `t_U=c>0` for UV-tail counterexamples. Thresholds `s*_Z2=2.122598915422` and `s*_SU2=2.122598950805` separated by `3.5383386e-8`. Actual Wilson `t_U`: OPEN. |
| 8 | Bridge from principal-box limits to `(B_tun)`, Smith `E`, `(H2)`, mass gap with constants | **PROVED-CONDITIONAL** bridge; actual Wilson inputs **OPEN** | Acyclic consumer graph; minimal missing-hypothesis frontier; gap floor `E_{(k)}>=log(k/delta)/s`; Hilbert-Schmidt plus single Schatten exponent `p<sN_0` gives trace convergence at physical `t>p/N_0`; exact rates `6.261158339/ell_0` and pinned `7.396678162/ell_0`; `Phi_*(c)=2.79425235e-5`, `Phi_MAC(c)=2.30149097e-4`, `x_crit=9.544279e-4`, `x_*=2.7115718e-3`, `R_*=5.17079056`; no edge between principal-box limits and `(H2)_diag`/block-averaging inputs. Actual-Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(B_tun)`, Smith `E`, mass gap: OPEN. |

### Companion verified results used in the synthesis

- **Exact floor computation lane:** exhaustive single/K-step census (21600/8640 cases), cumulative defect and normalized ratio, floor-time correction lemma with endpoint sharpness, analytic-in-`s` ray-only family `E_{N,1}(s)=1+sin^2(pi N s)` (`COUNTEREXAMPLE`, fails full `(CTL)` at every non-integer `s` while converging along floor-compatible rays), exact floor-bias bounds in 2D `Z_2` (`0<=X_N^{floor}-X_cont<=2 sqrt(sigma)e^{-1/2}/N`), and exact defect-ratio limits (`1/3`, `1/7`).
- **Certified interval computation lane:** machine-checked directed-rounding interval brackets certify the single-time thresholds `X_cont(s)<=c` for 2D `SU(2)` (`s_* in [2.12259895080548688321758187, 2.12259895080548688321763482]`) and 2D `U(1)` (`s_* in [3.11512431406233450027527018, 3.11512431406233450027532313]`), tuning/level brackets for `N=4,8,16,32` with certified finite-`N` atom counts (SU(2) `1,2,3,4,7` at `M=3,6,12,20,50`; U(1) `1,2,3,4,7,9` at `M=3,6,12,20,50,100`), an exact rational Sturm/PSD certificate for the 4D `Z_2` `1^3` transfer matrix at `u=1/2` (7 excited atoms, threshold `T_cert=15`), and exact finite-window indistinguishability for `(P)_s` (44 PASS / 0 FAIL, 21 mutation/corruption rejections).
- **Time-set determination and reflection-positive obstruction reports:** in the finite-integer-multiplicity trace class under `(U)`, convergence at any unbounded time set or any set with a positive finite accumulation point forces full `(CTL)` (`PROVED`), settling the sparse-infinite-set question for all unbounded sets (`{2^k}`, `{k^2}`); the weighted bounded-mass iff is the Blaschke sum `sum z/(1+z^2)=infty` with Muntz-Szasz counterexamples when finite; the arithmetic-progression time-set proof's half-plane sum must be on `Z cap (a,infty)`, not total `sum 1/z`. Any finite positive spectrum with spectral sum `<1` is realized by a symmetric PSD entrywise strictly positive matrix in a Walsh-Hadamard basis and by a finite reflection-positive 1D nearest-neighbour transfer matrix; explicit rational prime/composite 2x2 and escaping-tower families have all-ray common limit `4^{-t}`, `(U)`, uniform Schatten bounds for all `p>0` (`t_U=0`), uniform gap `>=1/2`, yet fail full `(CTL)` at every `t>0` and `(P)` (13919 PASS).
- **Machine-checked Lean rational core:** a self-contained Lean 4 file (414 lines, `import Init` only; 31 axiom audits, zero `sorry`/`admit`/`native_decide`/new axioms/unsafe/partial; 509262 PASS Python cross-checks) kernel-checks the finite rational skeletons: all-`L` straight-path power-trace equivariance and block composition, tightness atom-count bound and tail monotonicity, two-atom power-sum uniqueness, exact PTE(4,3) finite-sampling barrier, exact rational floor step compatibility, cumulative defect and all-`K` ray criterion, and rational threshold constants. Real exponentials, measures, Laplace transforms, analytic propagation, Schatten bounds, floor-correction continuity and all actual 4D Wilson statements are not formalized (`OPEN`).
- **Independent replication referee:** 13 claim clusters attacked from scratch: 8 clean PASS, 5 PASS-WITH-ERRATUM/REFINEMENT, 1115/0 checks plus 60/0 consumer-DAG audit; no headline theorem refuted, two new formula/quantifier errata and one high-precision numerical refinement recorded below.
- **Exact reproducibility lane:** four seed check suites reproduce with hashes (6415/0, 99/0, 351/0, 205/0), clean-room reimplementation 32/32 PASS, and negative/corruption controls 4/4.
- **Adversarial audits:** conditional route survives after Lemma S repair and `(ANL)` isolation; strict-positivity injectivity counterexamples; coarse spatial-link operator counterexample; threshold and sign-convention errata; no overclaim of actual-Wilson closure in any campaign report.

---

## 6. Errata and adjudications

1. **Floor typo:** the correct single-step criterion is `{N s}<1/L`, not `{N s/L}<1/L`; recorded across campaign texts.
2. **Eventual floor-ray criterion:** repaired from “power of `L`” to “`L`-smooth reduced denominator” of `{N_0 s}`; witness `L=6, s=1/2, N_0=1` (`theta=1/2`, denominator 2 not a power of 6, yet `T_{6^{k+1}}=6 T_{6^k}` for every `k>=1`).
3. **2D threshold split:** `s*_Z2=sqrt(a_*/2)=2.122598915422...` and `s*_SU2=2.122598950805...` are distinct (gap `3.5383386e-8`); name the model with the value.
4. **Prior theorem route repairs:** printed uniform-tail inference is false as stated (counterexample `r_{K,j}=1/K` for `j<=K`: uniform `ell^1` bound but tail `(K-2)/K -> 1`), repaired by Lemma S `sum_{j>J}r_{K,j}^t <= C_p(C_p/J)^{(t-p)/p}`; strict positivity of a kernel does not imply injectivity (`J_n/n` rank one; analytic `1+1/2 cos(x-y)` rank `<=3`); `(ALIM-mod-C)` needs analytic-tube `(ANL)`; exact blocking needs `N_0 s in Z`.
5. **Report-text errata accepted:** reversed rational witnesses/constants in a report proof text and kernel normalization constant corrected by erratum; qualitative `t_U=c` results survive (checks use correct witnesses).
6. **Even-`L` caveat retired** for aligned-plane straight-path blocking; non-straight maps retain an extra hypothesis.
7. **Coarse spatial-link identity refuted** in dimension `>=2`; use partition-function/fibre-OS transfer or Markov-order-1 restriction for `(RG-LIM)`.
8. **Prime all-ray sign convention:** correct realization is `E_{N,1}=2-1_{N prime}` (prime `1`, composite `2`); obstruction unchanged.
9. **Undefined `delta_q` placeholder** in the 2D `Z_q` seed theorem superseded by exact asymptotic classification (order 2 except `q=2`, `q=4`, and `m=q/2` even `q>=6`, which have order 4).
10. **2D `U(1)` critical endpoint:** `(CTL)_s` holds iff `N^2/beta_N` converges in `(0,infty]`, not `[0,infty]`; `gamma_N -> 0` makes every trace diverge and `t_U=infty`.
11. **Generalized-`Z` time-set clause (precise reading):** the weighted bounded-mass positive-measure class is determined exactly by the Blaschke sum `B(Z)=sum_{z in Z} z/(1+z^2)=infty`; when `B(Z)<infty` (e.g. `Z={2^{-k}}`), Muntz-Szasz gives two distinct finite weighted measures with equal Laplace transforms on `Z` and different value elsewhere. The seed proof's half-plane sum is on `Z cap (a,infty)`, not total `sum 1/z` (so `Z={1/k}` is a proof-gap boundary). In the finite-integer-multiplicity trace class under `(U)`, this obstruction disappears: convergence at any unbounded `Z` (including `Z={2^k}` and `Z={k^2}` with `sum 1/z<infty`) suffices for full `(CTL)`. The arithmetic-progression theorem survives.
12. **2D `SU(2)` `N=32` trace refinement:** high-precision recomputation gives `Delta X=4.162263e-9`, `N^4 Delta X=0.0043644` (instead of double-precision `4.104932e-9`, `0.004304`), closer to the `O(N^{-4})` coefficient `0.004360189`; theorem unchanged.

---

## 7. Consumer bridge and constants

- **Finite-`N` dictionary to limit:** under `(CTL)_s`, Laplace reconstruction yields unique purely atomic sector limits, ordered extended-real convergence, canonical diagonal `H^(s)`; `(CTL)_s AND (P)_s` iff infinite atoms sectorwise iff cubic-box `(FV-LIM)`; compact resolvent and trace-class Gibbs semigroup then follow.
- **Single-time criterion:** one-box trace convergence plus strict `X_cont(s)<c=1/8192` implies `(B_tun)` with no `(P)` and no all-`s` convergence. Equality is undecided; `X_cont(s)>c` eliminates that scale.
- **Gap floor:** under `(CTL)_s` and `X_cont(s)<=c`, `E_{e,0}^{(infty,s)}>=log(1/delta)/s=a_*/s`; `k`-th level `E_{(k)}>=log(k/delta)/s`; a zero-energy excited atom gives `X_cont>=log 2>c`.
- **Schatten conversion:** on a fixed coarse torus with spacing `N_0`, HS kernel convergence plus one uniform Schatten-`p` bound with `p<t N_0` gives excited trace convergence at time `t`; a single-box feed needs one `p<sN_0`.
- **Exact constants:** `c=1/8192`; `delta=e^c-1=1.220777633837710765e-4`; `a_*=9.010852311502157`; `log(3/delta)=10.109464600170`; `2/137=0.0145985401459854`; `C_*=1708/25=68.32`; `C_*D_*=3416/3425`; `log(3425/3416)=0.002631195787865`; `Phi_*(c)=2.7942523523e-5`; `Phi_MAC(c)=2.3014909717e-4`; `x_crit=9.5442790266e-4=7.81867c`; `x_*=2.711571818314e-3=22.213c`; `R_*=5.1707905627`; pinned margins `(32/63)^8/64=6.9230179388e-5<c` and `(32/63)^{15/2}/64=9.7138354535e-5<c`; rates `6.261158339/ell_0` and `7.396678162/ell_0`.
- **Interface separation:** no principal-box node feeds the block-averaging/`(H2)` inputs, and no block-averaging/consumer/existence node feeds back into `(CTL)_s`, `(P)_s`, `(FV-LIM)`, or `(RG-LIM)`.

---

## 8. Remaining OPEN items and next-wave target

1. **Actual 4D `SU(2)` Wilson `(CTL)_s`:** `(CTL)_s <=> (U)_s AND (I)_s`; `(I)_s` plus uniform tightness `(U)_{(0,1)}` is the exact remaining input, equivalently rational convergence plus uniform scale equicontinuity, or `(U)` plus convergence on an arithmetic-progression/Blaschke-divergent time set. Non-ray uniformity is necessary (all-ray and finite-time obstructions).
2. **Actual-Wilson `(P)_s`:** requires `lim_{M->infty}liminf_N n_{e,N}(M)=infty` in every sector or exclusion of finite-`k`/total escape; 2D segment proofs do not transfer.
3. **Actual-Wilson `(ALIM-mod-C)+(SCH_p)`:** `(SCH_p)` is exactly ray uniform tightness `(U)_ray`; the missing action/tail inputs are `(ALIM-mod-C)`, `(U)_ray`, `(ANL)` and injectivity, plus cross-ray/floor control for full `(CTL)_s`.
4. **Single-time `X_cont(s)<=c`:** needs actual-Wilson single-box strict margin or all-`s` disproof; boundary classification complete.
5. **Actual-Wilson floor smoothing:** no Wilson-specific uniform floor-smoothing/derivative bound is known; floor arithmetic and abstract continuity are closed.
6. **2D benchmarks and separators:** 2D `Z_q`/`U(1)`/`SU(2)` limits, sharp exponents and tightness exponents are exact; actual-Wilson UV-tightness exponent `t_U`/separator remains open.
7. **Consumer bridge:** conditional DAG and constants are complete; actual-Wilson inputs M1-M4 (uniform tightness plus discrete-time convergence, strict single-box margin, four-shape `(FV-LIM)`, independent `(H2)`/block-averaging inputs) remain open.

**Next-wave decisive target:** prove or sharply obstruct one named actual-Wilson input above, preferably `(ALIM-mod-C)` plus a fixed-tube analyticity/Schatten bound on the fixed coarse torus, or full-sequence uniform tightness `(U)` at tuned 4D `SU(2)` Wilson, or an actual-Wilson `(P)` density-of-states lower bound; alternatively construct an explicit actual-Wilson principal-tuning obstruction.

---

## 9. Reproducibility and files

From this directory: `python3 checks.py > checks.log` reproduces all 59368 checks with zero failures under Python 3 standard library only (no file reads, no network, no randomness). Files: `REPORT.md`, `checks.py`, `checks.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
