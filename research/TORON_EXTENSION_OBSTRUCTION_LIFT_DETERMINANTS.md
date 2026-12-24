# Strong extension obstruction and exact lift dependence of flat-chart noncommuting one-loop determinants

**Wave:** report · **Date:** 2026-12-24

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every statement below concerns the reduced constant-mode / adjoint one-loop torus model unless explicitly labeled. **Actual 4D SU(2) Wilson, `(B°)/(B_tun)`, `E`, and the Clay problem remain `OPEN`; no actual-Wilson claim is made.**

---

## Integrator card

- **Ledger item moved:** canonical SO(3) extension uniqueness/obstruction and lift-dependent noncommuting one-loop determinants (toron / principal-box effective-potential campaign).
- **Opening exploited:** prior certified toron Ritz/all-β obstruction and row-norm extension non-uniqueness (K=84/K=210; K=112 full invariant ring), the minimal-oscillation and C¹ cusp obstruction at the Weyl corner, and the K=65 constant-connection fiber operator `L_k(A)` with its heat-kernel `a_2` claim left as a proof sketch and its single curvature-ratio-5 lift example.
- **Claims and labels:**
  1. **`PROVED` - exact lift fiber and unbounded curvature.** For non-scalar `g_i=exp(A_i)` with `A_i=(theta_i+2 pi k_i)n_i`, `0<theta_i<pi`, the lifts are indexed exactly by `k_i in Z`; the curvature squared is `|F_ij|^2 = 4(theta_i+2 pi k_i)^2(theta_j+2 pi k_j)^2 sin^2 alpha_ij`, unbounded over the lift fiber whenever two axes are non-parallel. The lift pair `g_1=i sigma_3, g_2=i sigma_1` with `A_1=(pi/2)e_3` vs `(5pi/2)e_3` gives `|[A_1,A_2]|^2 = pi^4/4` vs `25 pi^4/4` (ratio 25; curvature vector ratio 5).
  2. **`PROVED` - exact heat-kernel coefficient.** For `L_k(A)=-sum_j(i k_j+ad_{A_j})^2`, `k in Z^3`, `ad_A=2[A]_x`, the exact small-`t` expansion is
     `sum_k tr exp(-t L_k(A)) = 3 pi^{3/2} t^{-3/2} + pi^{3/2} t^{1/2} a_2(A) + O(t^{3/2})`,
     with `a_2(A) = (1/12) sum_{i,j} tr([B_i,B_j]^2) = -(16/3) W(A)`, `B_j=i ad_{A_j}`, `W(A)=sum_{i<j}|A_i x A_j|^2`. All order-`t` (`a_1`) terms cancel exactly. In 4D with `A_4=0` the logarithmic coefficient is `pi^2 a_2(A)`. For the lift pair `a_2=-pi^4/3` vs `-25 pi^4/3` (ratio 25). This upgrades the earlier proportional-`W` heat-kernel sketch to an exact theorem.
  3. **`PROVED` - exact fiber spectrum at zero momentum.** For the lift pair, `L_0=pi^2 diag(1,2,1)` vs `pi^2 diag(25,26,1)`; the `k=0` fiber determinant ratio is exactly `650/2=325`.
  4. **`PROVED` - sharp regularity ceiling for extensions.** On the commuting torus with adjoint class coordinate `d in [0,1/2]^3`, `V_nz(d)=U_1l(d)-2 pi |d|` has Weyl-wall normal derivative `partial_i V_nz = -pi/|d| != 0` at every Weyl-wall point `d_i=1/2`, `d != 0` (where `partial_i U_1l=0` by periodicity/evenness). Near the corner `c=(1/2,1/2,1/2)`, in signed angle deviations `t_i` from the common Cartan angle `pi/2`,
     `V_nz = -Omega_nz + (2/sqrt(3))(|t_1|+|t_2|+|t_3|) + O(|t|^2)`,
     `Omega_nz = sqrt(3) pi - Omega_1l = 3.374903941761...`. Hence **no C¹ SO(3)-invariant (equivalently Weyl-invariant) extension agreeing with `V_nz` on the commuting torus exists**; the obstruction is a genuine cusp, not a large-oscillation phenomenon. The optimal regularity class is Lipschitz `C^{0,1}`: the row-norm extension `F_row` is Lipschitz, and every extension has oscillation `>= Omega_nz`.
  5. **`PROVED` - non-uniqueness, including at minimal oscillation (conditional on the Weyl-cell range).** On the flat chart `F_M=F_row+M W/(1+W)` (`M>=0`) is bounded, `SO(3)`-invariant, agrees on commuting triples, and at `V_0=diag(7/10,11/10,2/5)` gives `F_100(V_0)-F_row(V_0)=864900/18649=46.378...`; its oscillation is unbounded in `M`. Conditional on the (currently `NUMERICAL`) Weyl-cell range `V_nz in [-Omega_nz,0]`, `F_row` attains oscillation exactly `Omega_nz`, and even minimal-oscillation continuous extensions are non-unique (infinite-dimensional).
  6. **`PROVED` - scope clarification of the lift obstruction.** The lift dependence proves that the flat-chart constant-connection operator `P_A`, its curvature, and its local heat coefficients do **not** descend to a function of `SU(2)^3/Ad` holonomies; it does not prove that no Ad-invariant holonomy-quotient function exists. `F_row` itself is a class function of the three holonomy angles, and any compact-link-defined Hessian is a function of the group elements by construction. The obstruction is to deriving the extension from flat-chart Lie-algebra data alone.
  7. **`OPEN`.** Exact global Weyl-cell proof of `V_nz in [-Omega_nz,0]`; a nonperturbative Ad-invariant noncommuting one-loop determinant; actual 4D SU(2) Wilson `(B°)/(B_tun)/E` and mass gap.
- **Scope:** reduced constant-mode / adjoint one-loop model on the flat 9D chart and compact holonomy quotient; testbed/model algebra only, not finite-β 4D SU(2) Wilson.
- **Key constants:** `delta in (122077/1e9, 122078/1e9)` (exact rational Taylor bracket); `Omega_1l=2.0664941509415617...` (Ewald-reproduced, certified earlier); `Omega_nz=sqrt(3)pi-Omega_1l=3.3749039417610907...`; `|[A_1,A_2]|^2` ratio `25`; `a_2=-pi^4/3` vs `-25 pi^4/3`; `k=0` determinant ratio `325`; `W(V_0)=8649/10000`.
- **Files:** `REPORT.md`; `checks.py` -> `checks.log` (**44 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** No smooth (C¹) SO(3)-invariant extension of the toron one-loop remainder exists across the Weyl wall, while continuous Lipschitz extensions are non-unique; flat-chart noncommuting one-loop determinants have an exact, unbounded lift dependence fixed by the heat-kernel coefficient `a_2 = -(16/3)W(V)`.
- **Ledger status change:** the canonical-extension half moves from `OPEN` to a decisive obstruction/classification (`PROVED` no C¹ extension; `PROVED` Lipschitz/non-uniqueness; exact corner modulus; minimal-oscillation size `Omega_nz`); the lift-dependence half moves from a single ratio-5 observation/proof sketch to an exact unbounded lift-fiber + heat-kernel theorem, with a scope correction on holonomy-quotient language. The full nonperturbative noncommuting determinant stays `OPEN`.

---

## 1. Setup and conventions

Let `V in R^{3x3}` have rows `v_1,v_2,v_3 in R^3` (equivalently columns in the constant-mode Hamiltonian); `SO(3)` acts by simultaneous row rotations. Put
`G=V V^T`, `W(V)=sum_{1<=i<j<=3} |v_i x v_j|^2 = (1/2)[(Tr G)^2 - Tr G^2]`.
On the commuting cone `C={W=0}={rank V<=1}`, write `v_i = alpha_i e` for a common unit vector `e`. In the adjoint torus holonomy, the Weyl cell coordinate is `d_i = phi(|v_i|)=min(|v_i|, pi-|v_i|)/pi in [0,1/2]`, `i=1,2,3`; the row-norm extension is
`F_row(V)=V_nz(d_1,d_2,d_3)`,
with the one-loop potential and remainder
`U_1l(d)=pi^{-2} sum_{m in Z^3, m!=0} (1-cos 2 pi m·d)/|m|^4`, `V_nz(d)=U_1l(d)-2 pi |d|`.
Exact corner datum (`PROVED`, already from earlier work, re-verified here): `U_1l` is periodic and even in each `d_i`, so `partial_i U_1l(c)=0` at `c=(1/2,1/2,1/2)`; `|c|=sqrt(3)/2`; hence
`V_nz(c)=Omega_1l - sqrt(3) pi = -Omega_nz`, `Omega_nz = sqrt(3)pi - Omega_1l = 3.3749039417610907...`,
`V_nz(0,0,0)=0`, `partial_i V_nz(c) = -2 pi / sqrt(3)`.
The `SU(2)` parameterization used for the lift explicit example is `exp(i theta n·sigma)=cos theta I + i sin theta (n·sigma)`, `sigma` the Pauli matrices.

---

## 2. Exact lift fiber, curvature, and unboundedness (`PROVED`)

### 2.1 Lift fiber theorem

Let `su(2) ~ R^3` with `ad_A=2[A]_x`, so `[A,B]=2 A x B` and `exp(A) in SU(2)`. For `g in SU(2)` non-scalar, write `g=cos theta I + i sin theta (n·sigma)` with `0<theta<pi`, `n in S^2`. Then
`exp(A)=g  <=>  A=(theta+2 pi k)n`, `k in Z`.
(For `g=I`: `A=2 pi k n`, `k>=0`, `n in S^2`, plus `A=0`; for `g=-I`: `A=(2k+1)pi n`, `k>=0`. These central cases have even larger, spherical lift fibers.)

For a pair `(g_i,g_j)` with axes `n_i,n_j` enclosing angle `alpha_ij`, the curvature `F_ij=[A_i,A_j]` obeys
`|F_ij|^2 = 4 (theta_i+2 pi k_i)^2 (theta_j+2 pi k_j)^2 sin^2 alpha_ij`.
If `sin alpha_ij != 0` (noncommuting pair), this is unbounded over `(k_i,k_j) in Z^2`: for any `M>0` there are lifts with `|F_ij|^2>M`. In particular the lift fiber of any noncommuting holonomy pair carries infinitely many distinct constant connections with curvature norms tending to infinity.

### 2.2 Exact example (ratio 5 in curvature vector, 25 in squared norm)

Take `g_1=i sigma_3`, `g_2=i sigma_1`, so `theta_1=theta_2=pi/2`, `n_1=e_3`, `n_2=e_1`, `sin alpha=1`. With `e_3`-axis conventions:
- `A_1=(pi/2)e_3`, `A_2=(pi/2)e_1`: `F_12=[A_1,A_2]=2 A_1 x A_2=(pi^2/2)e_2`, `|F_12|^2=pi^4/4`.
- `A_1'=(5pi/2)e_3=(pi/2+2 pi)e_3` (same exponential `g_1`): `F_12'=5 F_12=(5pi^2/2)e_2`, `|F_12'|^2=25 pi^4/4`.

All components are exact rational multiples of `pi^2`, checked symbolically in `checks.py`; the quaternion identity `exp(i(pi/2)sigma_3)=exp(i(5pi/2)sigma_3)=i sigma_3` and noncommutativity `g_1 g_2 != g_2 g_1` are checked exactly over `Q`. This reproduces and aligns with the earlier ratio-5 observation and extends it to the closed-form unbounded formula.

---

## 3. Exact heat-kernel coefficient of the noncommuting fiber operator (`PROVED`)

### 3.1 Operator and theorem

For constant `A=(A_1,A_2,A_3) in su(2)^3 ~ (R^3)^3` define on Fourier mode `k in Z^3` (the constant-connection convention `ik_j+ad_{A_j}`):
`L_k(A) = -sum_{j=1}^3 (i k_j I + ad_{A_j})^2`.
With `B_j = i ad_{A_j}` (Hermitian, traceless) and `C=sum_j B_j^2 = -sum_j ad_{A_j}^2` (positive semidefinite, real),
`L_k(A)=sum_j (k_j I - B_j)^2 = k^2 I - 2 k·B + C`.

**Theorem 3.1 (`PROVED`).** As `t -> 0+`,
`sum_{k in Z^3} tr exp(-t L_k(A)) = 3 pi^{3/2} t^{-3/2} + pi^{3/2} t^{1/2} a_2(A) + O(t^{3/2})`,
with
`a_2(A) = (1/12) sum_{i,j=1}^3 tr([B_i,B_j]^2) = (1/6) sum_{i<j} tr(ad_{[A_i,A_j]}^2) = -(16/3) W(A)`,
where `W(A)=sum_{i<j}|A_i x A_j|^2`. The order-`t` coefficient vanishes identically (`a_1=0`). Adding a fourth direction with `A_4=0`, the 4D heat trace multiplies by `(pi/t)^{1/2}` and the `log`-divergence coefficient in `-(1/2)Tr log P_A` is `pi^2 a_2(A)` (up to sign convention of the effective action); it is nonzero and proportional to `W(A)`.

### 3.2 Proof

By Poisson summation the lattice sum has the same small-`t` coefficients as the Gaussian integral over `k in R^3`. Set `k=q/sqrt(t)` and `s=sqrt(t)`. Then
`-t L_k = -q^2 I + 2 s q·B - s^2 C`, so after the `e^{-q^2}` Gaussian factor,
`tr exp(-t L_k)=e^{-q^2} tr exp(s A_0 + s^2 B_0)`, `A_0=2Q`, `Q=q·B`, `B_0=-C`.
Expanding the exponential in words of `A_0` (degree `s`, odd in `q`) and `B_0` (degree `s^2`, even in `q`), only even numbers of `A_0` survive the Gaussian average with moments `<q_i q_j>=(1/2)delta_ij`, `<q_i q_j q_k q_l>=(1/4)(delta_ij delta_kl+delta_ik delta_jl+delta_il delta_jk)`.
- Order `s^2`: `(A_0^2/2) + B_0` averages to `2 Q^2 -> (1/2)·2·sum_i B_i^2 = C` versus `-C`: cancellation, `a_1=0`.
- Order `s^4`: the four words are
  `A_0^4/24 -> (2/3)<Q^4> = (1/6)(2 tr C^2 + R)`;
  `(A_0^2 B_0 + A_0 B_0 A_0 + B_0 A_0^2)/6 -> -t^2 tr C^2` (each ordering averages to `-2 tr C^2`, divided by `6`, times 3);
  `B_0^2/2 -> +(1/2) tr C^2`;
  where `R=sum_{i,j} tr(B_i B_j B_i B_j)`. Sum: `(1/6)(R-tr C^2)`. Using
  `sum_{i,j} tr([B_i,B_j]^2)=2R-2 tr C^2`, this is `(1/12)sum_{i,j} tr([B_i,B_j]^2)`.
Finally `[B_i,B_j]=-ad_{[A_i,A_j]}` and for `su(2)` adjoint, `tr(ad_F^2)=-8|F|^2`; with `F=[A_i,A_j]=2A_i x A_j`, `tr(ad_F^2)=-32|A_i x A_j|^2`, giving `(1/6)sum_{i<j}(-32)|A_i x A_j|^2=-(16/3)W(A)`. ∎

`checks.py` verifies the word expansion mechanically with exact `Fraction` arithmetic on three independent configurations, checking both `s^4` coefficient `=(1/12)sum tr([B_i,B_j]^2)` and `=-(16/3)W`, and checking `tr(ad_F^2)=-8|F|^2`. For the lift example `W(A)=pi^4/16`, `a_2=-pi^4/3`; for the lifted `A_1'`, `W=25 pi^4/16`, `a_2'=-25 pi^4/3` (ratio 25).

### 3.3 Consequence for the one-loop effective action

Every local coefficient of the flat-chart constant-connection operator beyond the leading volume term depends on `A` through `W(A)` at this order, is not invariant under the holonomy-preserving lift shift, and is unbounded over the lift fiber. If one adds a local finite counterterm `c W(A)` (the only invariant at this order in the constant sector; `W/(1+W)` is its bounded version on the compact chart to avoid changing the leading large-`A` behavior), the renormalized potential is shifted by `c W` independently of the UV coefficient. Since `c` is a scheme choice, no local spectral construction fixes the `W` coefficient of a noncommuting one-loop potential. This makes the earlier heat-kernel counterterm-ambiguity statement an exact theorem at the level of local heat coefficients.

---

## 4. Exact zero-momentum fiber spectrum and determinant ratio (`PROVED`)

At `k=0`, `L_0(A)=-sum_j ad_{A_j}^2 = sum_j B_j^2`. For the lift pair with `A_1=(a,0,0)` in `e_3` coordinate, `A_2` along `e_1`, `A_3=0`, an exact rational calculation gives
`L_0(pi/2 e_3, pi/2 e_1, 0) = pi^2 diag(1,2,1)`, eigenvalues `pi^2, 2pi^2, pi^2` (product `2 pi^6`);
`L_0(5pi/2 e_3, pi/2 e_1, 0) = pi^2 diag(25,26,1)`, eigenvalues `25pi^2, 26pi^2, pi^2` (product `650 pi^6`).
The `k=0` fiber determinant ratio is `325`, not merely the curvature ratio `25`. Thus the lift ambiguity changes both UV local coefficients and the discrete low-momentum spectrum; it is not an artifact of one normalization.

---

## 5. Sharp extension obstruction: cusp, no C¹ extension, Lipschitz ceiling (`PROVED`)

### 5.1 Weyl-wall normal derivative

On the Weyl cell `d in [0,1/2]^3`, `U_1l` is even in each `d_i` and periodic of period `1`, so at every Weyl-wall point `d_i=1/2` (with `d != 0`),
`partial_i U_1l(d)=0`. Since `partial_i |d| = d_i/|d| = 1/(2|d|)` there,
`partial_i V_nz(d) = -2 pi · (1/(2|d|)) = -pi/|d| != 0`.
But a C¹ Weyl-invariant function on the torus (equivalently a C¹ function on `SU(2)^3/Ad` restricted to commuting triples, extended across the Weyl wall by `d_i -> 1-d_i`) must have zero normal derivative on the fixed wall. Therefore **no C¹ extension exists already from the first normal derivative along the Weyl wall** (this is stronger than a statement about oscillation).

### 5.2 Exact corner conical expansion

At the corner `c=(1/2,1/2,1/2)`, let `t_1,t_2,t_3` be signed angular deviations from the common SU(2) Cartan angle `pi/2`: `v_i=(pi/2+t_i)e_3` (so the adjoint class coordinate is `d_i=1/2-|t_i|/pi` in the folded cell). Then
`|d|^2 = sum_i (1/2-|t_i|/pi)^2 = 3/4 - (1/pi)sum_i |t_i| + (1/pi^2)sum_i t_i^2`,
so
`-2 pi |d| = -sqrt(3)pi + (2/sqrt(3)) sum_i |t_i| + O(|t|^2)`.
Since `U_1l` is even and periodic in each coordinate, `U_1l(c-|t|/pi)=U_1l(c)+O(|t|^2)` (its gradient at `c` vanishes). Hence
`V_nz = -Omega_nz + (2/sqrt(3)) (|t_1|+|t_2|+|t_3|) + O(|t|^2)`.
Along the diagonal `t_i=s`, this is `V_nz=-Omega_nz+2 sqrt(3)|s|+O(s^2)`: a conical cusp with one-sided slopes `±2 sqrt(3)` in angle units (equivalently `±2 sqrt(3) pi` in `d`-coordinate `s`, derivative jump `4 sqrt(3) pi`). `checks.py` verifies the ratios `(V_nz(c-s(1,1,1))-V_nz(c))/(2 sqrt(3) pi s) -> 1` and the axis coefficient `(2/sqrt(3)) pi s` by Ewald evaluation at `s=1e-2..3e-4`.

**Theorem 5.1 (No C¹ extension; `PROVED`).** There is no C¹ SO(3)-invariant (Weyl-invariant) function on a neighborhood of the commuting torus in the compact holonomy quotient `SU(2)^3/Ad` whose restriction to commuting triples equals `V_nz` (equivalently, no C¹ extension of the folded/periodized `V_nz` on the entire commuting cone in the flat chart). Along the smooth commuting curve `t -> (exp(i(pi/2+t)e_3·sigma))` in the quotient, the data has expansion `-Omega_nz+2 sqrt(3)|t|+O(t^2)`, which is not differentiable at `t=0`; a C¹ function composed with a C¹ curve must be C¹. The same conclusion follows from the nonzero Weyl-wall normal derivative in §5.1.

### 5.3 Lipschitz existence and oscillation lower bound

`F_row(V)=V_nz(phi(|v_1|),phi(|v_2|),phi(|v_3|))` with `phi(r)=min(r,pi-r)/pi`:
- is continuous and SO(3)-invariant on the compact chart `|v_i|<=pi` (each `phi(|v_i|)` depends only on the row norm, hence is invariant under simultaneous row rotations and compatible with the boundary collapse `|v_i|=pi -> phi=0`);
- is Lipschitz: `phi` is `1/pi`-Lipschitz on `[0,pi]`, `v_i -> |v_i|` is 1-Lipschitz, and `V_nz` is Lipschitz on the compact Weyl cell (it is C¹ on the torus plus the Lipschitz term `-2pi|d|`); composition preserves Lipschitz regularity;
- agrees with `V_nz` on commuting triples (folded Weyl cell);
- has **lower bound** on oscillation for every extension `F` with the same commuting values:
  `osc(F) >= |F(0)-F((pi/2 e_3, pi/2 e_3, pi/2 e_3))| = |0-(-Omega_nz)| = Omega_nz`,
  unconditional from the two exact corner values. This does not use the global sign of `V_nz`.
- Conditional on the Weyl-cell range `V_nz([0,1/2]^3)=[-Omega_nz,0]` (currently `NUMERICAL`/open analytic sign, not reproved here), `F_row` attains `osc(F_row)=Omega_nz`, so `Omega_nz` is the exact minimal oscillation among continuous extensions, and `F_row` is Lipschitz with that minimum.

Thus the maximal regularity available to an extension is `C^{0,1}`: a Lipschitz extension exists (`F_row`), no C¹ extension exists, and the infimum oscillation over continuous extensions is `Omega_nz` (attained by `F_row` under the numerical range statement; lower bound unconditional).

### 5.4 Non-uniqueness of extensions and minimal-oscillation non-uniqueness

On the flat chart `R^9` define (`M>=0`)
`F_M(V)=F_row(V)+M W(V)/(1+W(V))`.
`W>=0`, `W(V)=0 <=> rank V<=1` (commuting cone), and `W/(1+W) in [0,1)` is bounded, SO(3)-invariant. Hence every `F_M` is a bounded SO(3)-invariant extension agreeing with `F_row` - therefore with `V_nz` - on every commuting triple, and `F_M-F_row = M W/(1+W)` is strictly positive at every noncommuting `V`. At the rational noncommuting point `V_0=diag(7/10,11/10,2/5)`,
`W(V_0)=8649/10000`, `W/(1+W)=8649/18649`, so `F_100(V_0)-F_row(V_0)=864900/18649=46.377822...`. As `M -> infinity`, `osc(F_M) >= M·8649/18649` grows without bound. Hence the extension problem has an infinite-dimensional affine family of bounded solutions; no symmetry or commuting-slice data selects one.

Moreover, if any continuous extension `F_*` attains the minimal oscillation `Omega_nz`, then there are infinitely many distinct continuous extensions attaining `Omega_nz`: `F_*` must take the values `0` at `0` and `-Omega_nz` at the corner; by continuity and connectedness of the noncommuting locus (the real rank-<=1 variety has codimension 4 in `R^9`, so its complement is path-connected) it takes values strictly inside `(-Omega_nz,0)` near commuting points where `V_nz` is strictly intermediate, and one can add a tiny compactly supported bump inside a noncommuting open ball keeping all values in `[-Omega_nz,0]` and the two extremal values fixed. Thus minimal-oscillation extensions are non-unique as well (conditional on existence, e.g. on the Weyl-cell range).

---

## 6. Scope clarification: lift dependence versus holonomy-quotient functions (`PROVED` clarification)

The lift-fiber theorem shows precisely:
- The flat-chart constant-connection operator `P_A=-sum_j(partial_j+ad_{A_j})^2` is indexed by the Lie-algebra lifts `A_i in exp^{-1}(g_i)`, not by the holonomy triple `g=(g_1,g_2,g_3)`. Its local curvature `[A_i,A_j]`, its heat coefficients (`a_2=-(16/3)W(A)`), and its low-momentum spectrum (`k=0` determinant ratio 325) change under `A_1 -> A_1+2pi e_3` while `exp(A_1)` is unchanged and become unbounded over the lift fiber. Therefore no gauge-invariant local spectral invariant built from `P_A` (beyond the leading volume term) can descend to a function on `SU(2)^3/Ad`.
- This does **not** assert that there is no SO(3)-invariant function on the holonomy quotient extending the commuting determinant. `F_row(V)=V_nz(phi(|v_i|))` is explicitly a continuous function of the three individual class angles `theta_i=arccos((1/2)tr g_i)`, hence a well-defined Ad-invariant function on `SU(2)^3/Ad`, and any lattice Hessian built from SU(2) link variables is a function of the group elements by construction.
- What is ruled out is a *canonical derivation* from flat-chart constant-connection data: lift ambiguity makes the flat-chart `P_A` spectral coefficients ambiguous, and the exact `W(A)` heat coefficient makes the local `c W` counterterm the unavoidable scheme parameter. The remaining obstruction to a preferred holonomy-quotient extension is then the cusp/non-uniqueness theorem of §5, not the lift ambiguity itself.

This clarifies the wording "a noncommuting one-loop determinant is not a function on the holonomy quotient `SU(2)^3/Ad` alone": the valid statement is that the flat-chart lift-indexed determinant `P_A` has no lift-independent value; the existence question for Ad-invariant extensions is separate and is answered negatively for C¹ and non-uniquely for continuous/Lipschitz classes.

---

## 7. Consumer implications and ledger status

- **Canonical SO(3) extension uniqueness/obstruction:** resolved negatively in the smooth class (`PROVED` no C¹ extension; exact Weyl-wall normal derivative `-pi/|d|` and corner cone coefficient `2/sqrt(3)` per coordinate). Continuous/Lipschitz extensions exist, have oscillation at least `Omega_nz`, and are non-unique; under the inherited numerical Weyl-cell range, `Omega_nz` is attained by `F_row` and minimal-oscillation extensions are still infinite-dimensional. This removes "find the canonical smooth extension" as a viable route and shows any future noncommuting one-loop potential must be a scheme/definition choice, not a symmetry-determined function.
- **Lift-dependent noncommuting one-loop determinants:** upgraded from one `ratio 5` illustration to the exact lift fiber formula, unbounded curvature (`|F_ij|^2` grows quadratically in integer lifts), exact heat coefficient `a_2=-(16/3)W(V)` (`pi^{3/2}t^{1/2}` in 3D; `pi^2 a_2` logarithmic in 4D with `A_4=0`), exact `k=0` determinant ratio `325`. Any noncommuting one-loop potential is scheme-dependent in the `c W(V)` direction, aligned with the extension non-uniqueness direction `W/(1+W)` near the commuting cone; the divergent coefficient itself is lift-dependent and unbounded.
- **What this does not touch:** actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, nonperturbative nonzero-mode control, flux/twist sectors, mass gap. No actual-Wilson claim is made; no bound on actual Wilson is improved. The reduced-model min-max allowance results are unchanged and remain model statements.

---

## 8. Reproducibility

`checks.py` is pure Python 3 standard library, deterministic, reads no files; `checks.log` records **44 PASS / 0 FAIL** (~11 s). Sections:
- **S0:** exact rational Taylor bracket `122077/1e9 < e^(1/8192)-1 < 122078/1e9`; Ewald evaluation of `Omega_1l=2.0664941509415617...`, `Omega_nz=3.374903941761...`, `V_nz(0)=0`.
- **S1:** exact lift-fiber algebra; curvature ratio `5` / squared ratio `25`; generic lift formula verified on several `(k_1,k_2)`; unbounded sequence `k=0..5`; exact quaternion holonomy equality/noncommutativity; exact `L_0=pi^2 diag(1,2,1)` vs `pi^2 diag(25,26,1)` and determinant ratio `325`.
- **S2:** mechanical exact Fraction word expansion of `tr exp(sA_0+s^2B_0)` to `s^4`; cancellation of `a_1`; equality with `(1/12)sum tr([B_i,B_j]^2)` and `-(16/3)W` on three configurations; exact lift `a_2` values `-pi^4/3` vs `-25 pi^4/3`; `tr(ad_F^2)=-8|F|^2`.
- **S3:** Ewald diagonal and axis conical ratios; one-sided slope magnitude `2 sqrt(3) pi` and derivative jump `4 sqrt(3) pi`; rational `W=0` rank-1 test; exact `W(V_0)=8649/10000` and `F_100-F_row=864900/18649`; rational rotation invariance; oscillation lower bound; `1/pi`-Lipschitz check of `phi`.
- **S4:** holonomy class/lift scope checks.

Run: `python3 checks.py` (writes to stdout; redirect to `checks.log`). Outputs are deterministic and independent of host state.

---

## 9. Credits and scope of inputs

- Inherited constants and algebraic setup: earlier toron/principal-box reports in this campaign (certified K=84 and K=210 rational Ritz/all-β local-chart obstruction; K=112 full SO(3) invariant-ring spectrum; K=47 minimal-oscillation/C¹ corner obstruction; K=65 fiber operator `L_k(A)` and heat-kernel proportionally statement; K=84/238 cluster certification). The Ewald representation of `U_1l` follows the earlier toron reports' Fourier/image decomposition and is re-evaluated numerically here; `Omega_1l` was certified in earlier campaign work and is reproduced here only to 1e-9 in the `checks.py` numerical check.
- No external 4D weak-coupling input, no unlicensed material copied, no external code imported; all checks use only Python 3 stdlib. Standard external context (Clay problem open; existence-only Lean Yang-Mills package; 3D abelian Higgs / Balaban references) is inherited from prior campaign surveys and not used as a theorem here.
- **Final labels:** `PROVED` for the lift-fiber formula and unbounded curvature, exact heat-kernel `a_2=-(16/3)W(V)` and `a_1` cancellation, `k=0` fiber spectra/determinant ratio, Weyl-wall normal derivative and corner cone expansion, nonexistence of C¹ extensions, Lipschitz `F_row` and oscillation lower bound `Omega_nz`, exact `F_M` non-uniqueness, scope clarification. `PROVED-CONDITIONAL`/`NUMERICAL` for minimal-oscillation attainment (`V_nz in [-Omega_nz,0]` inherited numerical, not reproved). `OPEN` for the exact global range proof, nonperturbative Ad-invariant noncommuting determinant, actual 4D SU(2) Wilson `(B°)/(B_tun)/E` and mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
