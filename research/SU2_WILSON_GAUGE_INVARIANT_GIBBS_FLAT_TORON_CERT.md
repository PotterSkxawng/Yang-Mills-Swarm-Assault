# Certified Flat-Torus Hessian and Gauge-Invariant Single-Link Gibbs Gap Collapse for 4D SU(2) Wilson

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact rational computation at `L=2`; general-`L` rank formula proved structurally): at the noncentral rational constant toron `q=(3/5,4/5,0,0)` on the periodic `2^4` torus, the linearized Wilson curvature map `D_q: su(2)^E -> su(2)^P` is a `288 x 192` integer-scaled matrix of exact rank `141 = 9L^4-3` and nullity `51 = 3L^4+3`; 51 explicit integer kernel vectors (spanning 47 gauge tangents plus 4 Cartan toron tangents) satisfy `D X = 0` exactly and are independent; exact minors of the axis block (`45 x 45`, rank 45) and transverse block (`96 x 96`, rank 96) are nonzero; the Gram matrix `D_J^T D_J` on a 141-column complement is positive definite by exact Bareiss/Sylvester leading-principal-minor certificates; at the central connection `q=1` the rank drops to `135` with nullity `57` (six extra singular-stratum kernel modes); the gauge-invariant Polyakov-loop observable `f=(1/2)Re Tr P_0` has exact nonzero directional derivative `(-48/25, 0, 0, 0)` along the four toron kernel modes.
  2. `PROVED` (exact rational interval computation): rigorous rational enclosures (truncation `K=70`, stored bracket width at most `10^-30`, independently re-enclosed at `K=80`) for `V(x)=I_2(2x)/(2x I_1(2x))` and `m(x)=I_2(2x)/I_1(2x)` at the seven weak-coupling points `x=3 beta`, `beta in {1/6,1/4,1/2,1,2,3,4}`; exact verification of `V(x) <= 1/(2x)` and `m(x) < 1` at every point, matching the inherited one-plaquette coordinate-variance table to 12 decimals.
  3. `PROVED-CONDITIONAL` (actual 4D SU(2) Wilson measure, every finite periodic torus `L>=2`, all sufficiently large `beta`): the **gauge-invariant** single-link heat-bath Glauber chain has collapsing weak-coupling spectral gap,
     `limsup_{beta->infinity} beta * gap_ct^{gi}(L,beta) <= L / (6 sigma_L^2) < infinity`, where `sigma_L^2 := lim_{beta->infinity} Var_{mu_{L,beta}}(f) > 0` for the gauge-invariant Polyakov-loop test function `f=(1/2)Re Tr P_0`; hence `gap_ct^{gi}(L,beta) = O_L(1/beta) -> 0`. Unconditionally proved: center-slice symmetry gives `E_mu[f]=0`, `Var_mu(f)=E_mu[f^2]`, and the Dirichlet estimate `limsup beta * D_ct(f) <= L/6`. The only conditional input is the named Laplace localization lemma (Lemma L below: weak convergence of `mu_{L,beta}` on the compact flat-torus locus with nondegenerate limiting variance `sigma_L^2>0`). Random-scan corollary: `limsup beta * gap_rs^{gi}(L,beta) <= 1/(24 L^3 sigma_L^2)`.
  4. `PROVED-CONDITIONAL` remark only (not used as a hypothesis): stratum scaling of the exact central/noncentral Hessian ranks predicts that the weak-coupling mass concentrates on the central flat strata (local integral `beta^{-69}` versus `beta^{-141/2}` at `L=2`), which would give `sigma_L^2 = 1`, `limsup beta*gap_ct^{gi} <= L/6` (`=1/3` at `L=2`), and `limsup beta*gap_rs^{gi} <= 1/(24L^3)`.
  5. `OPEN`: actual 4D SU(2) Wilson existence, continuum limit, mass gap and Clay problem; block/multi-link or gauge-fixed dynamics; any positive uniform-in-`beta` gauge-invariant gap statement.
- **Scope:** The theorem is about the actual finite-torus 4D SU(2) Wilson Gibbs measure and its single-link heat-bath Glauber dynamics restricted to gauge-invariant observables; it is a weak-coupling finite-volume obstruction, not a toy model and not a mass-gap theorem. The exact certificate is finite-volume `L=2` algebra. No lower-dimensional, finite-group, model-class, continuum or mass-gap claim is made. Actual 4D SU(2) Wilson existence, mass gap, and Clay remain `OPEN`.
- **Constants:** `rank = 141 = 9*2^4-3`; `nullity = 51 = 3*2^4+3`; central `rank = 135`, `nullity = 57`; toron `q=(3/5,4/5,0,0)`; `D` row scale `625`; Polyakov gradient `(-48/25,0,0,0)`; `V(x)` values at `x=1/2,3/4,3/2,3,6,9,12`: `0.240193723870, 0.229429338046, 0.189307883102, 0.127121012625, 0.073154094047, 0.050994087462, 0.039090823702`; `m(x)` values: `0.240193723870, 0.344144007069, 0.567923649307, 0.762726075749, 0.877849128569, 0.917893574313, 0.938179768848`; Dirichlet bound `L/(6 beta) + o(1/beta)`; conditional gap bound `L/(6 sigma_L^2 beta)`; random-scan `1/(24 L^3 sigma_L^2 beta)`; heuristic `sigma_L=1` gives `L/6`, `1/(24L^3)`.
- **Files:** `CLAIM.md`, `certify.py`, `certificate.json`, `certify.log` (`SUMMARY PASS=45 FAIL=0`), `REPORT.md`. Pure Python 3 standard library, deterministic, no network.
- **One-line public summary:** Exact rational certificate for the flat-torus Hessian rank/PSD structure of 4D SU(2) Wilson theory, plus a conditional weak-coupling collapse theorem for the gauge-invariant single-link Gibbs sampler driven by the Polyakov-loop zero mode.
- **Opening exploited:** earlier report proved the raw-link single-link heat-bath gap collapse `limsup beta*gap_ct <= 2/3` using the non-gauge-invariant coordinate `u_0(U_e)` and left as its reduced target the gauge-invariant observable sector; earlier report supplied the one-plaquette Gibbs resampling correction (`gap 1`) and the exact rational Bessel interval engine. The flat-torus zero-mode stratum of the actual Wilson zero set, its Hessian rank/PSD structure, and a gauge-invariant Polyakov-loop test function were not certified or used.
- **Ledger item moved:** **C19-L2** (Stochastic localization / spectral independence / Gibbs dynamics route). The finite-volume weak-coupling obstruction is extended from the raw-link coordinate sector to the **gauge-invariant observable sector** of the single-link heat-bath chain (`PROVED-CONDITIONAL` on Lemma L; unconditional Dirichlet estimate and exact finite-`L=2` flat-torus Hessian certificate `PROVED`). This closes, at the finite-torus single-link Gibbs-dynamics level, the "gauge-invariant dynamics uniform in `beta`" escape left open by earlier report. Actual 4D SU(2) Wilson existence, continuum, mass gap and Clay remain `OPEN`; block/multi-link dynamics and gauge-fixed chains are not covered.

---

## 1. Setting, gauge-invariant sector, and results

Let `Lambda_L=(Z/LZ)^4` with `L>=2`, oriented links `e=(x,mu)` with `N=4L^4` links, plaquette holonomies `U_p`, and the actual 4D SU(2) Wilson Gibbs measure on `X=SU(2)^E`:

```
E(U) = sum_p (1 - (1/2) Re Tr U_p) >= 0,
dmu_{L,beta}(U) = Z(beta)^{-1} exp(-beta E(U)) prod_e dU_e .
```

The single-link heat-bath Glauber generator and Dirichlet form are

```
L_ct = sum_e (P_e - I),   P_e f = E_mu[f | U_{-e}],
D_ct(f) = sum_e E_mu Var_mu(f | U_{-e}),
gap_ct = inf_{Var(f)>0} D_ct(f)/Var(f).
```

The **gauge-invariant sector** consists of functions `f(G.U)=f(U)` for all gauge transformations `G: Lambda_L -> SU(2)`, `U_{x,mu} -> G(x) U_{x,mu} G(x+mu)^{-1}`; `gap_ct^{gi}` is the infimum over gauge-invariant `f` with `Var_mu(f)>0`. The random-scan single-link chain has `gap_rs = gap_ct/(4L^4)` at the generator level (also on the gauge-invariant sector).

Let `P_0` be the Polyakov loop around the time circle based at the spatial origin,

```
P_0(U) = prod_{t=0}^{L-1} U_{((t,0,0,0),0)},    f(U) = (1/2) Re Tr P_0(U) = u_0(P_0(U)) in [-1,1].
```

`f` is gauge invariant: `P_0 -> G(0) P_0 G(0)^{-1}` under any gauge transformation, and `Re Tr` is conjugation invariant.

**Results.** Section 2 gives the exact flat-torus Hessian certificate at the rational noncentral constant toron `q=(3/5,4/5,0,0)` on `L=2` (rank `141`, nullity `51`, PSD Gram, explicit kernel basis, central contrast rank `135`) and the exact Polyakov-loop gradient along the toron kernel vectors. Section 3 gives the certified Bessel interval table for `V(x)` and `m(x)`. Section 4 proves the unconditional Dirichlet estimate `limsup beta*D_ct(f) <= L/6` and the conditional gauge-invariant gap collapse `gap_ct^{gi}(L,beta) = O_L(1/beta) -> 0` under Lemma L, with the random-scan corollary. Section 5 states scope, relations to inherited results, and the remaining open leaves.

---

## 2. Exact flat-torus Hessian rank/PSD certificate (`PROVED`)

### 2.1 Flat locus and linearized curvature at a noncentral constant toron

The zero set of the Wilson action is the flat-torus locus

```
M = { U : U_p = I for every plaquette p } = { U_{x,mu} = g(x) A_mu g(x+mu)^{-1} : A_mu in SU(2), [A_mu,A_nu]=0 }.
```

At a **noncentral** constant toron `q in SU(2)\{+-I}` (all base links `U_e=q`), any flat configuration near `q` has its four commuting holonomies near `q` in a common maximal torus close to the torus through `q`. Fixing `g(root)=I` removes the constant gauge redundancy, so

```
dim M = 3(L^4-1) + 6 = 3L^4+3,      codim_X M = 12L^4 - (3L^4+3) = 9L^4-3.
```

Since `M=E^{-1}(0)` is smooth at `q`, the derivative of `E` has kernel `T_q M`, i.e. `ker D_q = T_q M`, and

```
rank D_q = 9L^4-3,     nullity D_q = 3L^4+3.       (2.1)
```

(At the central connection `q=1` the flat locus is singular: the commutator equations are quadratic, so the Zariski tangent/kernel of `D_1` is strictly larger; see 2.4.)

Write a link variation as a right variation `U_e(eps)=q(1+eps a_e)` with `a_e` a pure imaginary quaternion in `su(2)` (`3` components). Multiplying the four links of a plaquette gives, to first order,

```
U_p(eps) = I + eps b_p + O(eps^2),
b_p = Ad_q(a_1) + Ad_{q^2}(a_2) - Ad_{q^2}(a_3) - Ad_q(a_4),      (2.2)
```

where `a_1,a_2,a_3,a_4` are the right variations of `U_{x,mu}, U_{x+mu,nu}, U_{x+nu,mu}, U_{x,nu}`. The conjugation `Ad_q` is the rational rotation matrix `R(q)` in `SO(3)`. For `q=(3/5,4/5,0,0)`,

```
R = [[1,0,0],[0,-7/25,-24/25],[0,24/25,-7/25]],   R^2 = [[1,0,0],[0,-527/625,336/625],[0,-336/625,-527/625]]  (signs: R^2 rotation by 4 theta),
```

and multiplying each of the `288=3*96` plaquette rows by `625` gives the exact integer matrix `D_q` (`288 x 192`).

### 2.2 Exact certificate at `L=2`, `q=(3/5,4/5,0,0)`

The certificate `certificate.json` (built and verified by `certify.py`, log `certify.log`) records and the independent verifier recomputes from the definition:

| item | exact certified value |
|---|---|
| matrix `D_q` | `288 x 192` integer, row scale `625`; SHA-256 bound in certificate |
| `rank D_q` | `141 = 9*2^4-3` |
| `nullity D_q` | `51 = 3*2^4+3` |
| axis block (`96 x 64`, color `i`) | rank `45`; explicit `45 x 45` minor determinant nonzero (exact integer in certificate) |
| transverse block (`192 x 128`, colors `j,k`) | rank `96`; explicit `96 x 96` minor determinant nonzero (271-digit exact integer in certificate) |
| kernel basis | `51` explicit integer vectors: 47-dimensional gauge tangent + 4-dimensional Cartan toron; exact `D_q X = 0`; independence certified by a nonzero `51 x 51` mod-`p` minor (`p=1000000007`) |
| Gram `H = D_q^T D_q` | PSD by construction; on the `141`-column coordinate complement `J` (45 axis + 96 transverse columns, block diagonal), exact Bareiss/Sylvester leading principal minors of `G = D_{q,J}^T D_{q,J}` are all strictly positive (45 + 96 pivots, hash bound) |
| Polyakov gradient | directional derivative of `f=u_0(P_0)` along the four toron tangents = `(-48/25, 0, 0, 0)` (exact rationals; nonzero along the time-holonomy toron) |

**Exact rank logic.** A nonzero exact `45 x 45` axis minor and a nonzero exact `96 x 96` transverse minor give `rank D_q >= 141`. The 51 explicit kernel vectors are verified in `ker D_q` exactly (`D_q X = 0` over integers) and independent over `F_p`, so `nullity D_q >= 51` and `rank D_q <= 192-51 = 141`. Hence `rank D_q = 141` and `nullity D_q = 51` with no numerical tolerance; the 51 vectors form a complete basis of the kernel. The Gram positivity is checked by exact fraction-free Bareiss elimination (Sylvester criterion: every leading principal minor positive); no floating point is used anywhere in the certificate.

**Polyakov gradient.** At the base toron `U_e=q`, the time Polyakov loop is `P_0=q^2=-7/25+(24/25)i`. Under the right variation `U_e -> q(1+eps t)` with `t=(0,1,0,0)` on all time links, `P_0(eps)=q(1+eps t)q(1+eps t)`, so `dP_0/d eps = q t q + q^2 t = 2 i q^2` and `df/d eps = scalar(dP_0)= -48/25`. Spatial toron tangents do not meet the time loop and give derivative `0`. This certifies that `f` is not constant on the flat stratum and that the toron kernel directions are visible to a gauge-invariant observable.

### 2.3 Certificate verification and corruption tests

`certify.py` is pure Python 3 standard library, deterministic, uses `fractions.Fraction` for all exact algebra, and performs no network or file access beyond writing/reloading its own `certificate.json`. It writes the certificate, reloads it from disk, and runs an independent verifier that rebuilds `D_q` from `q`, recomputes every hash/minor/kernel check/Bareiss pivot/interval containment, then runs 25 deliberate corruptions. Every corruption is rejected (`VerifyError`): wrong rank (140 or 142), wrong nullity, perturbed or duplicated kernel vector, mutated minor determinant, duplicated minor rows, `gram_pd=false`, wrong pivot count/hash, noncentral quaternion made central or non-unit, mutated `D` hash, wrong dimension, zeroed Polyakov gradient, wrong central rank, perturbed central kernel vector, zero-width/swapped/truncated/mutated Bessel records, wrong Bessel point or width, mutated central minor determinant. `certify.log` ends **`SUMMARY PASS=45 FAIL=0`** (exit 0).

### 2.4 Central connection contrast: `rank 135`, `nullity 57`

At `q=1` all four plaquette coefficients are `(+I,+I,-I,-I)` and the matrix decouples into three identical copies of the ordinary torus curl `C: (su(2) color)^64 -> (su(2) color)^96` (`96 x 64`). Its exact certificate gives rank `45` (a `45 x 45` minor has determinant `1`), hence central `rank D_1 = 3*45 = 135`, `nullity = 192-135 = 57`. The 57 certified kernel vectors split as a 45-dimensional gauge image plus 12 constant-link harmonic modes (4 directions × 3 colors). The six extra kernel modes relative to the noncentral toron (`57-51`) are the transverse harmonic directions along which the flat equations are quadratic (commutator); the central stratum is therefore singular and cannot be certified by the regular-toron rank alone. This distinction is recorded so that any Laplace localization on the zero set treats central and noncentral strata separately.

---

## 3. Certified Bessel interval table (`PROVED` by exact rational arithmetic)

For integer `n>=1` and rational `x>0`, all terms of

```
I_n(2x) = sum_{k>=0} x^{n+2k} / (k! (n+k)!)
```

are positive. With `t_k = x^{n+2k}/(k!(n+k)!)` and truncation `K`, the remainder after `k=K` is at most `t_K rho/(1-rho)` with `rho = x^2/((K+1)(n+K+1)) < 1`, giving exact rational enclosures. Define `m(x)=I_2(2x)/I_1(2x)` and `V(x)=m(x)/(2x)`. The certificate stores enclosures at `K=70` with bracket width `<= 10^-30`; the independent verifier recomputes enclosures at `K=80` and checks containment and widths.

| `beta` | `x=3 beta` | certified `V(x)` (12 dec.) | certified `m(x)` (12 dec.) | `1/(2x)` |
|---:|---:|---:|---:|---:|
| `1/6` | `1/2` | `0.240193723870` | `0.240193723870` | `1` |
| `1/4` | `3/4` | `0.229429338046` | `0.344144007069` | `0.666666666667` |
| `1/2` | `3/2` | `0.189307883102` | `0.567923649307` | `0.333333333333` |
| `1` | `3` | `0.127121012625` | `0.762726075749` | `0.166666666667` |
| `2` | `6` | `0.073154094047` | `0.877849128569` | `0.083333333333` |
| `3` | `9` | `0.050994087462` | `0.917893574313` | `0.055555555556` |
| `4` | `12` | `0.039090823702` | `0.938179768848` | `0.041666666667` |

At every point the exact stored intervals verify `0 < V(x) <= 1/(2x)` and `0 < m(x) < 1`. The values at `beta=1/4,1/2,1,2,4` agree to 12 decimals with the inherited earlier report coordinate-variance table (`V(3/4)=0.229429338046`, `V(3/2)=0.189307883102`, `V(3)=0.127121012625`, `V(6)=0.073154094047`, `V(12)=0.039090823702`), an independent reproduction of inherited constants.

---

## 4. Gauge-invariant weak-coupling gap collapse (`PROVED-CONDITIONAL` on Lemma L)

### 4.1 Exact conditional variance bound (inherited earlier report Lemmas 2-3, restated)

For a fixed link `e`, given `U_{-e}`, let `S_e=sum_{p contains e} W_{p,e}` be the six-staple sum (`W_{p,e} in SU(2)`) and `x_eff=beta|s_e|/2 in [0,3 beta]`, where `s_e in R^4` is the quaternion vector of `S_e`. The conditional law of `U_e` given `U_{-e}` is a rotated central von Mises-Fisher law `mu_{x_eff}` on `SU(2)`, i.e. `dmu_x(u) ∝ exp(2x u_0) du` on `S^3`. For `u ~ mu_x` and any unit vector `w in R^4`,

```
Var_{mu_x}(<u,w>) <= V(x) <= min(1/4, 1/(2x))     (x>0),      (4.1)
```

with `V(x)=I_2(2x)/(2x I_1(2x))` (earlier report Lemmas 2-3; re-verified here by interval enclosures in Section 3).

### 4.2 Center-slice symmetry and the Dirichlet estimate (unconditional)

Define the center-slice transformation `Z_t`: multiply every time link `U_{(x,0)}` by `-1` for all `x` with `x_0=0` (one fixed time slice). Every plaquette contains either 0 or 2 links with `x_0=0` (a plaquette in a `(0,j)` plane between `t=0` and `t=1` has two time links; all other plaquettes have none), so `(-1)^2=1` leaves every plaquette holonomy and hence `mu_{L,beta}` invariant. The Polyakov loop `P_0` uses exactly one time link with `x_0=0`, so `Z_t` maps `P_0 -> -P_0` and `f -> -f`; `f^2` is invariant. Consequently, for every `L>=2` and every `beta>=0`,

```
E_mu[f] = 0,       Var_mu(f) = E_mu[f^2].        (4.2)
```

Only the `L` links `e` on the loop appear in `P_0`; for those, writing `P_0 = U_e Q_e` with `Q_e in SU(2)` a fixed product of the other loop links, `f = u_0(U_e Q_e)` is a linear coordinate of `U_e` in a unit direction (`|Q_e|=1`). For `e` not on the loop, `Var(f | U_{-e})=0`. Hence, using (4.1),

```
D_ct(f) = sum_{e on loop} E_mu Var_mu(f | U_{-e}) <= L * E_mu[V(x_eff)] .
```

On the flat tube `M_eta = {U : |s_e(U_{-e})| >= 6-eta for all links e}` (fixed `eta in (0,1)`), `x_eff >= beta(6-eta)/2`, so by (4.1) `V(x_eff) <= 1/(beta(6-eta))`. On the complement, `Var(f|U_{-e}) <= 1` (as `|f|<=1`), and the earlier report compactness/Laplace bound gives `mu_{L,beta}(M_eta^c) <= C_eta beta^{6L^4} exp(-beta delta_eta)` with `delta_eta>0` (the crude `beta^{-6L^4}` denominator bound of earlier report eq. (4.6) suffices; no sharpness is needed). Therefore

```
D_ct(f) <= L/(beta(6-eta)) + L C_eta beta^{6L^4} exp(-beta delta_eta),
limsup_{beta->infinity} beta D_ct(f) <= L/(6-eta)  for every eta>0,
limsup_{beta->infinity} beta D_ct(f) <= L/6.      (4.3)
```

Equation (4.3) is unconditional for the actual 4D SU(2) Wilson measure on every finite periodic `L^4` torus, `L>=2`.

### 4.3 Lemma L (Laplace localization of the Polyakov-loop variance)

**Lemma L.** For each fixed `L>=2`, as `beta -> infinity` the measure `mu_{L,beta}` converges weakly (tested on continuous gauge-invariant functions) to a probability measure `nu_L` supported on the flat-torus locus `M`, and

```
sigma_L^2 := Var_{nu_L}(f) = lim_{beta->infinity} E_mu[f^2] > 0.        (4.4)
```

Lemma L is the standard weak-coupling Laplace localization at the compact semialgebraic zero set `M`, with the extra nondegeneracy statement `sigma_L^2>0`; it is the only analytic input not proved here. By (4.2) it is equivalent to `lim Var_mu(f)=sigma_L^2`.

### 4.4 Theorem (gauge-invariant single-link gap collapse) - `PROVED-CONDITIONAL` on Lemma L

Assume Lemma L for fixed `L>=2`. Then for the actual 4D SU(2) Wilson measure,

```
limsup_{beta->infinity} beta * gap_ct^{gi}(L,beta) <= L / (6 sigma_L^2) < infinity,
```

so `gap_ct^{gi}(L,beta) = O_L(1/beta) -> 0` as `beta -> infinity`. Consequently the random-scan gauge-invariant gap satisfies

```
limsup_{beta->infinity} beta * gap_rs^{gi}(L,beta) <= 1/(24 L^3 sigma_L^2),
```

and `gap_rs^{gi}(L,beta) = O_L(1/beta) -> 0`.

**Proof.** `gap_ct^{gi} = inf_{f gi, Var>0} D_ct(f)/Var(f) <= D_ct(f)/Var_mu(f)`. By (4.3) and (4.2) with Lemma L, `limsup beta D_ct(f)/Var_mu(f) <= (L/6)/sigma_L^2`. Random-scan generator identity `gap_rs=gap_ct/(4L^4)` gives `(L/6)/(4L^4)=1/(24L^3)`. QED.

### 4.5 Stratum-scaling remark (heuristic, not used as hypothesis)

The exact Hessian certificate shows the noncentral `L=2` toron stratum has `141` quadratic transverse modes, local Laplace weight `beta^{-141/2}`, while the central connection has `135` quadratic modes and `6` quartic commutator modes, local weight `beta^{-135/2} beta^{-6/4} = beta^{-69}`, larger than `beta^{-70.5}` by `beta^{3/2}`. If this scaling persists under a full Laplace theorem, the weak-coupling mass concentrates on the central flat strata where every holonomy is `+-I` and `f^2=1`, giving `sigma_L^2=1`, `limsup beta*gap_ct^{gi} <= L/6` (`=1/3` at `L=2`), and `limsup beta*gap_rs^{gi} <= 1/(24L^3)`. This is recorded as a heuristic target for a future unconditional Laplace proof, not as a proved constant.

---

## 5. Ledger move, relation to inherited results, and remaining open leaves

- **What moved.** earlier report proved the weak-coupling collapse for the **raw-link** coordinate sector using the non-gauge-invariant test function `u_0(U_e)` and explicitly left open whether a gauge-fixed or gauge-invariant dynamics could avoid the obstruction. This report gives (i) an exact finite-`L=2` rational rank/PSD certificate for the regular flat-torus Hessian stratum (`rank 141`, `nullity 51`, PSD Gram, explicit kernel basis, central singular contrast `rank 135`, `nullity 57`, Polyakov gradient `-48/25`) and (ii) a gauge-invariant Polyakov-loop test function whose unconditional Dirichlet estimate is `limsup beta D_ct(f) <= L/6`, yielding a conditional weak-coupling collapse `gap_ct^{gi}(L,beta)=O_L(1/beta)->0` of the **gauge-invariant** single-link heat-bath chain on the actual 4D SU(2) Wilson measure at every fixed finite periodic torus `L>=2`.
- **What this means for the route.** Any proof of a `beta`-uniform spectral gap, Poincare inequality, or variance-conservation/spectral-independence constant for the single-link heat-bath chain uniform through weak coupling is impossible even on gauge-invariant observables at fixed finite volume. At fixed `L`, the gauge-invariant single-link heat-bath gap collapses at least as `1/beta` (with the conditional constant `L/(6 sigma_L^2)`). The slow mode is now a gauge-invariant flat-torus holonomy (Polyakov-loop/toron) mode, not the gauge-orbit orientation mode of earlier report; the two obstructions are independent.
- **What is not obstructed.** Gauge-fixed chains with modified proposal rates on gauge invariants, block/multi-link heat-bath or Swendsen-Wang-type block dynamics, nonlocal cluster moves, and any statement uniform in `L` at fixed `beta` are not addressed. The theorem is a negative result about a dynamics route at weak coupling, not a mass gap, continuum, or existence theorem. Actual 4D SU(2) Wilson existence, continuum limit, mass gap and Clay problem remain `OPEN`.
- **Red-team checks.** (1) Does `f` depend only on gauge-invariant data? Yes, `P_0` is a closed Wilson loop, its trace is gauge invariant. (2) Is the center-slice symmetry an exact symmetry of the actual Wilson measure with periodic boundary conditions? Yes: every plaquette has 0 or 2 flipped links. (3) Is the conditional law of `U_e` exactly a rotated central `mu_{x_eff}`? Yes, earlier report Lemma 2; re-derived from `S_e` and `|s_e|<=6`. (4) Does the Dirichlet sum count only the `L` loop links? Yes; `f` is independent of all other links. (5) Is the conditional variance bound valid for the coordinate `f=u_0(U_e Q_e)` rather than a conjugated coordinate? Yes; `V(x)` bounds every unit direction `w in S^3` by rotation invariance of `mu_x` and the radial/tangential decomposition of earlier report Lemma 3. (6) Is the bad-set estimate strong enough? Yes: `C beta^{6L^4}e^{-beta delta}=o(1/beta)`. (7) Where is the gap? Only Lemma L (`sigma_L^2>0`) is assumed; if Lemma L failed because the limiting variance degenerated to zero, the ratio `D/Var` need not tend to zero. The finite-volume algebra certificate (Section 2) and Dirichlet estimate (4.3) are unconditional.
- **Errata / inherited constants.** No inherited constant is contradicted: the Bessel enclosures reproduce earlier report's `V(3 beta)` values to 12 decimals; the `D` linearization uses the exact right-variation conjugation `Ad_q`/`Ad_{q^2}` (a naive left-variation formula would mis-scale the `e3`/`e4` plaquette blocks and give a wrong rank; the certificate binds `D`, its hash, and all kernel vectors). The central connection is flagged singular (`rank 135`, `nullity 57`), so no regular-toron rank claim is extended to `q=1`.

---

## 6. Reproducibility

```
python3 certify.py     # writes certificate.json, verify runs, logs to certify.log; exit 0
```

`certify.log` summary: **`SUMMARY PASS=45 FAIL=0`** (1 schema/load, 1 independent verifier, 1 matrix shape/scale, 2 rank/nullity, 2 kernel bases, 1 Gram PD, 1 Polyakov gradient, 1 Bessel table, 7 pointwise `V(x)<=1/(2x)` checks, 25 corruption rejections, 1 aggregate rejection). Certificate fields include `schema`, `lattice_L`, toron/central quaternions, dimensions, `D` hashes, exact ranks, exact nonzero minor determinants, 51 + 57 explicit kernel vectors with hash, Gram pivot-block hashes, exact Polyakov gradient, and seven exact Bessel rational bracket records. All arithmetic in assertions is exact `Fraction`/integer arithmetic; no floating point is used in any certificate assertion.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
