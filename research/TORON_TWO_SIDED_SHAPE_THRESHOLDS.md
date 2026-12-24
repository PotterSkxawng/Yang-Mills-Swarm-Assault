# Two-sided anisotropic shape threshold for the toron one-loop potential, prolate erratum, and anisotropic flux-sector transitions

**Date:** 2026-12-24

**Labels:** `PROVED`, `NUMERICAL`, `COUNTEREXAMPLE`, `ERRATUM`, `OPEN`. All statements concern the reduced constant-mode / continuum one-loop holonomy model and exact free-rotor flux-sector traces unless explicitly labeled. **Actual 4D SU(2) Wilson flux gaps, twisted spectra, `(B^\circ)`/`(B_{\rm tun})`/`E`, and the mass gap remain `OPEN`; no actual-Wilson theorem is claimed.**

## 1. Summary

1. **`PROVED` (analytic asymptotics).** For the rectangular principal box `L=(1,1,r)`, `T=1/2`, and every `\beta>0`, the difference `D_\beta(r)=\Omega_{1\ell}(1,1,r;1/2)-\Omega_{\rm crit}^{\rm shape}(\beta;(1,1,r),1/2)` diverges to `+\infty` both as `r\downarrow0` (thin torus) and as `r\to\infty` (prolate torus). Thus the one-loop holonomy oscillation exceeds the shape-dependent free-rotor threshold at **both** anisotropic extremes. For the two-equal-side family `L=(1,r,r)` the same conclusion holds with quadratic prolate growth `\Omega_{1\ell}\ge \pi^2 r^2/24`.
2. **`PROVED` (rigorous interval selection).** At `\beta=1` the crossings are bracketed by rational interval Ewald/theta computations: `r_-(1)\in(0.3439,0.3440)`, `r_+(1)\in(14.75,14.76)` for `L=(1,1,r)`, and `r_+^{(2)}(1)\in(5.752,5.753)` for `L=(1,r,r)`. Away from both ends the inequality reverses; dense-grid sign checks give `D_1(r)<0` on the interior window (`NUMERICAL` uniqueness support).
3. **`ERRATUM` / `COUNTEREXAMPLE`.** The earlier one-sided exclusion criterion "aspect ratio `<0.344` at `\beta=1` implies the one-loop oscillation beats the shape threshold" is false in the prolate direction. Explicit counterexample: `L=(1,1,5)` has aspect `0.2<0.344`, but `\Omega_{1\ell}=4.789267<12.909622=\Omega_{\rm crit}^{\rm shape}`. The prolate exclusion begins at aspect `1/r_+(1)=0.067784\ldots` (and `1/r_+^{(2)}(1)=0.173825\ldots` for the two-equal-side family), not at `0.344`.
4. **`PROVED` (anisotropic flux-sector competition).** With `P=\prod_j S_0(y_j)`, `R(y)=e^yS_1(y)/S_0(y)>1`, `Q_e=\prod_{j:e_j=1}R(y_j)` and `y_j=TL_j^2/(2\beta V)`, the exact identity `\theta_e^{\rm exc}-\theta_0^{\rm exc}=\frac12[P(Q_e-1)-1]` implies: zero flux is the unique cheapest electric-flux vacuum sector iff `\min_j P(R(y_j)-1)\ge1`; higher-weight sectors never beat all weight-one sectors. At the isotropic cube this recovers the known zero-flux-cheapest result, but on anisotropic tori it **fails**: `L=(1,1,0.5)` gives `\theta_{(0,0,1)}^{\rm exc}-\theta_0^{\rm exc}=-0.230275`, `L=(1,1,5)` gives `\theta_{(0,1,0)}^{\rm exc}-\theta_0^{\rm exc}=-0.091891`, and `L=(1,2,2)` gives `\theta_{(1,0,0)}^{\rm exc}-\theta_0^{\rm exc}=-0.140799`. The minimizing vacuum places a unit electric flux along a shortest spatial side.
5. **`NUMERICAL` (flux-vacuum shape window).** At `\beta=1`, zero flux is the cheapest sector only on a bounded shape window: for `L=(1,1,r)`, `r\in(0.751480,2.280328)`; for `L=(1,r,r)`, `r\in(0.597508,1.475468)`.

## 2. One-loop potential and shape threshold

For `L=(L_1,L_2,L_3)`, `V=L_1L_2L_3`, `T>0`, `d=\alpha/\pi\in\mathbb R^3/\mathbb Z^3`, the continuum one-loop charged-gluon holonomy potential and its exact extrema are
\[
U_T(d;L)=\frac{2TV}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}
\frac{1-\cos(2\pi m\cdot d)}{(m_1^2L_1^2+m_2^2L_2^2+m_3^2L_3^2)^2},
\qquad
\Omega_{1\ell}(L,T)=\max_d U_T(d;L)=U_T(\tfrac12,\tfrac12,\tfrac12;L)
\]
\[
=\frac{4TV}{\pi^2}\sum_{\substack{m\in\mathbb Z^3\setminus\{0\}\\ m_1+m_2+m_3\ {\rm odd}}}
\frac{1}{(m_1^2L_1^2+m_2^2L_2^2+m_3^2L_3^2)^2}.
\]
The free-rotor shape threshold is
\[
\theta_{\rm free}^{\rm shape}(\beta;L,T)=\frac12\Bigl(\prod_{j=1}^3\theta_3(\tau_j)-1\Bigr),
\qquad \tau_j=\frac{T L_j^2}{2\beta V},
\qquad
\Omega_{\rm crit}^{\rm shape}(\beta;L,T)=\max\Bigl(0,\log\frac{\theta_{\rm free}^{\rm shape}}{\delta}\Bigr),
\]
with `\delta=e^{1/8192}-1=1.2207776338\times10^{-4}`. Set `D_\beta(L)=\Omega_{1\ell}(L,1/2)-\Omega_{\rm crit}^{\rm shape}(\beta;L,1/2)`.

### 2.1 Prolate limit `r\to\infty`

For `L=(1,1,r)`, `T=1/2`: `\Omega_{1\ell}=G\,r+\pi/(3r)+O(e^{-\pi r})`, where `G=\beta_D(2)=0.915965594177218\ldots` is Catalan's constant. On the free side `\tau_1=\tau_2=1/(4\beta r)`, `\tau_3=r/(4\beta)`, so `\theta_3(\tau_1)\sim\sqrt{4\pi\beta r}`, `\theta_3(\tau_3)\to1`, hence `\theta_{\rm free}^{\rm shape}\sim2\pi\beta r` and
\[
\Omega_{\rm crit}^{\rm shape}=\log\frac{2\pi\beta r}{\delta}+O(r^{-1/2}),\qquad
D_\beta(1,1,r)=G\,r-\log r-\log\frac{2\pi\beta}{\delta}+O(1)\to+\infty .
\]
For every `\beta>0` there is a prolate crossing `r_+(\beta)` with `D_\beta>0` for all `r>r_+(\beta)`.

### 2.2 Thin limit `r\downarrow0`

`\Omega_{1\ell}=\pi^2/(24r^3)+Z_2(3/2)/(2\pi)+O(r^{-1}e^{-\pi/r})` with `Z_2(3/2)/(2\pi)=1.437745544887643\ldots`; `\tau_1=\tau_2=1/(4\beta r)\to\infty`, `\tau_3=r/(4\beta)\to0`, so `\theta_{\rm free}^{\rm shape}\sim\sqrt{\pi\beta/r}` and `\Omega_{\rm crit}^{\rm shape}=\frac12\log(1/r)+\log(\sqrt{\pi\beta}/\delta)+O(\sqrt r)`. Therefore `D_\beta\to+\infty` as `r\downarrow0` for every `\beta>0`, giving a thin crossing `r_-(\beta)`.

### 2.3 Two-equal-side family `L=(1,r,r)`

For `r\to\infty`: `\tau_1=1/(4\beta r^2)\to0`, `\tau_2=\tau_3=1/(4\beta)`, so `\theta_{\rm free}^{\rm shape}=\Theta(r)` and `\Omega_{\rm crit}^{\rm shape}=\log r+O(1)`, while the `m_2=m_3=0` sector yields `\Omega_{1\ell}\ge (r^2/\pi^2)\,2\sum_{m_1\ {\rm odd}}m_1^{-4}=\pi^2r^2/24`; hence `D_\beta(1,r,r)\to+\infty` quadratically. For `r\downarrow0`, `\Omega_{\rm crit}^{\rm shape}\sim\log r+\mathrm{const}` and the two-thin asymptotic drives `\Omega_{1\ell}` faster, so `D_\beta\to+\infty` again.

### 2.4 Certified brackets at `\beta=1` and tables

`certify.py` evaluates `D_1` in outward-rounded 55-digit Decimal interval arithmetic with explicit real/dual Ewald tails, theta-series tails, rigorous `\mathrm{erfc}` bounds, an exact rational Machin bracket for `\pi`, and an exact rational Taylor bracket for `\delta`. It certifies (`certify.log`):
- `D_1(3439/10000)=+0.00855899403(1)>0`, `D_1(3440/10000)=-0.00040398563(1)<0` ⇒ `r_-(1)\in(0.3439,0.3440)`;
- `D_1(59/4)=-0.002189068(1)<0`, `D_1(369/25)=+0.006360935(1)>0` ⇒ `r_+(1)\in(14.75,14.76)`;
- `D_1(719/125)=-0.00405479(1)<0`, `D_1(5753/1000)=+0.00045848(1)>0` ⇒ `r_+^{(2)}(1)\in(5.752,5.753)`;
- `\Omega_{1\ell}(1,1,1;1/2)\in[2.066494150934,\ 2.066494151004]`, bracketing the exact `2.06649415094156\ldots`.

Continuity of `D_1` (uniform Ewald convergence) then gives a root in each interval. Independent high-precision float evaluation (`checks.py`, `Qmax=48, smax=64`) places them at `r_-(1)=0.343995490\ldots`, `r_+(1)=14.752560341\ldots`, `r_+^{(2)}(1)=5.752898423\ldots`. Interior grids give `D_1<0` for `r\in[0.35,14.7]` and for `r\in[0.4,5.7]` in the second family (`NUMERICAL` uniqueness support).

| `\beta` | `r_-(\beta)` | `r_+(\beta)` |
|---:|---:|---:|
| 0.1 | 0.395502784 | 11.857815387 |
| 0.2 | 0.378981657 | 12.740856546 |
| 0.4 | 0.362289211 | 13.592885880 |
| 0.5 | 0.357346776 | 13.864982493 |
| 1.0 | 0.343995490 | 14.752560341 |
| 2.0 | 0.332854507 | 15.807858465 |
| 5.0 | 0.320279129 | 17.352687881 |
| 10.0 | 0.311954905 | 18.528073935 |

**Counterexample to the aspect criterion.** `L=(1,1,5)` has aspect `0.2<0.344`, yet `\Omega_{1\ell}=4.789267<12.909622=\Omega_{\rm crit}^{\rm shape}`, so the earlier "aspect `<0.344` ⇒ beats threshold" criterion is false on the prolate side. At `\beta=1` the one-loop oscillation beats the all-sector shape threshold precisely on `r<r_-(1)` and `r>r_+(1)` (numerically), i.e. for aspect ratios below `0.343995\ldots` or below `1/r_+(1)=0.067784\ldots`.

## 3. Anisotropic flux-sector competition

In the reduced principal-box model the eight centre electric-flux sectors `e\in\mathbb Z_2^3` have plane-wave momenta `m\equiv e\pmod2` and free traces (Weyl-quotiented)
\[
Z_0=\frac12(P+1),\qquad Z_e=\frac12\prod_{j=1}^3 S_{e_j}(y_j)\quad(e\ne0),
\]
where `y_j=TL_j^2/(2\beta V)`, `S_0(y)=\sum_{m\ {\rm even}}e^{-ym^2}`, `S_1(y)=\sum_{m\ {\rm odd}}e^{-ym^2}`, `P=\prod_jS_0(y_j)`. With sector ground energies `E_e^{\rm free}=\sum_{j:e_j=1}y_j` and excited traces `\theta_e^{\rm exc}=Z_e e^{E_e^{\rm free}}-1`,
\[
\theta_0^{\rm exc}=\frac{P-1}{2},\qquad \theta_e^{\rm exc}=\frac12PQ_e-1,\qquad Q_e=\prod_{j:e_j=1}R(y_j),\qquad R(y)=\frac{e^yS_1(y)}{S_0(y)}>1 .
\]

**Theorem.** For every `e\ne0`, `\theta_e^{\rm exc}-\theta_0^{\rm exc}=\frac12[P(Q_e-1)-1]`. Since `Q_e-1\ge R(y_j)-1` for every `j\in e`, zero flux is the unique cheapest sector iff `\min_{j=1,2,3}P(R(y_j)-1)\ge1`. If `P(R(y_j)-1)<1`, the unit-flux sector `e^{(j)}` has the strictly smaller excited trace (and threshold `\tau_e=\log(\theta_e^{\rm exc}/\delta)`); higher-weight sectors never beat all weight-one sectors.

At the isotropic cube `y_j=x`, the criterion is `S_0(x)^3(R(x)-1)\ge1`, so zero flux is uniquely cheapest at the cube for all `\beta>0` (at `\beta=1`, `\theta_1^{\rm exc}-\theta_0^{\rm exc}=2.575307-2.285028=0.290279`). On anisotropic tori it fails:
- `L=(1,1,0.5)`: `\theta_{(0,0,1)}^{\rm exc}-\theta_0^{\rm exc}=-0.230275`;
- `L=(1,1,5)`: `\theta_{(0,1,0)}^{\rm exc}-\theta_0^{\rm exc}=-0.091891`;
- `L=(1,2,2)`: `\theta_{(1,0,0)}^{\rm exc}-\theta_0^{\rm exc}=-0.140799`.

In each case the winning unit-flux sector points along a shortest spatial side (smallest `y_j`, `y_j\propto L_j^2`). At `\beta=1`, zero flux is cheapest only on a bounded window: `r\in(0.751480,2.280328)` for `L=(1,1,r)` and `r\in(0.597508,1.475468)` for `L=(1,r,r)` (`NUMERICAL`, bisection on exact theta sums); outside, a weight-one flux sector wins.

The shape threshold `\Omega_{\rm crit}^{\rm shape}` in §2 uses the total free trace over all sectors and is unaffected by which single sector is cheapest. The single-sector thresholds `\tau_e` enter the sector-resolved bound with a chosen vacuum sector; there the relevant minimum is `\tau_*=\log(\min_e\theta_e^{\rm exc}/\delta)`, whose minimizer can be a nonzero-flux sector on anisotropic tori. Actual 4D SU(2) Wilson flux gaps, twisted spectra, and nonperturbative sector potentials remain `OPEN`.

## 4. Reproducibility

Pure Python 3 stdlib, deterministic, reads no files:

- `certify.py` → `certify.log`: rigorous interval Ewald/theta/`\mathrm{erfc}` certification of the three `\beta=1` brackets and the `\Omega_{1\ell}` interval.
- `checks.py` → `checks.log`: float replication of thin `r_-(\beta)` (matches earlier table to all printed digits), new prolate `r_+(\beta)` table, family-B crossings, interior sign grids, exact competition identity (max deviation `<10^{-14}`), cube zero-flux-cheapest grid, anisotropic counterexamples, flux-vacuum transition roots, and asymptotic residuals (`PASS/FAIL` summary).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
