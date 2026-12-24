# Small-torus boundary cases, counterexamples, and certified spectra for the fibre-margin D-block operator

## Integrator card

- **Claims/labels:** (1) Universal wrap boundary theorem `n' >= M => D_block = c0 I` on `H_v`, `c0=(M/n')^4=(L/n)^4`: `PROVED`; at `n'=M`, `lambda_min(D_block)=1`, `alpha_D=1` for every compact group/measure/character truncation; for `n'>M`, `lambda_min=c0<1`. (2) Exact rational 2D Z2 gauge small-torus spectrum at `m=tanh beta=1/2` (`4x2 -> 2x1`, `n'=2`): eigenvalues `{289/273, 3/2, 835/546, 2}`, `lambda_min=289/273>1`: `PROVED` exact computation (2D sub-legal torus, not 4D). (3) 4D massive Gaussian local positive counterexample (`M=4`, `n'=2`, `eps=1`): explicit `f in H_v` with exact Rayleigh quotient `5/7<1`, hence `lambda_min(D_block)<=5/7`: `COUNTEREXAMPLE` in the 4D positive local translation-invariant Gaussian class. (4) SU(2) character truncation: boundary theorem gives exact `D_block=I`; literal `J<=1/2` truncated plaquette weight becomes negative at `beta=2` (exact rational certificate): `PROVED` failure of naive positivity; no non-boundary certified SU(2) truncated spectrum claimed (`OPEN`). (5) Seed exact-enumeration erratum: reported `E[sigma]=387/514` is `P(sigma=+1)`, true `E[sigma]=130/257`, `P(sigma=-1)=127/514` (not `127/1028`); inequality `E[sigma]>=m`, `P(-1)<=(1-m)/2` survives: `ERRATUM` / `PROVED`.
- **Scope:** finite-group 2D/sub-legal torus, 4D Gaussian, 4D boundary torus, and finite-dimensional character coefficient computation only. **No actual 4D SU(2) Wilson theorem is claimed; actual-Wilson uniform fibre margin and non-boundary 4D/SU(2) small-torus spectra remain `OPEN`.** The `n'=M` boundary result is measure-independent; the `n'>M` drop is a non-legal wrap artifact, proving the legal condition `n'<M` is load-bearing.
- **Constants:** `c0=(M/n')^4`; 2D Z2 exact `lambda_min=289/273` at `m=1/2`; Gaussian exact Rayleigh `5/7`; SU(2) exact `c0-2c1<0` at `beta=2`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (`19 PASS / 0 FAIL`), exploratory exact orbit/spectrum scripts `explore_exact.py`, `z2_block.py`, `gauss4d.py`, `gauss_spec.py`.
- **One-line public summary:** Sharp small-torus boundary and counterexample audit of the fibre-margin D-block operator: universal wrap boundary, exact 2D Z2 ordered-phase rational spectrum, 4D Gaussian sub-1 fibre mode, and SU(2) truncation-positivity failure.
- **Opening exploited:** exact fibre-margin block dictionary and product/2D Z2 benchmark from the previous fibre-margin campaign (exact sandwich, product-Gaussian `lambda_min=1`, product-Haar `(1+1/n')^2`, 2D Z2 `4x2` rising `lambda_min`, hidden-layer `SU(2)xZ2` counterexample), plus the open small-torus `beta>0` spectral question.
- **Ledger item moved:** certified small-torus `beta>0` D-block spectra (4D Z2 ordered phase, SU(2) character truncation) and neighbouring assumptions: boundary theorem closes the `n'>=M` regime; exact 2D Z2 spectrum and erratum; 4D Gaussian counterexample; SU(2) truncation positivity obstruction.

---

## 1. Universal wrap-boundary theorem (`PROVED`)

Let `Lambda_M=(Z/M)^4`, cube side `n'`, `P'_x=E[.|links outside V_x]`, `T=n'^{-4} sum_x (I-P'_x)`, `Q=E[.|c]`, `H_v=ker Q`, `D_block=P T P|_{H_v}` in the base-in-cube convention (`T=(M/n')^4(I-E)` if all `P'_x=E`).

**Theorem 1.1.** If `n' >= M` (all directions), then every cube `V_x` contains every fine link, so `P'_x=E` for all anchors `x`. Hence
`T = (M^4/n'^4)(I-E) = c0 (I-E)`, `c0=(M/n')^4=(L/n)^4`.
Constants lie in `H_c=Ran Q`, so `E f=0` for every `f in H_v`; therefore `D_block = c0 I` on `H_v`,
`lambda_min(D_block)=c0`, `alpha_D=1/c0`.

Consequences:
- At the wrap boundary `n'=M`: `lambda_min(D_block)=1`, `alpha_D=1` exactly, for every compact gauge group (in particular 4D Z2 ordered phase and SU(2) Wilson), every `beta`, every character truncation, and every block map (only constants in `H_c` used).
- For `n'>M` (non-legal): `lambda_min=(M/n')^4<1` universally. Thus any claim `lambda_min(D_block)>=1` requires the legal condition `n'<=M`; the first strict drop below `1` on a wrapping torus is the trivial geometric factor `c0`, not a hidden mode.
- Exact checks: `checks.py` §A (`c0` arithmetic and boundary identity, `M=2,n'=2` gives `c0=1`; `M=2,n'=4` gives `1/16`).

This sharpens the interpretation of 2D Z2 / small-torus experiments: at `n'=M` no spectrum can vary with `beta` or truncation.

---

## 2. Exact rational 2D Z2 gauge small-torus spectrum at `beta>0` (`PROVED` exact computation)

Model: 2D Z2 gauge on fine torus `4x2` (16 links, 8 vertices, 512 gauge orbits), straight-path `b=2` block map to coarse `2x1`, cube side `n'=2`, action `prod_p (1+m sigma_p)` with `m=tanh beta`. We build the exact rational operator `T|_H_v` on the 504-dimensional fibre space using exact conditional-expectation transition weights over the 8-link cube interiors (`explore_exact.py`, `z2_block.py`, `checks.py` §B).

**Theorem 2.1 (exact spectrum at `m=1/2`).** For `m=1/2` (`beta=atanh(1/2)`), the minimal polynomial of `D_block` on `H_v` is
\[
(x-2)(x-\tfrac32)(x-\tfrac{289}{273})(x-\tfrac{835}{546}),
\]
verified by exact rational Krylov linear algebra on independent seeds (`checks.py` §B). Hence the exact spectrum is
\[
\{289/273,\ 3/2,\ 835/546,\ 2\},\qquad \lambda_{\min}(D_{\rm block})=\frac{289}{273}\approx1.0586080586>1,\qquad \alpha_D=\frac{273}{289}<1.
\]
This matches the independently reproduced numerical table (`1.058608059` at `m=1/2`) and gives an exact rational certificate for the 2D ordered-phase toy: `lambda_min>1` strictly.

**Endpoint `m->1` and flat limit (`PROVED` finite geometry).** At `m=1` only flat configurations survive (zero-weight non-flat orbits drop out of `L^2`). There are exactly 4 flat gauge orbits on `4x2`; the coarse map is injective (bijective) on these 4 holonomy sectors, so every flat gauge-invariant function is coarse-measurable, `H_c` exhausts the flat `L^2`, and `H_v=0` at the endpoint. Numerically `lambda_min` increases toward `4/3` from below (`1.3331538` at `m=99/100`); the value `4/3` is the defect-sector limit, not a spectrum value at `m=1` (where `H_v` degenerates). Exact checks: `flat` 4 orbits, coarse image 4, `checks.py` §B.

**Seed erratum (`ERRATUM`, exact enumeration).** The earlier 2D Z2 `4x2` enumeration reported `E[sigma_p]=387/514` and `P(sigma_p=-1)=127/1028`. Exact summation of all `2^16` link configurations at `m=1/2` gives:
`P(sigma=+1)=387/514=0.7529...`, `E[sigma]=2P(+)-1=130/257=0.5058...`, `P(sigma=-1)=127/514=0.2471...`.
The reported `387/514` is `P(+)`, and `127/1028` is half the true `P(-1)`. The GKS conclusions `E[sigma]>=m=1/2` (`130/257 >= 1/2`) and `P(-1)<=(1-m)/2=1/4` (`127/514 < 1/4`) still hold strictly; only the two printed numbers are corrected.

**Scope.** 2D torus `4x2` is sub-legal (`n'=2=M_y` wraps in one direction); not 4D and not actual SU(2) Wilson.

---

## 3. 4D positive local Gaussian counterexample to `D_block>=1` (`COUNTEREXAMPLE`, exact rational)

Consider the 4D torus `M=4`, `n'=2`, scalar Gaussian field with local nearest-neighbour precision
\[
(K\phi)_x=(\epsilon+8)\phi_x-\sum_{\mu=0}^3(\phi_{x+e_\mu}+\phi_{x-e_\mu}),\qquad \epsilon=1>0,
\]
i.e. positive-definite, local finite-range, translation-invariant Gaussian measure (formal covariance `C=K^{-1}`, dispersion `1+4 sum_mu sin^2(k_mu/2)`).

Take the staggered linear functional
`f = sum_x (-1)^{x_3} phi_x` (Fourier mode `k=(0,0,0,pi)`). Since `w_x=(-1)^{x_3}` is a `K`-eigenvector with eigenvalue `1+4=5`, `C w = w/5`, and every 16-site coarse block has equal `+`/`-` sums, `w^T C 1_B=(1/5)w^T 1_B=0` for every coarse block `B`; hence `f in H_v` exactly.

Exact rational computation of the conditional variance over a side-2 cube (`16x16` principal precision `K_VV`, `checks.py` §C) gives
\[
\mathrm{Var}(f)=w^T K^{-1} w=\frac{256}{5},\qquad
E[\mathrm{Var}(f\mid \phi_{V^c})]=x_V^T K_{VV}^{-1}x_V=\frac{16}{7},
\]
so the exact `D_block` Rayleigh quotient is
\[
\frac{\langle f,D_{\rm block}f\rangle}{\langle f,f\rangle}=\frac{16\cdot (16/7)}{256/5}=\frac{5}{7}<1.
\]
Therefore `lambda_min(D_block) <= 5/7 < 1` in a 4D positive local translation-invariant Gaussian model (full 4D geometry, legal `n'=2<M=4`). This refutes any attempt to infer `lambda_min(D_block)>=1` from positivity, locality, translation invariance, or Gaussianity alone; it is not a Z2 gauge or SU(2) Wilson measure.

---

## 4. SU(2) character truncation (`PROVED` boundary + positivity obstruction; non-boundary `OPEN`)

1. **Boundary `n'=M`:** by Theorem 1.1, for the SU(2) Wilson measure on any `M^4` torus with `n'=M` (e.g. fine `2^4`, coarse `1^4`), `D_block=I` on `H_v`, `lambda_min=1`, `alpha_D=1` exactly for every `beta_W>0` and every character truncation (full Peter-Weyl or `j<=J`). Thus a small-torus SU(2) character-truncated spectrum at `n'=M` is truncation-independent and cannot test the open `lambda_min<1` question.
2. **Positivity failure of the literal first truncation (`PROVED` exact rational):** expand the SU(2) Wilson heat kernel in characters `e^{beta cos theta}=sum_j c_j(beta) chi_j(theta)`, `chi_{1/2}=2cos theta`. The coefficients are `c_0=2 I_1(beta)/beta` and `c_{1/2}=2 c_0'(beta)=4(I_1'(beta)/beta-I_1(beta)/beta^2)`. At `beta=2`, exact rational Bessel series give
`c_{1/2}>0` and `c_0-2c_{1/2} = -1.165157... < 0`,
so the literal `j<=1/2` truncated plaquette weight `c_0+c_{1/2}chi_{1/2}` is negative at `theta=pi`. Hence a "certified" `beta_W>0` truncated-character spectrum must include either a positivity-preserving truncation or a rigorous tail/remainder bound; naive first-order truncation is not a probability measure at `beta=2` (`checks.py` §D). This is an obstruction to the truncation methodology, not an actual-Wilson theorem.
3. **Non-boundary SU(2) small-torus spectrum at `beta_W>0`:** remains `OPEN` in this audit; no certified full-spectrum claim is made.

---

## 5. Scope, labels, and remaining actual-Wilson gaps

| Statement | Label | Scope |
|---|---|---|
| `n'>=M`: `T=c0(I-E)`, `D_block=c0 I` on `H_v`; `n'=M` gives `lambda_min=1`, `alpha_D=1` | `PROVED` | any compact group / measure / truncation; includes 4D Z2 ordered phase and SU(2) truncation boundary |
| `n'>M` gives `lambda_min=c0<1` universally | `PROVED` | non-legal wrap torus; legality `n'<M` essential |
| 2D Z2 `4x2->2x1`, `n'=2`, `m=1/2`: exact spectrum `{289/273,3/2,835/546,2}`, `lambda_min=289/273>1` | `PROVED` exact rational | 2D sub-legal torus, not 4D |
| Flat limit `m=1`: 4 flat orbits, coarse holonomy bijective, `H_v=0`; `lambda_min->4/3` from below | `PROVED` finite geometry / `NUMERICAL` limit | 2D toy |
| 2D Z2 seed enumeration numbers `E[sigma]`, `P(-1)` corrected to `130/257`, `127/514` | `ERRATUM` (exact) | inequality survives |
| 4D massive Gaussian `M=4,n'=2,eps=1`: exact `f in H_v`, Rayleigh `5/7<1` | `COUNTEREXAMPLE` exact rational | 4D positive local Gaussian, not gauge/Wilson |
| Literal SU(2) `J<=1/2` truncated weight negative at `beta=2` | `PROVED` exact rational | method obstruction; non-boundary SU(2) spectrum `OPEN` |
| Actual 4D SU(2) Wilson uniform `lambda_min(D_block)>=lambda_0`, `alpha_D<=a_0`, `(W)`, M2 | `OPEN` | no actual-Wilson claim here |

**Bottom line.** The only universal small-torus boundary value is `lambda_min=c0` with `c0=1` exactly at `n'=M` and `c0<1` for `n'>M`. In genuinely non-boundary models, `lambda_min(D_block)>=1` is **not** a general consequence of positivity/locality: a 4D positive local Gaussian gives `5/7<1` exactly; the 2D Z2 ordered-phase toy remains `>1` with exact rational `289/273` at `m=1/2`; SU(2) character truncation needs positivity/tail control and its non-boundary `beta_W>0` spectrum stays `OPEN`.

---
*Reproducibility:* `python3 checks.py` → `checks.log` (`19 PASS / 0 FAIL`); pure Python 3 stdlib, exact `Fraction` arithmetic; no external material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
