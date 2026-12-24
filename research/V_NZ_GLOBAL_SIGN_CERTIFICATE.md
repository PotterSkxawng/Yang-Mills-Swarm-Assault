# Certified global sign of V_nz on the fundamental Voronoi cube

## Integrator card

- **Exact claim / label:** `PROVED` (certified computation). On C = [-1/2,1/2]^3,
  `V_nz(d) = U_1l(d) - 2*pi*|d| <= 0`, with equality only at d=0. Equivalently,
  the reduced one-loop nonzero-mode potential satisfies `U_1l(d) <= 2*pi*dist(d,Z^3)`
  on the fundamental Voronoi cell.
- **Method label:** exact dyadic-rational interval arithmetic (104-bit grid) on an exact
  Ewald decomposition; 64 dyadic boxes of side 1/8 cover [0,1/2]^3. Every box certifies
  `d^2 V_nz / d d_1^2 < -1` (worst certified upper bound `-2.2189887315536563`).
- **Boundary chart gluing:** `PROVED` exact checks (23/23 PASS): exp(i*pi*n.sigma) = -I
  on the boundary sphere, Haar/flat density ratio `(sin r/r)^2` with triple lower bound
  `64/pi^6 in (0.06657, 0.06658)`, Voronoi nearest-point partition, fold map, and the
  nonzero flat-vs-compact radial Laplacian drift `2(cot r - 1/r) f'`.
- **Compact-quotient analytic transfer:** `PROOF SKETCH WITH GAPS` / `OPEN`. The
  topological and metric chart gluing is proved, but the earlier cutoff-transfer sketch
  is only conditional: a compactly supported trial-space transfer needs a globally
  well-defined centre-invariant compact potential (the flat-chart polynomial W(V) and
  the informal U_R are not certified on the quotient) plus explicit metric/cutoff errors.
  No new unconditional compact-quotient theorem is claimed here.
- **Scope:** reduced constant-mode / one-loop toron model on the fundamental adjoint
  cube. Actual 4D SU(2) Wilson `(B^o)`, `(B_tun)`, `E`, the mass gap and Clay remain
  `OPEN`; no actual-Wilson theorem or counterexample is claimed.
- **Key constants:** cube centre V_nz(0)=0 exact by Ewald cancellation; corner
  V_nz(1/2,1/2,1/2) is enclosed in [-3.3749430706, -3.3749029418] (direct interval
  Ewald evaluation, containing the familiar -3.374903941761...); certified worst
  second-derivative upper bound -2.2189887315536563; certificate threshold -1.
- **Files:** `REPORT.md`, `vnz_interval.py`, `certify_vnz.py`, `verify_certificate.py`,
  `vnz_certificate.json`, `chart_gluing.py`, `chart_gluing.log`, `verify.log`.
- **One-line public summary:** A rigorous interval certificate proves the one-loop
  toron potential `V_nz` is nonpositive on the fundamental Voronoi cube, with exact
  boundary-chart gluing checks and an honest status audit of compact-quotient transfer.
- **Opening exploited:** the previously unproved global Lipschitz/range bound for
  `U_1l <= 2*pi*dist` and the informal compact-quotient cutoff-transfer sketch.
- **Ledger item moved:** C03-L2 (global V_nz sign on the fundamental Voronoi cell,
  boundary chart gluing, compact-quotient transfer verdict).

## 1. Theorem and certified proof chain

Let
`U_1l(d) = pi^{-2} sum_{m in Z^3, m!=0} (1-cos(2*pi*m.d))/|m|^4`,
`V_nz(d) = U_1l(d) - 2*pi*|d|` on `C=[-1/2,1/2]^3`.

**Ewald representation (exact).** With
`E(z)=int_0^1 exp(-z t^2) dt`, `F(z)=sqrt(pi*z) erfc(sqrt(z))=sqrt(pi*z)-2*z*E(z)`,
`g(z)=2 exp(-z)-2 F(z)`, `h(z)=2(exp(-z)-1)+4 z E(z)`, one has
`V_nz(d)=t1(d)+C1-h(pi|d|^2)-sum_{n!=0} g(pi|n+d|^2)`, where
`t1(d)=pi^{-2} sum_{m!=0}(1-cos(2*pi*m.d))(pi|m|^2+1)exp(-pi|m|^2)/|m|^4`
and `C1=sum_{n!=0} g(pi|n|^2)`. The n=0 square-root singularity of `sum_n g` is
extracted analytically into `h`, so the displayed expression is smooth at 0.

**Diagonal second derivative.**
`d^2 V_nz / d d_1^2 = t1_11 + 2 E2(pi r^2)(2*pi*d_1)^2 - 4*pi*E(pi r^2)
+ sum_{n!=0}[2*pi F(z_n)/z_n - g''(z_n)(2*pi(n_1+d_1))^2]`,
where `z_n=pi|n+d|^2`, `E2(z)=int_0^1 t^2 exp(-z t^2)dt`, `g''=F/(2z^2)+exp(-z)/z`.

**Certificate.** `vnz_certificate.json` covers [0,1/2]^3 by the 64 dyadic boxes
`[i/8,(i+1)/8] x [j/8,(j+1)/8] x [k/8,(k+1)/8]` (i,j,k=0..3). For every box the
verifier recomputes an exact rational enclosure of `d^2 V_nz / d d_1^2` using:
- Machin pi bracket, width below 5e-32;
- alternating-series enclosures with rational outward rounding (104-bit dyadic grid);
- explicit lattice tail bounds: `T1_TAIL ~ 1.5e-9`, `GSUM_TAIL ~ 1.85e-5`, and a
  uniform bound on skipped Gaussian terms (`ZCUT=8`);
- monotonicity of `E`, `E2`, `exp(-z)` and of `F` on `[1/2,infinity)` (`F'<0` since
  `F <= exp(-z)`).

All 64 upper bounds are `< -1`; the largest is `-2.2189887315536563`. The verifier
also checks exact grid coverage, metadata, pi bracket containment, and tail constants.

**Concavity argument.** V_nz is even in each coordinate (cosine Fourier sum and |d|)
and invariant under coordinate permutations (cubic lattice symmetry). Since
`d^2 V_nz / d d_1^2 < 0` on [0,1/2]^3, by evenness and permutation symmetry every
coordinate slice `t -> V_nz(...,t,...)` is strictly concave and even on [-1/2,1/2],
hence uniquely maximized at t=0. Applying this in d_1, then d_2, then d_3 gives
`V_nz(d_1,d_2,d_3) <= V_nz(0,d_2,d_3) <= V_nz(0,0,d_3) <= V_nz(0,0,0)=0`,
with strict inequality whenever d != 0. Thus `V_nz < 0` on `C \ {0}` and `V_nz(0)=0`.

## 2. Boundary chart gluing (exact checks)

`chart_gluing.py` produces 23 PASS / 0 FAIL (`chart_gluing.log`):
- Pauli/unit-vector algebra: `(n.sigma)^2=|n|^2 I`; `cos(pi)=-1` and `cos(pi/2)=0`
  bracket; hence `exp(i*pi*n.sigma)=-I` for every unit n: the boundary sphere
  `|v|=pi` collapses to the centre element -I.
- Haar/flat ratio per SU(2) factor `(sin r/r)^2`, decreasing and in `[4/pi^2,1]` on
  `[0,pi/2]`; triple-chart lower bound `64/pi^6 in (0.06657,0.06658)` certified from
  the pi bracket; normalization `int_0^pi sin^2 r dr = pi/2`.
- The cube `[-1/2,1/2]^3` is the nearest-lattice-point Voronoi cell (ties on faces).
- Fold map `phi(r)=min(r,pi-r)/pi` maps `[0,pi]` onto `[0,1/2]`, so the row-norm
  extension `F_row(V)=V_nz(phi(|v_1|),phi(|v_2|),phi(|v_3|))` has the same values on
  the commuting torus and is continuous/bounded; with the proved sign, its range is
  contained in [-Omega_nz, 0] with value 0 at 0 and corner value enclosed above.
- Flat vs compact Laplacian: radial compact Laplacian has drift
  `2 cot r d/dr` versus `2/r d/dr`; difference `2(cot r - 1/r) d/dr` is nonzero on
  `(0,pi)` (`cot r - 1/r = -r/3 + O(r^3)`). Thus the flat-chart operator is not the
  compact-quotient Laplace-Beltrami operator at finite r.

## 3. Compact-quotient analytic transfer verdict

The chart gluing is proved, but the full analytic transfer from the flat-chart Ritz
certificates to the compact quotient `SU(2)^3/SO(3)` remains `PROOF SKETCH WITH GAPS`.
The earlier cutoff-transfer argument is conditional on: (i) a globally well-defined
centre-invariant compact potential; the flat polynomial `W(V)=sum|v_i x v_j|^2` is not
a function on the compact quotient because the centre shift identifies boundary
spheres with -I (independent audits give the centre-invariant lift
`W_c=sum sin^2 r_i sin^2 r_j sin^2 gamma_ij`); (ii) quantitative operator/metric and
Gaussian-cutoff error budgets on a support strictly inside `|v_i|<pi` (the cutoff width
is constrained by the boundary at pi); (iii) Courant-Fischer dominance of the Ritz
margin. None of (i)-(iii) is closed here. The exact chart facts above are valid
ingredients for a future transfer theorem; they do not equate the flat R7/9 chart
operator with the compact quotient at finite radius.

## 4. Reproducibility and corruption tests

Pure Python 3 standard library, deterministic:
```
python3 certify_vnz.py                    # writes vnz_certificate.json (~15 s, 8 workers)
python3 verify_certificate.py --workers 8 --corrupt-run
python3 chart_gluing.py > chart_gluing.log
```
`verify.log`: certificate PASS (64 boxes, max V11 upper -2.2189887315536563);
corruption suite PASS (8/8): tampered upper bound, shifted box gap, dropped box,
tampered threshold, shrunk pi bracket, tampered tail constant, cos(pi) containment
self-test, and fresh-box sign self-test are all detected/handled. No floating point
enters any certified inequality (floats only propose trigonometric range-reduction
integers, afterwards verified by exact inequalities).

## 5. Consumer bridge and scope

The theorem upgrades the global `V_nz <= 0` statement from numerical grid evidence to
a machine-checkable `PROVED` certified computation in the reduced constant-mode model.
It supplies the missing sign premise for the canonical row-norm extension and for the
oscillation budget `Omega_nz = sqrt(3)*pi - Omega_1l = 3.37490394176...` (corner
bracket above), which is below the certified Ritz added-potential allowances in this
campaign (e.g. 6.528). It does not by itself prove the full global minimum location
(only sign and maximum are proved) and it makes no claim on nonzero-mode/noncommuting
determinants or on actual 4D SU(2) Wilson `(B^o)`, `(B_tun)`, `E` or mass gap, which
remain `OPEN`.

## External credit

No external 4D weak-coupling input is used. Prior internal seeds: the one-loop Ewald
formula and cell conventions, the certified Ritz/extension results, and the
compact-quotient transfer sketch; independent centre-invariance audit of the compact
lift is credited to the parallel campaign thread. No unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
