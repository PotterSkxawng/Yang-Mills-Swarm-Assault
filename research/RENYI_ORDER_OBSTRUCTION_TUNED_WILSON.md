# Integrator card

- **Public title:** Renyi-order duality and a quantifier obstruction for the tuned-box multiplicity gap along post-asymptotic-freedom sequences.
- **One-line public summary:** The exact tuned-box criterion `q_T - log M_eff >= a_*` is the `alpha -> infinity` limit of a one-parameter family of Renyi-order lower certificates `q_T - H_alpha(p)`; every finite order is strictly lossy, no fixed finite order can certify the criterion along post-AF-like sequences even under a uniform strict margin, and strict-margin spectral convergence makes a quantified finite order sufficient. Actual 4D SU(2) Wilson remains `OPEN`.
- **Claims and labels:**
  1. `PROVED`: exact Renyi-order duality for every finite positive transfer spectrum: with `p_j=b_j/S`, `y_j=b_j/b_1`, `M_eff=S/b_1=sum_j y_j`, `A_alpha=sum_j y_j^alpha`,
     `H_alpha(p) = log M_eff + (1/(alpha-1)) log(M_eff/A_alpha)`,
     `q_T - H_alpha(p) = d_B - (1/(alpha-1)) log(M_eff/A_alpha) <= d_B`,
     `0 <= H_alpha(p) - log M_eff <= log M_eff/(alpha-1)`, and
     `d_B = sup_{alpha>1} (q_T - H_alpha(p)) = lim_{alpha->infinity}(q_T - H_alpha(p))`.
     Equality at any finite `alpha>1` holds iff all positive excited weights equal `b_1`; with simple top excited eigenvalue, iff `M_eff=1` (one excited state).
  2. `PROVED` and sharp: the finite-order loss bound `log M_eff/(alpha-1)` is attained in the limit of many distinct subleading weights of equal small size. Explicit rational simple spectrum with `alpha=2`, `eta=0.1`, `M_eff=10`, `L=1000`: `d_B = a_*+0.1 = 9.110852311502...` (passes the criterion with uniform margin) yet `q_T - H_2 = 6.892378554921... < a_* = 9.010852311502...`, a loss of `2.11847...`.
  3. `PROVED` + abstract `COUNTEREXAMPLE` sequence: for every `eta>0` there is a sequence of finite simple positive transfer spectra with `d_B,N = a_* + eta` identically (uniform strict pass) and `q_T,N -> infinity` (post-AF-like edge growth) such that for every fixed `alpha>1`, `q_T,N - H_alpha(p_N) -> -infinity`. Hence the required Renyi order `alpha_N` must diverge; `sup_alpha` and the sequence `liminf` do not commute. This is a counterexample to the finite-order Renyi proof route in the abstract positive-transfer class only, not to actual 4D Wilson.
  4. `PROVED` order-selection lemma: if `d_B >= a_* + eta` at a box, then every order `alpha >= 1 + log(M_eff)/eta` gives a conclusive certificate `q_T - H_alpha(p) >= a_*`.
  5. `PROVED-CONDITIONAL` on spectral convergence `(P)_s` with strict continuum margin `m = d_B(s)-a_* > 0`: the finite-order Renyi certificate holds uniformly eventually with `alpha_* = 1 + 2 log(M_max)/m`, where `M_max` bounds the convergent `M_eff,N`. A quantified fixed finite order is therefore complete in the strict-margin spectral-convergence regime.
  6. `PROVED-CONDITIONAL` on the prior floor-free strict-margin theorem (rescaled box margin `L0 = 0.567186745302569... > 0.5671`) plus a uniform edge upper bound `q_T <= Q`: the explicit fixed order `alpha_* = 1 + (Q-a_*-L0)/L0` certifies the criterion. Without a uniform edge/multiplicity bound no fixed finite order works (Claim 3).
  7. **Exact obstruction verdict for the C01-L2 sequence target:** actual 4D SU(2) Wilson along a principal/post-asymptotic-freedom sequence remains **`OPEN`**; no actual-Wilson proof and no actual-Wilson counterexample is claimed. The Renyi route fails unconditionally precisely at the quantifier `sup_{alpha>1} liminf_N`: a uniform edge/multiplicity bound (`q_T <= Q` or `M_eff <= M_max`) or strict-margin spectral convergence is missing for actual Wilson. Finite-order purity/Renyi-2 data alone cannot close it.
- **Scope:** finite-`N` identities, finite spectra, sequence counterexamples and conditional theorems are exact algebra/analysis in the abstract positive-transfer class; statements about actual 4D SU(2) Wilson are `OPEN` or explicitly conditional on named hypotheses. No toy, testbed, or abstract-spectrum statement is presented as an actual-Wilson theorem.
- **Constants:** `c=1/8192`; `delta=e^c-1=1.220777633837710765035...e-4`; `a_*=log(1/delta)=9.010852311502157306090797...`; prior strict-margin `q=2^34/63^8`, `rho0=0.432881354205626...`, `L0=0.567186745302569... > 0.5671`; explicit witness `d_B=9.110852311502...`, `q_T-H_2=6.892378554921...`; sequence margin `eta=0.1`, `M_N=N+2`, `L_N=2^{M_N}`.
- **Files:** `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, exact `Fraction` plus 100-digit `Decimal`, deterministic, no file reads), `checks.log` (**393 PASS / 0 FAIL**).
- **Opening exploited:** the exact tuned-box multiplicity identity and the prior purity/Renyi-2 sandwich `1 <= sqrt(R_2) <= M_eff <= R_2`; the prior entropic dual reduction and its open multiplicity-tail input; the prior floor-free strict-margin equivalence; and the trace-power truncation contract. The new opening is the full Renyi order curve of the actual normalized excited spectrum `p_j=b_j/S`.
- **Ledger item moved:** C01-L2 (`q_T - log M_eff >= a_*` along a principal/post-AF sequence, or obstruction) is moved from a bare target / entropic input pair to an **exact one-parameter Renyi duality with a quantified sequence quantifier obstruction**: finite-order Renyi certificates are strictly lossy at every finite order, no fixed order can certify along post-AF-like sequences even with uniform strict margin, but a quantified finite order works under strict-margin spectral convergence or a uniform edge bound. Actual-Wilson status remains `OPEN`.

---

# Renyi-order duality and the sequence obstruction

## 1. Setup and exact finite-box objects

Fix a finite positive normalized transfer spectrum `1 = r_0 >= r_1 >= r_2 >= ... >= 0`, an integer box time `T >= 1`, and excited weights `b_j = r_j^T > 0` with finite excited sum `S = sum_{j>=1} b_j in (0, infinity)`. Choose the ordering `b_1 = max_j b_j > 0`. Define

```
q_T := -T log r_1 = -log b_1,
M_eff := S/b_1 = sum_{j>=1} y_j >= 1,   y_j := b_j/b_1 in (0,1],
d_B := -log S = q_T - log M_eff.
```

The exact tuned-box criterion is `X_T = log(1+S) <= c = 1/8192`, equivalently `S <= delta = e^c-1`, equivalently `d_B >= a_* = log(1/delta)`; see the prior master identity. Let

```
p_j := b_j/S = y_j/M_eff,    sum_j p_j = 1
```

be the normalized excited Gibbs weights, and for `alpha > 1` let

```
H_alpha(p) := (1/(1-alpha)) log( sum_j p_j^alpha )
```

be the order-`alpha` Renyi entropy (natural logarithm; `H_alpha >= 0` for `alpha>1`). Put

```
A_alpha := sum_j y_j^alpha = 1 + sum_{j>=2} y_j^alpha in [1, M_eff].
```

Since `0 < y_j <= 1` for `j>=2`, one has `y_j^alpha <= y_j` for every `alpha>1`; hence `1 <= A_alpha <= M_eff`. Also `sum_j p_j^alpha = A_alpha / M_eff^alpha`.

## 2. Theorem 1: exact Renyi-order duality (`PROVED`)

For every finite positive transfer spectrum, every `T>=1`, and every `alpha>1`,

```
H_alpha(p) = log M_eff + (1/(alpha-1)) log(M_eff / A_alpha).           (2.1)
```

Consequently

```
q_T - H_alpha(p) = d_B - (1/(alpha-1)) log(M_eff / A_alpha) <= d_B,    (2.2)

0 <= H_alpha(p) - log M_eff <= log M_eff / (alpha-1),                   (2.3)

d_B = sup_{alpha>1} (q_T - H_alpha(p))
    = lim_{alpha -> infinity} (q_T - H_alpha(p)).                       (2.4)
```

Moreover, equality `q_T - H_alpha(p) = d_B` at a finite `alpha>1` holds iff `A_alpha = M_eff`, i.e. iff every positive excited weight equals `b_1` (`y_j in {0,1}` for all active `j`). In particular, if the top excited eigenvalue is simple (`r_1 > r_2`), equality at finite `alpha` holds iff there is exactly one excited state (`M_eff=1`).

*Proof.* `sum_j p_j^alpha = M_eff^{-alpha} sum_j y_j^alpha = M_eff^{-alpha} A_alpha`. Taking logarithms and using `1/(1-alpha) = -1/(alpha-1)` gives

```
H_alpha = -(1/(alpha-1))(log A_alpha - alpha log M_eff)
        = (alpha log M_eff - log A_alpha)/(alpha-1)
        = log M_eff + (1/(alpha-1)) log(M_eff/A_alpha).
```

This is (2.1). Since `1 <= A_alpha <= M_eff`, the logarithmic ratio `log(M_eff/A_alpha)` lies in `[0, log M_eff]`, giving (2.2)-(2.3). As `alpha -> infinity`, `y_j^alpha -> 0` for every `j>=2` with `y_j<1`, and the number of terms with `y_j=1` is finite (bounded by `M_eff`, since `sum_j y_j=M_eff<infinity`); dominated convergence on the finite max-weight set and monotone convergence on the rest give `A_alpha -> d_max`, where `d_max` is the number of excited weights equal to `b_1`. Therefore `(1/(alpha-1)) log(M_eff/A_alpha) -> 0`, so `q_T - H_alpha -> q_T - log M_eff = d_B`. Combined with (2.2), this proves (2.4). For equality at finite `alpha`, `M_eff/A_alpha = 1` iff `sum_{j>=2}(y_j - y_j^alpha)=0`; each summand is nonnegative and vanishes iff `y_j in {0,1}`. QED.

**Corollary 2.1 (one-parameter certificate family).** For every `alpha>1`, if `q_T - H_alpha(p) >= a_*`, then `d_B >= a_*` and `X_T <= c`. If `d_B > a_*`, some finite `alpha>1` certifies the inequality; at the exact boundary `d_B=a_*` the supremum is attained iff all excited weights are equal to `b_1`, otherwise the certificate approaches `a_*` strictly from below and is never attained at finite order.

**Corollary 2.2 (recovery of the Renyi-2/purity bracket).** At `alpha=2`, `H_2(p) = log(sum_j p_j^2)^{-1} = log R_2` in the notation of the prior purity sandwich, and (2.2)-(2.3) read `0 <= log R_2 - log M_eff <= log M_eff`, i.e. `M_eff <= R_2 <= M_eff^2`, equivalent to `sqrt(R_2) <= M_eff <= R_2`. For `alpha>2` the lower certificate `q_T - H_alpha` is strictly sharper than the purity certificate, and all finite orders are superseded only by the `alpha -> infinity` limit.

## 3. Sharp finite-order loss and a concrete witness (`PROVED` + explicit `COUNTEREXAMPLE`)

**Proposition 3.1 (sharpness of (2.3)).** For every fixed `alpha>1` and every `M>1`, take `L` distinct positive rationals `y_2,...,y_{L+1} <= 1` with sum `y_2+...+y_{L+1} = M-1` and maximum tending to `0` as `L -> infinity` (an explicit sequence is given below). Then `M_eff -> M`, `A_alpha = 1 + sum y_j^alpha -> 1`, and

```
H_alpha(p) - log M_eff = (1/(alpha-1)) log(M_eff/A_alpha)
                       -> (1/(alpha-1)) log M.
```

Thus the upper bound in (2.3) is sharp, and for every fixed `alpha>1` the finite-order certificate `q_T - H_alpha(p)` can be strictly below `a_*` by an arbitrarily large amount even when `d_B = a_*+eta` holds with a fixed positive margin `eta`.

*Proof.* With `L` subleading weights all of size about `(M-1)/L`, `max_j y_j -> 0` and `sum y_j^alpha <= (max_j y_j)^{alpha-1} sum_j y_j -> 0`; hence `A_alpha -> 1` and the formula follows from (2.1). QED.

**Explicit rational witness (`COUNTEREXAMPLE` in the abstract positive-transfer class).** Choose `alpha=2`, `eta=0.1`, integer `M=10`, `L=1000`, `m=M-1=9`, and set

```
y_j := m (L + 2j - 1) / (2 L^2),    j=1,...,L
```

so `y_1<...<y_L<1`, `sum_j y_j = m`, and `max_j y_j = m(3L-1)/(2L^2) = 0.0134955 < 0.0135`. Define the `L+1` excited weights by `b_1 := S/M` and `b_{j+1} := b_1 y_j` with `S = delta e^{-eta}`, plus vacuum `r_0=1`. Then the excited transfer spectrum `r_j := b_j` is positive, distinct/simple, and

```
d_B = -log S = a_* + eta = 9.110852311502157...,
q_T = d_B + log 10 = 11.413437404496...,
A_2 = 1 + sum_j y_j^2 = 1.08774999325,
gap_2 := H_2(p) - log M_eff = log(10/A_2) = 2.218473756581...,
q_T - H_2(p) = d_B - gap_2 = 6.892378554921... < a_*,
```

failing the order-2 certificate by `2.118473756581...` although the exact criterion holds with uniform margin `0.1`. Replacing `alpha=2` by `alpha=25`, `26`, or `50` (all at least `1 + log(10)/0.1 = 24.02585...`) gives a conclusive certificate, as guaranteed by Theorem 4.1 below.

## 4. Finite-order insufficiency along post-AF-like sequences (`PROVED` + abstract sequence `COUNTEREXAMPLE`)

**Theorem 4.1 (order-selection lemma; `PROVED`).** If `d_B >= a_* + eta` at a box with `eta>0` and `M_eff > 1`, then every order

```
alpha >= alpha_suff := 1 + log(M_eff)/eta
```

satisfies `q_T - H_alpha(p) >= a_*`. If `M_eff=1`, every `alpha>1` works. Thus a finite-order certificate always exists at each fixed box with strict margin, with explicit sufficient order `alpha_suff`.

*Proof.* By (2.3), `H_alpha - log M_eff <= log M_eff/(alpha-1) <= eta` for `alpha-1 >= log M_eff/eta`. Then `q_T - H_alpha = d_B - (H_alpha - log M_eff) >= a_* + eta - eta = a_*`. QED.

**Theorem 4.2 (quantifier obstruction; `PROVED`, with explicit sequence in the abstract positive-transfer class).** Fix any `eta>0`. For integers `M>=3` put `L_M := 2^M`, `m_M := M-1`, and

```
y^{(M)}_j := m_M (L_M + 2j - 1) / (2 L_M^2),    j=1,...,L_M,
```

with `M_eff,M := 1 + sum_j y^{(M)}_j = M`, and set `S := delta e^{-eta}`, `b_1^{(M)} := S/M`, `b_{j+1}^{(M)} := b_1^{(M)} y^{(M)}_j` (vacuum `1`, box time `T=1`). Then for every `M>=3`:

1. The spectrum `(1, b_1^{(M)}, b_2^{(M)}, ..., b_{L_M+1}^{(M)})` is simple, positive, and trace-class.
2. `d_{B,M} = -log S = a_* + eta` for every `M` (uniform strict pass with margin `eta`), while `q_{T,M} = a_* + eta + log M -> infinity` (post-AF-like edge growth).
3. For every fixed `alpha>1`,

```
A_{alpha,M} = 1 + sum_j (y^{(M)}_j)^alpha -> 1
   (because y^{(M)}_j < 3(M-1)/(2L_M) and L_M = 2^M),
```

hence

```
q_{T,M} - H_alpha(p_M) = a_* + eta - (1/(alpha-1)) log(M / A_{alpha,M}) -> -infinity.
```

4. In particular, for every fixed finite set of orders (or any sequence of orders bounded above), the best certificate eventually fails; any certifying order `alpha_M` must satisfy `alpha_M -> infinity`. At `alpha=2` one has the explicit bound `A_{2,M} < 1 + 3(M-1)^2/(2*2^M)`, so the order-2 loss is at least `log(M/(1+3(M-1)^2/(2*2^M))) -> infinity`.
5. Quantifier failure: even though `d_{B,M} = sup_{alpha>1}(q_{T,M}-H_alpha(p_M)) = a_*+eta` for every `M`,

```
sup_{alpha>1} liminf_{M->infinity} (q_{T,M} - H_alpha(p_M)) = -infinity
   < a_*+eta = liminf_{M->infinity} sup_{alpha>1}(q_{T,M} - H_alpha(p_M)).
```

*Proof.* (1)-(2) follow from the exact rational sum `sum_j (L_M+2j-1) = L_M^2` and `b_1 M = S`. For (3), `sum_j y_j = M-1`, `max_j y_j = (M-1)(3L_M-1)/(2L_M^2) < 3(M-1)/(2L_M)`; hence `A_{alpha,M}-1 <= (max_j y_j)^{alpha-1}(M-1) <= (3(M-1)/(2L_M))^{alpha-1}(M-1) -> 0` as `M -> infinity` because `L_M=2^M`. Then `(1/(alpha-1)) log(M/A_{alpha,M}) ~ (log M)/(alpha-1) -> infinity`, giving (3). (4) follows from monotonicity of `H_alpha` (or directly from (2.2): the order-`alpha` certificate is nondecreasing in `alpha`), and the explicit order-2 bound `sum_j y_j^2 <= max_j y_j * sum_j y_j < 3(M-1)^2/(2L_M)`. (5) is (3) combined with (2.4). QED.

**Scope of the counterexample.** This sequence is a valid counterexample to any proposed proof of C01-L2 that relies on a fixed finite Renyi order or bounded Renyi orders uniformly along a post-AF-like sequence, even when the target inequality holds with a uniform strict margin. It is an abstract positive-transfer spectrum sequence (diagonal positive transfer operators with simple Perron eigenvalue `1`), not a 4D SU(2) Wilson transfer operator; no actual-Wilson counterexample is claimed.

## 5. When a fixed finite order does work (`PROVED-CONDITIONAL`)

**Theorem 5.1 (strict-margin spectral convergence).** Assume at a fixed box parameter `s>0`:

- `(P)_s`: `E_j^{(N,s)} := -N log r_j(N,s) -> E_j(s)` for every `j` with sorted limits, and `theta_N(s)=sum_{j>=1} e^{-s_N E_j^{(N,s)}} -> theta(s) in (0, infinity)`, where `s_N = T_N/N -> s`;
- strict continuum margin: `d_B(s) := -log theta(s) >= a_* + m` for some `m>0`.

Then `M_eff,N(s) -> M_eff(s) := theta(s) / e^{-s E_1(s)} in [1, infinity)`, so `M_eff,N(s) <= M_max` for all large `N`; and with

```
alpha_* := 1 + 2 log(M_max)/m      (any alpha_*>1 if M_max=1),
```

the finite-order Renyi certificate

```
q_{T,N}(s) - H_{alpha_*}(p_N) >= a_*
```

holds for all sufficiently large `N`. Thus under strict-margin spectral convergence the Renyi family closes at one quantified finite order `alpha_*`.

*Proof.* `q_{T,N}=s_N E_1^{(N,s)} -> s E_1(s)`; `b_1,N=e^{-q_{T,N}} -> e^{-sE_1(s)}>0`; `theta_N -> theta(s)>0`. Since `M_eff,N = theta_N/b_1,N`, convergence follows and bounds `M_eff,N <= M_max` eventually. Also `d_B,N=-log theta_N -> d_B(s) >= a_*+m`, so for all large `N`, `d_B,N >= a_*+m/2`. By (2.3), `H_{alpha_*}(p_N) - log M_eff,N <= log M_eff,N/(alpha_*-1) <= log M_max/(2 log M_max/m) = m/2`. Therefore `q_T - H_{alpha_*} = d_B,N - (H_{alpha_*}-log M_eff,N) >= (a_*+m/2)-m/2 = a_*`. QED.

**Theorem 5.2 (uniform margin plus a uniform edge bound).** Suppose at a fixed box `s`, the prior floor-free strict-margin theorem gives `d_B,N(s) >= a_* + L0` with `L0 = 0.567186745302569... > 0.5671` for all large `N` (at the rescaled box), and suppose in addition that `q_{T,N}(s) <= Q` for all large `N` for some finite `Q`. Then `M_eff,N = e^{q_{T,N}-d_B,N} <= exp(Q - a_* - L0)`, and the explicit finite order

```
alpha_* := 1 + (Q - a_* - L0)/L0
```

(any `alpha_*>1` if `Q=a_*+L0`) gives an eventual uniform certificate `q_{T,N} - H_{alpha_*}(p_N) >= a_*`.

*Proof.* By Theorem 4.1 applied with `eta=L0` and `log M_eff,N <= Q-a_*-L0`. QED.

**Corollary 5.3 (what is missing for actual Wilson).** The prior strict-margin result supplies a uniform margin from the tuned-box bound, but gives no upper bound on `q_T` (equivalently on `log M_eff = q_T - d_B`); `(P)_s` with strict margin also is not proved for actual 4D SU(2) Wilson. Theorem 4.2 shows that in the absence of such a bound no fixed finite Renyi order can work along a post-AF-like sequence, although at each individual box a box-dependent order `alpha_suff = 1+log(M_eff)/eta` would work if `M_eff` were known. This is the exact Renyi-order obstruction.

## 6. Relation to prior reductions and exact obstruction verdict

- The prior entropic duality minimized `s<E>_mu - H(mu)` over arbitrary probability profiles `mu` on excited states. The present result is a distinct one-parameter variational formula over Renyi orders of the actual normalized spectrum `p`; it neither uses nor restates that infimum over profiles.
- The purity/Renyi-2 sandwich of the prior wave is the `alpha=2` slice of (2.1)-(2.3). Theorem 4.2 makes the loss explicit and shows why finite `alpha` (including `alpha=2`) cannot be the basis of an unconditional sequence proof: for the explicit sequence the order-2 loss grows at least like `log M_N`.
- The prior strict-margin theorem and the present Theorem 5.2 together give an exact conditional route: if one proves any uniform edge bound `q_T <= Q` at the rescaled tuned box, the criterion closes via a fixed finite order. No such bound is available for actual 4D SU(2) Wilson.
- **Verdict for C01-L2:** actual 4D SU(2) Wilson `q_T - log M_eff >= a_*` along a principal/post-AF sequence remains **`OPEN`**. The exact obstruction to the Renyi-order route is the failure of `sup_{alpha>1} liminf_N = liminf_N sup_{alpha>1}`, certified by Theorem 4.2, and equivalently the missing uniform multiplicity/edge bound or strict-margin spectral convergence. No actual-Wilson counterexample is constructed or implied; no actual-Wilson proof is claimed.

## 7. Reproducible checks

`checks.py` is pure Python 3 standard library (`decimal`, `fractions`; 100-digit Decimal, exact Fraction rational spectra), deterministic, reads no files, and exits 0 iff all checks pass. `checks.log` records **393 PASS / 0 FAIL**:

1. Constants `c`, `delta`, `a_*`, rejection of the stale 12-digit constant, and independent recomputation of the prior strict-margin constants `q`, `rho0`, `L0` including the exact integer certificate.
2. Exact Renyi identity (2.1)-(2.4) on six rational spectra times nine orders, including certificate inequality, exact gap formula, monotonicity in `alpha`, and limit to `d_B`.
3. Equality case: rank-one and equal-weight spectra have zero gap at all tested finite orders; non-uniform simple spectra have strictly positive gap shrinking as `alpha` grows.
4. Explicit sharpness witness (`alpha=2`, `M=10`, `L=1000`): exact rational sum, distinctness, exact rational `A_2`, `d_B=a_*+0.1`, `q_T-H_2=6.892378554921...`, and certification at orders 25, 26, 50.
5. Sequence obstruction (`eta=0.1`, `M=3..10`, `L_M=2^M`): exact rational `A_2` bound, constant `d_B=a_*+eta`, strictly growing `q_T`, decreasing failing certificates, fixed-order failures, and the proved lower bound on `gap_2`.
6. Sufficient-order formula and the strict-margin/uniform-edge conditional bounds (`alpha_*` certificates).
7. Corruption tests: shifted `a_*` flips the boundary classification; dropping the exact gap overestimates the certificate by more than `2`; equal-weight degeneracy versus non-uniform strictness; constant consistency.

**Final labels.** Theorems 2.1, 4.1, Proposition 3.1, Corollary 2.1-2.2, all exact identities and the exact arithmetic checks: `PROVED`. Explicit spectra and the sequence in Section 3-4: `COUNTEREXAMPLE` inside the abstract positive-transfer/positive-spectrum class only. Theorems 5.1-5.2: `PROVED-CONDITIONAL` on `(P)_s` with strict margin, or on the prior strict-margin theorem plus `q_T <= Q`. Actual 4D SU(2) Wilson `(B_tun)/(B°)`, C01-L2, `(P)_s`, Smith `E`, mass gap and the Clay problem remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
