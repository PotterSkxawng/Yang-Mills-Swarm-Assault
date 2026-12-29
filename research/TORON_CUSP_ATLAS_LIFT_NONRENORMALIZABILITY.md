# Sharp regularity ceiling, biharmonic characterization, and logarithmic lift non-renormalizability for the toron one-loop remainder

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `OPEN`. Every statement below concerns the reduced constant-mode / adjoint one-loop torus model on the flat Weyl cube, the compact adjoint holonomy quotient SO(3)^3/conj, or the flat-chart finite-torus Lie-algebra lift operator. **Actual 4D SU(2) Wilson (B^o)/(B_tun)/E, nonperturbative continuum determinants, the mass gap and the Clay problem remain `OPEN`; no actual-Wilson claim is made.**

---

## Integrator card

- **Ledger item moved:** C03-L3 - canonical SO(3) extension uniqueness/obstruction and lift-dependent noncommuting one-loop determinants.
- **Opening exploited:** the accepted flat-chart extension obstruction (no C^1 extension, Lipschitz row-norm extension `F_row`, non-uniqueness family, lift fiber, heat coefficient `a_2=-(16/3)W`, `k=0` determinant ratio 325), the invariant-ring kernel and nonzero-momentum resonance audit, the principal-lift uniqueness/cluster obstruction at the `-I` strata, and the exact finite-box/finite-torus determinant testbeds. This lane uses a distinct method: a distributional/biharmonic identity for the toron remainder, exact singular-jet integration on the maximal torus, and exact polynomial/leading-term analysis of the finite-torus determinant as a function of the lift.
- **Claims and labels:**
  1. **`PROVED` - biharmonic identity and analyticity at the origin.** On the open Weyl cube `(-1/2,1/2)^3`, `V_nz(d) = U_1l(d) - 2 pi |d|` satisfies the exact identity `Delta^2 V_nz = 16 pi^2` (including the origin, where the conical parts of `U_1l` and `2 pi |d|` cancel). Hence `V_nz` is real-analytic on the open cube (in particular `C^infinity` at the origin with zero gradient and isotropic Hessian, numerical `lambda = -5.942423...`), and its partial derivatives have a finite limit at the origin. Equivalently `U_1l(d) = 2 pi |d| + smooth` near `d=0`.
  2. **`PROVED` - complete cusp atlas and sharp singularity locus.** For every point of a Weyl wall `d_i=1/2` (with `d != 0`), `partial_i U_1l = 0` and `partial_i V_nz = -pi/|d|`. The folded Weyl-invariant extension `F(d) = V_nz(min(|d_i|, 1-|d_i|))` has the exact expansion
     `F(d) = V_nz(d_1,...,1/2,...,d_3) + (pi/|d|) |d_i - 1/2| + O((d_i-1/2)^2)`
     with normal-derivative jump `2 pi/|d|`; on an edge with active wall set `I` the linear term is `(pi/|d|) sum_{i in I} |d_i-1/2|`; at the corner `d=(1/2,1/2,1/2)`, in SU(2) angle deviations `t_i`, `V_nz = -Omega_nz + (2/sqrt(3)) sum |t_i| + O(t^2)`. The non-`C^1` locus of the folded extension is exactly the union of outer faces `{d_i=1/2}`; `V_nz` is real-analytic across the coordinate faces `d_i=0` and at the origin. On the SO(3) maximal torus in rotation-angle coordinates `phi_i mod 2 pi`, the commuting data `h(phi)=V_nz(class(phi_i)/(2 pi))` is smooth at `phi_i=0` and has one-sided normal derivatives `-1/(2|d|)` (left) and `+1/(2|d|)` (right) at `phi_i=pi`, i.e. a genuine conical cusp at the half-turn hyperplanes; hence no `C^1` Ad-invariant function on `SO(3)^3` (or on `SO(3)^3/conj`) restricts to the toron data on commuting triples.
  3. **`PROVED` (individual-class uniqueness) / `PROVED-CONDITIONAL` + `NUMERICAL` (sharp Lipschitz constant).** Among SO(3)-invariant extensions that depend only on the three individual holonomy classes (equivalently, on the row norms `|v_i|` in the flat chart), the extension is unique: `F_ind(R)=V_nz(d(R_i))` with `d(R)=dist_SO(3)(R,I)/(2 pi)`. It is continuous, agrees with `V_nz` on commuting triples, and has oscillation at least `Omega_nz`. Conditional on the gradient inequality **(G)** `|grad V_nz| <= 2 pi` on the closed Weyl cube, `F_ind` is 1-Lipschitz for the product geodesic metric on `SO(3)^3` and the exact minimal Lipschitz constant over all Ad-invariant extensions equals `1`, attained at the seven special boundary points. **(G)** is `PROVED` nowhere here, checked numerically (no sampled violation; sampled max `6.224976 < 2 pi`; exact equality `|grad V_nz|=2 pi` at the 7 points `(1/2,0,0)` perms, `(1/2,1/2,0)` perms, `(1/2,1/2,1/2)`).
  4. **`PROVED` - zero-momentum operator and unique principal-lift minimization.** For any triple `A_1,A_2,A_3 in su(2) ~ R^3` with row matrix `V` and `G=V V^T`, the zero-momentum fiber operator is `L_0(A) = -sum_i ad_{A_i}^2 = 4[(Tr V^T V) I - V^T V]`, and
     `det L_0(A) = 64 det((Tr V^T V) I - V^T V) = 64[(Tr G) W(A) - (det V)^2]`,
     with `W(A)=sum_{i<j}|A_i x A_j|^2 = e_2(G)`. Over the lift fiber of any noncommuting holonomy triple, the principal lift `k=0` is the unique strict minimizer of every pair curvature norm `|F_ij|^2`, of `W(A)`, and of `det L_0(A)` (the latter because `det L_0 = 64 det(M_i + |A_i|^2 P_i)` is Loewner-monotone with `M_i,P_i >= 0`).
  5. **`PROVED` - finite-torus leading term and logarithmic lift anomaly.** On the periodic `L^3` torus with `P_A = -sum_j (i p_j + ad_{A_j})^2`, `p_j=2 pi n_j/L`, `A_1=pi a_1 e_3`, `A_2=pi a_2 e_1`, `A_3=0`, every Fourier block determinant is an even degree-4 polynomial in `a_1` and
     `log det P_A^{(L)} = 4 L^3 log|a_1| + C_L(a_2) + O(a_1^{-2})`, `C_L(a_2) = 6 L^3 log pi + sum_n log(16(|q_n|^2 + 4 a_2^2))`, `q_n=(2/L)(n_1,n_2,n_3)`,
     with exact per-mode leading coefficient `16(|q|^2 + 4 a_2^2)`. Exact `L=1` closed form `det P_A^{(1)} = 64 pi^6 a_1^2 a_2^2 (a_1^2+a_2^2)`. Exact `L=2, a_2=1/2` base `127401984` and lift ratios `k=1..4` reproduced (`242539230279937500`, `26496013212042750491052861`, `3193275146259900217478668992000`, `16645056520876510293978108045426625`), double-lift ratio `12448423537862539489289015625`; all 64 `L=4` mode leading coefficients verified exact.
  6. **`PROVED` - non-renormalizability of the lift anomaly.** No local polynomial SO(3)-invariant counterterm `P(A)` (in particular no `c W(A)` and no finite sum of polynomial Gram invariants) makes `log det P_A^{(L)} - P(A)` lift-invariant: along `a_1 = 1/2 + 2k`, `log det` grows like `4 L^3 log|k| + O(1)` whereas any nonconstant polynomial `P` grows polynomially and a constant `P` cancels nothing. The lift anomaly is a logarithmic, volume-extensive (`4 L^3 = 4` per lattice site in 3D) nonlocal effect, not a finite local counterterm.
  7. **`OPEN`.** Unconditional analytic proof of the gradient inequality **(G)**; a nonperturbative Ad-invariant determinant on the compact holonomy quotient (unchanged: only Lipschitz matches are possible, and lift-derived objects are separately obstructed); principal holonomy reduction; actual 4D SU(2) Wilson `(B^o)/(B_tun)/E`, mass gap and Clay.
- **Scope:** reduced constant-mode / adjoint one-loop torus model, flat-chart Lie-algebra lifts and compact adjoint holonomy quotient. Not a finite-beta 4D SU(2) Wilson theorem.
- **Key constants:** `Delta^2 V_nz = 16 pi^2`; `Omega_nz in (3.374903941761, 3.374903941762)`; wall slope `pi/|d|`, normal-derivative jump `2 pi/|d|`; corner coefficient `2/sqrt(3)` per angle coordinate; exact gradient norm `2 pi` at seven boundary points; `det L_0 = 64[(Tr G)W-(det V)^2]`; per-mode `c_4=16(|q|^2+4 a_2^2)`; log coefficient `4 L^3`; `L=2` base `127401984`, leading product `16^8 * 864 = 16^8 * 2^5 * 3^3`; `L=4` leading product `16^64 * prod(|q|^2+1)`.
- **Files:** `REPORT.md`; `checks.py` -> `checks.log` (`PASS=43 FAIL=0`, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** The toron remainder is a smooth biharmonic function inside the Weyl cube with exact conical cusp jets on every outer face; its commuting data admits a unique individual-class Lipschitz extension but no C^1 extension, and the finite-torus flat-chart determinant has a logarithmic, non-local, non-polynomial lift anomaly that no local polynomial counterterm removes.
- **Ledger status change:** C03-L3 moves from "no C^1 extension; Lipschitz F_row; lift-fiber and heat-kernel a_2; nonperturbative determinant OPEN" to a complete singularity atlas and biharmonic characterization of `V_nz`, an exact individual-class uniqueness statement, a conditional sharp Lipschitz constant `1`, the exact zero-momentum determinant identity with unique principal-lift minimization, and an exact leading-term/logarithmic lift-anomaly theorem with non-renormalizability. The nonperturbative Ad-invariant determinant and actual 4D Wilson remain `OPEN`.

---

## 1. Setup and conventions

For `d in R^3` let
`U_1l(d) = pi^{-2} sum_{m in Z^3, m != 0} (1 - cos(2 pi m.d)) / |m|^4`, `V_nz(d) = U_1l(d) - 2 pi |d|`,
on the Weyl cube `W = [0,1/2]^3`, with the compact-fold coordinate `d_i = phi(|v_i|) = min(|v_i|,pi-|v_i|)/pi`. On the flat chart `V in R^{3x3}` with rows `v_i`, `W(V)=sum_{i<j}|v_i x v_j|^2 = e_2(V V^T)`, and `F_row(V)=V_nz(phi(|v_1|),phi(|v_2|),phi(|v_3|))`. On `SO(3)^3`, a rotation `R` has class angle `2 pi d(R) = theta_class(R) in [0,pi]`, rotation angle `phi in R/2 pi Z` on a maximal torus, and `class(phi)=min(phi mod 2 pi, 2 pi - phi mod 2 pi)`.

For `A in su(2) ~ R^3`, `ad_A B = 2 A x B`, `exp(pi a e)=cos(pi a) I + i sin(pi a)(e.sigma)`. All angles are in radians. Numerical evaluations of `U_1l` use the Ewald theta-splitting `U_1l = sum_m (1-cos 2 pi m.d) gamma_2(pi^2|m|^2)/(pi^2|m|^4) - sqrt(pi) sum_n [g((n+d)^2)-g(n^2)]` with `gamma_2(z)=e^{-z}(1+z)`, `g(a)=2e^{-a}-2 sqrt(pi a) erfc(sqrt(a))` (truncation `|m_i|<=4`, `|n_i|<=6`); it reproduces the inherited certified value `Omega_1l = 2.0664941509415617...` to 15 digits. Exact rational brackets are used for `pi`, `sqrt(2)`, `sqrt(3)`, `delta=e^{1/8192}-1`, and the inherited `Omega_1l` bracket gives `3.374903941761 < Omega_nz < 3.374903941762`.

---

## 2. Theorem 1: biharmonic identity, analyticity at the origin, and the complete cusp atlas (`PROVED`)

### 2.1 Biharmonic identity

Let `Delta^2` be the biharmonic operator on `R^3`. Termwise,
`Delta^2 cos(2 pi m.d) = +(2 pi |m|)^4 cos(2 pi m.d)`, so each `U_1l` Fourier mode contributes
`-(2 pi |m|)^4/(pi^2 |m|^4) cos(2 pi m.d) = -16 pi^2 cos(2 pi m.d)`.
Using the 3-torus Dirac comb `sum_{m in Z^3} e^{2 pi i m.d} = delta_T(d) = sum_{n in Z^3} delta(d-n)`,
`Delta^2 U_1l = -16 pi^2 sum_{m != 0} cos(2 pi m.d) = 16 pi^2 (1 - delta_T)` distributionally.
For `r=|d|`, `Delta r = 2/r`, `Delta(2/r) = -8 pi delta_0` and `Delta^2 r = 0` away from `0`, hence
`Delta^2 (2 pi r) = 2 pi (-8 pi delta_0) = -16 pi^2 delta_0`.
Therefore
`Delta^2 V_nz = Delta^2 U_1l - Delta^2 (2 pi r) = 16 pi^2 (1 - delta_T + delta_0)`.
On the open Weyl cube the only lattice point is the origin, so `delta_T = delta_0` and

`Delta^2 V_nz = 16 pi^2` on the entire open cube `(-1/2,1/2)^3`, including `d=0`.

By elliptic regularity (`Delta^2 V = constant`) `V_nz` is real-analytic on the open cube. In particular `V_nz` is `C^infinity` at `d=0`, contrary to the conical behavior of `U_1l` and `|d|` separately: the conical terms cancel exactly (`U_1l(d) = 2 pi |d| + smooth`), `grad V_nz(0)=0`, and the Hessian at the origin is isotropic. Numerically `V_nz(t e)/t^2 -> lambda = -5.942423...` independently of `e` (at `t=10^-3`: `-5.9424231, -5.9424190, -5.9424200, -5.9424207` along four directions), and the mixed second derivative at the origin vanishes (`2.9e-13`). The biharmonic identity is verified symbolically in `checks.py` S1 and numerically by the Taylor-remainder ratio `~11=(0.01/0.003)^2`.

### 2.2 Exact wall derivative and cusp jets

`U_1l` is even and 1-periodic in every coordinate `d_i`. Hence at any wall point (`d_i = 1/2`, `d != 0`), `partial_i U_1l = 0`; since `partial_i(-2 pi |d|) = -2 pi d_i/|d| = -pi/|d|`,

`partial_i V_nz(d) |_{d_i=1/2} = -pi/|d|` (exact, every point of every wall, including edges and the corner).

Let `F` be the folded Weyl-invariant extension, `F(d) = V_nz(d_i -> min(|d_i|, 1-|d_i|))`. For `d_i = 1/2 + eps` one has `F(d) = V_nz(...,1/2-eps,...)`, so both sides expand with the same positive linear coefficient:

`F(d) = V_nz(d|_wall) + (pi/|d|) |d_i - 1/2| + O(|d_i-1/2|^2)`.

The normal derivative jumps from `-pi/|d|` (`d_i<1/2` side) to `+pi/|d|` (`d_i>1/2` side), jump modulus `2 pi/|d|`. On an edge with active set `I = {i : d_i=1/2}` the first-order term is `(pi/|d|) sum_{i in I} |d_i-1/2|`. At the corner `c=(1/2,1/2,1/2)`, `|d|=sqrt(3)/2`, `pi/|d| = 2 pi/sqrt(3)` in `d`-coordinates; with SU(2)-angle deviations `t_i = pi(d_i-1/2)` (so `d_i = 1/2 - |t_i|/pi`),

`V_nz(c - |t|/pi (1,1,1)) = -Omega_nz + (2/sqrt(3)) sum_i |t_i| + O(t^2)`,

and the diagonal coefficient is `2 sqrt(3)` per unit `s`. These coefficients are exact; numerical verification in `checks.py` S2 gives wall derivatives `-pi/|d|` to `4e-10`, one-sided slopes relative error `1e-4`, corner diagonal ratios `0.9985, 0.99956, 0.99985, 0.99996` at `s=1e-2,3e-3,1e-3,3e-4`, corner axis ratios `0.9989, 0.99964`, and edge slopes to `2e-3`.

**Singular locus.** `V_nz` is real-analytic on the open cube and, being even in each coordinate (`U_1l` and `|d|` are even), extends real-analytically across every coordinate face `d_i=0`. Across each outer face `d_i=1/2` the folded function fails to be differentiable with normal-derivative jump `2 pi/|d| != 0`. Therefore the non-`C^1` locus of the folded extension is exactly the union of the three outer faces `{d_i=1/2}`; at each of them the leading singularity is an exact conical `|d_i-1/2|` cusp.

### 2.3 Torus restriction corollary

On the maximal torus of `SO(3)^3`, with rotation angles `phi_i in R/2 pi Z`, the commuting-locus data is `h(phi) = V_nz(d(phi_1),d(phi_2),d(phi_3))`, `d(phi) = class(phi)/(2 pi)`. Since `class(phi)` is smooth at `phi=0` (with `class = |phi|` locally) and `V_nz` is smooth and even at `d=0`, `h` is smooth at `phi_i=0`. At `phi_i=pi`, `class(phi) = pi - |phi-pi|`, `d_i = 1/2 - |phi-pi|/(2 pi)`, and the wall expansion gives
`h(phi) = h|_{\phi_i=pi} + (1/(2|d|)) |phi_i - pi| + O((phi_i-pi)^2)`,
one-sided derivatives `-1/(2|d|)` and `+1/(2|d|)` (jump `1/|d|`). A `C^1` Ad-invariant function on `SO(3)^3` restricts to a `C^1` function on the embedded diagonal torus, so:

**Corollary 1.1 (`PROVED`).** No `C^1` Ad-invariant function on `SO(3)^3` (equivalently no `C^1` function on the adjoint holonomy quotient `SO(3)^3/conj`) restricts to `V_nz` on commuting holonomies. This re-proves and quantifies the earlier smooth-extension obstruction: the precise obstruction class is the pair of one-sided normal derivatives `-+1/(2|d|)` at the half-turn hyperplanes `phi_i=pi` (equivalently the wall jump `2 pi/|d|`), and the singular locus is exactly the union of half-turn hyperplanes.

This is the maximal smoothness statement: continuous/Lipschitz extensions exist (`F_row` and `F_ind` below), `C^1` extensions do not.

---

## 3. Theorem 2: canonical individual-class extension and sharp Lipschitz ceiling

### 3.1 Uniqueness in the individual-class class (`PROVED`)

**Theorem 2.1.** Let `F` be an SO(3)-invariant extension of the commuting-locus data that depends on `R=(R_1,R_2,R_3) in SO(3)^3` only through the three individual conjugacy classes `tr R_i` (equivalently, on the flat chart only through the row norms `|v_i|`). Then `F(R) = F_ind(R) := V_nz(d(R_1),d(R_2),d(R_3))`.

Proof: individual traces determine the class angles `2 pi d_i = arccos((tr R_i - 1)/2) in [0,pi]`; conversely every triple of class angles is realized by a commuting diagonal triple. Hence an individual-class function agreeing with the data on commuting triples is forced everywhere. QED.

`F_ind` is continuous on `SO(3)^3`, SO(3)-invariant, and descends to the quotient; it has the same values as `F_row` on the flat chart exponential covering. The oscillation lower bound `osc(F_ind) >= |V_nz(corner) - V_nz(0)| = Omega_nz` holds unconditionally from the two exact endpoint values (`V_nz(0)=0`, `V_nz(corner)=-Omega_nz`); attainment of `Omega_nz` by `F_ind` is equivalent to the Weyl-cell sign/range statement that is the separate C03-L2 target, and is not used here.

### 3.2 Sharp Lipschitz constant conditional on the gradient inequality (`PROVED-CONDITIONAL` + `NUMERICAL`)

Let **(G)** be the inequality `|grad V_nz(d)| <= 2 pi` for all `d` in the closed Weyl cube `W = [0,1/2]^3`.

**Theorem 2.2 (`PROVED-CONDITIONAL` on (G)).** Assume (G).
1. The commuting data `h(phi)=V_nz(d(phi_i))` on the diagonal maximal torus is 1-Lipschitz with respect to the flat metric `|phi-phi'|_2`, and its Lipschitz constant is exactly `1`.
2. `F_ind` is 1-Lipschitz on `SO(3)^3` equipped with the product geodesic metric `D^2 = sum_i d_SO(3)(R_i,R_i')^2` (and on the quotient for the quotient metric).
3. The infimum of Lipschitz constants over all Ad-invariant extensions of the commuting data equals `1`, attained by `F_ind`.

Proof: (1) On the torus, `d/d phi_i h = (1/(2 pi)) partial_{d_i} V_nz` (up to sign), so `|grad_phi h| = |grad_d V_nz|/(2 pi) <= 1` by (G). Equality of the Lipschitz constant follows from the seven special points below, where the local slope equals 1. (2) The distance function `R -> d_SO3(R,I)` is 1-Lipschitz, so `|d(R)-d(R')| <= d_SO3(R,R')/(2 pi)`; by (G), `|V_nz(d)-V_nz(d')| <= 2 pi |d-d'|_2 <= D((R),(R'))`. (3) Any extension restricts to `h` on the diagonal torus, whose Lipschitz constant is 1. QED.

**Exact equality points (`PROVED`).** At the seven boundary points
`(1/2,0,0)` and permutations, `(1/2,1/2,0)` and permutations, `(1/2,1/2,1/2)`,
all partial derivatives of `U_1l` vanish by evenness/periodicity (each coordinate is `0` or `1/2`), so `grad V_nz = -2 pi d/|d|` exactly and `|grad V_nz| = 2 pi`. The gradient norms are verified numerically at all seven points (`6.283185307`). The corresponding points on the torus are `(pi,0,0)` perms, `(pi,pi,0)` perms, `(pi,pi,pi)`, where `h` has slope norm exactly 1.

**Numerical evidence for (G) (`NUMERICAL`).** `checks.py` S3 evaluates `|grad V_nz|` by Ewald finite differences at 8 structured and 24 deterministic pseudo-random points: no sample exceeds `2 pi`; the sampled maximum is `6.224976` at `(0.49,0.49,0.49)` (approaching the corner value `6.283185...`). **(G) is not proved analytically; it is the single named open analytic lemma of this report.**

---

## 4. Theorem 3: exact zero-momentum operator and unique principal-lift minimization (`PROVED`)

Let `A_1,A_2,A_3 in su(2) ~ R^3`, `V` the 3x3 matrix with rows `A_i`, `ad_A B = 2 A x B`, `G = V V^T`, and `L_0(A) = -sum_i ad_{A_i}^2`.

**Theorem 3.1.** As matrices,
`L_0(A) = 4[(Tr V^T V) I - V^T V] = 4 sum_i (|A_i|^2 I - A_i A_i^T)`,
and with `lambda_1,lambda_2,lambda_3` the eigenvalues of `V^T V`,
`det L_0(A) = 64 det((Tr V^T V)I - V^T V) = 64[(Tr G) W(A) - (det V)^2]`,
where `W(A) = sum_{i<j}|A_i x A_j|^2 = e_2(G) = (1/2)[(Tr G)^2 - Tr G^2]`.

Proof: `X^T L_0 X = 4 sum_i |A_i x X|^2 = 4 sum_i (|A_i|^2|X|^2 - (A_i.X)^2) = 4 X^T[(Tr V^T V)I - V^T V]X`. For any 3x3 matrix `M` with `T=Tr M`, the characteristic polynomial at `T` reads `det(TI-M) = T^3 - T^3 + e_2(M) T - e_3(M) = T e_2(M) - e_3(M)`; here `M=V^T V`, `e_2(M)=e_2(G)=W(A)`, `e_3(M)=(det V)^2`. QED. (Checked exactly on 12 random rational noncommuting triples; special cases reproduce `2 pi^6` and `650 pi^6`.)

Now fix a noncommuting holonomy triple `g_i = exp(A_i^0)`, `A_i^0 = theta_i n_i`, `0<theta_i<pi`, with axis angles `alpha_ij` (so at least two `sin alpha_ij != 0`). Its lifts are `A_i = (theta_i + 2 pi k_i) n_i`, `k in Z^3`, with `|A_i| = t_i(k_i) := |theta_i + 2 pi k_i| >= theta_i` and equality iff `k_i = 0` (since `|theta_i+2pi k| >= 2pi - theta_i > theta_i` for `k<=-1`, and `theta_i+2pi k > theta_i` for `k>=1`).

**Theorem 3.2 (`PROVED`, unique minimizer).** Over the lift fiber:
1. `|F_ij|^2 = 4 t_i(k_i)^2 t_j(k_j)^2 sin^2 alpha_ij >= 4 theta_i^2 theta_j^2 sin^2 alpha_ij`, with strict inequality whenever `sin alpha_ij != 0` and `(k_i,k_j) != (0,0)`;
2. `W(A) = sum_{i<j} t_i^2 t_j^2 sin^2 alpha_ij` is strictly minimized at `k=0`;
3. `det L_0(A)` is strictly minimized at `k=0`.

Proof: (1),(2) immediate from `t_i >= theta_i` and positivity of the coefficients; strictness in (2) because in a noncommuting triple every axis participates in at least one pair with `sin alpha_ij != 0`. For (3), write `C_i = sum_{j != i} A_j A_j^T` (fixed when varying `t_i` along the fixed direction `n_i`), `P_i = I - n_i n_i^T >= 0`. Since `Tr V^T V = Tr C_i + t_i^2` and `V^T V = C_i + t_i^2 n_i n_i^T`,
`(Tr V^T V) I - V^T V = [(Tr C_i) I - C_i] + t_i^2 P_i =: M_i + t_i^2 P_i`.
Both `M_i` (eigenvalues are pairwise sums of eigenvalues of `C_i`, hence nonnegative) and `P_i` are positive semidefinite. For `0<=s<t` the Loewner order gives `M_i+s^2 P_i <= M_i+t^2 P_i`, so every eigenvalue and hence the determinant is nondecreasing in `t_i^2`; for a noncommuting triple `M_i+t_i^2 P_i` is positive definite for `t_i>0`, and the trace strictly increases, so the determinant strictly increases. Applying this to each `i` where `k_i != 0` gives `det L_0(A) > det L_0(A^0)`. QED.

Thus the principal lift `k=0` (the unique continuous lift on the principal stratum avoiding the central `-I` holonomies, inherit) is not only canonical topologically but also the unique strict minimizer of all lift-derived local invariants at this order: pair curvatures, `W(A)` (hence `|a_2|`), and the zero-momentum determinant. Every nonzero integer lift strictly increases them, and they are unbounded over the lift fiber.

---

## 5. Theorem 4: finite-torus determinant leading term and logarithmic lift anomaly (`PROVED`)

### 5.1 Block factorization and leading coefficient

On the periodic `L^3` torus (`L>=1`), with Fourier momenta `p_j = 2 pi n_j/L`, `n_j in {0,...,L-1}`, and constant connection `A_1 = pi a_1 e_3`, `A_2 = pi a_2 e_1`, `A_3=0`, the operator `P_A = -sum_j (i p_j + ad_{A_j})^2` is block diagonal with `L^3` blocks
`P_A^{(L)} = pi^2 direct_sum_n H_n`, `H_n = sum_j (q_j I - i M_j)^2`, `q_j = 2 n_j/L`, `M_1 = 2 a_1 [e_3 x]`, `M_2 = 2 a_2 [e_1 x]`, `M_3 = 0`.
Hence `det P_A^{(L)} = pi^{6 L^3} prod_n det H_n`.

**Lemma 5.1 (`PROVED`).** For every mode `n` and every `a_2`, `det H_n(a_1,a_2)` is an even polynomial in `a_1` of degree at most 4:
`det H_n = 16(|q_n|^2 + 4 a_2^2) a_1^4 + c_2(n) a_1^2 + c_0(n)`, `|q_n|^2 = q_1^2+q_2^2+q_3^2`.

Proof: `H_n = (q_1 I - 2 i a_1 E_3)^2 + R`, `R = (q_2 I - 2 i a_2 E_1)^2 + q_3^2 I`, with `E_j = [e_j x]`, `E_3^2 = -(I - e_3e_3^T)`, `E_1^2 = -(I - e_1e_1^T)`. In the orthogonal decomposition `<e_1,e_2> + <e_3>`, `H_n = [[A, b],[b*, c]]` with `A = 4 a_1^2 I_2 + O(a_1)`, `b = 4 i q_2 a_2 e_2` (independent of `a_1`; the `a_1`-block commutes with `e_3`), and `c = <e_3,H_n e_3> = q_1^2 + q_2^2 + q_3^2 + 4 a_2^2 = |q_n|^2 + 4 a_2^2`. The Schur complement gives `det H_n = det A (c - b* A^{-1} b) = (16 a_1^4 + O(a_1^2))(c + O(a_1^{-2})) = 16 c a_1^4 + O(a_1^2)`. Evenness: replacing `a_1 -> -a_1` sends `H_n(q_1,q_2,q_3) -> H_n(-q_1,q_2,q_3)` (as `(q_1 I - 2 i(-a_1)E_3)^2 = (-q_1 I - 2 i a_1 E_3)^2`), and `q_1 -> -q_1` preserves the momentum set `{2n/L}`; alternatively `det H_n` is explicitly even by the block structure. QED.

**Theorem 5.2 (`PROVED`).** With `D_L(a_1,a_2) := det P_A^{(L)} = pi^{6L^3} prod_n det H_n`,
`log D_L(a_1,a_2) = 4 L^3 log|a_1| + C_L(a_2) + O(a_1^{-2})` as `|a_1| -> infinity`, where
`C_L(a_2) = 6 L^3 log pi + sum_{n in {0,...,L-1}^3} log(16(|q_n|^2 + 4 a_2^2))`.

Proof: Insert Lemma 5.1 into the product; `prod_n (16 c_n a_1^4)(1+O(a_1^{-2}))`. QED.

**Exact L=1 closed form (`PROVED`).** For `L=1`, `q=0`, `H = (2a_1 E_3)^2?` explicitly `H = 4|a_1|^2(I-e_3e_3^T) + 4|a_2|^2(I-e_1e_1^T)` in the appropriate signs; its eigenvalues are `4a_1^2, 4(a_1^2+a_2^2), 4a_2^2`, so
`det P_A^{(1)} = 64 pi^6 a_1^2 a_2^2 (a_1^2+a_2^2)`.
For `a_2=1/2`, `a_1=1/2+2k`, this gives `det/pi^6 = 2, 650, 6642, 28730, 83810` (ratios `1,325,3321,14365,41905`), reproducing the inherited zero-momentum sequence. Exact checks are in `checks.py` S4.

**Exact L=2 and L=4 verifications (`PROVED` / certified computation).**
- `L=2, a_2=1/2`: base `Q_2(0)=127401984`; the exact lift ratios `k=1..4` are the integers `242539230279937500`, `26496013212042750491052861`, `3193275146259900217478668992000`, `16645056520876510293978108045426625`, matching the finite-box testbed report exactly. Single-direction lifts `(1,0)` and `(0,1)` agree; the double lift `(1,1)` gives `12448423537862539489289015625`, also matching. The leading product `prod_n 16(|q_n|^2+1)` over `q in {0,1}^3` equals `16^8 * prod_{q^2 in {0,1,2,3}}(q^2+1)^{count} = 16^8 * 1 * 2^3 * 3^3 * 4 = 16^8 * 864`.
- Exact interpolation verifies `c_4 = 16(|q|^2+4a_2^2)` for all modes of `L=1,2` at `a_2 = 1/2, 2/5, 1/3`, and for all 64 modes of `L=4` at `a_2=1/2` (where `|q|^2 = (n_1^2+n_2^2+n_3^2)/4` ranges over multiples of `1/4`).
- Residual checks for `L=1,2` at `k=10,50,200`: `log(Q_L) + 6L^3 log pi - 4L^3 log(a_1)` converges to `C_L(1/2)` with residuals `(+5.95e-4, +2.48e-5, +1.56e-6)` (`L=1`) and `(+6.15e-3, +2.56e-4, +1.61e-5)` (`L=2`), decreasing by the expected factor `~16` per 4x increase in `k` (i.e. `O(a_1^{-2})`).

### 5.2 Non-renormalizability theorem

**Theorem 5.3 (`PROVED`).** Let `P(A_1,A_2,A_3)` be any polynomial in the entries of the three lifts that is invariant under simultaneous SO(3) rotations (equivalently a polynomial in the Gram entries `A_i.A_j`; `c W(A)` is a special case). Then `log det P_A^{(L)} - P(A)` is not lift-invariant: along the lift line `A_1=pi a_1 e_3`, `A_2 = (pi/2) e_1`, `A_3=0`, `a_1 = 1/2 + 2k`, one has
`log D_L(a_1) - log D_L(1/2) = 4 L^3 log|a_1/(1/2)| + O(k^{-2})`,
while `P(a_1,1/2,0) - P(1/2,1/2,0)` is either identically zero (if `P` is independent of `a_1` along this line) or polynomial growth of degree `deg >= 2` in `a_1` (or nonconstant polynomial in `a_1`), and therefore cannot equal the logarithmically divergent left side for all `k in Z`. Consequently no local polynomial counterterm (in particular no finite sum of `c W`, `e_1`, `e_3` or other Gram polynomials) makes the finite-torus flat-chart determinant lift-invariant. The lift anomaly is logarithmic with exact volume coefficient `4 L^3` (4 per lattice site), while local heat coefficients are polynomial in the lifts (`a_2=-(16/3)W(A)` is quadratic in `a_1`); the anomaly is a nonlocal, volume-extensive effect.

Proof: restriction of `P` to the line is a polynomial in `a_1`; compare growth rates of `log|a_1|` and a polynomial. QED. (In `checks.py` S4 an exact illustration compares the log-ratio `~2.8-3.0` with the quadratic `W`-ratio `4225 = 65^2` at `k=16`.)

**Remark (scope).** This theorem does not construct a preferred nonperturbative determinant; it proves that the flat-chart lift ambiguity cannot be repaired by finite local counterterms of the constant sector, complementing the principal-lift minimization (Theorem 3.2) and the topological/principal-stratum obstructions of the prior reports.

---

## 6. Relation to inherited results, scope audit, and what stays open

- **Reproduced / confirmed exactly.** The inherited `k=0` fiber sequence `[2,650,6642,28730,83810]` and ratio `325`; the inherited `L=2` finite-torus ratios and double-lift ratio of the finite-box testbed report (independently re-derived here with exact rational block determinants, `base Q_2(0)=127401984`); the inherited wall derivative `-pi/|d|` and corner coefficient `2/sqrt(3)`; the oscillation lower bound `Omega_nz`; the principal-lift uniqueness on the principal stratum.
- **New relative to the accepted seed reports.** (i) the exact biharmonic identity `Delta^2 V_nz = 16 pi^2` and real-analyticity at the origin; (ii) the complete face/edge/corner cusp atlas with exact coefficients and the exact singular locus; (iii) the torus-restriction normal-derivative jumps `-+1/(2|d|)` at half-turn hyperplanes; (iv) uniqueness of the individual-class extension; (v) the conditional sharp Lipschitz constant `1` with the named open inequality (G) and its seven exact equality points; (vi) the exact zero-momentum determinant identity `64[(Tr G)W-(det V)^2]` and unique principal-lift minimization of `|F_ij|^2`, `W` and `det L_0`; (vii) the exact per-mode leading coefficient `16(|q|^2+4a_2^2)`, the logarithmic lift expansion `4L^3 log|a_1| + C_L(a_2) + O(a_1^{-2})`, and the non-renormalizability theorem for local polynomial counterterms.
- **Labels in one place.** `PROVED`: Theorem 1 (biharmonic identity, analyticity, wall derivative, cusp jets, singular locus), Corollary 1.1 (no C^1 restriction on `SO(3)^3`), Theorem 2.1 (individual-class uniqueness), Theorem 3.1 (zero-momentum identity), Theorem 3.2 (unique principal-lift minimizer), Lemma 5.1, Theorem 5.2 (finite-torus expansion), Theorem 5.3 (non-renormalizability), all exact checks. `PROVED-CONDITIONAL`: Theorem 2.2 (sharp Lipschitz constant 1, conditional on (G)). `NUMERICAL`: inequality (G) gradient-bound evidence; origin Hessian value `lambda=-5.942423...`. `OPEN`: analytic proof of (G); nonperturbative Ad-invariant determinant; principal holonomy reduction; actual 4D SU(2) Wilson `(B^o)`, `(B_tun)`, `E`, mass gap, Clay.
- **No toy-to-Wilson upgrade.** Everything here is a reduced constant-mode / adjoint one-loop torus-model or finite-torus Lie-algebra statement. Nothing here proves or refutes any actual 4D SU(2) Wilson statement.

---

## 7. Reproducibility

`checks.py` is pure Python 3 standard library, deterministic, reads no files, and writes its own log with `--log`; `checks.log` records `PASS=43 FAIL=0`. Sections:
- **S0:** rational Machin `pi` bracket (width `4e-65`), rational `sqrt(2)`, `sqrt(3)`, `delta` brackets; Ewald reproduction of `Omega_1l`, `Omega_nz`, `V_nz(0)`; exact rational derivation of the inherited `Omega_nz` bracket.
- **S1:** symbolic `pi`-monomial verification of `Delta^2 U_1l` and `Delta^2(2 pi r)` and their cancellation to `16 pi^2`; Ewald origin smoothness (`V/t^2` direction independence, Taylor-remainder ratio `~11`, isotropic vanishing-mixed Hessian).
- **S2:** wall normal derivatives at 7 wall points; `partial_i U_1l=0` on walls; two-sided slopes and jump `2 pi/|d|`; folding ridge versus periodic `U_1l`; corner diagonal and axis cones; edge law.
- **S3:** oscillation bound; exact `|grad V_nz|=2 pi` at the seven special points; deterministic gradient sampling of inequality (G).
- **S4:** exact rational block determinants: `L=1` closed form; `L=1` sequence; `L=2` base, ratios, symmetry, double lift; even degree-4 interpolation and `c_4=16(|q|^2+4a_2^2)` for `L=1,2,4`; leading products; `k=10,50,200` residual convergence for the logarithmic expansion; logarithmic-versus-polynomial growth illustration.
- **S5:** exact `L_0` matrix/determinant identity on 12 random rational triples; orthogonal-pair lift sequence; strict increase of `det L_0` under exact lifts `k=-4..4`.

Run: `python3 checks.py --log` (or `python3 checks.py > checks.log`).

---

## 8. Credits and external inputs

All inputs are internal seeds of this campaign (earlier extension/lift report, invariant-ring and resonance reports, principal-lift cluster report, finite-box/finite-torus determinant testbed report) and standard mathematical identities (`Delta^2 r` in `R^3`, the 3-torus Dirac comb, Schur complements, Loewner monotonicity). No external code, no third-party packages, no unlicensed material; pure Python 3 standard library only. The Ewald representation follows the inherited toron-model theta splitting and is numerically re-evaluated here; `Omega_1l`'s certified rational bracket is inherited (not reproved) and used only to derive the displayed exact `Omega_nz` bracket, while all other new constants are derived and checked in `checks.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
