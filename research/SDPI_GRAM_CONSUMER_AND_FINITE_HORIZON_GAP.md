# SDPI Gram consumer bridge: arbitrary-rate finite-horizon gap laws, certified brackets, and a non-circular consumer DAG

## Integrator card

- **Exact claims and labels.**
  1. **Arbitrary-coarse-rate finite-horizon consumer gap theorem (`PROVED` algebra/real analysis).** For both leakage branches `p=1` (`K1/n`) and `p=2` (`K1/n^2`), every fixed coarse rate `beta>0`, every `a in [0,1)`, `K0>=0`, `K1>0`, let `kappa=K1/n0^p in (0,1)` and let `m_*(beta)` be the exact infinite-horizon optimizer of the literal Corollary 102 rate. Then `R_{k,p}(beta)/R_{inf,p}(beta)-1 = D_k(m_*(beta))+o(...)`, with exact leading laws: `p=1`: `[2K0/n0 + 2(1+s_*)kappa] 2^{-k}`, where `s_*=u0/m_*`; `p=2, K0>0`: `(2K0/n0) 2^{-k}`; `p=2, K0=0`: `(4/3)(1+s_*)kappa 4^{-k}`. In particular the `p=1` gap is always `Theta(2^{-k})`, even at `K0=0`, while the `K0=0, p=2` gap is `Theta(4^{-k})`.
  2. **Certified constants and erratum audit (`PROVED` exact rational enclosures; `ERRATUM`).** Exact rational interval certificates for the benchmark optimizers, thresholds, rates, and gap ratios. The printed upper endpoint `0.4166556209` for the infinite-horizon `p=1` saturation threshold excludes the true value `0.416655620947...`; repaired bracket `(0.41665562094,0.41665562095)`. The finite `h=2, p=1` true threshold is `0.486725374447...`, not `0.486726955912...` as stated in one prior adjudication (that decimal is the loose reciprocal of the lower optimizer bracket); the printed interval `(0.4867245868,0.4867269559)` still contains the true value, and sharper brackets are supplied.
  3. **Unified non-circular consumer DAG (`PROVED` graph certificate; `PROVED-CONDITIONAL` consumer chains).** A 39-node, 59-edge acyclic dependency graph integrates the exact-product closures, the finite-horizon `p=2` product, the arbitrary-rate optimizer, the finite-horizon gap laws, the level-dependent Theorem 101 recurrence, the C05/C06 interface lemmas, the diagonal supplied Corollary 166 input, and the open actual-Wilson roots. It certifies two disjoint continuation routes (diagonal block-averaging and all-tori), excludes the strong-coupling Smith-E/FVC/B0 route from both closures and vice versa, and forbids silent promotion of diagonal coarse `BP` to all-tori `BP`.
  4. **Cross-campaign interface constants and consumer cards (`PROVED` algebra; `PROVED-CONDITIONAL` consumer chain).** Exact maps from coherence/fibre-margin inputs to leakage: `K1=a0*C3/2` (`p=1`, from `R_coh<=C3 n'^3`), `K1=a0*C2/4` (`p=2`, from `R_coh<=C2 n'^2`), `K1=a0*K_W/4` (`p=2`, from `W<=K_W`), and single-edge `K1=1/16` (`p=2`). Coarse-rate saturation thresholds and exact headroom are given for the key consumer instances.
  5. **Missing-Wilson ledger (`OPEN`).** Every actual 4D SU(2) Wilson root hypothesis is named with its exact inequality and quantifier; none is proved here.
- **Scope.** Exact Hilbert-block algebra, scalar-frontier optimizer analysis, real-analysis asymptotics, and exact rational certificates, plus conditional consumer chains. No actual 4D SU(2) Wilson estimate, no continuum existence or mass-gap theorem, and no Smith-E implication is proved. No finite-model or toy result is promoted to Wilson.
- **Key constants.** `kappa=K1/n0^p`, `u0=1+a`, `x_l=kappa 2^{-pl}`, `C_{B,j}^{(p)}(m)=(1+K0/n_j)(1+s x_j)/(1-x_j)` with `s=u0/m`; `varpi0_*=1/(u0+m_root)`. Benchmark `(K0,K1,n0,a)=(0,1,2,0)`: infinite `p=1` `m_root in (1.400063625,1.4000636251)`, `varpi0_* in (0.41665562094,0.41665562095)`, `Phi_max in (0.06324573184,0.06324573190)`; finite `h=1, p=1` `m_root=1/sqrt(2)`, `varpi0_*=2-sqrt(2)`, exact rates `1/6, 3/28, 99/580`, universal `3-2sqrt(2)`; finite `h=2, p=1` `m_root in (1.054546675,1.054546676)`, `varpi0_* in (0.486725374,0.486725375)`, universal rate `0.1000883387...`; infinite `p=2` threshold `K1** in (2.08344886399,2.08344886400)`; `p=2, K1=1` `varpi0_* in (0.60475453,0.60475454)`, boundary rate `0.2539024355...`, saturated rate `0.266353693...`.
- **Files.** `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`SUMMARY PASS=67 FAIL=0`).
- **One-line public summary.** An exact consumer bridge from the sharp SDPI Gram closure to the diagonal continuum-gap chain, with new arbitrary-rate finite-horizon gap laws, certified repaired constants, a machine-checked non-circular dependency graph, and every missing Wilson hypothesis named.
- **Opening exploited.** The prior consumer bridge (20-node graph, interface map, `beta=1/2` budget frontier); the corrected dependency graph and arbitrary-coarse-rate optimizer (with its printed brackets); the finite-horizon `n^{-2}` optimizer; the exact finite-horizon convergence and gap laws at `beta=1/2` for `p=2`; the level-dependent Theorem 101 recurrence. Result: new arbitrary-`beta`, both-branch gap theorem, certified erratum audit including correction of a prior erratum's `h=2` decimal, unified 39-node DAG, coarse-rate headroom cards. Ledger status change: the consumer-bridge ledger item moves from `OPEN` (as a Wilson estimate) to a `PROVED-CONDITIONAL` consumer bridge with all actual-Wilson roots explicitly `OPEN`; the finite-horizon consumer-rate half of the Corollary 102 chain is extended to arbitrary coarse rate and both branches.
- **Ledger item moved.** Consumer bridge to C05/C06/C08/E and the exact missing Wilson estimates; consumer-DAG and finite-horizon-rate halves of the Corollary 102 chain.

---

## 1. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`.** This report closes no Wilson estimate. Its content is: (i) a new exact finite-horizon-versus-infinite-horizon rate gap theorem at every coarse rate and for both leakage branches; (ii) independently certified rational brackets for all constants used in consumer cards, including a line-locked audit of two prior bracket defects; (iii) a unified, acyclic, non-circular consumer graph with exact route separation; (iv) exact interface constants and missing-hypothesis quantifiers.
2. **Finite-horizon optimization overstates the limiting consumer rate, with branch-dependent exact order.** The finite-horizon product truncation has strictly smaller `Gamma_k(m)` than `Gamma_inf(m)`, so `R_{k,p}(beta)>=R_{inf,p}(beta)`. The excess is not universally `4^{-k}`: for `p=1` leakage, both the `K0/n` factor and the `K1/n` leakage tail decay like `2^{-k}`, giving an exact `Theta(2^{-k})` gap even at `K0=0`. For `p=2`, `K0=0` gives `Theta(4^{-k})`, while any `K0>0` gives the dominant `(2K0/n0)2^{-k}` law.
3. **No circular dependence on the strong-coupling Smith-E route.** The diagonal continuation gap closure contains the Gram algebra, the Corollary 102/Theorem 101 propagation, the diagonal supplied Corollary 166 coarse `BP`, the split hypotheses, and the diagonal-limit/regularity package. It contains no Smith-E, FVC, or B0 node; conversely the Smith-E existence sink contains no Gram or SDPI node. The all-tori route is separately certified and never silently reuses the diagonal coarse input.
4. **Coarse-rate saturation is quantitatively relevant to consumers.** At the `p=1` infinite benchmark, `varpi0_*=0.416655620947...<1/2`, so the supplied `beta=1/2` coarse rate is already saturated and any larger `beta` adds nothing. At the `p=2, K1=1` benchmark, `varpi0_*=0.60475453...>1/2`, so the supplied `beta=1/2` leaves headroom: the conditional rate rises from the boundary value `0.25390244...` to the saturated universal value `0.26635369...` if coarse `BP` is improved up to `varpi0_*`. Finite `h=1, p=1` also has headroom (`2-sqrt(2)=0.585786438...`), while finite `h=2, p=1` is saturated (`0.486725374...<1/2`).
5. **Two bracket defects are isolated.** (a) The infinite-horizon printed upper endpoint `0.4166556209` is strictly below the true `varpi0_*=0.416655620947...`, so it is not a valid rational enclosure; the repaired bracket is `(0.41665562094,0.41665562095)`. (b) For finite `h=2, p=1`, a prior adjudication states the true value as `0.486726955912...`; that number is the reciprocal of the lower optimizer bracket `1/(1+1.05454)`, not the true optimizer image. The true value is `0.486725374447...`. The originally printed interval `(0.4867245868,0.4867269559)` nevertheless contains the true value; a sharper certified bracket is `(0.486725374,0.486725375)`.
6. **Checks.** `checks.py` runs deterministically with exact `Fraction` arithmetic and records `SUMMARY PASS=67 FAIL=0`; infinite sums and products are bracketed by explicit rational tails; logarithms and exponentials use exact rational Taylor bounds; graph properties are checked by Kahn topological sort, rank, reachability, and ancestor-closure certificates.

---

## 2. Accepted inputs being consumed

All inputs are quoted from accepted prior reports and are not re-proved here except where a new consequence is stated.

- **Sharp block/Gram algebra (`PROVED` prior).** For positive block `T=[[A,C],[C*,D]]` on `H_c (+) H_v`, `S=A-CD^{-1}C^*`, `D_A=D-C^*A^{-1}C`, with `alpha=||D_A^{-1}||`, `beta0=||A^{-1/2}B_cA^{-1/2}||`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`: `delta^2<=alpha*beta*kappa`, `beta<=beta0/(1-kappa)`, and the sharp closures `C_B*(n)=(1+K0/n)(1+r K1/(n-K1))` for `kappa<=K1/n`, `C_B**(n)=(1+K0/n)(1+r K1/(n^2-K1))` for `kappa<=K1/n^2`, with `r=u/m`, `u=u0+m`, `u0=1+a`. Scalar blocks attain equality; the extremizer gives `77/60` at `(u=3,m=2,K0=K1=1,n=10)`.
- **Exact-product optimizer for every coarse rate (`PROVED` prior).** With `C_{B,j}^{(p)}(m)=(1+K0/n_j)(1+r K1/(n_j^p-K1))`, `Gamma_h^{(p)}(m)=prod_{j=0}^{h-1}C_{B,j}^{(p)}(m)`, and `q_h^{(p)}(m)=((u0+m)/m) sum_{j=0}^{h-1} u0 K1/(m n_j^p+u0 K1)`: `q_h^{(p)}` is strictly decreasing from `+infinity` to `0` with unique root `m_root`. The maximum of `min(beta,1/(u0+m))/Gamma_h^{(p)}(m)` is `beta/Gamma_h^{(p)}(1/beta-u0)` for `0<beta<=varpi0_*` and `1/((u0+m_root)Gamma_h^{(p)}(m_root))` for `beta>=varpi0_*`, where `varpi0_*=1/(u0+m_root)`. At `beta=1/2` this recovers the earlier boundary/interior dichotomy.
- **Finite-horizon `n^{-2}` optimizer (`PROVED` prior).** At `(K0,K1,n0,a)=(0,1,2,0)`, `p=2`: `K_1^{(1,2)}=4`, `K_1^{(2,2)}=4(sqrt(73)-5)/6`, monotone thresholds; exact finite rates `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210`, strictly decreasing to the infinite limit `0.2539024355...` at the boundary `K1=1`.
- **Exact finite-horizon gap laws at `beta=1/2`, `p=2` (`PROVED` prior).** For `p=2`, `kappa=K1/n0^2`, `K0=0`: `Phi_k^*/Phi_inf^*-1 = C_rate(a,kappa)4^{-k}(1+O(4^{-k}))`, with `C_rate=(4/3)(1+s_*)kappa`, `s_*=(1+a)/(1-a)` when `kappa<=kappa_inf(a)` and `s_*=(1+a)/m_inf(a,kappa)` when `kappa>kappa_inf(a)`. For `K0>0`, the gap is `(2K0/n0)2^{-k}(1+O(2^{-k}))`. Threshold and interior optimizer convergence are `Theta(4^{-k})` with explicit constants. This report extends these laws to every `beta>0` and to `p=1`.
- **Level-dependent Theorem 101 recurrence (`PROVED` prior).** `U_0=2`, `U_j` the larger root of `U_j^2-[u0+U_{j-1}a_j(1+c_j)]U_j+U_{j-1}a_j u0=0`, `a_j=1+K0/n_{j-1}`, `c_j=K1/(n_{j-1}^p-K1)`; optimal split constants `C_{A,j}=U_j`, `C_{B,j}=U_j/U_{j-1}`, optimal finite rate `1/U_k`, uniform rate `1/U`. At the `p=1` benchmark `1/U in (0.1166251783,0.1166251784)`.
- **Corollary 102 / repaired continuation constants (`PROVED-CONDITIONAL` prior).** Under coarse `BP(n0,beta)`, level-uniform split hypotheses, and the diagonal-limit/regularity package: `m_*^{Cor102}=16 R/(625 e^2 ell)` and `m_*^{imp}=R/(16 e^2 ell)=(625/256)m_*^{Cor102}`, `ell=n0 a0`, with `R` the propagated consumer rate.
- **Cross-campaign interface lemmas (`PROVED` prior, rechecked).** With `n'=2n`, `alpha_D=||D^{-1}||`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`: `kappa<=alpha_D R_coh/n'^4`; `R_coh<=C3 n'^3` and `alpha_D<=a0` imply `kappa<=a0 C3/(2n)`; `R_coh<=C2 n'^2` implies `kappa<=a0 C2/(4n^2)`; `W<=K_W` implies `kappa<=a0 K_W/(4n^2)`; single-edge trial scale gives `kappa<=1/(4n+1)^2<=1/(16n^2)`. Also `S_V=D-C^*A^{-1}C<=D` gives `alpha_D<=alpha_SDPI`, so a fibre-margin lower bound on `lambda_min(D)` is not the split margin hypothesis.

---

## 3. Arbitrary-coarse-rate finite-horizon consumer gap theorem

### 3.1 Setup and statement

Fix `p in {1,2}`, `n0>0`, `K1>0` with `kappa:=K1/n0^p in (0,1)`, `K0>=0`, `a in [0,1)`, `u0=1+a`. Put `n_l=n0 2^l`, `x_l:=K1/n_l^p=kappa 2^{-pl}`, and for `m>0`, `s:=u0/m`,
\[
C_{B,l}^{(p)}(m)=\Bigl(1+\frac{K_0}{n_l}\Bigr)\frac{1+s x_l}{1-x_l},\qquad
\Gamma_h^{(p)}(m)=\prod_{l=0}^{h-1}C_{B,l}^{(p)}(m),
\]
with the infinite product `Gamma_inf^{(p)}(m)` convergent since `C_{B,l}^{(p)}-1=O(n_l^{-p})`. Define the literal Corollary 102 rate
\[
R_{h,p}(\beta):=\max_{m>0}\frac{\min(\beta,1/(u0+m))}{\Gamma_h^{(p)}(m)},\qquad \beta>0,
\]
where `h=k` finite or `h=infinity`. Let `m_root` solve `q_inf^{(p)}(m_root)=1`, `varpi0_*:=1/(u0+m_root)`, and let `m_*(beta):=1/beta-u0` for `beta<=varpi0_*` and `m_*(beta):=m_root` for `beta>=varpi0_*`; set `s_*:=u0/m_*(beta)`. Thus `m_*(beta)` is the exact infinite-horizon optimizer of the arbitrary-coarse-rate optimizer theorem, and `R_{inf,p}(beta)=min(beta,1/(u0+m_*))/Gamma_inf^{(p)}(m_*)`.

Define the log product-tail gap
\[
D_k(m):=\log\frac{\Gamma_\infty^{(p)}(m)}{\Gamma_k^{(p)}(m)}
=\sum_{l=k}^{\infty}\Bigl[\log\Bigl(1+\frac{K_0}{n_l}\Bigr)+\log(1+s x_l)-\log(1-x_l)\Bigr].
\]

**Theorem 1 (`PROVED` algebra and real analysis).** For every `p in {1,2}`, every `beta>0`, and all parameters as above, as `k->infinity`:

1. **(Leakage `p=1`, all `K0>=0`.)**
\[
\frac{R_{k,1}(\beta)}{R_{\infty,1}(\beta)}-1
=\left[\frac{2K_0}{n_0}+2(1+s_*)\kappa\right]2^{-k}+O(4^{-k}),
\qquad \kappa=\frac{K_1}{n_0}.
\]
In particular the gap is exactly `Theta(2^{-k})` for every `K0>=0`, including `K0=0`.

2. **(Leakage `p=2`, `K0=0`.)**
\[
\frac{R_{k,2}(\beta)}{R_{\infty,2}(\beta)}-1
=\frac{4}{3}(1+s_*)\kappa\,4^{-k}+O(16^{-k}),
\qquad \kappa=\frac{K_1}{n_0^2}.
\]

3. **(Leakage `p=2`, `K0>0`.)**
\[
\frac{R_{k,2}(\beta)}{R_{\infty,2}(\beta)}-1
=\frac{2K_0}{n_0}\,2^{-k}+O(4^{-k}).
\]

At `beta=1/2` and `p=2`, (2)-(3) recover the prior finite-horizon gap laws; (1) is new even at `beta=1/2`.

### 3.2 Proof

**Step 1: optimizer comparison.** Let `m_k` solve `q_k^{(p)}(m_k)=1`. Since `q_k^{(p)}<q_inf^{(p)}` pointwise and both are strictly decreasing, `m_k<m_root` and `q_k^{(p)}(m_root)<1`. Hence `varpi0_*^{(k)}:=1/(u0+m_k)>1/(u0+m_root)=varpi0_*` and `varpi0_*^{(k)}` decreases to `varpi0_*` (the threshold convergence law, with either `4^{-k}` rate for `p=2` or `2^{-k}` rate for `p=1`, is the subject of the prior threshold theorem generalized in the same way).

- If `0<beta<varpi0_*`, then `m_c:=1/beta-u0>m_root`, and for every `k`, `m_c>m_k` as well. Both optimizers are the same boundary point `m_c=m_*(beta)`, so
\[
\frac{R_{k,p}(\beta)}{R_{\infty,p}(\beta)}
=\frac{\Gamma_\infty^{(p)}(m_c)}{\Gamma_k^{(p)}(m_c)}
=\exp D_k(m_c).
\]
The same identity holds at `beta=varpi0_*` with `m_c=m_root`, because `m_k<m_root` for every finite `k`.
- If `beta>varpi0_*`, then for all sufficiently large `k`, `beta>varpi0_*^{(k)}`, so both optimizers are interior: `m_k->m_root=m_*(beta)`. Write `L_k(m):=log R_{k,p}(beta;m)` and `L_inf(m):=log R_{inf,p}(beta;m)`. Since `m_inf=m_root` is the unique maximizer of `L_inf` with `L_inf'(m_root)=0` and `L_inf''(m_root)<0`, and `m_k` is the maximizer of `L_k=L_inf+ (log Gamma_inf - log Gamma_k)+constant`, the optimizer shift satisfies `m_k-m_root=O(|D_k'(m_root)|)=O(2^{-pk})`. The value loss from re-optimizing is quadratic, `O(2^{-2pk})`, which is `O(4^{-k})` for `p=1` and `O(16^{-k})` for `p=2`. Hence
\[
\log\frac{R_{k,p}(\beta)}{R_{\infty,p}(\beta)}=D_k(m_root)+O(2^{-2pk}).
\]
In all cases, `log(R_{k,p}/R_{inf,p})=D_k(m_*(beta))+O(2^{-2pk})`, and exponentiating gives `R_{k,p}/R_{inf,p}-1=D_k(m_*)+O(2^{-2pk})`.

**Step 2: exact expansion of `D_k(m)`.** For `l>=k`, put `x_l=kappa 2^{-pl}` and `s=u0/m`. We have the convergent expansions
\[
\log\Bigl(1+\frac{K_0}{n_l}\Bigr)=\frac{K_0}{n_l}+O(n_l^{-2}),\qquad
\log(1+s x_l)-\log(1-x_l)=(1+s)x_l+O(x_l^2),
\]
uniformly for `m` in a fixed compact interval around `m_*>0`. Summing over `l>=k`:
\[
\sum_{l\ge k}\frac{1}{n_l}=\frac{2}{n_0}2^{-k},\qquad
\sum_{l\ge k}x_l=\kappa\frac{2^{-pk}}{1-2^{-p}}.
\]
Therefore:
- `p=1`: `sum_{l>=k}K0/n_l=(2K0/n0)2^{-k}` and `sum x_l=2 kappa 2^{-k}`, so
\[
D_k(m)=\Bigl[\frac{2K_0}{n_0}+2(1+s)\kappa\Bigr]2^{-k}+O(4^{-k}).
\]
At `m=m_*` this gives (1) after exponentiating.
- `p=2`: `sum x_l=(4/3)kappa 4^{-k}` and the leakage contribution is `(4/3)(1+s)kappa 4^{-k}+O(16^{-k})`, while the `K0` contribution is `(2K0/n0)2^{-k}+O(4^{-k})`. If `K0>0`, the `2^{-k}` term dominates and gives (3); if `K0=0`, the leakage term is leading and gives (2).

**Step 3: exact formula for the log-gap.** The proof also gives a non-asymptotic rational formula:
\[
D_k(m)=\sum_{l=k}^{L-1}\Bigl[\log\Bigl(1+\frac{K_0}{n_l}\Bigr)+\log(1+s x_l)-\log(1-x_l)\Bigr]+\text{tail},
\]
with tail upper bound `(K0/n0)2^{1-L}+(s+1/(1-x_L))x_L/(1-2^{-p})`, which is the exact rational interval used in `checks.py`. `square`

**Corollary 2 (consumer gap constants at finite horizon).** Under the hypotheses of the conditional Corollary 102 consumer theorem, any finite-horizon consumer rate `R_{k,p}(beta)` satisfies `R_{k,p}(beta)=R_{inf,p}(beta)(1+epsilon_k)` with `epsilon_k` given exactly by Theorem 1, and therefore the conditional gap constants satisfy
\[
m_*^{(k)}=m_*^{(\infty)}(1+\epsilon_k)+o(\epsilon_k),\qquad
m_*^{imp,(k)}=m_*^{imp,(\infty)}(1+\epsilon_k)+o(\epsilon_k),
\]
where `m_*^{(\infty)}=16R_{inf,p}(\beta)/(625e^2 ell)` and `m_*^{imp,(\infty)}=R_{inf,p}(\beta)/(16e^2 ell)`. A consumer using a truncated `k`-level product must subtract this exact inflation when quoting a limiting rate; using the infinite-horizon optimizer on a finite product overstates the uniform rate by the stated `2^{-k}` or `4^{-k}` term.

---

## 4. Certified constants, repaired brackets, and erratum audit

All numbers below are displays of exact rational intervals certified in `checks.py`; rational endpoints, not decimal guesses, are used in every comparison.

### 4.1 Infinite-horizon `p=1` benchmark `(K0,K1,n0,a)=(0,1,2,0)`

- Optimizer bracket: `q(140006362502/10^11)>1>q(140006362507/10^11)`, so `m_root in (1.40006362502,1.40006362507)`.
- Reciprocal threshold: `varpi0_* in (0.41665562094,0.41665562095)`.
- Rate: `Phi_max in (0.06324573184,0.06324573190)`; exact certified value `0.063245731871...`.
- **Erratum X0-E1a (confirmed).** The printed upper endpoint `0.4166556209` is strictly smaller than the true `0.416655620947...`; our check proves `varpi0_*>0.4166556209`. The repaired bracket `(0.41665562094,0.41665562095)` is certified.

### 4.2 Finite `h=1, p=1` benchmark

- Exact optimizer `m_root=1/sqrt(2)` and threshold `varpi0_*=2-sqrt(2) in (0.585786437,0.585786438)`.
- Exact rational rates: `R_{1,1}(1/2)=1/6`, `R_{1,1}(1/4)=3/28`, `R_{1,1}(11/20)=99/580`.
- Universal rate for `beta>=2-sqrt(2)`: `3-2sqrt(2) in (0.1715728750,0.1715728754)`; the wider display bracket `(0.171572875,0.171572876)` is also certified using exact squaring bounds.

### 4.3 Finite `h=2, p=1` benchmark and audit of the prior erratum

- Exact rational finite root signs: `q_2(1.054546675)>1>q_2(1.054546676)`, so `m_root in (1.054546675,1.054546676)`.
- True threshold: `varpi0_*=1/(1+m_root) in (0.486725374,0.486725375)` (true decimal `0.486725374447...`).
- True finite-horizon universal rate: `1/((1+m_root)Gamma_2(m_root)) in (0.1000883,0.1000884)` (true `0.1000883387...`). At `beta=12/25` the boundary rate is strictly below the universal rate, and `q_2(13/12)<1`.
- **Erratum X0-E1b (correction to a prior adjudication's decimal).** A prior adjudication states that the true `h=2` threshold is `0.486726955912...` and calls `0.4867269559` a truncated lower bound. In fact `0.486726955912...=1/(1+1.05454)` uses the lower optimizer bracket endpoint `1.05454`, not the root. The true threshold is `0.486725374447...`, which is strictly below both `0.4867269559` and `0.486726955912...`. The printed interval `(0.4867245868,0.4867269559)` does contain the true root; it is a valid consumer enclosure, though its upper endpoint is not justified by the stated loose `m` bracket alone. The repaired brackets are `(0.4867245868,0.4867270)` (coarse) and `(0.486725374,0.486725375)` (sharp, certified here).

### 4.4 `p=2` thresholds and benchmark constants

- Infinite threshold: `q(1;K1=2.08344886399)<1<q(1;K1=2.08344886400)`, so `K1** in (2.08344886399,2.08344886400)` (true `2.083448863991...`).
- `p=2, K1=1` infinite root: `q(0.653563464)>1>q(0.653563465)`, `m_root in (0.653563464,0.653563465)`, `varpi0_* in (0.60475453,0.60475454)`, boundary rate in `(0.25390243,0.25390244)`, saturated universal rate in `(0.26635369,0.26635370)`.
- Boundary consumer rate spot checks: `p=2,K1=1/4`: `(0.42317072,0.42317073)`; `p=2,K1=1/16`: `(0.4795934,0.4795936)`; `p=1,K1=1/2`: `(0.1816862,0.1816864)`; `p=2,K0=1,K1=1`: `(0.1064923,0.1064925)`.
- Exact finite `p=2` rates: `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210` at `K0=0,K1=1,n0=2`; first threshold `K_1^{(1,2)}=4` exactly.

### 4.5 Gap-ratio certificates from Theorem 1

Each line is an exact rational interval for `D_k/(C 4^{-k})` or `D_k/(C 2^{-k})`:

- `p=2, K0=0, K1=1, beta=1/2` boundary (`C=2/3`): ratio in `(1-10^{-6},1+10^{-6})` at `k=10,12`.
- `p=2, K0=0, K1=5/2, beta=1/2` interior (`m_root in (1.1156424728,1.1156424730)`, `C=(4/3)(1+1/m_root)(5/8)`): ratio in `(1-10^{-5},1+10^{-5})` at `k=10,12`.
- `p=2, K0=0, K1=5/2, beta=0.35` boundary (`m=13/7`, `C=50/39`): ratio in `(1-10^{-6},1+10^{-6})` at `k=10,12`.
- `p=2, K0=1, K1=1, beta=1/2`: `D_k/2^{-k} in (1,1.001)` at `k=10,12`; the pure `4^{-k}` prediction is off by more than a factor `100` at `k=12`.
- `p=1, K0=0, K1=1, beta=1/2` interior (`C=1+1/m_root`): ratio `D_k/(C 2^{-k}) in (1-2*10^{-4},1+2*10^{-4})` at `k=10,12`; the `4^{-k}` prediction is off by more than a factor `8` at `k=10`, witnessing the new `2^{-k}` law.
- `p=1, K0=0, K1=1, beta=1/4` boundary (`m=3`, `C=4/3`): ratio `D_k/((4/3)2^{-k}) in (1-2*10^{-4},1+2*10^{-4})` at `k=10,12`.
- `p=1, K0=1, K1=1, beta=1/2` interior (`C=1+(1+1/m_root)`): ratio in `(1-10^{-4},1+10^{-4})` at `k=10,12`.

---

## 5. Unified non-circular consumer DAG

### 5.1 Node classes and edges

The certified graph has 39 nodes and 59 edges, maximum rank 9. Its node classes are:

- **Pure algebra (`ALG`).** `BLOCK_LEMMA`, `SCHUR_GRAM`, `MARGIN_ENVELOPE`, `SHARP_CLOSURE`, `NMINUS2_CLOSURE`, `CRITICAL_CLOSURE`, `EXACT_PRODUCT_INF`, `EXACT_PRODUCT_FINITE_P1`, `EXACT_PRODUCT_FINITE_P2` (finite-horizon `n^{-2}` product), `ARBITRARY_VARPI_OPT` (arbitrary coarse-rate optimizer), `FINITE_HORIZON_GAP_LAWS` (prior `p=2` gap laws plus Theorem 1 of this report), `THEOREM101_RATE` (level-dependent recurrence), `C07_ALGEBRA_SYNTH` (synthesis node), `C07_IFACE` (cross-campaign interface lemmas).
- **External open roots (`OPEN`).** `OPEN_C05_RCOH_N3`, `OPEN_C05_RCOH_N2`, `OPEN_C05_W`, `OPEN_C06_AD`, `OPEN_M1`, `OPEN_M3`, `OPEN_M4`, `OPEN_H1_ALLTORI`, `OPEN_A_LIMIT`, `OPEN_A_REG`, plus the independent strong-coupling route roots `WALLI_E` (Smith-E), `FVC`, `B0`.
- **Supplied restricted input (`SUPPLIED`).** `H1_DIAG_COR166`: diagonal coarse `BP` on the quoted Corollary 166 straight-path window, not an all-tori statement.
- **Conditional consumers (`COND`).** `M2_COND`, `COR102_DIAG_COND`, `COR102_ALLTORI_COND`, `FINITE_HORIZON_RATE_DIAG_COND`, `FINITE_HORIZON_RATE_ALLTORI_COND`, `SCALE_RESOLVED_DIAG_COND`, `TOWER_GAP_DIAG_COND`, `TOWER_GAP_ALLTORI_COND`.
- **Sinks (`SINK`).** `TARGET_GAP_DIAG`, `TARGET_GAP_ALLTORI`, `WALLI_EXISTENCE_SINK`.

Key edge sets:

- `BLOCK_LEMMA, SCHUR_GRAM -> MARGIN_ENVELOPE -> {SHARP_CLOSURE, NMINUS2_CLOSURE, CRITICAL_CLOSURE}`.
- `SHARP_CLOSURE -> {EXACT_PRODUCT_INF, EXACT_PRODUCT_FINITE_P1, THEOREM101_RATE}`; `NMINUS2_CLOSURE -> {EXACT_PRODUCT_INF, EXACT_PRODUCT_FINITE_P2, THEOREM101_RATE}`.
- `{EXACT_PRODUCT_INF, EXACT_PRODUCT_FINITE_P1, EXACT_PRODUCT_FINITE_P2} -> ARBITRARY_VARPI_OPT` and `-> FINITE_HORIZON_GAP_LAWS`; `{CRITICAL_CLOSURE, ARBITRARY_VARPI_OPT, FINITE_HORIZON_GAP_LAWS, THEOREM101_RATE} -> C07_ALGEBRA_SYNTH`.
- `{OPEN_C05_RCOH_N3, OPEN_C05_RCOH_N2, OPEN_C05_W, OPEN_C06_AD} -> C07_IFACE -> M2_COND`.
- Diagonal route: `{C07_ALGEBRA_SYNTH, M2_COND, OPEN_M1, OPEN_M3, OPEN_M4, H1_DIAG_COR166} -> COR102_DIAG_COND -> FINITE_HORIZON_RATE_DIAG_COND -> TOWER_GAP_DIAG_COND -> TARGET_GAP_DIAG`, with `{OPEN_A_LIMIT, OPEN_A_REG} -> TOWER_GAP_DIAG_COND`; the scale-resolved node `SCALE_RESOLVED_DIAG_COND` receives `THEOREM101_RATE` plus the same split/H1-diagonal roots and feeds `TOWER_GAP_DIAG_COND`.
- All-tori route: identical but with `OPEN_H1_ALLTORI` in place of `H1_DIAG_COR166`, ending at `TOWER_GAP_ALLTORI_COND -> TARGET_GAP_ALLTORI`.
- Separate strong-coupling route: `{WALLI_E, FVC, B0} -> WALLI_EXISTENCE_SINK`.

### 5.2 Certified graph facts (`checks.py` section E)

1. Kahn topological sort visits all 39 nodes; therefore the graph is acyclic.
2. Every edge strictly increases rank; maximum rank 9.
3. The sink set is exactly `{TARGET_GAP_DIAG, TARGET_GAP_ALLTORI, WALLI_EXISTENCE_SINK}`.
4. The ancestor closure of `TARGET_GAP_DIAG` contains the accepted Gram algebra, `EXACT_PRODUCT_FINITE_P2`, `ARBITRARY_VARPI_OPT`, `FINITE_HORIZON_GAP_LAWS`, `THEOREM101_RATE`, `C07_IFACE`, `H1_DIAG_COR166`, the four C05/C06 open roots, `M1`, `M3`, `M4`, `A_LIMIT`, `A_REG`.
5. The ancestor closure of `TARGET_GAP_ALLTORI` contains `OPEN_H1_ALLTORI` and excludes `H1_DIAG_COR166`; neither route's coarse node is an ancestor of the other.
6. Neither gap target has `WALLI_E`, `FVC`, or `B0` as an ancestor; the ancestor closure of `WALLI_EXISTENCE_SINK` is exactly `{WALLI_E, FVC, B0}`; no C07 output node reaches any of `WALLI_E`, `FVC`, `B0`.
7. Pure algebra nodes (block, Schur, margin envelope, closures, products, optimizer, gap laws, Theorem 101 rate, `C07_ALGEBRA_SYNTH`) have no `OPEN` ancestor.
8. `C07_IFACE` has ancestors exactly the four C05/C06 open roots.
9. Every conditional consumer node and both gap targets have at least one `OPEN` ancestor.
10. All 13 `OPEN` nodes have no incoming edges and form an antichain; every open Wilson/interface root reaches one of the three sinks.

**Consequence (`PROVED-CONDITIONAL`).** If C05 supplies coherence `R_coh<=C3 n'^3` (or `R_coh<=C2 n'^2`, or weighted `W<=K_W`) on every intermediate tower law and C06 supplies `alpha_D<=a0` there, then `(M2)` follows with the exact constants of Section 6. If additionally `(M1)`, `(M3)`, `(M4)` and the diagonal supplied coarse `BP` hold with the stated uniformity, then Corollary 102/Theorem 101 gives the diagonal consumer rate and the repaired continuation theorem gives `m_*^{imp}=R/(16e^2 ell)` conditional on Def. 44 diagonal-limit existence, nontriviality, and uniform `Z`/AC regularity. The all-tori route requires the separate open all-tori `(H1)`. Neither route consumes the Smith-E/FVC/B0 route, and neither route implies it.

---

## 6. Cross-campaign interface map and consumer cards

### 6.1 Exact interface maps

With `n=n_{j-1}`, `n'=2n`, `c0` fixed-aspect bounded:

- `R_coh<=C3 n'^3`, `alpha_D<=a0` gives `kappa<=a0 C3/(2n)`, i.e. `p=1` with `K1^{(1)}=a0 C3/2`.
- `R_coh<=C2 n'^2`, `alpha_D<=a0` gives `kappa<=a0 C2/(4n^2)`, i.e. `p=2` with `K1^{(2)}=a0 C2/4`.
- `W<=K_W`, `alpha_D<=a0` gives `kappa<=a0 K_W/(4n^2)`, i.e. `p=2` with `K1^{(2)}=a0 K_W/4`; also `p=1` with `K1^{(1)}=a0 K_W/8` for `n>=2`.
- Single-edge trial sector: `kappa<=1/(16n^2+8n+1)<=1/(16n^2)`, i.e. `p=2` with `K1=1/16`.
- `S_V<=D` implies `alpha_D<=alpha_SDPI`; the exact witness `A=1,C=1,D=2` gives `alpha_D=1/2<1=alpha_SDPI`. Thus C06 fibre margin is not the split margin input `(M3)`, and the hidden-Z2 model shows it is not necessary for `(M2)` either.

### 6.2 Coarse-rate saturation and headroom cards

At fixed `(K0,K1,n0,a,p)`, the literal Corollary 102 output is `R_inf(beta)` for the infinite product and `R_{k,p}(beta)` at horizon `k`. Both are nondecreasing in `beta`, strictly increasing on `(0,varpi0_*)`, and constant on `[varpi0_*,infinity)`. Thus `varpi0_*` is the exact maximum useful coarse accuracy.

| Instance (`a=0,n0=2`) | `varpi0_*` bracket | Supplied `beta=1/2` regime | Rate at `beta=1/2` | Saturated universal rate |
|---|---:|---|---:|---:|
| `p=1,K0=0,K1=1`, infinite | `(0.41665562094,0.41665562095)` | saturated (`1/2>varpi0_*`) | `0.06324573184..0.06324573190` | same |
| `p=2,K0=0,K1=1`, infinite | `(0.60475453,0.60475454)` | boundary, not saturated | `0.2539024355...` (bracket `0.25390243..0.25390244`) | `0.266353693...` (bracket `0.26635369..0.26635370`) |
| `p=1,K0=0,K1=1`, `h=2` | `(0.486725374,0.486725375)` | saturated (`1/2>varpi0_*`) | `0.1000883387...` (bracket `0.1000883..0.1000884`) | same |
| `p=1,K0=0,K1=1`, `h=1` | `(0.585786437,0.585786438)` | boundary, not saturated | `1/6` exact | `3-2sqrt(2)=0.171572875...` |

For the `p=2,K1=1` row, if coarse `BP` can be supplied at any `beta` up to `varpi0_*`, the conditional consumer rate improves by the exact factor `0.26635369.../0.25390244... = 1.0489...`; the coarse-rate budget is not wasted until `beta` exceeds `0.60475453...`. For the `p=1` infinite benchmark, the supplied `beta=1/2` already exceeds saturation and its extra coarse accuracy yields no consumer gain.

### 6.3 Cross-campaign worked instances at `beta=1/2`

| C05/C06 hypothesis | `K1` | branch | regime | `Phi_max` bracket |
|---|---:|---|---|---:|
| `R_coh<=n'^3`, `a0=1` (i.e. `C3=2`) | `1/2` | `p=1` | boundary | `(0.1816862,0.1816864)` |
| `R_coh<=n'^3`, `a0=2` (i.e. `C3=1`) | `1` | `p=1` | interior | `(0.06324573184,0.06324573190)` |
| `R_coh<=n'^2`, `a0=1` (i.e. `C2=5`) | `1/4` | `p=2` | boundary | `(0.42317072,0.42317073)` |
| `W<=1`, `a0=2` | `1/2` | `p=2` | boundary | (accepted `0.3577876510...`) |
| single-edge trial `K1=1/16`, `K0=0` | `1/16` | `p=2` | boundary | `(0.4795934,0.4795936)` |
| hypothetical `K0=1,K1=1` | `1` | `p=2` | boundary | `(0.1064923,0.1064925)` |

All these values are conditional consumer constants; none is an actual-Wilson estimate.

### 6.4 Consumer gap constants

Given a valid diagonal continuation limit and the split/H1 hypotheses, with consumer rate `R` from Corollary 102 or Theorem 101:
\[
m_*^{Cor102}=\frac{16R}{625e^2\ell},\qquad
m_*^{imp}=\frac{R}{16e^2\ell}=\frac{625}{256}m_*^{Cor102},\qquad \ell=n_0 a_0.
\]
At a finite horizon `k`, replace `R` by `R_{k,p}(beta)` and use Corollary 2: the inflation over the limiting constant is exactly the `epsilon_k` of Theorem 1. The sharp-constant classes are not conflated: the literal Corollary 102 single-`Gamma` level-uniform class at `beta=1/2` has `0.06324573187...` (`p=1`, infinite), the finite `k=1` class has `1/6`, and the level-dependent Theorem 101 class has `1/U in (0.1166251783,0.1166251784)`.

---

## 7. Missing-hypothesis ledger (all actual-Wilson roots `OPEN`)

| Root | Exact required statement | Quantifier | Actual-Wilson status | What would supply it |
|---|---|---|---|---|
| `(M1)` | `beta0_j=||A_j^{-1/2}B_{c,j}A_j^{-1/2}|| <= 1+K0/n_{j-1}` | all levels `k`, legal tori, all `j=1..k`, all intermediate laws, uniformly along tuning; fixed `K0` | `OPEN`; exact `K0=0` only at zero coupling; trial `O(beta_W^2/n^2)` lower bounds and scale-independent top-step `O(beta_W)` estimates do not give a uniform finite `K0` | Wilson-specific relative coarse-form estimate |
| `(M2)` | `kappa_j=||A_j^{-1/2}C_jD_j^{-1}C_j^*A_j^{-1/2}|| <= K1/n_{j-1}` or `<= K1/n_{j-1}^2` | same; fixed `K1`, `n_{j-1}>K1` or `n_{j-1}^2>K1` | `OPEN`; single-edge sector gives `K1=1/16` only in trial/top-step; `v7` shell gives only `O(beta_W^2)` independent of `n` | C05 coherence plus C06 fibre margin via Section 6.1 on all intermediate laws (`OPEN_C05_RCOH_N3`, `_N2`, `_W`, `OPEN_C06_AD`) |
| `(M3)` | `alpha_j <= u0=1+a` (fixed margin) or critical-margin variant `alpha_j <= u-c/n_{j-1}` | same; fixed `a>=0` or fixed `c` | `OPEN`; top-step strong-coupling form `alpha<=1+O(beta_W)` only; the `C_A^0=1` route is obstructed by `n/(n+1)>1-1/n` | coarse/Schur estimate; C06 fibre margin is wrong direction (Section 6.1) |
| `(M4)` | uniformity of `(M1)-(M3)` on every intermediate non-Wilson tower law along tuning | all rungs `j<k`, all tori, along `beta_k->infinity`, constants independent of `k,L,j` | `OPEN`; top-step Wilson bounds do not imply any interior rung | Wilson RG/character chaos control on intermediate laws |
| `(H1)` all-tori | `BP(n0,beta)` on all legal tori with one fixed `beta>0` | all `k`, all legal tori | `OPEN`; diagonal Corollary 166 window supplies `BP(n0,1/2)` only on `2n0+4<=L_0,k<=exp(2^k/(17k))`, `0<=beta_k<=k+2` | all-tori coarse estimate, or use the certified diagonal route with its restricted supplied input |
| diagonal supplied input | `BP(n0,1/2)` on the Corollary 166 straight-path diagonal window | quoted restricted range | `SUPPLIED` restricted; not equal to all-tori `(H1)` | quoted Corollary 166 |
| `A_LIMIT` | Def. 44 diagonal continuum limit exists with `H != C*Omega` | diagonal smeared observables along chosen tower/subsequence | `OPEN` | any constructive existence source independent of Smith E |
| `A_REG` | uniform `Z_k` bound (Theorem A') or AC regularity (Theorem B2) | all `k`, for the chosen observable class | `OPEN` for canonical smeared fields | renormalization/AC control |

The conditional consumer assumption set is the conjunction `[(H1) at beta] AND (M1) AND (M2) AND (M3) AND (M4) AND (A_LIMIT) AND (A_REG)`, with `(M2)` split into its four sufficient C05/C06 root inputs. No item in this report supplies any of these measure-side estimates.

---

## 8. Errata, scope audit, and non-implications

1. **X0-E1a.** Infinite `p=1` printed upper endpoint `0.4166556209` is false as an enclosure; use `(0.41665562094,0.41665562095)`.
2. **X0-E1b.** Prior `h=2` "true value" `0.486726955912...` is not the root image; the true threshold is `0.486725374447...`. The printed interval `(0.4867245868,0.4867269559)` contains the true value; sharper bracket `(0.486725374,0.486725375)` is certified.
3. **Finite-horizon gap order.** It is not always `4^{-k}`. `p=1` is `Theta(2^{-k})` for all `K0>=0`; `p=2` is `Theta(2^{-k})` when `K0>0` and `Theta(4^{-k})` when `K0=0`.
4. **No Smith-E implication.** The continuation closure contains no Smith-E, FVC, or B0 node; conversely the Smith-E existence sink contains no Gram/SDPI node. The Smith-E route is an independent strong-coupling existence route, not a consequence of this chain.
5. **No actual-Wilson estimate.** All rates and gap constants are conditional or algebra-only. The `K1=1/16` trial value is top-step/trial scale only; no finite `K0` budget is proved for actual Wilson.
6. **C06 fibre margin is not `(M3)`** and neither necessary nor sufficient for `(M2)`; the coherence exponent matters (`R_coh<=C3 n'^3` accesses only `p=1`, while `R_coh<=C2 n'^2` or `W<=K_W` accesses `p=2`).
7. **Diagonal and all-tori coarse inputs remain separate.** No check or edge promotes the restricted Corollary 166 diagonal window to all legal tori.
8. **Literal Corollary 102 versus repaired continuation.** The literal ceiling `8/(625e^2)` remains below the Smith direct-chain reference `log(3425/3416)`; matching the direct-chain scale requires the repaired constant and `beta` at least the Smith-match threshold `0.311072...`, which is a separate conditional budget question.
9. **First-order exchange.** The linear-order exchange rate at `a=0` near zero constants is `K0+2K1` per unit `t` in log-rate at fixed `n0`; it is not a global linear bound.

---

## 9. Reproducibility, files, credit, labels

- `REPORT.md`: this report (public-safe; no internal slot IDs, private paths, or tool names).
- `checks.py`: pure Python 3 standard library, deterministic, reads no input files, writes stdout. Run `python3 checks.py > checks.log 2>&1`. `checks.log` records `SUMMARY PASS=67 FAIL=0`:
  - Section A: interface constants, scalar extremizer, single-edge sector, fibre-margin direction.
  - Section B: certified rational brackets for infinite and finite optimizers, thresholds, exact finite rates, repaired brackets, and both erratum checks.
  - Section C: exact rational log-tail interval checks for Theorem 1 at `k=10,12` across `p=1,2`, boundary and interior, with corruption controls rejecting wrong powers.
  - Section D: exact finite-horizon `n^{-2}` rates and consumer rate brackets.
  - Section E: unified 39-node consumer DAG certificates (Kahn acyclicity, rank, sinks, ancestor closures, open-antichain, route separation, no Smith-E implication).
- Credit. All mathematical inputs are the accepted internal algebra and certified reports: sharp cross-leakage and Gram closure, exact-product optimizer, finite-horizon `n^{-2}` optimizer, finite-horizon gap laws at `beta=1/2`, arbitrary-coarse-rate optimizer and corrected dependency graph, level-dependent Theorem 101 recurrence, cross-campaign interface dictionary, and the repaired continuation constants. No external papers, repositories, or unlicensed material were used or copied; all new proofs, code, and rational certificates are original pure-stdlib work.
- Labels: `PROVED` for Theorem 1, the interface algebra, the exact rational brackets, and the graph certificates; `PROVED-CONDITIONAL` for the Corollary 102/Theorem 101 consumer chains; `NUMERICAL` for decimal displays of certified brackets; `ERRATUM` for X0-E1a and the `h=2` correction; `OPEN` for all actual 4D SU(2) Wilson inputs `(M1)-(M4)`, all-tori `(H1)`, diagonal-limit/nontriviality/regularity, continuum existence, and mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
