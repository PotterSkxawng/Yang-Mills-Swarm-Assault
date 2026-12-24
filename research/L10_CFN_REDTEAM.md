# X1 Red-Team: moving-CFN quantifiers, (SI+_as) collapse, constant erratum, and sharp scalar classification

**Role:** Campaign C17, X1 Adversarial/Red-Team 1 · **Date:** 2026-12-23
**Reproducibility files:** `REPORT.md`, `checks.py`, `checks_output.txt` (pure Python 3 stdlib, deterministic, reads no files; **86 PASS / 0 FAIL**).
**Labels strictly:** `PROVED` (exact abstract algebra/arithmetic here), `PROVED-CONDITIONAL` (named hypotheses), `COUNTEREXAMPLE` (explicit model class only), `ERRATUM`, `NUMERICAL` (finite/float probe only), `OPEN`. No actual 4D SU(2) Wilson claim; all gauge statements remain conditional and the Clay problem is `OPEN`.

---

## 0. Verdict at a glance

1. **a prior report moving-coboundary CFN definition is internally inconsistent with its own rescue and its uniqueness proof is invalid as written (`ERRATUM`/`PROVED`).** The definition requires `a_k(0)=0`, but the §5.1 alternating rescue has `a_k(0)=alpha_k` with `alpha_odd=-1/4`; under `a_k(0)=0` and `F_k(0)=Psi_k(0)=0`, the coboundary at `delta=0` forces `c_k(0)=B`, so `B=11/20` is impossible (`c_even(0)=3/10`, `c_odd(0)=4/5`). **Repair:** drop `a_k(0)=0`; keep only `sup_k sup_{B_r}|a_k|<=C_a`. The proof of Theorem 1 never uses `a_k(0)=0` and remains valid, so the rescue works under the repaired definition. The uniqueness remark invokes unassumed `Psi_k(0)=0` and calls `O(u_k^{-1})` "summable" along a forward orbit (it is not: `u_k>=U_*` gives per-step error `O(1/U_*)`; sum is `O(N/U_*)`). Correct uniqueness is proved below via exact-shooting `v_k->infty`, or via Cesaro means in the state-independent case.
2. **a prior report's statement "exact step-homogeneity `(SI+)` is necessary and sufficient for fixed-coefficient CFN in `v`" is false once moving coordinates are allowed (`COUNTEREXAMPLE`, model class).** For the scalar state-independent sequence `c_k=B_eff+2^{-k}`, a bounded moving coordinate `a_k(0)=-sum_{j>=k}2^{-j}=-2^{1-k}` with fixed `B=B_eff` satisfies the coboundary identity exactly (`theta_k=0`), so Theorem 1 gives fixed-coefficient CFN in `v` with `B_eff`, although `c_k` is not step-homogeneous. Exact `(SI+)` is necessary only for a **stationary** state-space `a(delta)` (or for literal physical `(E1)` in fixed functionals), not for moving-`v` CFN. Corrected trichotomy in §2.
3. **Quantifier collapse of `(SI+_as)` as a bound on fixed functionals (`PROVED`).** If `c_{2,k}` are functionals independent of initial coupling/history and there is a fixed `C` (independent of the initial `u_0`) with `sup_R |c_{2,k}(R)-c_2(R)|<=C/u_k` for all admitted histories, then for every fixed `k` any exact-shooting sequence with `u_k->infty` forces `c_{2,k}(R)=c_2(R)`. Thus a prior report's "asymptotic `(SI+)`" and a prior report's uniform-tube `O(1/u_k)` version are **not distinct weaker hypotheses for fixed functionals**: they collapse to exact `(SI+)`. A genuine weakening must either allow history/running-coupling dependence `c_{2,k}(R;u_k)` (then label it so; the deviation `e_k/u_k=O(u_k^{-2})` is absorbed automatically, with sharp log rate `(log u_k)^M`) or use a bounded moving primitive with `theta_k=O(u_k^{-1}(log u_k)^M)` (which can absorb summable/periodic-in-`k` deviations, not fixed-at-`k` deviations). The prior report `R=0`-fallback counterexample (`N_k` alternating, `B_eff=2/5,1/5`) survives and is re-certified.
4. **Exact constant erratum in a prior report Theorem 1 (`ERRATUM`, `PROVED`).** Its explicit `C_e<=2^M[C_r+L_a C_psi+3A_L C_a+2|B_eff|C_a]` omits the conversion from `u_k^{-2}` to `v_k^{-2}`. Under its own `U_*>=2 sqrt(C_a)`, `|v-u|<=C_a/u<=u/4` gives `v<=5u/4`, hence `u^{-2}<=(25/16)v^{-2}` (factor 4 if only `v>=u/2`), so the printed factor `1` is unjustified; use `C_e^{corr}=(25/16)2^M[...]` (or `2^{M+2}[...]` under `u>=2sqrt(C_a)` with weaker `v>=u/2`). A prior report's `C_v` has the factor `4` and is safe. Exact rational witness `u=2,C_a=1,a=+1,v=5/2` has `u^{-2}/v^{-2}=25/16`.
5. **New sharp scalar classification (`PROVED`, §2; `COUNTEREXAMPLE` model class).** For state-independent `c_k=B_eff+eps_k` with bounded `eps_k` (and `O(u^{-2}log^M)` exact marginal/remainder):
   - literal physical pointwise `(E1)` in fixed functionals holds iff `eps_k=0` for every fixed `k` (any nonzero `eps_k`, even `2^{-k}`, has residual ratio `|eps_k|u_k/(1+log u_k)^M->infty`);
   - bounded moving-state CFN with coefficient `B` exists iff partial sums `sum_{k<N}(c_k-B)` are bounded (if `eps_k` converges/periodic, `B` is its Cesaro/period mean; for `theta_k=2^{-k}` `B=3/10`; for alternating `3/10,4/5`, `B=11/20`); the bounded block-drift sequence has unbounded partial sums and no bounded moving coordinate, recovering the prior report obstruction;
   - stationary state-space `a(delta)` with `a(0)=0` forces `c_k=B` for all `k`.
6. **No actual Wilson upgrade.** `(SI+)`, `(SI++)`/history-dependent `(SI+_as)`, bounded moving coboundary, `B_eff<=B_L`, `B_eff=B_L`, `(L10-NF)`, literal `(E1)`, the named Smith/Balaban readings, and the mass gap all remain `OPEN`. The only clean conditional closure is the repaired moving-CFN theorem plus the prior report uniform-tube or a prior report moving-coboundary hypothesis and the coefficient condition.

---

## 1. Exact audit of a prior report §2 and §5.1 (`PROVED`/`ERRATUM`)

### 1.1 Definition inconsistency

A prior report §2.1 defines a bounded moving coboundary with
```
a_k(0)=0,   sup_k sup_{B_r}|a_k|<=C_a,   sup_k Lip(a_k)<=L_a,
a_{k+1}(F_k(delta)+Psi_k(delta)) - a_k(delta) = c_k(delta) - B + theta_k(delta),
|theta_k(delta)| <= C_theta u_k^{-1}(1+log u_k)^M.
```
Its §5.1 alternating rescue uses `M(theta,N,s)` with `N=1/4, s=1/20, R_*=1`, `theta_even=0, theta_odd=1/2`, `q=1/2`, and
`a_k(delta)=alpha_k+beta delta`, `beta=N/(q-1)=-1/2`, `alpha_even=0, alpha_odd=-1/4`, `B=11/20`.
Exact arithmetic (`checks.py` §2) verifies the coboundary identity for both parities and all tested `delta`, but `a_odd(0)=-1/4 != 0`. Thus the rescue **does not satisfy the stated definition**, and Theorem 1 as stated cannot be applied to it. Moreover, if `a_k(0)=0`, `F_k(0)=0`, and `Psi_k(0)=0`, evaluating the coboundary at `delta=0` gives `0=c_k(0)-B+theta_k(0)`; in the exact `theta_k=0` regime this forces `c_k(0)=B` for every `k`, contradicting `c_even(0)=3/10`, `c_odd(0)=4/5`, `B=11/20`. If `Psi_k(0)!=0`, the same evaluation gives `c_k(0)-B=O(L_a C_psi/u_k)` (bounded), still incompatible with a fixed `1/2` gap as `u_k->infty` on all histories.

**Repair (`PROVED`):** delete `a_k(0)=0`; require only `sup_k sup_{B_r}|a_k|<=C_a` and `sup_k Lip(a_k)<=L_a`. The proof of Theorem 1 uses only the coboundary identity, the bounds on `a_k,Lip(a_k)`, `|r_k|`, `|theta_k|`, and step margin; it never evaluates `a_k(0)`. Therefore Theorem 1 and its explicit constant `C_v` survive verbatim, and the alternating rescue now is a legitimate instance.

### 1.2 Uniqueness remark repair (`PROVED`)

The §2.2 remark argues by subtracting two coboundaries at `delta=0`, "using `F_k(0)=0, Psi_k(0)=0`" - but `Psi_k(0)=0` is not assumed in `(M2)` (only `sup||Psi_k||<=C_psi/u_k`). It then calls the `O(u_k^{-1}(log u_k)^M)` error summable; along a forward tube orbit `u_k>=U_*` is bounded below, so the per-step error is bounded by `C/U_*`, and the partial sum is `O(N/U_*)`, not `o(N)`. Thus the displayed subtraction does **not** prove uniqueness.

**Corrected uniqueness statements (`PROVED`).**
- **Uniform normal-form coefficient:** Suppose two bounded moving coboundaries `(B,a_k,theta_k)` and `(B',a'_k,theta'_k)` both yield uniform normal-form estimates in `v_k=u_k+a_k(delta_k)/u_k`, `v'_k=u_k+a'_k(delta_k)/u_k` along exact-shooting histories with `u_k->infty` at a fixed step `k` (same `delta_k`, same `u_k`, both `v_k,v'_k->infty`). Then `v'_k-v_k=O(1/u_k)` and both satisfy `v_{k+1}=v_k-A_L-B/v_k+O(v_k^{-2}(1+log v_k)^M)`, `v'_{k+1}=v'_k-A_L-B'/v'_k+O(v'^{-2}(1+log v')^M)`. Subtracting gives `(B'-B)/v_k+O(v_k^{-2}(1+log v_k)^M)=0`; multiplying by `v_k` and letting `v_k->infty` yields `B=B'`. This proves uniqueness of the normal-form coefficient without `Psi_k(0)=0` and without summability claims. (The prior reports statement that the `v`-estimate with fixed `B` holds iff `B=B_eff` is the special case comparing with the explicit `a` of Theorem 1.)
- **State-independent scalar sequence:** if `c_k` is independent of `delta` and bounded, any bounded moving coboundary with coefficient `B` satisfies `a_{k+1}(0)-a_k(0)=c_k-B+O(1/u_k)`; if additionally `theta_k=0` (the scalar construction below), summation gives `B=lim_{N} (1/N)sum_{k<N} c_k` when the Cesaro mean exists, and partial sums of `c_k-B` must be bounded. In particular `B` is unique and equals the period mean for periodic sequences.

---

## 2. Sharp scalar sequence classification (`PROVED`, model class)

Consider the scalar state-independent class at `delta_k=0` (or `delta_k` decoupled, `F_k=0`, `Psi_k=0`):
```
u_{k+1}=u_k-A_L-c_k/u_k-r_k,    |r_k|<=C_r u_k^{-2}(1+log u_k)^M,
c_k=B_eff+eps_k,                eps_k bounded, fixed sequence in k.
```
This is an exact reduction of the `M(theta,N,s)` local-Gaussian class at `R_*=0, N=0` with `theta_k=eps_k`; it is not an actual-Wilson model.

> **Theorem S (`PROVED`).**
> 1. **(Literal physical `(E1)` in fixed functionals).** Suppose `eps_k` is independent of the initial coupling `u_0` (a fixed sequence). Then `beta_{k+1}=A_L+B/u_k+O(u_k^{-2}(1+log u_k)^M)` holds along every admitted exact-shooting family with `u_k->infty` at each fixed `k` if and only if `eps_k=B-B_eff` for every `k`. In particular if `B=B_eff`, any nonzero `eps_k` (even `eps_k=2^{-k}`) breaks literal `(E1)` for every fixed `B`.
> 2. **(Moving-state CFN).** There exist a bounded sequence `a_k` (`sup_k|a_k|<=C_a<infty`) and fixed `B` such that `a_{k+1}-a_k=c_k-B` (exact coboundary, `theta_k=0`) if and only if the partial sums `S_N=sum_{k<N}(c_k-B)` are bounded. In that case `v_k=u_k+a_k/u_k` is a bounded moving coordinate giving `v_{k+1}=v_k-A_L-B/v_k+O(v_k^{-2}(1+log v_k)^M)` (Theorem 1 of a prior report with repaired definition). For convergent `c_k->L`, `B=L` is necessary and sufficient (`a_k=-sum_{j>=k}(c_j-L)` converges); for periodic `c_k` of period `p`, `B=(1/p)sum_{j=0}^{p-1}c_j` and boundedness holds automatically. If partial sums of `c_k-B` are unbounded for every `B`, no bounded moving coordinate exists.
> 3. **(Stationary state-space `a(delta)` with `a(0)=0`).** If `a` is independent of `k`, `a(0)=0`, and `a(delta)-a(delta)=c_k-B+theta_k` at `delta=0` with `theta_k=0`, then `c_k=B` for every `k`; no nonzero `eps_k` is absorbable.
> 4. **(Log-rate sharpness for asymptotically small fixed deviations).** If `eps_k(R)` is allowed to depend on the running coupling as `eps_k(R;u_k)` with `sup_R|eps_k(R;u_k)|<=C u_k^{-1}(1+log u_k)^q`, then the extra term in `beta` is `O(u_k^{-2}(1+log u_k)^q)`, absorbed in the `M>=q` remainder. If `q>M` (e.g. `q=M+1`), the ratio to `u_k^{-2}(1+log u_k)^M` grows as `(1+log u_k)^{q-M}->infty`, so the bound fails. Any rate `o(u_k^{-1})` is absorbed even for `M=0`.

**Proof.**
(1) At fixed `k`, `c_k-B=B_eff+eps_k-B` is constant in `u_0` while `u_k->infty`; dividing the residual by `u_k^{-1}` and comparing with `O(u_k^{-1}(log u_k)^M)` gives `(c_k-B)u_k/(1+log u_k)^M->0`, forcing `c_k=B`.
(2) Solving the affine recursion `a_{k+1}-a_k=c_k-B` gives `a_k=a_0+S_k`; boundedness for all `k` is exactly boundedness of partial sums. The coordinate computation is the original Theorem 1 computation (with `c_k` independent of `delta`, `F=0`); `a_k` bounded makes `|a_k|/u_k=O(1/u_k)`, and the mismatch terms are `O(u_k^{-2})`.
(3) immediate. (4) direct substitution and the ratio `(1+log u_k)^{q-M}`. `square`

**Explicit instances (`checks.py` §§2-3; exact Fractions except marked ratio probes).**
- `theta_k=2^{-k}`: `c_k=3/10+2^{-k}`, `B=3/10`, `a_k=-2^{1-k}` bounded, exact coboundary `a_{k+1}-a_k=2^{-k}`; moving `v`-CFN holds with `B=3/10`, but literal `(E1)` fails at every fixed `k` (at fixed `k=10,u=10^{100},M=32` the ratio is `2.18e21`, `NUMERICAL`). This refutes a prior report's "exact `(SI+)` necessary for fixed-coefficient CFN in `v`" if moving coordinates are admitted; if a prior report meant stationary `a`, then statement 3 supplies the exact corrected form.
- Alternating `c_even=3/10, c_odd=4/5`: `B=11/20`, `a_even=0, a_odd=-1/4` (with `delta`-slope `-1/2` in the state-dependent model), bounded partial sums; moving CFN holds with mean `11/20`, which exceeds `B_L(13)=0.149213`, so containment with `B<=B_L` fails for this mean (consistent with a prior report's drift warning but for the correct reason: the invariant is the bounded-coboundary coefficient `B`, not pointwise `B_eff(k)`).
- Block drift `eps_k=+1` on blocks of length `L_j`, `-1` on the next: every `B` has unbounded partial sums along `+`-block ends; no bounded moving primitive; `h-u_N` grows with `L_j` (inherited a prior report table). This shows boundedness of the primitive is load-bearing.
- `theta_k=2^{-10}` constant as a fixed functional and `eps=1`: also instance of (1) with any nonzero fixed deviation.
- Saturated `B_eff=B_L` transient: `c_k=B_L-2^{1-k}`, deviation sum `sum_{k<N}2^{1-k}=4(1-2^{-N})<4`, moving coordinate absorbs the transient, literal fixed-`B` physical `(E1)` fails (inherited prior reports; rechecked exactly in `checks.py` §7).

---

## 3. Quantifier-collapse lemma for asymptotic `(SI+_as)` (`PROVED`)

A prior report V3 and a prior report `(SI++)` offer an "asymptotic `(SI+)`":
`c_{2,k}(R)=c_2(R)+e_k(R)`, `sup_{R in R_*+B_r}|e_k(R)|<=C/u_k` for fixed `C` (and fixed `c_2`). A prior report §2.3 notes a caveat for a fixed functional sequence `c_{2,k}(R_*)=B_eff+delta_k`; we state the exact lemma.

> **Lemma Q (`PROVED`).** Fix a tube `R_*+B_r` and step maps whose coefficient functionals `c_{2,k}` are independent of the initial coupling/history (only functions of `R` and the step index `k`). Suppose there are a functional `c_2` and a constant `C` independent of initial data with `sup_{R}|c_{2,k}(R)-c_2(R)|<=C/u_k` for every admitted history and every step `k` with `u_k>=U_*`. Suppose for every fixed `k` there is an admitted exact-shooting family with `u_k->infty`. Then `c_{2,k}=c_2` identically for every `k`.
>
> **Proof.** Fix `k` and `R`. Along the shooting family, `|c_{2,k}(R)-c_2(R)|<=C/u_k->0`; the left side is independent of the family, so it is `0`. `square`

**Consequences.**
- a prior report's `(SI+_as)` is not a genuinely weaker hypothesis than `(SI+)` when read literally on fixed functionals; it collapses to exact `(SI+)`. A prior report's uniform-on-tube alternative in `(SI++)` collapses the same way. Both remain **sufficient** (exact `(SI+)` certainly suffices), but the claimed strict weakening is only available if one writes `c_{2,k}=c_{2,k}(R;u_k)` with explicit running-coupling/history dependence (as a prior report §2.3's along-orbit caveat does) or replaces exactness by a bounded moving coboundary (a prior report) or bounded scalar sequence (Theorem S).
- The log-rate threshold `q` in Theorem S(4) is what an along-history `(SI+_as)` bound must state: `e_k(R;u_k)=O(u_k^{-1}(1+log u_k)^M)` suffices for an `M`-remainder; `q=M+1` fails; `o(u^{-1})` suffices for `M=0`.
- **a prior report fallback counterexample re-certified (`COUNTEREXAMPLE` local Gaussian class).** With `c_{2,k}(R)=theta+N_k R+s`, `theta=0, s=1/20, R_*=1`, `N_even=7/20, N_odd=3/20`, reference `c_2(R)=R/4+1/20`: `c_{2,k}(0)=1/20` for every `k` (so the `R=0` fallback passes with `C=0`), yet `B_eff(even)=2/5, B_eff(odd)=1/5` vs `c_2(R_*)=3/10`; exact uniform-on-tube gaps are `3/10` at `R=3` and `1/10` at `R=-1`; `sup_{R in [-1,3]}|theta+N_k R|=21/20<10/e=3.6788`; derivative `|N_k|<=7/20`. No fixed `B_eff`/stationary `c` exists. (a prior report quoted `3/10` as the `[-1,3]` sup; that is correct for the sup, attained at `R=3`.)
- The fixed-`theta` Gaussian model (`theta=0, N=1/4, s=1/20, R_*=1, R_0=0, R_{k+1}=R_k/2+1/2`) has fixed `c_2(R)=R/4+1/20`, `R_k=1-2^{-k}`, `c_{2,k}=3/10-2^{-(k+2)}`, `B_eff=3/10`, deviation sum `1/2`, so moving CFN in `v` holds while literal physical `(E1)` fails for every fixed `B` (T2 without T3; a prior report §3.4; rechecked `checks.py` §7). If `theta=B_L-1/4-1/20`, `B_eff=B_L` exactly.

---

## 4. Constant erratum in a prior report Theorem 1 (`ERRATUM`/`PROVED`)

A prior report §2.2 derives `|e_k|<=B_0 u_k^{-2}(1+log u_k)^M` with
`B_0=C_r+L_a C_psi+3A_L C_a+2|B_eff|C_a`, and then states
`C_e<=2^M B_0` for the bound in `v_k`. The conversion `u_k^{-2}->v_k^{-2}` requires a factor:
`|v_k-u_k|=|a(delta_k)|/u_k<=C_a/u_k`. (i) Under the theorem's `U_*>=2 sqrt(C_a)`, `C_a/u_k<=u_k/4`, so `v_k<=5u_k/4` and `u_k>=4v_k/5`, hence `u_k^{-2}<=(25/16)v_k^{-2}`. (ii) Even under the weaker `v_k>=u_k/2` (i.e. `U_*>=2sqrt(C_a)` gives actually stronger), one has `u_k<=2v_k` and factor `4`. Also `(1+log u_k)^M<=2^M(1+log v_k)^M` because `u_k<=2v_k`. Therefore a valid explicit constant is
```
C_e^{corr} = (25/16) * 2^M * [ C_r + L_a C_psi + 3 A_L C_a + 2 |B_eff| C_a ]
```
(or `2^{M+2}[...]` under the generic `v>=u/2` route). A prior report's `C_v=4[6A_L(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_theta)]` already contains the factor `4` and is valid under `U_*>=max(4,3A_L,4C_a)`. A prior report's printed `2^M[...]` is off by at least `25/16`; exact witness `u=2, C_a=1, a=+1` gives `v=5/2`, `u^{-2}/v^{-2}=25/16>1` (`checks.py` §5). This is non-propagating for labeled conditional thresholds (only constant factors) but must be fixed before quoting an explicit `C_e`.

Other audit checks:
- a prior report `C_v` derivation: the coefficient of `A_L(|B|+C_c+C_a)` is `6` from `|1/u_{k+1}-1/u_k|<=6A_L/u_k^2`; the `2|B|C_a` term from `B(1/v_k-1/u_k)`; the `C_r+4C_theta` term from `r_k` and `theta_k/u_{k+1}`; the outer `4` from `u_k^{-2}<=4v_k^{-2}`. Rechecked algebraically (`checks.py` §6).
- prior reports transient-layer formula and `M=32` `k_*` values: the corrected sufficient formula depends on `C_r`; no false numeric claim found beyond a prior report's stale `k_*=55` already flagged in prior reports.
- a prior report's `R=0` fallback counterexample and a prior report's fixed-theta Gaussian model are exact and survive; a prior report's block-drift obstruction and a prior report's alternating-contraction obstruction survive.

---

## 5. Dependency DAG and consumer bridge (conditional only)

```
named Smith/Balaban readings (B1-B3(d), B5', CH2, F1-lin, A1-A3, LOC2* (W,H,A,TL))
        |
        v
(M1) one-step quadratic expansion with A_L, single c_2(R), remainder O(u^-2 (1+log u)^M)
(M2) fixed contraction F (Lip<=rho<1), O(1/u) generation Psi_k, tube closure
        |
        +-- stationary (SI+): c_{2,k}==c_2, fixed F  --+
        |                                               |
        +-- moving bounded coboundary (a_k,B,theta) ----+--> CFN in v (Theorem 1 corrected):
        |                                               |     v_{k+1}=v_k-A_L-B/v_k+O(v_k^-2 log^M)
        +-- history-dependent (SI+_as): e_k=O(u^-1 log^M) -----^    (collapse lemma: fixed functionals =>
        |                                                              exact (SI+); along-hardware bound needs label)
        +-- scalar bounded-partial-sum sequence (Theorem S) --^
        |
        v
(L4) coefficient B (=B_eff under stationary/Theorem S fixed sequence) <= B_L (T1 containment)
     or B = B_L (T2 two-sided normal-form window); B>B_L -> exit
        |
        +-- literal physical (E1) / T3: additionally stationary transient condition
        |    c_2(R_*-F^k R_*)=B for all k (or centered R_0=R_*), OPEN for Wilson
        v
Smith E, (I1)/(I2), UV transfer, mass gap, Clay: all OPEN
```

**Consumer corrections to carry into C17/the current campaign:** (1) do not cite a prior report Theorem 1 with `a_k(0)=0`; cite repaired definition (bounded `a_k`); (2) do not cite a prior report "exact `(SI+)` necessary for fixed-coefficient CFN in `v`" - restrict to stationary `a(delta)`; (3) do not cite fixed-functional `(SI+_as)` as strictly weaker than `(SI+)` - Lemma Q; if a genuine asymptotic weakening is intended, state it along-history or as a bounded moving coboundary; (4) replace a prior report `C_e` by `C_e^{corr}`; (5) keep a prior report's `R=0` fallback counterexample and the `N_k` uniform-tube repair; (6) keep T1/T2/T3 separation: `T2` holds in `v` for fixed-theta Gaussian, `T3` fails for every fixed `B`; (7) all actual-Wilson inputs remain OPEN.

---

## 6. Labels, reproducibility, limits

**Labels.** Lemma Q, Theorem S, the definition and uniqueness repairs, the constant correction and all exact identity checks are `PROVED` in the abstract/model class; the fixed-`theta`, `N_k`, alternating, block-drift and scalar examples are `COUNTEREXAMPLE` in explicitly finite/scalar/local-Gaussian model classes (never 4D SU(2) Wilson). CFN/Theorem T under repaired moving-coboundary or `(SI+)` hypotheses plus named readings is `PROVED-CONDITIONAL`. Actual 4D SU(2) Wilson `(SI+)`, `(SI+_as)`, `B_eff<=B_L`, `B_eff=B_L`, literal L10/(E1)/(L10-NF), Smith `E`, `(I1)/(I2)`, mass gap and Clay are `OPEN`.

**Reproducibility (`checks.py`, pure Python 3 stdlib, deterministic, reads no files):**
```
python3 checks.py   # -> TOTAL: PASS=86 FAIL=0
```
Sections: constants; a prior report definition/rescue exact inequalities; scalar `2^{-k}` classification and block drift; a prior report `N_k` counterexample exact values and collapse witness; a prior report `C_e` conversion witness `25/16`; a prior report `C_v` arithmetic; saturated and fixed-theta Gaussian exact transients. `checks_output.txt` records the full transcript. All Decimal/float ratio probes are explicitly marked `NUMERICAL`; theorem checks are exact `Fraction` identities.

**Limits.** No actual Wilson estimate, simulation, Monte Carlo, or gauge measurement; no proof of `(SI+)`, bounded moving coboundary, `B_eff` evaluation, or the named readings. External credits from the the prior campaign reports read are inherited only; no new external download was made. The public candidate is submitted only via `the submission tool --wave the current campaign --slot this report`; `the public repository` is never edited by this slot. Integrator: `the integrator`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
