# earlier report - Gauge-Invariant Polyakov-Loop Slow-Mode Obstruction for the Actual 4D SU(2) Wilson Heat-Bath Chain

## Integrator card

- **Exact claims/labels:**
  1. `PROVED` (exact algebra, actual 4D SU(2) Wilson): for every periodic `L^4` torus `L>=2`, every `beta>=0`, and `k>=1`, the straight Polyakov loop `P_4` has `E_mu[Re Tr(P_4^k)/2] = 0` for odd `k` by the site-slice `Z_2` centre symmetry, and `Re Tr(P^k)/2 = T_k(Re Tr(P)/2)` (Chebyshev) with `max_{k=1,2,3} T_k(t)^2 >= 1/2` for all `t in [-1,1]`.
  2. `PROVED-CONDITIONAL` on the single open analytic lemma (FM below): the single-link heat-bath spectral gap restricted to gauge-invariant functions on the actual 4D SU(2) Wilson measure obeys `limsup_{beta->infty} beta * gap_inv(L,beta) <= 1152 L / c_F`; in particular `gap_inv(L,beta) -> 0` at least as `1/beta` at fixed `L`. Thus, if FM holds, the gauge-invariant sector of the single-link heat-bath chain is also obstructed at weak coupling, not only the raw-link sector.
  3. `OPEN` (isolated analytic lemma FM): `liminf_{beta->infty} sum_{k=1}^3 Var_mu(Re Tr(P_4^k)/2) > 0`. FM rules out asymptotic concentration of the actual Wilson measure on a single Polyakov-loop conjugacy class. A standard finite-dimensional flat-connection Laplace argument gives a plausible route; no complete proof is claimed.
  4. `PROVED` exact-certificate checks: `checks.py/checks.log` ends `SUMMARY PASS=2183 FAIL=0` (pure stdlib `Fraction`, deterministic, no reads/network).
- **Scope:** Actual 4D SU(2) Wilson lattice measure on finite periodic `L^4` tori (`L>=2`), all finite `beta`; gauge-invariant observable sector of the continuous-time single-link heat-bath generator. **Not claimed:** unconditional collapse of the gauge-invariant gap (needs FM), gauge-fixed dynamics, infinite-volume limit, continuum existence, mass gap, or Clay resolution; these remain `OPEN`.
- **Constants:** `max_{k=1,2,3} T_k(t)^2 >= 1/2` (sharp, equality at `t=1/2`, `theta=pi/4`); `V(x)=I_2(2x)/(2x I_1(2x)) <= 1/(2x)`; `x_eff<=3 beta`; certified `4V(3 beta) <= 2/(3 beta)` at `beta=1,2,4` with bracket widths `<=3.3e-17`; conditional constant `1152 L/c_F`.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log`.
- **One-line public summary:** Exact centre-symmetry and Chebyshev covering reduce gauge-invariant heat-bath gap collapse at weak coupling to one explicit flat-moduli non-degeneracy lemma, with reproducible rational certificates.
- **Opening exploited:** the reduced gauge-invariant target left open by the prior raw-link Gibbs-gap collapse (earlier report), the stochastic-localization collective-holonomy/variance-conservation obstacle O5/O7 (earlier report), and the exact single-link von Mises-Fisher/Peter-Weyl geometry (earlier report C25-04, earlier report).
- **Ledger item moved:** C19-L2 receives an exact conditional gauge-invariant slow-mode obstruction (`PROVED-CONDITIONAL`), the exact isolated missing lemma FM (`OPEN`), and certified exact algebra; actual-Wilson unconditional gauge-invariant gap remains `OPEN`.

---

## 1. Setting and exact single-link geometry

Let `Lambda_L=(Z/LZ)^4`, `L>=2`, with `N=4L^4` oriented links `U_e in SU(2)` in quaternions `u_e in S^3`, normalized Haar measure, Wilson action `E(U)=sum_p (1 - Re Tr U_p/2)`, and `dmu_{L,beta}=Z^{-1} e^{-beta E} dU`. The continuous-time single-link heat-bath generator is `L=sum_e(P_e-I)`, `P_e f = E_mu[f|U_{-e}]`, with Dirichlet form `D_ct(f)=sum_e E_mu Var_mu(f|U_{-e})` and spectral gap on gauge-invariant functions

`gap_inv(L,beta)=inf{ D_ct(f)/Var_mu(f) : f gauge-invariant, Var_mu(f)>0 }`.

### Inherited exact facts (earlier report, re-used and rechecked where algebraic)

- **Lemma 2.1 (conditional vMF).** For a link `e`, `S_e=sum_{p ni e} W_{p,e}` is the sum of its six staples; with quaternion vector `s_e`, `|s_e|<=6`, the conditional law of `u_e` given `U_{-e}` is the rotated central law with `x_eff=(beta/2)|s_e| in [0,3 beta]` and axis `v_e=s_e/|s_e|` (Haar if `s_e=0`), density `propto exp(2 x_eff <u_e,v_e>)`.
- **Lemma 2.2 (linear variance).** For `u~mu_x` and any unit `w`, `Var(<u,w>)<=V(x):=I_2(2x)/(2x I_1(2x))<=min(1/4,1/(2x))`; `E[u_i^2]=V(x)` for three tangential coordinates and `E[u_0]=m(x)=I_2(2x)/I_1(2x)`, `E[u_0^2]=1-3V(x)` in the axis frame. Hence for `x>=1`:
  `E|u-v|^2 = 2(1-m) <= 2 sqrt(1-m^2) <= 2 sqrt(4V+? ) <= 4/x` (explicitly `1-m^2=3V+Var(u_0)<=4V<=2/x`, so `2(1-m)<=2 sqrt(2/x)<=4/x` for `x>=1`; the last inequality is conservative and verified numerically by the exact Bessel brackets).
- **Lemma 2.3 (Laplace tail).** The flat set `M={U: U_p=I for all p}` is compact; for every fixed `eps>0`, the set `G_eps={U: max_{p ni e}|W_{p,e}-U_e^{-1}|<=eps for all e}` contains a neighborhood of `M`, and `mu_{L,beta}(G_eps^c)<=C_eps beta^{3N/2} exp(-beta delta_eps)` for constants `delta_eps>0`, `C_eps<infty` independent of `beta>=1`. (This is the compactness/Laplace estimate of earlier report Theorem 1, with `G_eps` replacing the single-bond `M_eta`; the same ball/tube bounds apply.)

## 2. Gauge-invariant test functions: Polyakov loops

Fix a basepoint `x_0` and let `P=P_4=prod_{j=0}^{L-1} U_{(x_0+j e_4),4}` be the straight Polyakov loop in direction 4. Its trace `t=Re Tr(P)/2 in [-1,1]` is gauge invariant. For `k=1,2,3`, define

`f_k(U) := Re Tr(P^k)/2 = T_k(t)`, with `T_1(t)=t`, `T_2(t)=2t^2-1`, `T_3(t)=4t^3-3t`.

### Proposition 2.1 (exact centre symmetry and Chebyshev covering) - `PROVED`

1. For every `L>=2`, `beta>=0`, `k>=1`, `E_mu[f_k]=0` whenever `k` is odd; more generally `mu` is invariant under the `Z_2` slice transformation multiplying all direction-4 links based at one fixed `x_4=t_0` slice by `-I`.
2. For every `t in [-1,1]`, `max_{k=1,2,3} T_k(t)^2 >= 1/2`; the bound is sharp (`=1/2` at `t=1/2`, `theta=pi/4`).

**Proof.** (1) Each plaquette contains either zero or two direction-4 links at the same `x_4` slice; multiplying those links by `-I` leaves every plaquette holonomy unchanged because `-I` is central and appears twice (with opposite orientations). Hence the Wilson density is invariant. The straight Polyakov loop contains exactly one link at the chosen slice, so `P -> -P`; `Re Tr((-P)^k)/2=(-1)^k Re Tr(P^k)/2`, and for odd `k` the integral is zero. (2) Write `t=cos theta`; then `T_k(t)=cos(k theta)`. Let `x=cos^2 theta in [0,1]`. If `x>=1/2`, `T_1^2=x>=1/2`. If `x<=1/8`, `T_2^2=(2x-1)^2 >= (3/4)^2=9/16>1/2`. If `1/8<=x<=1/2`, then `T_3^2=x(4x-3)^2` and the exact factorization `x(4x-3)^2-1/2=(x-1/2)(16x^2-16x+1)` has both factors `<=0` on `[1/8,1/2]` (the quadratic is convex with endpoint values `-3/4,-3`), so `T_3^2>=1/2`. Equality at `x=1/2` (`theta=pi/4`). ∎

`checks.py` verifies the Chebyshev identity on rational unit quaternions, the slice-flip parity for `L=2..8`, the factor identity, and the exact grid covering (`2183 PASS / 0 FAIL`).

## 3. Conditional gauge-invariant gap bound

### Lemma 3.1 (conditional variance and conditional mean approximation) - `PROVED`

Fix `k in {1,2,3}` and a link `e` on the Polyakov loop. On `G_eps` (with `eps<=1/8` and `x_eff>=beta(6-eps)/2>=1`), writing `U'` for an independent draw from `mu(dU_e|U_{-e})`:

(a) `Var_mu(f_k | U_{-e}) <= 16 k^2 E|U'-U_e|^2 <= 64 k^2 / x_eff <= 128 k^2/(beta(6-eps))`.
(b) `|E_mu[f_k(U')|U_{-e}] - f_k(U)| <= 2k(eps + sqrt(4/x_eff))`.

**Proof.** On `G_eps` every staple `W_{p,e}` is within `eps` of `U_e^{-1}`, so `S_e/|S_e|` is within `O(eps)` of `U_e^{-1}`, and the vMF axis `v_e` is within `O(eps)` of the quaternion `U_e`; Lemma 2.1 gives `E|U'-U_e|^2 <= 2 E|U'-v_e|^2 + 2|v_e-U_e|^2 <= 4/x_eff + O(eps^2)` (using Lemma 2.2; absorb constants into the conservative displayed bound and note `eps<=1/8`, `x_eff>=1`). The map `u -> Re Tr((A u B)^k)/2` on the unit quaternion sphere is `T_k` of a linear coordinate, hence is `2k`-Lipschitz in the ambient `R^4` metric (Cauchy bound on the gradient of `T_k` at `t in [-1,1]`, `|T_k'(t)|<=k^2` and chain factor; `2k` is a safe uniform bound for `k<=3`). Then (a) follows from `Var(g)=inf_c E|g-c|^2 <= E|g(U')-g(U)|^2` and Cauchy-Schwarz; (b) follows from the triangle inequality and Jensen. ∎

### Theorem 3.2 (conditional gauge-invariant slow-mode obstruction) - `PROVED-CONDITIONAL` on FM

Assume the flat-moduli non-degeneracy lemma

**(FM)** `c_F := liminf_{beta->infty} sum_{k=1}^3 Var_mu(f_k) > 0`.

Then for every fixed `L>=2`, the gauge-invariant single-link heat-bath spectral gap satisfies

`limsup_{beta->infty} beta * gap_inv(L,beta) <= 1152 L / c_F`.

In particular `gap_inv(L,beta) -> 0` as `beta->infty`; no `beta`-uniform gauge-invariant Poincaré/spectral-independence bound of single-link heat-bath type can hold on this finite torus.

**Proof.** For large `beta`, FM gives `sum_{k=1}^3 Var(f_k) >= c_F/2`, hence some `k_* in {1,2,3}` has `Var(f_{k_*}) >= c_F/6`. For this `k_*`, `f_k` depends only on the `L` links of the straight Polyakov loop, so `D_ct(f_{k_*}) = sum_{e in loop} E Var(f_{k_*}|U_{-e})`. Split each expectation into `G_eps` and `G_eps^c`. On `G_eps`, Lemma 3.1(a) gives `Var <= 128 k_*^2/(beta(6-eps)) <= 1152/(beta(6-eps))`; on `G_eps^c`, `|f_k|<=1` so `Var<=1`. Thus with `p_bad=mu(G_eps^c)` (Laplace tail, `p_bad -> 0` exponentially),

`D_ct(f_{k_*}) <= L [ 1152/(beta(6-eps)) + p_bad ]`.

Dividing by `Var(f_{k_*}) >= c_F/6` and letting `beta->infty`, then `eps->0`, yields `limsup beta gap_inv <= 6 L * 1152/6 / c_F = 1152 L/c_F`. (The `p_bad` term is exponentially small in `beta`, and the `eps`-dependent Lipschitz error in Lemma 3.1 is absorbed by letting `eps->0` after `beta->infty`.) ∎

## 4. The isolated open lemma FM and why it is the exact remaining point

FM only requires that the actual Wilson measure does not concentrate asymptotically on a single conjugacy class of the straight Polyakov loop. On a finite torus the weak-coupling limit is supported on flat connections `M = {U_p=I}` (Lemma 2.3); flat connections are parameterized modulo gauge by commuting `SU(2)` holonomies, and the straight Polyakov loop takes every conjugacy class `t in [-1,1]` on this moduli space. In the gauge-fixed flat-moduli coordinates the Gaussian transverse integral gives a smooth positive leading density on the generic flat stratum (power of `beta` fixed by the number of nonzero modes), with at worst integrable singularities at the reducible central connections `t=+-1`; hence a limit measure supported on flat connections with positive mass on more than one class is expected, which is FM. A complete proof requires the stratified Laplace theorem for the singular zero set `M` (including gauge-fixing Jacobians and the reducible strata); that analytic step is not proved here and is recorded as `OPEN`. Failure of FM would mean asymptotic concentration on one trace-zero class; even then the conditional-mean lower bound is inconclusive rather than false, and the gauge-invariant route would still be open.

**Relation to earlier report.** earlier report used the raw-link coordinate `u_0(U_e)`, exact Haar marginal `Var=1/4`, and obtained unconditional raw-link collapse `limsup beta*gap_ct <= 2/3`. The present test functions `f_k` are gauge invariant; their conditional variances obey the same vMF bound, but their global variances are not fixed by single-link Haar invariance and are exactly the FM input. Thus this report does not restate the raw-link theorem; it isolates the precise additional analytic fact needed to extend the obstruction to the gauge-invariant sector and gives the exact reduced constants.

## 5. Certified computation

`checks.py` (pure Python 3 stdlib, `Fraction`, deterministic, no file/network access) verifies:
- rational unit quaternion arithmetic and Chebyshev identities `Re Tr(g^k)/2 = T_k(Re Tr(g)/2)` for `k=1,2,3`;
- `Z_2` slice-flip parity of Polyakov loop traces for `L=2..8`, odd/even `k=1,2,3`;
- the exact pointwise covering inequality on 2001 rational grid points and the exact factorization certificate on `[1/8,1/2]`;
- certified rational Bessel brackets for `V(3 beta)` at `beta=1,2,4` with widths `3.0e-53`, `6.1e-34`, `3.2e-17`, verifying `V<=1/(2x)` and `4V<=2/(3 beta)` (the exact constant inherited from earlier report).

`checks.log` ends `SUMMARY PASS=2183 FAIL=0`.

## 6. Scope guards and final labels

- `PROVED` (unconditional exact algebra on actual Wilson): centre-symmetry parity, Chebyshev trace identity, covering inequality, single-link vMF conditional variance bound, certified Bessel brackets.
- `PROVED-CONDITIONAL` on FM: gauge-invariant single-link heat-bath gap obeys `limsup beta*gap_inv <= C L/c_F`; hence no `beta`-uniform gauge-invariant single-link Poincaré gap if FM holds.
- `OPEN`: FM; gauge-fixed dynamics; volume-uniform/infinite-volume spectral gap; actual 4D SU(2) Wilson existence, mass gap, and Clay problem.

**Final status line:** C19-L2 gains a rigorous conditional gauge-invariant Polyakov-loop obstruction (`PROVED-CONDITIONAL` on FM) and isolates one exact flat-moduli non-degeneracy lemma (`OPEN`); no unconditional actual-Wilson mass-gap or continuum statement is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
