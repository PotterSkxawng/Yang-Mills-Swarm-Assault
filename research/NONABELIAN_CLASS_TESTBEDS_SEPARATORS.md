# Exact nonabelian class-function testbeds for layered separators: complete binary polyhedral catalogue, latent-posterior constants, and the avoiding-property boundary

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (constrained pure-link layered class; exact finite-group and SU(2) class computations): for the real class functions `S3` standard, `D8`/`Q8` 2D, `A4` 3D, `2T`/`2O`/`2I` fundamental trace, and the continuous `SU(2)` fundamental trace, the latent-posterior factor `rho_K(g,m)=E[delta_K^2]` satisfies `rho_K > 1/4` at legal geometry (`K=240` all-lines; `K=176` non-path). Exact rational or exact `Q(sqrt2)`/`Q(sqrt5)` values are computed at small `K`, and certified high-precision Decimal values at `K=240,176` for `S3,D8,Q8,A4`.
  2. `PROVED` (same class): the per-cube projection ceiling of the normalized chain mode is `m^2 Lambda(g)^2 rho_K(g,m)`, with `Lambda(g)=max_rho |c_rho|/d_rho`. At the legal parameters used here (`m Gmax = 1/2`, `Lambda = 1/d`, `d = Gmax`) this ceiling is strictly larger than `m^4` for all legal `K >= 6` (`A4`: `K >= 12`; `SU(2)`: certified for `K=176,240`). Hence the refuted inherited `m^4` per-cube bound fails for genuinely nonabelian class functions, not only sign characters.
  3. `PROVED` (exact comparison): at the minimal legal `n'=4`, the valid cube ceiling lower bound strictly exceeds the refuted `m^2 beta_{n'}^2 = m^2/d^5` for every listed group, confirming the replacement of `beta_{n'}` by `Lambda(g)` at legal geometry.
  4. `PROVED` (exact algebraic construction): the complete binary polyhedral ADE catalogue `2T` (24), `2O` (48), `2I` (120) is constructed exactly in `Q(sqrt2)` / `Q(sqrt5)`; class-function identities, mean zero, variance `1`, `Gmax=2`, and the exact convolution identity `C_g^2 = (1/2) C_g`, `trace C_g = 1/2` are certified, giving `Lambda=1/2`. Exact `rho_6 > 1/4` is certified for all three, with values rational despite the quadratic-field construction.
  5. `PROVED` (exact finite/SU(2) arithmetic): `SU(2)` semicircle moments `E[t^{2k}]=Catalan(k)`; exact means and variances for `Tr_fund`, adjoint `t^2-1`, and spin-3/2 `t^3-2t`; a rigorous Chebyshev bound gives `rho_240(Tr_fund, m=1/4) >= 285749619000127/421875000000000 > 0.677` and `rho_176 >= 4374650007/7812500000 > 0.559`.
  6. `PROVED` constants / `COUNTEREXAMPLE` (bounded-density reweightings, exact audit): prior avoiding-property constants `45/512` (`Z2` sign) and `45/8192` (`SU(2) Tr_fund`), weak-coupling `eta` bounds, variance budget `11/16 > 5/8`, and minimal-geometry plaquette counts (`6 M^4 = 393216`; skeleton plane-(1,4) `16384`; non-path plane-(1,4) `49152`) are verified exactly.
  7. `TOY` / `NUMERICAL` finite-box witness: in a two-column `Z2` latent model, a skeleton reweight leaves the hidden-mode variance exactly `5/8`, while coupling the two non-path columns at `kappa=1/2` changes it to `5/6`; this is a mechanism testbed only.
  8. `OPEN`: actual finite-beta 4D `SU(2)` Wilson `(H2)`, `(H2)_diag`, `(H1)`, `BP_loc`, `E`, `FVC`, block-spin split, mass gap, and Clay. No actual-Wilson estimate is proved or refuted.
- **Scope.** Constrained pure-link layered measures (independent time slices, latent line holonomies, no temporal plaquettes), exact finite-group/quadratic-field arithmetic, SU(2) class kinematics, and tiny finite-box toys. None is a finite-beta 4D `SU(2)` Wilson Gibbs-measure theorem.
- **Constants.** `K_all=240`, `K_nonpath=176` at minimal geometry `(b,n0,L0)=(2,2,8)`, `M=16`, `n'=4`, `|S|=192`, `eps=1/256`; `rho_6(S3)=0.2983096488725...`; `rho_6(D8)=rho_6(Q8)=31303586821/104694661120=0.2989988838601...`; `rho_12(A4)=0.2687903639267...`; `rho_6(2T)=0.2947937999560...`; `rho_6(2O)=0.2947474596903...`; `rho_6(2I)=0.2947461025004...`; `rho_240(S3)=0.9999071291467...`, `rho_176(S3)=0.9990911474504...`; `rho_240(D8/Q8)=0.9999180952678...`, `rho_176=0.9991710772229...`; `rho_240(A4)=0.9883008853217...`, `rho_176(A4)=0.9660171133630...`; `SU(2)` lower bounds `0.677332...` (`K=240`) and `0.559955...` (`K=176`); `45/512`, `45/8192`; toy `5/8 -> 5/6`.
- **Files.** `REPORT.md` (this file), `checks.py` (pure Python 3 standard library, deterministic, no file or network I/O), `checks.log` (99 PASS / 0 FAIL, exit 0).
- **One-line public summary.** Exact finite-group and SU(2)-class testbeds complete the binary polyhedral ADE catalogue, compute latent-posterior and cube-ceiling constants for genuinely nonabelian layered separators at legal geometries, and audit the exact boundary of the avoiding-property claims and toy-to-Wilson overclaims.
- **Opening exploited.** Prior exact phase-selection computations evaluated `rho_K(g,m)` only for sign characters and gave the uniform bound `rho_K <= 1`; the nonabelian binary polyhedral groups `2O,2I` were untested; and the qualitative "isotropic temporal coupling avoids separators" statement had been replaced by explicit bounded-density counterexamples.
- **Ledger item moved.** C08-L3 (nonabelian layered separators: extend to real class functions and SU(2) classes, state what actual-Wilson property avoids them, flag toy-to-Wilson overclaims), with secondary impact on C08-L2 (`BP_loc` margin constants) and C08-L7 (separator capacity constants). Actual-Wilson targets remain `OPEN`.

---

## 1. Setting and inherited objects

Let `G` be a compact group with Haar probability and let `g: G -> R` be a real central (class) function with mean zero, variance `v = E g^2 > 0`, and `Gmax = ||g||_inf < infinity`. In the full-support latent-tau layered measure on the 4-torus of side `M=b L0` with fine cube side `n'=b n0`:

- Fix `b=2^k >= 2`, `n0 >= 2`, even `L0 >= 2 n0 + 4`, `M=b L0`, `n'=b n0`.
- Per time slice `t`, draw `tau_t in {+1,-1}` uniformly; conditional on `tau_t`, draw `sigma_{y,t} in G` on each direction-1 line independently with density `(1 + tau_t m g(h)) dHaar(h)`, admissible when `0 < m Gmax < 1`; conditional on `sigma_{y,t}`, draw the line links i.i.d. Haar subject to their ordered product being `sigma_{y,t}`. Other links and all temporal links are i.i.d. Haar; there are no temporal plaquettes.
- In the all-lines version, a cube slice meets `n'^2` lines and has `K = M^2 - n'^2` non-hit latent lines. In the non-path version, latent lines live only on the `|S| = M^2 - L0^2` non-path columns and `K = |S| - n'^2`. The minimal legal geometry `(b,n0,L0)=(2,2,8)` gives `M=16`, `n'=4`, `|S|=192`, `K_all=240`, `K_nonpath=176`, and `eps=(n'/M)^4=(n0/L0)^4=1/256`.

For a fixed cube slice and non-hit line values `h_i=g(sigma_i)`, define `Z_+ = prod_i (1+m h_i)`, `Z_- = prod_i (1-m h_i)`, and `delta_K = (Z_+ - Z_-)/(Z_+ + Z_-)`. By the posterior-parity identity, `delta_K = E[tau_t | exterior non-hit line holonomies]`, and

`rho_K(g,m) = E[delta_K^2]`,

where the expectation averages `tau_t=+-1` and, conditional on `tau_t`, takes the `K` non-hit values i.i.d. with density `(1+tau_t m g) dHaar`. The valid cube-projection bound is `||P_x restricted to W_x||^2 <= m^2 Lambda(g)^2 rho_K(g,m)`, with `Lambda(g)=max_rho |c_rho|/d_rho`, and the valid `BP_loc` rate is `varpi_K = 1 - m^2 Lambda(g)^2 rho_K >= 1 - m^2 Lambda(g)^2`.

Two elementary facts drive the computations below.

**Monotonicity (`PROVED`, martingale identity).** `delta_K = E[tau | exterior data Y_1,...,Y_K]` is a bounded martingale in `K`, so `E[delta_K^2] = E[delta_{K-1}^2] + E[Var(delta_K | Y_1,...,Y_{K-1})]`. Hence `rho_K` is nondecreasing in `K`, with `rho_1 = m^2 v` after averaging over `tau` (and `<= 1`). Therefore an exact value `rho_{K0} > 1/4` certifies `rho_K > 1/4` for every legal `K >= K0`.

**Exact finite-group form.** For a finite group `G` of order `N` with class values `x_j` of multiplicities `c_j` (`sum c_j = N`), write `m=p/q` with integer class values `x_j`. Conditional on `tau`, a line value `x_j` has probability `c_j (q + tau p x_j)/(N q)`. For a count vector `(n_j)` with `sum n_j=K`,

`P_tau(n) = (K! / prod n_j!) prod_j [c_j (q+tau p x_j)/(Nq)]^{n_j}`,
`delta^2(n) = (U-V)^2/(U+V)^2`, `U = prod_j (q+p x_j)^{n_j}`, `V = prod_j (q-p x_j)^{n_j}`,

and `rho_K = (1/2)(E_+[delta^2] + E_-[delta^2])`. For symmetric distributions (counts `c(x)=c(-x)`), reflection symmetry gives `E_+ = E_-`, and `rho_K` depends only on the count differences of the paired values.

---

## 2. Finite groups and exact convolution norms

All groups are constructed explicitly in `checks.py`; conjugacy classes are computed over all elements, and the class-function property is verified exactly on every class.

| Group | real class function `g` | distribution (value: count) | `Gmax` | `v` | `Lambda` | legal `m` |
|---|---|---|---:|---:|---:|---:|
| `S3` | standard 2D character | `2:1, 0:3, -1:2` | 2 | 1 | 1/2 | 1/4 |
| `D8` | faithful 2D character | `2:1, 0:6, -2:1` | 2 | 1 | 1/2 | 1/4 |
| `Q8` | 2D character | `2:1, 0:6, -2:1` | 2 | 1 | 1/2 | 1/4 |
| `A4` | 3D character | `3:1, -1:3, 0:8` | 3 | 1 | 1/3 | 1/6 |
| `2T` | fundamental trace `2 Re(q)` | `2:1, 1:8, 0:6, -1:8, -2:1` | 2 | 1 | 1/2 | 1/4 |
| `2O` | fundamental trace | `+-2:1, +-1:8, +-sqrt2:6, 0:18` | 2 | 1 | 1/2 | 1/4 |
| `2I` | fundamental trace | `+-2:1, +-1:20, +-phi:12, +-phi^-1:12, 0:30` | 2 | 1 | 1/2 | 1/4 |

Here `phi=(1+sqrt5)/2`. Every listed `m` satisfies `m Gmax = 1/2 < 1`. The exact convolution check is on the class-function space: `(C_g f)(x) = (1/N) sum_h g(h) f(h^{-1} x)`; `C_g^2 = (1/d) C_g` and `trace C_g = 1/d` for irreducible characters of dimension `d` (the class-function restriction has one eigenvalue `1/d`; on full `L^2(G)` the same operator has that eigenvalue with multiplicity `d^2`, norm still `1/d`). This certifies `Lambda=1/d` in every row.

---

## 3. Exact latent-posterior constants for nonabelian class functions

### 3.1 Exact small-K values and the threshold `rho_K > 1/4`

The exact rational/quadratic-field computations give:

| Group | `m` | exact threshold `K0` | exact `rho_{K0}` (or certified lower bound) | decimal |
|---|---:|---:|---|---:|
| `S3` std | 1/4 | 6 | `684593413125474768303258449751668821263 / 2294908715534098443394435464094593658880` | 0.2983096488725 |
| `D8`, `Q8` 2D | 1/4 | 6 | `31303586821 / 104694661120` | 0.2989988838602 |
| `A4` 3D | 1/6 | 12 | exact fraction in `checks.log` (313-digit numerator) | 0.2687903639267 |
| `2T` fund | 1/4 | 6 | exact fraction in `checks.log` (53-digit numerator) | 0.2947937999561 |
| `2O` fund | 1/4 | 6 | exact rational in `Q(sqrt2)` (`sqrt2` coefficient 0) in `checks.log` | 0.2947474596903 |
| `2I` fund | 1/4 | 6 | exact rational in `Q(sqrt5)` (`sqrt5` coefficient 0) in `checks.log` | 0.2947461025005 |
| `SU(2)` Tr fund | 1/4 | 240 (or 176) | lower bound `285749619000127/421875000000000` at `K=240` | 0.677331... |

For `S3`, `D8/Q8`, `2T`, `2O`, `2I`, exact `rho_1=m^2=1/16` is also verified; for `A4`, exact `rho_1=1/36`. The exact small-`K` tables are printed in `checks.log` for `K=1..6` (`A4` also through `K=12`; `2O/2I` exact `K=2,4,6`). The sign-character table of the prior phase-selection computation is reproduced exactly (`K=1:1/4`, `K=2:2/5`, `K=3:29/56`, `K=4:124/205`, `K=6:10942/14965`, `K=8:7990648/9820033`), validating the count formula.

Because `rho_K` is nondecreasing in `K`, every row has `rho_K > 1/4` for all legal `K >= K0` (all legal geometries have `K_all >= 240` and `K_nonpath >= 176`). Note that this is a genuinely nonabelian extension: for `S3`, `A4`, `2T`, `2O`, `2I` the class function takes at least three distinct values and is not a sign character; the computations use exact group conjugacy classes and exact convolution norms.

### 3.2 Certified Decimal values at legal `K=240` and `K=176`

For the three-value rational groups, direct high-precision summation of the scaled integer count formula (70 significant digits, deterministic; cross-checked against exact `rho_6`/`rho_12` by monotonicity) gives:

| Group | `rho_240` (all-lines) | `rho_176` (non-path) |
|---|---:|---:|
| `S3` std (`m=1/4`) | 0.999907129146722233555356481391... | 0.999091147450498009827720136556... |
| `D8`/`Q8` 2D (`m=1/4`) | 0.999918095267867427220005792413... | 0.999171077222919172105475876045... |
| `A4` 3D (`m=1/6`) | 0.988300885321739966609550056802... | 0.966017113363085957618672604587... |

All are in `(1/4, 1]`, and all satisfy the exact monotonicity lower bounds from `rho_6`/`rho_12`. In the nonabelian rows the exact uniform `BP_loc` rate improvements are therefore `varpi_K = 1 - m^2 Lambda^2 rho_K` (for example `S3` at `K=240`, `m=1/4`: `1 - rho_240/64`), while the universal lower bound `1 - m^2 Lambda^2` remains valid and is the clean uniform guarantee.

### 3.3 SU(2) fundamental trace: rigorous Chebyshev lower bound

Let `t = Tr_fund(U) = 2 cos theta` under SU(2) Haar; the class measure is the semicircle density `(1/(2 pi)) sqrt(4-t^2) dt` on `[-2,2]`, with exact moments `E[t^{2k}] = Catalan(k)` (`1,1,2,5,14,42,132` for `k=0..6`) and odd moments zero. Then `E[t]=0`, `v=1`, `Gmax=2`, and `g=Tr_fund` is the spin-1/2 character with `c=1`, `d=2`, `Lambda=1/2`; `m=1/4` is legal.

Set `u=mt`, `Y(t)=log((1+u)/(1-u)) = 2 sum_{r>=0} u^{2r+1}/(2r+1)`, and `S=sum_{i=1}^K Y(t_i)`. Under `tau=+1`, the `t_i` are i.i.d. with density `(1+u)` times the semicircle density. Exact odd/even moment parity gives `E_+[u^2]=m^2` and `mu = E_+[Y] = 2 sum_{r>=0} m^{2r+2} Catalan(r+1)/(2r+1) >= 2m^2 = 1/8`. Also `|Y| <= log 3 < 11/10` and `Y^2 <= 4 u^2 (log 3)^2`, so `E_+[Y^2] <= 4 m^2 (log 3)^2 <= 4(1/16)(121/100) = 121/400`. Hence `Var_+(S) <= K * 121/400` and `E_+[S] >= K/8`.

- For `K=240`: `E_+[S] >= 30`; by Chebyshev, `P(S <= 15) <= Var/(15)^2 <= 240*121/(400*225) = 121/375`. On `S >= 15`, `delta^2 = tanh^2(S/2) >= (1 - 2 e^{-15})^2 > (1 - 2/3000000)^2`. Therefore `rho_240 >= (1 - 121/375)(1 - 2/3000000)^2 = 285749619000127/421875000000000 > 0.677`.
- For `K=176`: `E_+[S] >= 22`; Chebyshev gives `P(S <= 11) <= 176*121/(400*121) = 11/25`; on `S >= 11`, `delta^2 > (1 - 2/50000)^2`; hence `rho_176 >= (14/25)(1 - 2/50000)^2 = 4374650007/7812500000 > 0.559`.

Both exceed `1/4`. This is a rigorous deterministic bound for the continuous SU(2) fundamental class, not an exact value; it certifies the same legal-geometry ceiling statement as the finite groups.

Other polynomial SU(2) classes are checked exactly at the kinematic level: `t^2 - 1` (adjoint, `Gmax=3`, `v=1`, `Lambda=1/3`, legal `m=1/6`) and `t^3 - 2t` (spin 3/2, `Gmax=4`, `v=1`, `Lambda=1/4`, legal `m=1/8`), with exact Catalan moments.

### 3.4 What the constants prove: cube ceiling versus `m^4` and `beta_{n'}`

For every listed irreducible class function (`S3` std, `D8/Q8` 2D, `A4` 3D, `2T/2O/2I` fundamental, `SU(2)` fundamental), `d = Gmax`, `Lambda = 1/d`, and at the displayed legal point `m = 1/(2 Gmax) = 1/(2d)`. Hence `m^2 / Lambda^2 = (1/(4 d^2)) / (1/d^2) = 1/4`, and therefore `m^2 Lambda^2 rho_K > (1/4) m^2 Lambda^2 = m^4` whenever `rho_K > 1/4`.

For the finite groups `S3,D8,Q8,2T,2O,2I` this holds for all `K >= 6`; for `A4` for all `K >= 12`; for `SU(2)` Tr_fund at `K=176` and `K=240`. Thus the inherited `||P_x phi||^2 <= m^4` bound fails for every listed nonabelian class function at every legal geometry, not only for the sign-character shell witness.

Moreover at the minimal legal `n'=4`, the refuted `n'`-link response parameter gives `beta_4^2 = 1/d^5` and hence `m^2 beta_4^2 = m^2/d^5`; the true cube ceiling lower bound is at least `m^2 Lambda^2 rho_{K0} > m^4 = m^2/(4 d^2)` (using `m=1/(2d)`), which exceeds `m^2/d^5` by the exact factor `d^3/4 > 1` for `d >= 2` (for `d=2`: factor 2; for `d=3`: factor 27/4). The exact checks in `checks.py` verify the strict inequalities for `S3,D8,Q8,A4,2T` and SU(2). Thus the exact nonabelian testbeds independently confirm the operator-norm erratum: the valid response norm is `Lambda(g)=max |c_rho|/d_rho`, not `beta_{n'}`.

All of Section 3 is labelled `PROVED` in the constrained pure-link layered class; none of it is an actual finite-beta 4D Wilson theorem.

---

## 4. Complete binary polyhedral ADE catalogue: 2O and 2I

The finite nonabelian subgroups of SU(2) in the ADE list are the binary tetrahedral `2T` (24), binary octahedral `2O` (48), and binary icosahedral `2I` (120). Prior testbeds covered `2T`; `2O` and `2I` were untested. `checks.py` constructs them exactly as quaternion groups over quadratic fields:

- `2O` in `Q(sqrt2)`: generated by `u = (sqrt2/2)(1+i)` and `v = (1+i+j+k)/2`; closure has exactly 48 elements, 8 conjugacy classes.
- `2I` in `Q(sqrt5)`: generated by `v = (1+i+j+k)/2` and `b = (phi + i + phi^{-1} k)/2` with `phi=(1+sqrt5)/2`; closure has exactly 120 elements, 9 conjugacy classes.

For both groups, `g(q)=2 Re(q)` (the fundamental SU(2) trace) is verified to be constant on every conjugacy class, with exact counts as in the Section 2 table. Exact `Q(sqrt2)` / `Q(sqrt5)` arithmetic verifies `E[g]=0`, `E[g^2]=1`, the convolution identity `C_g^2 = (1/2) C_g`, and `trace C_g = 1/2`; hence `Lambda=1/2`, `Gmax=2`, and `m=1/4` is legal.

Using a difference-state dynamic program over the symmetric class values `(+-2, +-1, +-sqrt2, 0)` for `2O` and `(+-2, +-1, +-phi, +-phi^{-1}, 0)` for `2I`, exact `Q(sqrt D)` arithmetic gives:

- `2O`: `rho_2 = 53098357/449762880` (`0.1180585578783...`), `rho_4`, `rho_6 > 1/4` with exact rational value `0.2947474596903...` (the `sqrt2` component cancels exactly).
- `2I`: `rho_2 = 312122366026283/2643793427167200` (`0.1180585301480...`), `rho_4`, `rho_6 > 1/4` with exact rational value `0.2947461025005...` (the `sqrt5` component cancels exactly).

The full exact rational numerators/denominators for `rho_4`, `rho_6` are printed in `checks.log`; the exact comparison `rho_6 > 1/4` is done in quadratic-field arithmetic, not by decimal rounding. Monotonicity then gives `rho_K > 1/4` for all legal `K >= 6`, and the cube-ceiling conclusion of Section 3.4 holds for `2O` and `2I` as well. This closes the "untested ADE groups" gap in the constrained class-function testbed catalogue.

---

## 5. Avoiding-property constants and finite-box testbed

### 5.1 Exact legal-geometry and plaquette counts

For `(b,n0,L0)=(2,2,8)`: `M=16`, `n'=4`, `|S|=192`, `K_all=240`, `K_nonpath=176`, `n'^2=16<|S|`, `n'+1=5<M`, `eps=1/256`. There are `6 M^4=393216` plaquettes in the six coordinate planes. Plane-(1,4) plaquettes at skeleton columns `P=(b Z_{L0})^2` number `L0^2 M^2 = 16384`; non-path plane-(1,4) plaquettes number `|S| M^2 = 49152`; all skeleton plaquettes (planes (2,3),(2,4),(3,4) plus skeleton plane-(1,4)) number `3 M^4 + 16384 = 212992`. All counts are exact.

### 5.2 Audit of the bounded-density avoiding-property constants

The exact weak-isotropic reweighting of the non-path latent layered measure with `dmu_eta/dmu_0 proportional to exp(eps sum_p g(U_p))`, `eps = eta/(6 M^4 Gmax)`, and `eta <= 1/8` gives the coefficient `(5/8) m^2 v^2 (b^2-1)^2/(Gmax^2 b^4)`. At `b=2`:

- `Z2` sign (`m=1/2`, `v=1`, `Gmax=1`): coefficient `45/512`; `eta = min(1/8, 1/2048) = 1/2048`; using `e^{2eta}-1 <= 2eta/(1-2eta) = 1/1023 <= 1/256 = m^2 v^2/(64 Gmax^2)`, the bounded-density hypothesis is certified.
- `SU(2) Tr_fund` (`m=1/4`, `v=1`, `Gmax=2`): coefficient `45/8192`; `eta = 1/32768`; `e^{2eta}-1 <= 1/16383 <= 1/4096 = m^2 v^2/(64 Gmax^2)`.

The variance budget `Var_mu(f_4) >= (3/4) m^2 v^2` and conditional variance `E_mu[Var_mu(f_4 | c_b)] >= (11/16) m^2 v^2 > (5/8) m^2 v^2` are exact rational inequalities; together with the orthogonal-projection bound `E' <= Gmax^2 b^4 n0/((b^2-1)^2 L0)` they force `C_A -> infinity` along `L0 -> infinity`. This confirms the prior bounded-density counterexamples at the exact constants and establishes that full support, positive density, temporal coupling on the skeleton, and weak isotropic plaquette positivity are not sufficient avoiding properties. The avoiding property is quantitative and volume-uniform on the non-path columns carrying the hidden line holonomies: fixed-strength plane-(1,4) curvature coupling on those columns.

### 5.3 Tiny exact finite-box reweighting testbed (`TOY`)

Take two non-path `Z2` columns at one time slice, `tau in {+1,-1}` uniform, `m=1/2`, `P(sigma_i=tau | tau)=3/4`, and `f_4=(g(sigma_1)+g(sigma_2))/2`. Exact enumeration over all 8 states gives:

| law | `Var(f_4)` |
|---|---:|
| base latent law | 5/8 |
| skeleton weight `w(eta)` depending only on an independent auxiliary variable | 5/8 (unchanged) |
| coupling `1 + kappa g(sigma_1) g(sigma_2)` on the two non-path columns, `kappa=1/2` | 5/6 |

This is a toy mechanism testbed only: it illustrates exactly that reweighting variables independent of the latent columns leaves the hidden-mode variance unchanged, whereas coupling non-path columns changes it. It is not a 4D Wilson computation and no actual-Wilson estimate is inferred.

---

## 6. Toy-to-Wilson overclaim audit

| Claim / source | Corrected status in this report |
|---|---|
| Qualitative "full support + nonzero isotropic temporal plaquette coupling / non-rank-one transfer avoids the layered separators" (prior qualitative avoiding property) | `REFUTED AS QUALITATIVE` in the constrained pure-link class by the prior bounded-density skeleton and weak-isotropic counterexamples; the avoiding property must be quantitative and volume-uniform on non-path columns. Actual fixed-beta Wilson lies outside those bounded-density families, but this is a property statement, not an estimate. |
| `BP_loc` rate `1 - m^2 beta_{n'}(g)^2` with `beta_{n'}=max |c_rho|/d^{(n'+1)/2}` | `ERRATUM` for every irrep `d>1`: the operator norm is `Lambda(g)=max |c_rho|/d_rho`; the legal `rho_K > 1/4` computations here also show the true cube ceiling exceeds the refuted `m^2 beta_4^2` at `n'=4`. Boundary rows with `m Gmax = 1` are outside the strict positivity domain `0 < m Gmax < 1` and are not used. |
| Exact `rho_K`, cube ceilings, `BP_loc` rates for `S3,D8,Q8,A4,2T,2O,2I` and SU(2) classes | `PROVED` only in the constrained pure-link layered class. They are not finite-beta 4D SU(2) Wilson statements. |
| `2T`, `2O`, `2I` as "SU(2)-valued nonabelian links" | Exact finite-subgroup arithmetic and class-function testbeds only; they do not sample continuous SU(2) Haar links or 4D Wilson dynamics. The continuous SU(2) fundamental class is handled separately by exact semicircle moments and the Chebyshev bound. |
| Bounded-density reweightings with `eps ~ L0^{-4}` / skeleton weights | `PROVED` class counterexamples; they do not model actual Wilson at fixed `beta_W > 0`, and they do not prove actual Wilson avoids separators. |
| Actual finite-beta 4D SU(2) Wilson `(H2)`, `(H2)_diag`, `(H1)`, `BP_loc`, `E`, `FVC`, block-spin split, mass gap, Clay | `OPEN`. No theorem, counterexample, or estimate for these actual-Wilson targets is claimed. |

---

## 7. Reproducibility and checks

Run in this report's directory:

`python3 checks.py > checks.log 2>&1`

Pure Python 3 standard library (`fractions`, `decimal`, `itertools`, `math`, `sys`, `time`), deterministic, no file reads, no network. Exit code 0 on success. Final log: **99 PASS / 0 FAIL** in about 34 seconds.

- Section A: legal geometry rows and `K` counts; minimal geometry `240/176`.
- Section B: class-function identities, exact convolution norms, exact rational small-`K` `rho_K`, exact `rho_6>1/4` / `rho_12>1/4`, exact `m^2 beta_4^2` comparisons, certified Decimal `rho_240`/`rho_176`.
- Section C: exact `2O` (`Q(sqrt2)`) and `2I` (`Q(sqrt5)`) group construction, conjugacy classes, class-function identities, convolution identity, exact `rho_6>1/4`.
- Section D: SU(2) Catalan moments, polynomial class variances, Chebyshev lower bounds for `Tr_fund` at `K=240,176`, cube-ceiling and `beta_4` comparisons.
- Section E: avoiding-property constants, plaquette counts, bounded-density inequalities, tiny `Z2` reweighting toy.
- Section F: exact sign-character `rho_K` table cross-check and the scope/toy-to-Wilson audit.

Credits (read-only prior inputs, no external code or unlicensed material copied): prior phase-selection and latent-posterior reports on the layered class-function separator; prior sharp-ceiling / SU(2) boundary-constant and bounded-density counterexample report; prior binary-tetrahedral testbed report; prior deterministic common-mode and full-support nonabelian separator reports. No external result supplies any actual-Wilson bridge estimate.

## 8. Final labels and open boundary

- **`PROVED` (constrained pure-link layered class / exact finite-group and class arithmetic):** complete binary polyhedral ADE catalogue `2T,2O,2I`; exact convolution norms `Lambda`; exact small-`K` nonabelian `rho_K`; monotonicity; exact `rho_6>1/4` (`2T,2O,2I,S3,D8,Q8`) and `rho_12>1/4` (`A4`); certified Decimal `rho_240`/`rho_176` (`S3,D8,Q8,A4`); SU(2) Catalan kinematics and rigorous Chebyshev lower bounds; cube-ceiling `> m^4` and `> m^2 beta_4^2` consequences; exact avoiding-property constants and plaquette counts.
- **`COUNTEREXAMPLE` (constrained layered model class):** inherited per-cube `m^4` bound for nonabelian class functions at legal geometry; refuted `beta_{n'}` cube bound at `n'=4`; exact small finite-box skeleton-vs-column reweighting toy is `TOY` only.
- **`OPEN`:** actual finite-beta 4D SU(2) Wilson `(H2)`, `(H2)_diag`, `(H1)`, `BP_loc`, `E`, `FVC`, block-spin split, mass gap, Clay; quantitative volume-uniform plane-(1,4) curvature estimate on non-path columns; exact `rho_240`/`rho_176` for the continuous SU(2) fundamental class beyond the certified lower bound; sharp global `BP_loc` constant in the nonabelian layered model; separators outside the non-path latent real-class-function family.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
