# Refutation of the claimed global-sign reduction for the torus biharmonic remainder, with independent audit of chart gluing and compact-quotient transfer

## Integrator card

- **Exact claims / labels.**
  1. `COUNTEREXAMPLE` (decisive): the earlier report Lemma 3 inequality `1-P(x) <= 1-exp(-C sigma(x))` is false; the proved direction is `1-P(x) >= 1-exp(-C sigma(x))`. At `beta=1/2`, `x=(1/2,1/2,1/2)`: `1-P = 0.999997024103... > 0.997521244682... = 1-exp(-3C)` (with `C(1/2)=1.999999577535...`). Consequently the earlier report lower bound `D_alpha(x) >= G(x) := 1-exp(-alpha t) - N(1-exp(-C sigma))` is false: the true inequality is `D_alpha(x) <= G(x)`. Explicit corner values: at `beta=1/2`, `D_alpha = 2.587858125754e-6 < G = 2.478367319161e-3` (ratio `1.044e-3`); at `beta=1/10`, `D_alpha = 4.985831e-32 < G = 9.357623e-14` (ratio `5.33e-19`).
  2. `PROVED` obstruction: the earlier report Theorem 1 reduction is invalid, and no repair of its scalar-majorant form `1-P <= 1-exp(-C' sigma)` can imply `D_alpha >= 0` across the Voronoi cell. At `beta=1/2`, validity at the corner requires `C' >= -log P(corner)/3 = 4.241655025...`, while nonnegativity of `G_{C'}(x)` near `x=0` requires `N C' <= 1/beta`, i.e. `C' <= 1.999999968...`. Small-t positivity proved in earlier report also used the false lower bound and is vacuous for `D_alpha`.
  3. `OPEN` (analytic global sign): `V_nz(d) <= 0` on `F=[-1/2,1/2]^3` is not refuted here (all exact and numerical checks show `D_alpha > 0`), but the analytic status returns to `OPEN`: the checked scalar inequality `G >= 0` is an upper bound on `D_alpha`, not a lower bound. The only rigorous support for the sign remains direct computation (the separate certified-interval lane); the exact Poisson identity and product formulas remain valid.
  4. `PROVED` (independent audit, no gap found): boundary-chart gluing and constants (`64/pi^6`, `8/pi^12`, radial drift `-4/pi`), and the earlier report cutoff-transfer lemma plus compact-quotient `(B^o)` failure theorem for `beta >= 441/5000 = 0.0882` (`a=21/20`) and `beta >= 353/4000 = 0.08825` (`a=1`), conditional only on the separately certified K=238 flat-chart Ritz bracket. Minor index/measure clarifications are recorded in Section 4; they do not change the conclusion.
- **Scope.** Reduced constant-mode local-chart / continuum one-loop torus model and compact adjoint holonomy quotient. No actual 4D SU(2) Wilson `(B^o)`, `(B_tun)`, `E`, flux-gap or mass-gap claim is made; those remain `OPEN`.
- **Constants.** `beta=1/2`: `C=1.999999577535...`, `N=1.000000016052...`, `P(corner)=2.975896927988e-6`, `D_alpha(corner)=2.587858125754e-6`, `G(corner)=2.478367319161e-3`, `L=4.241655025...`, `U=1.999999968...`; `beta=1/10`: `D_alpha(corner)=4.985831e-32`, `G(corner)=9.357623e-14`; high-precision `D_alpha(corner, alpha=50)=3.622877e-16` vs the float value `6.66e-16` quoted in earlier report S2; chart constants `64/pi^6=0.066570334...`, `8/pi^12=8.655487e-6`, radial drift at `pi/2` `=-4/pi=-1.273239544...`.
- **Files.** `CLAIM.md`, `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, 110-digit Decimal) -> `checks.log` (**25 PASS / 0 FAIL**); exploratory `explore*.py` and `audit_w40046.py` are not load-bearing.
- **One-line public summary.** The claimed analytic reduction of the global torus-remainder sign to a scalar inequality uses a reversed theta-product bound; an exact counterexample refutes the key inequality and a sharp obstruction shows no exponential majorant of that form can repair it, while chart gluing and compact-quotient cutoff transfer survive an independent audit.
- **Opening exploited.** earlier report Theorem 1 / Lemma 3 (global `V_nz<=0` reduced to `(S)`), earlier report Lemma T, and the earlier report K=238 certified Ritz thresholds behind earlier report Lemma 6 / Theorem 3.
- **Ledger item moved.** C03-L2: global-sign analytic reduction moves from `PROOF SKETCH WITH GAPS` to `REFUTED REDUCTION / OPEN (analytic sign)` by an exact counterexample and structural obstruction; chart gluing and compact-quotient transfer independently re-audited as `PROVED`. Actual-Wilson scope unchanged.

---

## 1. Setting and exact surviving identities

Let `beta>0`, `alpha := pi^2/beta`, `x in F=[-1/2,1/2]^3`, `t:=|x|^2`, `sigma(x):=sum_{j=1}^3 sin^2(pi x_j)`, and
\[
\theta(t):=\sum_{m\in\mathbb Z}e^{-t m^2},\qquad D(t):=\sum_{m\in\mathbb Z}m^2e^{-t m^2},\qquad
\theta_3(\beta,y):=\sum_{m\in\mathbb Z}e^{-\beta m^2}e^{2\pi i m y},
\]
\[
N:=N(\alpha):=\theta(\alpha)^3=\Bigl(\frac{\beta}{\pi}\Bigr)^{3/2}\theta(\beta)^3,\qquad
P(x):=\prod_{j=1}^3\frac{\theta_3(\beta,x_j)}{\theta(\beta)},\qquad C:=C(\beta):=\frac{2D(\beta)}{\theta(\beta)}.
\]
The Poisson/heat-kernel computation of earlier report/earlier report is correct and is re-derived here: with
\[
D_\alpha(x):=\sum_{n\in\mathbb Z^3\setminus\{0\}}\bigl(e^{-\alpha|n+x|^2}-e^{-\alpha|n|^2}\bigr),
\]
one has the exact identity
\[
D_\alpha(x)=1-e^{-\alpha t}-N\bigl(1-P(x)\bigr). \tag{1.1}
\]
Indeed `sum_{n in Z^3} e^{-alpha|n+x|^2}=N P(x)` by Poisson in each coordinate, and subtracting the `n=0` terms at `x` and at `0` gives (1.1). Also `V_nz(d) = -sqrt(pi) int_0^infty a^{-3/2} D_a(d) da` (earlier report (2)), so `D_alpha(d)>=0` for every `alpha>0` is a sufficient (and equivalent, by the identity) criterion for `V_nz<=0`.

The Jacobi triple product gives the exact factorization
\[
P(x)=\prod_{j=1}^3\prod_{k\ge1}\bigl(1-c_k\sin^2(\pi x_j)\bigr),\qquad
c_k=\operatorname{sech}^2\Bigl(\frac{(2k-1)\beta}{2}\Bigr)\in(0,1), \tag{1.2}
\]
and differentiating `theta_3(beta,y)` twice at `y=0` gives `C(beta)=2D(beta)/theta(beta)=sum_k c_k`. These identities are used below and are verified in `checks.py` (A1-A3).

## 2. Counterexample to earlier report Lemma 3 and Theorem 1

earlier report Lemma 3 asserts `1-P(x) <= 1-e^{-C sigma(x)}` with proof `-log P >= C sigma`. Since `-log P >= C sigma` means `P <= e^{-C sigma}`, it implies the opposite inequality:
\[
P(x)\le e^{-C\sigma(x)}\quad\Longrightarrow\quad 1-P(x)\ \ge\ 1-e^{-C\sigma(x)}. \tag{2.1}
\]
Thus (1.1) gives
\[
D_\alpha(x)=1-e^{-\alpha t}-N(1-P(x))\ \le\ 1-e^{-\alpha t}-N(1-e^{-C\sigma(x)})=:G(x), \tag{2.2}
\]
not `D_alpha >= G` as in earlier report (3.0). The earlier report proof of the small-`t` region and its Theorem 1 both use the reversed inequality and are invalid.

**Explicit counterexample.** Take `beta=1/2` (`alpha=2 pi^2=19.7392088...`), `x=(1/2,1/2,1/2)` (`t=3/4`, `sigma=3`). With 110-digit Decimal arithmetic (`checks.py`, B1-B3):
\[
C(1/2)=1.999999577535...,\quad N=1.000000016052...,\quad P(x)=2.975896927988\times10^{-6},
\]
\[
1-P(x)=0.999997024103...,\quad 1-e^{-3C}=0.997521244682...,\quad
\bigl(1-P\bigr)-\bigl(1-e^{-3C}\bigr)=2.475779\times10^{-3}>0.
\]
So Lemma 3 is false at an explicit point. Moreover
\[
D_\alpha(x)=2.587858125754\times10^{-6}\ <\ 2.478367319161\times10^{-3}=G(x),
\]
with ratio `1.044e-3`; at `beta=1/10` the ratio is `5.33e-19` (`D=4.985831e-32`, `G=9.357623e-14`). Table 1 lists the exact corner values for several `beta` (all computed with `checks.py`).

| `beta` | `C(beta)` | `P(corner)` | `D_alpha(corner)` | `G(corner)` | `D/G` |
|---:|---:|---:|---:|---:|---:|
| 0.1 | 10.000000 | `5.698e-32` | `4.985831e-32` | `9.357623e-14` | `5.328e-19` |
| 0.3 | 3.333333 | `1.539e-10` | `1.346516e-10` | `4.539991e-05` | `2.966e-06` |
| 0.5 | 1.9999996 | `2.975897e-06` | `2.587858e-06` | `2.478367e-03` | `1.044e-03` |
| 1 | 0.9979583 | `4.877746e-03` | `3.958981e-03` | `4.918823e-02` | `8.049e-02` |
| 2 | 0.4300254 | `1.893139e-01` | `1.291298e-01` | `2.188276e-01` | `5.901e-01` |

At the corner there is also an exact independent formula. Since `theta_4(beta)=theta_3(beta,1/2)=sqrt(pi/beta) theta_2(alpha)` with `theta_2(alpha)=2 sum_{m>=0} e^{-alpha(m+1/2)^2}`, we have `N P(corner)=theta_2(alpha)^3`, and (1.1) reads
\[
D_\alpha(corner)=\theta_2(\alpha)^3-e^{-3\alpha/4}-(N-1). \tag{2.3}
\]
`checks.py` B1 verifies (2.3) to 110-digit precision at all five `beta` values. In particular the corner positivity is governed by the positive theta2 series, not by `G`.

**Audit of the earlier report numerical check.** The earlier report S2 test `D_alpha>0` at `alpha=50` printed a minimum `6.66e-16`, which is at double-precision noise (`1 - e^{-alpha t}` and `1` cancel to 32 digits at the corner). The true 110-digit value is `D_alpha(corner, alpha=50)=3.622877e-16` (`checks.py` D5). Float arithmetic at `alpha=50` is therefore not a certificate; this is a methodological warning, not a sign failure.

## 3. Structural obstruction to repairing the scalar-majorant route

One might hope to replace `C` by a larger constant `C'` in Lemma 3 and keep the proof. The obstruction is quantitative and sharp. Suppose one uses
\[
1-P(x)\le 1-e^{-C'\sigma(x)}\qquad(x\in F) \tag{3.1}
\]
to infer `D_alpha >= G_{C'}:=1-e^{-\alpha t}-N(1-e^{-C'\sigma})`. Then:
- Near `x=0`, where `sigma=pi^2 t+O(t^2)` and `P=1-C sigma+O(sigma^2)`, `G_{C'}` has linear-in-`t` coefficient `pi^2/beta - N C' pi^2`; nonnegativity for small `t>0` requires `N C' <= 1/beta` (and validity of (3.1) near 0 requires `C'>=C`).
- At the corner `sigma=3`, validity of (3.1) requires `1-e^{-3C'} >= 1-P(corner)`, i.e. `C' >= L := -(1/3)\log P(corner)`.

At `beta=1/2` these two requirements conflict:
\[
L=4.241655025...\quad >\quad U:=\frac{1}{N\beta}=1.999999968... \qquad(L-U=2.241655...). \tag{3.2}
\]
(Here `C=1.999999577535...` itself lies below `U`, so even `C'=C` barely keeps the small-`t` coefficient nonnegative; no `C'` satisfying the corner bound can do so.) Thus **no** scalar exponential majorant of the form (3.1) can prove `D_alpha>=0` on all of `F` at `beta=1/2`, and no sharpening of the constants in the earlier report Lemma 3 reduction can repair Theorem 1. Any genuine analytic proof must treat the corner/theta4 (equivalently theta2) region non-exponentially or prove the lattice-Gaussian inequality by a different method. This is a sharp obstruction to the method, not a counterexample to `D_alpha>=0` itself: all exact values above give `D_alpha>0`, and `V_nz<=0` remains the numerically expected conclusion. The analytic global sign is `OPEN` at the end of this report; direct certification is pursued separately.

**Other surviving analytic pieces.** The exact identity (1.1), the product formula (1.2), `A(beta):=N C beta<1` (checked at sample values in `checks.py` D1; covered by earlier report Lemma 4, which is independent of the reversed inequality), and the scalar lemma `h(u)>=0` on `[0,1]` for `G` remain valid statements about `G`; they do not give a lower bound for `D_alpha`.

## 4. Independent audit of boundary chart gluing and compact-quotient transfer

### 4.1 Boundary chart gluing (`PROVED`, no gap found)

The exponential chart `v -> exp(i v.sigma)=cos|v| I + i sin|v| (v/|v|).sigma` on `|v|<pi` is a diffeomorphism onto `SU(2)\{-I}`; at `|v|=pi` the sphere collapses to `-I`, and `phi(r):=dist(r,pi Z)/pi` satisfies `phi(pi)=phi(0)=0`, `phi(pi-r)=phi(r)`, with a Lipschitz corner at `r=pi/2`. The Haar density relative to flat `dv` is `(sin r/r)^2`, decreasing on `[0,pi/2]` with minimum `2/pi`; hence the chart-normalized triple lower bound is `(2/pi)^6=64/pi^6=0.066570334...` and the literal unnormalized triple density lower bound is `(2pi^2)^{-3}(2/pi)^6=8/pi^{12}=8.655486...e-6`. For the Laplace-Beltrami radial operator, `(Delta_LB-Delta_flat)f=2(cot r-1/r)f'`; at `r=pi/2` this equals `-4/pi=-1.273239544...` and diverges as `-2/(pi-r)`. These are exact algebraic/calculus facts, checked in `checks.py` D2-D3. `F_row(v)=V_nz(phi(|v_1|),phi(|v_2|),phi(|v_3|))` is continuous, even in rows, permutation symmetric and `Ad(SU(2))`-invariant, and is single-valued across the boundary collapse; it is Lipschitz but not `C^1` at the fold. The earlier singular-drift obstruction to bounded-perturbation transfer remains valid.

### 4.2 Compact-quotient cutoff transfer (`PROVED` audited, inherited certified Ritz input)

Let `M_R=SU(2)_R^3/Ad(SU(2))` and `H_{beta,R}=-(1/(4beta))Delta_{g_R}+beta U_R`, with `U_R(V)=(R^4/2)sum_{i<j}(1-cos(2|v_i x v_j|/R^2))>=0`. On the support `|v_j|<2R0<pi R/2` one has `U_R=W+O(R0^8/R^4)` and metric/measure agreement with the flat chart up to `O(R0^2/R^2)`; thus for fixed `R0` the Gram and energy matrices of `psi_i=chi_{R0}F_i` converge to their flat-chart counterparts as `R->infty`, and the generalized Ritz eigenvalues converge. The Gaussian decay of `F_i=P_i(G)e^{-a Tr G}` gives cutoff loss `O(e^{-c R0^2})`. Courant-Fischer gives `E_j<=lambda_j^{(R)}`, `E_0>=0`, hence `theta(H_{beta,R})>=B_{K,R}(beta)`; choosing `R0` and `R` large gives `B_{K,R}(beta)>=e^{-eta}B_K(beta)` for any `eta>0`, so the strict certified inequality `B_238(beta)>delta` at `beta=441/5000` (`a=21/20`, ratio `1.000637414`) and at `beta=353/4000` (`a=1`, ratio `1.001623745`) yields finite `R_c(beta)` with `theta(H_{beta,R})>delta` for all `R>=R_c(beta)`. The monotone scaling `H_cl(beta)=beta^{-1/3}H_cl(1)` extends the halfline. No gap or incorrect constant was found in this transfer argument. Two clarifications: (i) the K=238 Ritz brackets are an external certified input (earlier report); the transfer audit does not re-run them; (ii) the index range `j=1..237` excluding the lowest Ritz level is harmless because `theta>=1+sum_{j>=1}e^{-E_j}` and `E_0>=0` gives `theta>=B_{K,R}` directly. The small-beta cutoff obstruction (`beta<=1763/20000=0.08815` cannot be reached by this trial family) is likewise consistent with the same proof.

## 5. Consumer bridge and limits

- **Moved:** C03-L2 analytic global-sign route: `PROOF SKETCH WITH GAPS` -> `REFUTED REDUCTION / OPEN` (exact counterexample to Lemma 3 and `D>=G`; structural obstruction to any exponential majorant). Consumers must not cite earlier report Theorem 1, its `D>=G`, or its small-`t` proof as evidence for `V_nz<=0`.
- **Confirmed:** chart gluing (`PROVED`); compact-quotient cutoff transfer (`PROVED` audited for `beta>=0.0882`, conditional on the earlier report K=238 certificate). Both remain reduced-model statements.
- **Open:** analytic proof of `D_alpha(x)>=0` on `F` (equivalently Lemma T); exact oscillation lower bound `V_nz>=-Omega_nz`; pointwise gradient bound; true small-beta compact threshold; actual 4D SU(2) Wilson `(B^o)/(B_tun)/E`, flux gaps and mass gap.

## 6. Reproducibility

```sh
python3 the working archive/earlier report/checks.py > the working archive/earlier report/checks.log
# SUMMARY: PASS=25 FAIL=0 (pure Python 3 stdlib, deterministic, 110-digit Decimal)
```

Sections of `checks.py`: **A** exact theta identities (`theta4`, `theta2`, Poisson); **B** five corner values of `D_alpha` vs `G`, explicit Lemma 3 violation, exact corner identity (2.3); **C** obstruction `L>U` at `beta=1/2`; **D** `A(beta)<1` samples, chart constants, radial drift, transfer threshold arithmetic, high-precision `alpha=50` corner value.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
