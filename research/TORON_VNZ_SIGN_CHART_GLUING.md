# Global sign of the torus biharmonic remainder, boundary chart gluing, and a compact-quotient transfer obstruction

**Integrator card**

- **Claims / labels.** (1) `PROVED-CONDITIONAL` / `PROOF SKETCH WITH GAPS`: the global sign `V_nz(d) = U_1l(d) - 2*pi*|d| <= 0` on the fundamental Weyl/Voronoi cell `C = [0,1/2]^3` is reduced by an exact heat-kernel identity to one explicit lattice-Gaussian comparison (Lemma T below, numerically verified, not yet proved analytically). (2) `PROVED`: boundary-chart collapse/gluing facts and exact Haar/flat density ratios, with normalization clarified (`64/pi^6` is the chart-normalized bound; the literal unnormalized density ratio is `8/pi^12`). (3) `PROVED` obstruction: the flat-chart operator is not a bounded perturbation of the compact-quotient Laplace-Beltrami operator (first-order drift diverges at `|v_i| -> pi`), so no compact-quotient analytic transfer follows from the flat Ritz certificate without a new cutoff/domain-decomposition estimate; the transfer itself remains `OPEN`. (4) `NUMERICAL`: independent Ewald grid/random sign scan, gradient scan below `2*pi`, and theta-margin scan.
- **Scope.** Reduced constant-mode / commuting-holonomy one-loop torus model and the compact adjoint holonomy quotient `SU(2)^3/SO(3)`. No actual 4D SU(2) Wilson, `(B°)`, `(B_tun)`, `E`, or mass-gap claim is made; those remain `OPEN`.
- **Constants.** `Omega_1l = U_1l(1/2,1/2,1/2) = 2.066494150941562...`; `sqrt(3)*pi = 5.441398092702653...`; `V_nz(corner) = Omega_1l - sqrt(3)*pi = -3.374903941761091...`; normalized Haar/flat triple lower bound `64/pi^6 = 0.066570334...`; literal triple density ratio `8/pi^12 = 8.655486...e-6`; radial drift at `r=pi/2`: `2(cot r - 1/r) = -4/pi = -1.273239544...`.
- **Files.** `checks.py` (pure Python 3 stdlib, deterministic) -> `checks.log` (**20 PASS / 0 FAIL**). `probe.py`, `grad_probe.py`, `grad_scan.py`, `grad_near.py`, `parts_probe.py`, `theta_probe.py`, `star_probe.py`, `oneD_probe.py`, `lapF_probe.py`, `ref_vnz.py` are exploratory logs/scripts; `checks.py` reproduces all reported numbers.
- **Public one-line summary.** An exact heat-kernel reduction isolates the missing global sign lemma for the torus biharmonic remainder; chart gluing is pinned down with exact density constants, and the naive flat-to-compact quotient transfer is obstructed by a singular boundary drift.
- **Opening exploited.** Prior torus Green-function/`V_nz` analysis where the global range `V_nz <= 0` was only numerical and the flat-to-compact transfer was left as a proof sketch (radial-clipping extension, `C^1` strictness, chart-density and Ritz margins).
- **Ledger item moved.** Global `V_nz` sign on the fundamental Voronoi cell, compact-quotient analytic transfer, and boundary chart gluing: sign reduced to one explicit open lattice-theta lemma (previously an unstructured numerical gap); gluing settled; naive compact transfer disproved as a bounded-perturbation route.

---

## 1. Setup and exact identities

Let `d in C = [0,1/2]^3` and
\[
U_{1\ell}(d)=\frac{1}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}\frac{1-\cos(2\pi m\cdot d)}{|m|^4},\qquad
V_{nz}(d)=U_{1\ell}(d)-2\pi |d|.
\]
Because `U_1l` is 1-periodic and even in each coordinate, `2*pi*|d|` on `C` is the single-valued periodic subtraction `2*pi*dist(d,Z^3)`; `V_nz(0)=0` and `V_nz(1/2,1/2,1/2)=Omega_1l - sqrt(3)*pi = -3.374903941761091...`.

Define the periodic heat theta
\[
\theta_d(t)=\sum_{m\in\mathbb Z^3}e^{-t|m|^2}e^{2\pi i m\cdot d},\qquad t>0.
\]
Since `1-|m|^{-4}`-weighted cosine series integrate against `t e^{-t|m|^2}`, for `d != 0`,
\[
U_{1\ell}(d)=\frac{1}{\pi^2}\int_0^\infty t\bigl(\theta_0(t)-\theta_d(t)\bigr)\,dt,
\]
and the standard Gaussian integral gives
\[
2\pi |d|=\frac{1}{\pi^2}\int_0^\infty t\Bigl(\frac{\pi}{t}\Bigr)^{3/2}
\bigl(1-e^{-\pi^2|d|^2/t}\bigr)\,dt.
\]
Hence, pointwise for `d in C`,
\[
V_{nz}(d)=\frac{1}{\pi^2}\int_0^\infty t\Bigl[\theta_0(t)-\theta_d(t)
-\Bigl(\frac{\pi}{t}\Bigr)^{3/2}\bigl(1-e^{-\pi^2|d|^2/t}\bigr)\Bigr]\,dt. \tag{1}
\]
Both sides are absolutely convergent at `t -> 0` and `t -> infinity`.

**Poisson reduction (`PROVED`).** Put `a = pi^2/t`. Poisson summation gives
\[
\theta_d(t)=\Bigl(\frac{\pi}{t}\Bigr)^{3/2}\sum_{n\in\mathbb Z^3}e^{-a|n-d|^2}.
\]
Substituting into the bracket in (1) yields the exact identity
\[
V_{nz}(d)=-\sqrt{\pi}\int_0^\infty a^{-3/2}\,\Delta(a,d)\,da, \tag{2}
\]
where
\[
\Delta(a,d):=\sum_{n\in\mathbb Z^3\setminus\{0\}}\Bigl(e^{-a|n-d|^2}-e^{-a|n|^2}\Bigr). \tag{3}
\]
(Equivalently, (2) is the regularized image sum `2*pi*sum_{n!=0}(|n-d|-|n|)`.) Since `a^{-3/2} > 0`, we obtain the exact sufficient - and, by the displayed identity, equivalent - criterion
\[
\boxed{\ \Delta(a,d)\ge 0\quad\text{for all }a>0,\ d\in C\ }\tag{T}
\]
which implies `V_nz(d) <= 0` on `C`, with equality at `d=0`.

Using Poisson in the other direction (or expanding `theta` at `d` and `0`), (T) is equivalent to the explicit lattice-sine inequality
\[
1-e^{-a|d|^2}\ \ge\ 2\Bigl(\frac{\pi}{a}\Bigr)^{3/2}
\sum_{m\in\mathbb Z^3\setminus\{0\}} e^{-\pi^2|m|^2/a}\sin^2(\pi\,m\cdot d). \tag{T'}
\]
Both forms separate the small-distance cusp cancellation: the leading quadratic terms of (T') agree exactly in the continuum limit, and the sign is governed by the next lattice correction (this is the same cancellation seen numerically in `V_nz(d) = -5.9424|d|^2 + O(|d|^3)` near the origin).

**Status of Lemma T.** `PROOF SKETCH WITH GAPS` / `PROVED-CONDITIONAL`. We did not complete an analytic proof of (T) for all `a,d`. The exact equivalence (2)-(3) is new as a reduction: it isolates a single positive-term lattice-Gaussian comparison on nonzero sites, replacing the unproved global Lipschitz/range claim. `checks.py` verifies:
- the product factorization of (3),
  \[
  \sum_{n\ne0}e^{-a|n-d|^2}=\prod_{i=1}^3 S(d_i)-e^{-a|d|^2},\qquad
  S(x)=\sum_{n\in\mathbb Z}e^{-a(n-x)^2},
  \]
  and the inequality margin on a grid/random scan of `(a,d)` gives minimum `3.013e-4 > 0` over the tested points (`a in {0.05,...,20}`, 100 random `d in C` per `a`, Poisson form (T') with modes up to `|m_i|<=5`).
- A direct Ewald grid (`N=10`, 1331 points) gives `max V_nz = 0.0` at `(0,0,0)` and `min V_nz = -3.374903942` at the corner; 60 random interior points give `max V_nz = -3.81e-2 < 0`.

**Remaining proof target (explicit).** Prove (T), e.g. by showing that `d=0` is a minimum of `d -> sum_{n!=0} e^{-a|n-d|^2}` on `C` for every `a>0` (equivalently, monotonicity in each coordinate of `prod_i S(d_i)-e^{-a|d|^2}`), or by proving (T') via the 1D theta product and a sharp bound on its increments. This is now a standalone 1D-product/lattice inequality; no compact-quotient or Ritz input is needed for it.

---

## 2. Boundary chart gluing (`PROVED`)

1. **Exponential chart.** For `v in su(2) ~ R^3`, `exp(i v.sigma)=cos|v| I + i sin|v| (v/|v|).sigma`. On `|v|<pi` this is a diffeomorphism onto `SU(2)\{-I}`; at `|v|=pi`, `cos pi=-1` and `sin pi=0`, so the entire boundary sphere `S^2` collapses to the single point `-I` (checked exactly for coordinate and diagonal unit vectors in `checks.py`). Thus the flat open chart `{||v_i||<pi}/SO(3)` is open dense in `SU(2)^3/SO(3)`, with boundary strata glued by sphere-to-point collapse independently in each factor.
2. **Haar/flat density.** In exponential coordinates on one `SU(2)` factor,
   \[
   d\mu_{\rm Haar}(v)=\frac{1}{2\pi^2}\Bigl(\frac{\sin r}{r}\Bigr)^2 dv,\qquad r=|v|.
   \]
   Since `sin r/r` decreases on `[0,pi]` and equals `2/pi` at `r=pi/2`, on `r<=pi/2` its square lies in `[4/pi^2,1]`. Hence the chart-normalized triple density ratio lies in
   \[
   \Bigl[\frac{64}{\pi^6},\,1\Bigr]=[0.066570334\ldots,1].
   \]
   **Normalization clarification:** the literal unnormalized density relative to flat Lebesgue is `(2*pi^2)^{-3}(sin r/r)^6`; its lower bound on `|v_i|<=pi/2` is
   \[
   \frac{8}{\pi^{12}}=8.655486\ldots\times 10^{-6},
   \]
   not `64/pi^6`. The quoted `64/pi^6` is correct only after dividing by the chart's constant normalization factor `(2*pi^2)^{-3}` (equivalently, as a ratio relative to the value at the origin). Both numbers are checked exactly in `checks.py`.
3. **SO(3) invariance core.** The simultaneous conjugation action is `V -> R V` with `R in SO(3)`; invariants are generated by the six entries of `G = V V^T` and (in the local exponential chart) the pseudoscalar `d = det V`, with relation `d^2 = det G`; on commuting triples `G=alpha alpha^T` is rank one, so the diagonal entries `G_ii=|v_i|^2` are required to recover `V_nz`. Boundary charts agree with the sphere collapse above; the pseudoscalar `det V` flips under a boundary transition, which is harmless only for functions supported in the injectivity ball `|v_i|<pi`.

These settle the topological/metric boundary-chart gluing component of the target. They do not by themselves prove analytic transfer of the flat-chart spectrum to the compact quotient.

---

## 3. Compact-quotient analytic transfer: sharp obstruction (`PROVED` obstruction; transfer `OPEN`)

Let `L_f = -Delta_V` be the flat 9D Laplacian on the exponential chart and `L_c` the Laplace-Beltrami operator of the compact quotient `SU(2)^3/SO(3)`. In exponential coordinates on one `SU(2)` factor, the radial parts for a function `f(r)` are
\[
\Delta_{\rm LB}f=f''+2\cot r\,f',\qquad \Delta_{\rm flat}f=f''+\frac{2}{r}f',
\]
so
\[
(\Delta_{\rm LB}-\Delta_{\rm flat})f=2\Bigl(\cot r-\frac{1}{r}\Bigr)f'. \tag{4}
\]
The drift coefficient `2(cot r - 1/r)` vanishes at `r=0` (so it is a lower-order, smooth perturbation in the interior) but diverges as
\[
2\Bigl(\cot r-\frac{1}{r}\Bigr)=-\frac{2}{\pi-r}+O(1)\qquad(r\to\pi^-).
\]
At `r=pi/2` it equals `-4/pi = -1.273239544...` (exact check in `checks.py`). Consequently the difference of operators is **not relatively bounded** on the compact quotient, and the flat-chart Ritz operator cannot be compared to the compact-quotient operator by an operator-norm or bounded-perturbation estimate. Any transfer proof must instead use a genuine cutoff/domain-decomposition/Neumann-bracketing argument with a quantitative tail/kinetic budget at the specific `beta` window.

What remains true (`PROVED` local statements):
- trial functions compactly supported in the injectivity chart `|v_i|<pi` are admissible local sections, so the flat-chart Ritz bound applies to the Dirichlet problem on the chart and gives a lower-bound inequality on that truncated domain;
- the boundary collapse and normalized density bounds above control the measure distortion on the region `|v_i|<=pi/2`, but the `|v_i| in (pi/2,pi)` collar carries the singular first-order drift (4), exactly where the flat Ritz trial Gaussian `e^{-a Tr G}` has non-negligible mass unless a cutoff is introduced;
- therefore the previously advertised compact-quotient analytic transfer below the flat-chart threshold remains **OPEN**: it is not proved by chart gluing alone, and the naive "chart-change perturbation" route is obstructed by (4). A new explicit cutoff estimate (or a direct compact-domain trial family) is required.

This is a sharp obstruction to the transfer method, not a counterexample to the sign lemma or to actual 4D Wilson statements.

---

## 4. Numerical and reproducibility log

`checks.py` (pure Python 3 stdlib; deterministic; runs in a few seconds) reports **20 PASS / 0 FAIL**:
- exact Pauli boundary collapse, Haar chart-normalized lower bound `64/pi^6`, literal unnormalized lower bound `8/pi^12`, radial drift at `r=pi/2` equals `-4/pi` and diverges at `r -> pi`;
- Ewald reference values (`V_nz(0)=0`, `V_nz(1/2,0,0)=-1.536351679`, `V_nz(1/2,1/2,0)=-2.549270743`, corner `-3.374903942`), grid sign scan (`max 0` at origin, `min -3.374903942` at corner), random sign scan (`max -3.81e-2`);
- Ewald gradient scan on 80 random interior points gives `max |grad U_1l| = 4.472 < 2*pi` (this is a numerical check only; earlier wider exploratory scans gave up to `5.77 < 2*pi`, ratio `0.919` in `grad_probe.py`, with the supremum approached as `r -> 0` where `grad U -> 2*pi u`);
- theta-comparison margin (T') positive on scan with minimum `3.013e-4`; 1D product inequality at a sample point has positive margin `1.038e-1`.

**Label summary.** `PROVED`: exact heat-kernel identity (2)-(3), equivalence to (T'), chart diffeomorphism/boundary collapse, Haar/flat density ratios and normalization, radial Laplace-Beltrami drift and unbounded boundary divergence. `PROVED-CONDITIONAL` / `PROOF SKETCH WITH GAPS`: `V_nz<=0` on `C` conditional on Lemma (T). `NUMERICAL`: sign/gradient/theta scans. `OPEN`: proof of Lemma (T); compact-quotient analytic transfer; actual 4D SU(2) Wilson `(B°)/(B_tun)/E`/mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
