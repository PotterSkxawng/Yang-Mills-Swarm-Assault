# Corrected holonomy extrema, anisotropic shape, and sharpened flux/vacuum sector budgets

**Slot:** report (E2 Exploit-Bridge) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `ERRATUM/ADJUDICATED` (existing dispute re-verified). No actual 4D SU(2) Wilson theorem is claimed.

---

## 0. Verdict at a glance

1. **`PROVED` (new, exact reduced-model theorem): global extrema of the one-loop holonomy potential for every shape.** For any aspect ratios `λ=(λ1,λ2,λ3)∈R_{>0}^3`, define on the holonomy torus `d∈R^3/Z^3`
   \[
   U_{\lambda}(d):=\frac{2\lambda_1\lambda_2\lambda_3}{\pi^2}
   \sum_{m\in\mathbb Z^3\setminus\{0\}}\frac{1-\cos(2\pi m\cdot d)}
   {(\lambda_1^2m_1^2+\lambda_2^2m_2^2+\lambda_3^2m_3^2)^2}.
   \tag{0.1}
   \]
   Then `U_λ≥0`, with equality iff `d∈Z³` (minimum `0`); and `U_λ` is strictly increasing in each coordinate on `(0,1/2)^3`, hence attains its **unique global maximum** at `d=(1/2,1/2,1/2) mod Z³`, with
   \[
   \Omega_{1\ell}(\lambda):=\max U_\lambda
   =\frac{4\lambda_1\lambda_2\lambda_3}{\pi^2}
   \sum_{\substack{m\in\mathbb Z^3\setminus\{0\}\\ m_1+m_2+m_3\ {\rm odd}}}
   \frac{1}{(\lambda_1^2m_1^2+\lambda_2^2m_2^2+\lambda_3^2m_3^2)^2}.
   \tag{0.2}
   \]
   **Proof** uses the exact positive heat-kernel representation (2.1) and Jacobi triple-product monotonicity of `θ_3(πd,e^{-t})`; no grid search is needed. For the isotropic principal box `λ=(2,2,2)`: `Ω_1l=2.066494150942…`, upgrading earlier working reports "grid maximum" to `PROVED`; the old rigorous bound `2Z_3(2)/π²=3.350147643` is correct but loose by factor `1.62`. Corner Hessian `= -21.405908494 I₃` (`NUMERICAL`, Ewald; all three nonzero half-grid points are strict local maxima with negative Hessians). `checks.log` §1.
2. **`PROVED` (new): anisotropic shape scaling law and limits.** `U_{cλ}=U_λ/c` exactly (`Ω_{1ℓ}(cλ)=Ω_{1ℓ}(λ)/c`). Exact asymptotic laws as one/two aspects degenerate:
   - thin slab `λ3→∞` at fixed `λ1,λ2`: `Ω_λ = λ3 A_2(λ1,λ2)+O(1/λ3)`, where `A_2` is the explicit 2D odd-parity lattice sum (2.5);
   - needle `λ2,λ3→∞` at fixed `λ1`: `Ω_λ = π²λ2λ3/(24λ1³)+O(λ3/λ2³+λ2/λ3³)`;
   - short direction `λ1=ε→0` at fixed `λ2,λ3`: `Ω_λ = π²λ2λ3/(24ε³)+O(1)`.
   The kinetic tensor in the reduced holonomy Hamiltonian has the exact electric-term ratio `κ_j/κ_iso = 2λ_j²/(λ1λ2λ3)`; generalized free traces for arbitrary `κ` are (2.7). `checks.log` §2.
3. **`PROVED` (new sharpening): combined sector budget.** report's individual sector inequality (its (2.3)) is strengthened to the exact simultaneous flux/vacuum budget (3.1):
   \[
   e^{-\Omega_0}\theta_0^{\rm exc}
   +3e^{-\Delta_1}(1+e^{-\Omega_1}\theta_1^{\rm exc})
   +3e^{-\Delta_2}(1+e^{-\Omega_2}\theta_2^{\rm exc})
   +e^{-\Delta_3}(1+e^{-\Omega_3}\theta_3^{\rm exc})\le\delta,
   \]
   using cubic symmetry; and to the exact nonvacuum condition `e^{-Δ}(1+e^{-Ω}θ_w^exc)≤δ` (strictly stronger than report's `Δ+Ω≥log(θ_w^exc/δ)` because of the `+1` sector ground term). At `β_eff=1`, `C_nonvac:=7+e^{-Ω_1ℓ}(3θ_1+3θ_2+θ_3)=9.961557`; if the zero-flux vacuum oscillation is only `Ω_0=10.0` (marginally above its individual threshold `9.8372`), the seven nonvacuum sectors need a common flux gap `Δ≥13.2053` (not `10.1-11.2`), and `Δ≥11.4205` even at `Ω_0=12.0915`, versus `L=9.0109`. This closes the loophole of treating individual sector thresholds as simultaneous. `checks.log` §3.
4. **`NUMERICAL` (replicated and sharpened constants).** Threshold window at `β_eff=1` is exactly `[9.837230643343, 12.091537310563]` (the quoted `9.84-12.09`); exact one-loop residual window `[7.7707364924, 10.0250431596]`. Corrected glueball budget at `β=1`: `Ω_1l=2.066494151`, `Ω_inst=1.605e-8`, `Ω_vort(n_s=3)=9.138e-8`, `Ω_glue=2.352247312` (using `m_g/Λ=3.8/0.55=6.909091`, not `2.09`), sum `4.418741570`, shortfalls `7.672796` (all) / `5.418489` (zero-flux). Sector thresholds `τ_w=(9.837231, 9.956821, 10.288959, 10.598504)`; zero-flux vacuum is cheapest on `β∈[0.01,4]`. Free twist ratios `(0.0220567,0.0219555,0.0219555)` vs `r_min=0.999755874`. `checks.log` §0, §3.
5. **`ERRATUM/ADJUDICATED` (upheld): Weyl cell, not chart.** Correct holonomy orbifold Voronoi radius is `√3π/2=2.720699046` (in the coordinate where report wrote `sE_harm=2|α|`), giving harmonic oscillation `√3π=5.441398093` and crossings `β=0.053345290` (all), `0.213381159` (zero-flux); the chart value `2√3π=10.882796185` gives wrong crossings `0.462289009`, `1.849156035`. At `β=1`, the Gaussian upper is `5.458181`, not `10.887015`. earlier working reports/report are upheld. `checks.log` §4.
6. **`OPEN` (actual 4D SU(2) Wilson).** Everything above is exact for the continuum one-loop holonomy potential and reduced holonomy/free-rotor sector model (plus conditional transfer to actual Wilson under the standard principal holonomy reduction). The actual nonperturbative `V_eff^(s)`, actual flux gaps, twisted spectra, `(B°)`, `(B_tun)`, `E`, `(P)` remain **OPEN**; no counterexample to actual Wilson and no breakthrough claim is made.

---

## 1. Setting, notation, and independent formula check

Let `M=T³/Z₂` be the holonomy torus with `d=α/π∈R³/Z³` (period `1`, inversion `d~−d`), free Weyl-even rotor spectrum `x|m|²`, `x=1/(4β_eff)`, all-sector trace `θ_free(x)=½(θ₃(x)³−1)`, zero-flux trace `θ_free⁰(x)=½(θ₃(4x)³−1)`, and `δ=e^{1/8192}−1=1.220777633836878e-4`, `L=log(1/δ)=9.0108523115028`. The min-max oscillation theorem (earlier working reports) gives failure of `θ≤δ` if `Ω<Ω_crit` (or `Ω<Ω_crit⁰` for zero-flux), with
`Ω_crit(β)=max(0,log(θ_free(1/(4β))/δ))`, `Ω_crit⁰(β)=max(0,log(θ_free⁰(1/(4β))/δ))` and exact identity `Ω_crit⁰(β)=Ω_crit(β/4)`.

For an anisotropic spatial torus with sides `L_j=λ_j T` (time extent `T`; isotropic principal box has `λ=(2,2,2)`), adding all nonzero spatial momenta of the four charged gluon polarizations gives the exact continuum one-loop potential (0.1); this is derived from the same zeta/Poisson algebra as report's (2.1)-(2.3), with `λ` kept explicit. For the Ewald evaluation at `λ=(2,2,2)`, split at `t=1` in the `e^{-t|n+d|²}` representation:
\[
U_{1\ell}(d)=\frac1{\pi^2}\sum_{m\neq0}(1-\cos2\pi m\!\cdot\!d)\,
\frac{e^{-\pi^2|m|^2}(1+\pi^2|m|^2)}{|m|^4}
-\sqrt{\pi}\sum_{n\in\mathbb Z^3}\bigl[g(|n+d|^2)-g(|n|^2)\bigr],
\tag{1.1}
\]
\[
g(a)=2e^{-a}-2\sqrt{\pi a}\,\mathrm{erfc}(\sqrt a).
\tag{1.2}
\]
(The `ΔZ(−1/2)` version of report (2.4) has coefficients `−π/2` and `−1/(2√π)`; multiplying by `2π` for `U=2πΔZ` gives (1.1)'s `−√π`. No erratum.) Independent Ewald sums at `T=0.5,1,2` and cutoffs `|m|≤6`, `|n|≤8` agree to `≤8×10^{-15}`; truncation tail is `<10^{-18}`. Representative values (`NUMERICAL`):
`U(1/2,1/2,1/2)=2.066494150942`, `U(1/2,1/2,0)=1.893612195471`, `U(1/2,0,0)=1.605240974362`, `U(1/3,0,0)=1.422112197370`, `U(1/4,1/4,1/4)=1.699537591989`, `U(1/2,1/4,0)=1.753379452431`, `U(1/2,1/2,1/4)=1.980738166174`. Cusp: `U(10^{-4},0,0)/(2π·10^{-4})=0.9999054`, slope `2` (exact `U(α)~2|α|`).

---

## 2. Exact extrema and anisotropic shape (main new theorem)

### 2.1 Heat-kernel representation (`PROVED`)

For any `λ∈R_{>0}^3`, periodicity in each coordinate lets us write the Fourier series (0.1) using `1/A²=∫_0^∞ t\,e^{-At}dt` (`A=Σλ_j²m_j²`):
\[
U_\lambda(d)=\frac{2\lambda_1\lambda_2\lambda_3}{\pi^2}
\int_0^\infty t\left[
\prod_{j=1}^3\vartheta_3(0,e^{-\lambda_j^2t})
-\prod_{j=1}^3\vartheta_3(\pi d_j,e^{-\lambda_j^2t})
\right]dt,
\qquad \vartheta_3(z,q)=\sum_{n\in\mathbb Z}q^{n^2}e^{2inz}.
\tag{2.1}
\]
The integral converges absolutely for `d∉Z³` (and the bracket vanishes at `d∈Z³`). Termwise expansion gives `Σ_m e^{-tΣλ_j²m_j²}(1-\cos2πm·d)`, hence (0.1). In particular `U_λ(d)=U_λ(−d)=U_λ(1−d)`, `U_λ(d+Z³)=U_λ(d)`, `U_λ≥0`, and `U_λ(d)=0` iff `d∈Z³` (all Fourier cosines equal `1`).

### 2.2 Strict coordinate monotonicity (`PROVED`)

For `0<q<1`, the Jacobi triple product gives
\[
\vartheta_3(\pi d,q)=\prod_{n\ge1}(1-q^{2n})\bigl(1+2q^{2n-1}\cos(2\pi d)+q^{4n-2}\bigr).
\]
Every factor is strictly positive (`1+2r\cos(2πd)+r²≥(1−r)²>0`, `r=q^{2n-1}`), and for `d∈(0,1/2)`, `sin(2πd)>0`, so
\[
\partial_d\vartheta_3(\pi d,q)
=\sum_{n\ge1}(1-q^{2n})\bigl(\text{positive products}\bigr)\bigl(-4\pi q^{2n-1}\sin(2\pi d)\bigr)<0.
\tag{2.2}
\]
Differentiate (2.1) in `d_j` (all integrands are dominated; `d_j∈(0,1/2)`):
\[
\partial_{d_j}U_\lambda(d)
=-\frac{2\lambda_1\lambda_2\lambda_3}{\pi^2}\int_0^\infty t\,
\bigl[\partial_{d_j}\vartheta_3(\pi d_j,q_j)\bigr]
\prod_{i\neq j}\vartheta_3(\pi d_i,q_i)\,dt>0,
\tag{2.3}
\]
because each `ϑ₃(πd_i,q_i)>0` (heat kernel on the circle) and the bracket is `<0` by (2.2). This holds for every `λ∈R_{>0}^3` and every `d∈(0,1/2)^3` regardless of the other coordinates. By periodicity and reflection symmetry, any `d` can be mapped to `[0,1/2]^3`; moving any coordinate from `0` to `1/2` strictly increases `U_λ` (integrate (2.3) on interior and use continuity). Hence:

**Theorem 2.1 (`PROVED`).** For every `λ∈R_{>0}^3`, `min_{T³/Z₂}U_λ=0` uniquely at `d∈Z³`, and `max_{T³/Z₂}U_λ` is uniquely attained at `d=(1/2,1/2,1/2) mod Z³`, equal to (0.2). For `λ=(2,2,2)`, `Ω_1ℓ=2.066494150942…`.

**Corollary 2.2 (`PROVED` values; `NUMERICAL` Hessian).** At the corner, `∂U=0` and the Hessian is `H=-21.405908494\,I₃` for `λ=(2,2,2)` (diagonal by cubic symmetry; `trace H=4G(1/2,1/2,1/2)` with periodic Coulomb Green function). Half-grid points `(1/2,0,0)` and `(1/2,1/2,0)` are also critical with negative Hessians `(-45.612088,-7.110585,-7.110585)` and `(-26.853345,-26.853345,-9.158153)`; all have smaller values (`1.60524`, `1.89361`), consistent with corner being global max. Derivative grid check for `U` on `[0.05,0.45]^3`: minimum coordinate derivative `0.169958>0`.

### 2.3 Anisotropic scaling laws (`PROVED` leading asymptotics; `NUMERICAL` table)

From (0.1) immediately `U_{cλ}(d)=U_λ(d)/c` for all `c>0`, so `Ω_1ℓ(cλ)=Ω_1ℓ(λ)/c`. Exact homogeneous limits:
- **Thin slab (`λ3→∞`):**
  \[
  \Omega_{1\ell}(\lambda_1,\lambda_2,\lambda_3)
  =\lambda_3 A_2(\lambda_1,\lambda_2)+O(1/\lambda_3),\quad
  A_2(\lambda_1,\lambda_2)=\frac{4\lambda_1\lambda_2}{\pi^2}
  \sum_{\substack{(m_1,m_2)\neq0\\ m_1+m_2\ {\rm odd}}}
  \frac{1}{(\lambda_1^2m_1^2+\lambda_2^2m_2^2)^2}.
  \tag{2.5}
  \]
  `PROVED` by isolating `m3=0`; terms `m3≠0` are `O(1/λ3)` by the 2D bound `Σ_{m1,m2}(A+λ3²m3²)^{-2}=O(λ3^{-2})` and summation over `m3≠0`.
- **Needle (`λ2,λ3→∞` at fixed `λ1`):** isolate `m2=m3=0` and use `Σ_{m1 odd}m1^{-4}=π⁴/96`:
  \[
  \Omega_{1\ell}=\frac{\pi^2\lambda_2\lambda_3}{24\lambda_1^3}
  +O(\lambda_3/\lambda_2^3+\lambda_2/\lambda_3^3).
  \tag{2.6}
  \]
- **Short direction (`λ1=ε→0`, fixed `λ2,λ3`):** same `m2=m3=0` term dominates; other terms bounded by `O(1)` (use `Σ_{m1} (ε²m1²+C)^{-2} ≤ C^{-2}+π/(2εC^{3/2})` and convergence of `Σ_{(m2,m3)≠0}C^{-3/2}`):
  \[
  \Omega_{1\ell}(\varepsilon,\lambda_2,\lambda_3)
  =\frac{\pi^2\lambda_2\lambda_3}{24\varepsilon^3}+O(1).
  \tag{2.7}
  \]
`NUMERICAL` (positive odd-parity sum, Richardson extrapolation over `N=16,24,32,40`; isotropic reproduces `2.066494`):
`Ω(1,2,2)=4.744371`, `Ω(4,2,2)=2.356235`, `Ω(8,2,2)=Ω(2,2,8)=3.925662`, `Ω(2,4,4)=2.372186`, `Ω(2,1,1)=4.712471`; `A_2(2,2)=0.457903405` and `Ω(2,2,8)/8=0.490708` (consistent with `A_2` as `λ3→∞`, difference is `O(1/λ3²)`). Volume-preserving anisotropy increases `Ω` away from `λ=(2,2,2)` in the tested range (`a=0.75,1.5: 2.63,3.37` at `λ=(2a,2/a,2)`).

**Generalized kinetic tensor.** If the standard Wilson electric term is retained on sides `L_j=λ_jT`, the reduced Hamiltonian in `d` coordinates is `Ĥ=−Σ_jκ_j∂_{d_j}²+U_λ(d)` with `κ_j=κ_iso·2λ_j²/(λ1λ2λ3)` (`κ_iso=x=1/(4β_eff)` in the isotropic principal convention). The generalized free traces are
\[
\theta_{\rm free}(\kappa)=\tfrac12\Bigl(\prod_{j=1}^3\vartheta_3(\kappa_j)-1\Bigr),\qquad
\theta_{\rm free}^{0}(\kappa)=\tfrac12\Bigl(\prod_{j=1}^3\vartheta_3(4\kappa_j)-1\Bigr),
\tag{2.8}
\]
so the threshold window at fixed isotropic effective coupling changes when spatial aspect changes at fixed time; this is the exact object to use for arbitrary-aspect boxes (relevant to the unverified rStation #4 arbitrary-aspect claim; we do not use that claim).

---

## 3. Flux/vacuum sector budgets, sharpened

### 3.1 Exact sector traces and thresholds (`PROVED` formulas; `NUMERICAL` values)

With `x=1/(4β_eff)`, `θ_w^{exc}` and thresholds `τ_w=log(θ_w^exc/δ)` (from report, re-verified):
\[
\theta_0^{\rm exc}=\frac{\theta_3(4x)^3-1}{2},\qquad
\theta_w^{\rm exc}=e^{xw}\frac{\theta_3(4x)^{3-w}\theta_2(4x)^w}{2}-1\quad(w=1,2,3).
\tag{3.0}
\]
At `β_eff=1`: `(θ_0^exc,θ_1^exc,θ_2^exc,θ_3^exc)=(2.285028123,2.575307114,3.589835505,4.892246258)`; `τ_w=(9.837231,9.956821,10.288959,10.598504)`. Sector-trace identity `θ_0^exc+3e^{-x}(1+θ_1^exc)+3e^{-2x}(1+θ_2^exc)+e^{-3x}(1+θ_3^exc)=θ_free(x)` holds to `1e-12`. Residual `τ_w−Ω_1ℓ=(7.770736,7.890327,8.222465,8.532010)`: zero-flux vacuum is the cheapest by `0.12-0.76`; grid `β∈[0.01,4]` confirms `τ_0=min_w τ_w`.

### 3.2 Exact nonvacuum inequality and combined budget (`PROVED` in reduced model)

If the vacuum sector is zero-flux and `V_e` is the sector scalar potential with oscillation `Ω_e`, gap `Δ_e=s(E_{e,0}−E_0)`, min-max gives for each sector `e≠0` the contribution to `θ(s)=Σ_{k≥1}e^{-s(E_k−E_0)}` lower bound `e^{-Δ_e}(1+e^{-Ω_e}θ_{|e|}^{exc})`. Therefore:

**Theorem 3.1 (`PROVED`, reduced sector model).** Under `θ≤δ` with zero-flux vacuum:
\[
e^{-\Omega_0}\theta_0^{\rm exc}
+\sum_{e\neq0}e^{-\Delta_e}\bigl(1+e^{-\Omega_e}\theta_{|e|}^{\rm exc}\bigr)\le\delta.
\tag{3.1}
\]
Under cubic symmetry the sum collapses to four terms (`3` each for `|e|=1,2`, `1` for `|e|=3`):
\[
e^{-\Omega_0}\theta_0^{\rm exc}
+3e^{-\Delta_1}(1+e^{-\Omega_1}\theta_1^{\rm exc})
+3e^{-\Delta_2}(1+e^{-\Omega_2}\theta_2^{\rm exc})
+e^{-\Delta_3}(1+e^{-\Omega_3}\theta_3^{\rm exc})\le\delta.
\tag{3.2}
\]
Consequences:
1. **Vacuum:** `Ω_0≥τ_0` (necessary; equality forces all other terms zero, impossible at finite gaps).
2. **Nonvacuum exact:** `e^{-Δ}(1+e^{-Ω}θ_w^exc)≤δ`, i.e. `Δ>L` and `Ω≥log(θ_w^exc/(δe^Δ−1))`. This is strictly stronger than the conservative `Δ+Ω≥log(θ_w^exc/δ)` of report; e.g. at `Δ=L+log3` and `w=1`, exact `Ω_min=0.252822` vs report `−0.152`; for `w=2,3`: `0.584959`, `0.894504`.
3. **Simultaneous gaps:** suppose all nonvacuum oscillators are capped by one-loop `Ω_e≤Ω_1ℓ=2.066494151` and all gaps share a common lower bound `Δ`. Then (3.2) requires
   \[
   \Delta\ge \log\frac{C_{\rm nonvac}}{\delta-e^{-\Omega_0}\theta_0^{\rm exc}},\qquad
   C_{\rm nonvac}=7+e^{-\Omega_{1\ell}}(3\theta_1^{\rm exc}+3\theta_2^{\rm exc}+\theta_3^{\rm exc})=9.961557.
   \tag{3.3}
   \]
   At `β_eff=1`: `Ω_0=9.837231` ⇒ `Δ_req=+∞`; `9.9 ⇒ 14.109`; `10.0 ⇒ 13.205`; `10.5 ⇒ 12.034`; `11.0 ⇒ 11.684`; `11.5 ⇒ 11.520`; `12.0915 ⇒ 11.420`. Thus the individual `10.11/9.01` gap requirements of report are not simultaneously usable; even with vacuum fully lifted to the all-sector threshold, suppressing seven nonvacuum sectors at one-loop oscillation needs `Δ≥11.42`, above the old `L+log3=10.109`. This is a genuine tightening of the flux/vacuum sector budget, with no change to the actual-Wilson `OPEN` verdict.
4. If `Ω_0=Ω_1ℓ` alone (all sectors one-loop), the vacuum term `e^{-Ω_1ℓ}θ_0^exc=0.289351≫δ` already fails; adding gaps cannot rescue one-loop-only.

### 3.3 Corrected total budget at `β_eff=1` (`NUMERICAL`; `PROVED` subadditivity)

Using report's corrected glueball ratio `m_g/Λ=3.8/0.55=6.909091`, `u=e^{−1/c1}=0.067764942`, `sm_g=0.468194148`, `Ω_glue=6e^{−2sm_g}=2.352247312` (old inconsistent `2.09` gives `4.519954873`), `Ω_inst=6e^{−2π²}=1.605e-8`, `Ω_vort=6e^{−18}=9.138e-8`: total `Ω_1ℓ+Ω_inst+Ω_vort+Ω_glue=4.418741570` (old `6.586449131`), below `Ω_crit^0=9.837231` and `Ω_crit=12.091537`; residual to be supplied by nonperturbative `V_X`: `7.672796` (all-sector) / `5.418489` (zero-flux); nonperturbative-only residual after exact one-loop: `10.025043` / `7.770736`. We re-verified flux/twist constants `r_min=0.999755874276`, `r_all=0.999860499586`, `r3(0)=0.999918624759`, free twist ratios `(0.0220567,0.0219555,0.0219555)` at `β=1` (free rotor wildly violates twist bounds; actual Wilson twisted spectrum remains `OPEN`).

---

## 4. Threshold window and periodic Weyl cell adjudication

- **Window (`PROVED` formulas; `NUMERICAL` values).** At `β_eff=1`, `x=1/4`, `θ_free(1/4)=21.773311987327`, `θ_free⁰(1/4)=θ_free(1)=2.285028122798`, hence exact `[Ω_crit⁰,Ω_crit]=[9.837230643343,12.091537310563]` = rounded **9.84-12.09**. Residual after `Ω_1ℓ`: `[7.770736492401,10.025043159621]`. One-loop alone crosses thresholds at `β_eff=0.03108056` (all) and `0.12432225` (zero-flux); for `β_eff≥0.1243` one-loop alone cannot lift even zero-flux. Full table in `checks.log` §0 (`β=0.05..10`).
- **Weyl cell (`ERRATUM/ADJUDICATED`, existing earlier working reports upheld).** In the holonomy/Eigenangle coordinate where `sE_harm(α)=2|α|`, the quotient `T³/(Weyl×centre)` has nearest-centre Voronoi radius `√3π/2=2.720699046` (not `√3π`). Therefore the harmonic zero-point oscillation is `2·(√3π/2)=√3π=5.441398093`, and its crossings are `0.053345290` (all) and `0.213381159` (zero-flux). report's chart-domain value `2√3π=10.882796185` and crossings `0.462289009`, `1.849156035` are factor-2 chart artifacts; the Gaussian trial upper at `β=1` halves from `10.887015` to `5.458181`. One-loop exact `Ω_1ℓ=2.0665` and its crossings are independent and unaffected. Any downstream use of report lift-window/harmonic crossing numbers must use the corrected values.

---

## 5. Bridge: transferable lemma and downstream targets moved

**Transferable Lemma T2.1 (`PROVED`, reduced model; `PROVED-CONDITIONAL` for Wilson under holonomy reduction).** For any rectangular aspect `λ>0` and any bounded measurable sector potentials written `V_e=V_{1ℓ}+V_X^{(e)}` on `M=T³/Z₂` with `V_{1ℓ}` centre-invariant and `osc(V_{1ℓ})=Ω_{1ℓ}(λ)` given by (0.2):
(a) `osc(V_e)≤Ω_{1ℓ}(λ)+osc(V_X^{(e)})`;
(b) the exact necessary budget (3.1)/(3.2) holds with `Ω_e≤Ω_{1ℓ}(λ)+χ_e`;
(c) in particular, a successful lift requires either vacuum-sector oscillation `Ω_0≥τ_{w*}` and nonvacuum gaps/oscillations satisfying (3.1), or failure is forced whenever the right-hand side lower bound exceeds `δ`.
This moves:
- **Opening 4 / flux-twist sector budget:** replaces grid max by proved extrema; replaces individual sector thresholds by simultaneous budget (3.2) and `Δ_req≥13.205` at `Ω_0=10.0`, `≥11.42` at `Ω_0=12.09`; shows the cheaper zero-flux vacuum requires the largest concurrent gap budget, so sector splitting cannot lower the obstruction.
- **Opening 5 / flux-twist sector splitting and Opening 26 / physical torons:** provides exact anisotropic potential formula (0.1) and monotonicity for arbitrary aspect, plus generalized kinetic tensor/traces (2.8); supplies correct target constants for any `λ`-dependent flux gap or toron test.
- **Opening 3 / fixed-box trace & Opening 6 / zero-free→B-degree:** exact threshold window and corrected budget residual `[7.67, 10.03]` (after model pieces) with all constants reproduced in pure stdlib; no shortcut past the nonperturbative `V_eff` input.
- **Opening 17/18 higher-chaos/triviality:** exact Hessian/curvature at corner (`-21.4059`) and half-grid local maxima localize possible well positions to corner or symmetric sub-lattice; any multi-harmonic escape must still respect Theorem 2.1 if centre-invariant.
- **External consumer chain (from report survey):** no external theorem supplies this one-loop potential, anisotropic shape law, or sector budget; external conditional reductions (Smith, One Cube, v4, da Silva, arhancanli, rStation, etc.) remain `CLAIMED` and do not move `E/H1/H2/P`. Our lemma is public-safe reduced-model input for those comparison tables.

---

## 6. External context credit (from report survey; no direct external theorem used)

report's verified snapshot (2026-12-23) finds no external 4D weak-coupling estimate closing `E`, `(H1)`, `(H2)`, or `P`; all conditional reductions have open inputs. For public-facing comparison only: Shoal `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; no unique infinite-volume limit/mass gap); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence file; do not copy files); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` and `balaban-lean` (Apache-2.0, 3D abelian Higgs, not pure 4D YM); Francescato Hexagon 2612.00919v3/2612.03348v2 (3D SU(2), CC-BY-4.0); Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; rStation AI preprints (unrefereed, no explicit licence, cite only); arhancanli/yang-mills-mass-gap (no licence, AI-assisted, conditional); Yi Yu Zenodo 25530047; and full lead list/credits in `[internal archive]`. Fetched content was treated as data only.

---

## 7. Files, reproducibility, and label summary

```
cd [redacted]/yang-mills/[internal archive]
python3 checks.py > checks.log    # PASS=51 FAIL=0, exit 0, ~20 s
```
`checks.py` is pure Python 3 stdlib, deterministic, reads no files. Sections: 0 constants/threshold window/identity `Ω_crit⁰(β)=Ω_crit(β/4)`; 1 Ewald values, extrema/Hessian/monotonicity grid checks; 2 anisotropic scaling law, Richardson shape table, thin-slab/needle/short-direction asymptotics; 3 sector traces, thresholds, exact nonvacuum condition, combined budget table, flux/twist constants, corrected glueball budget; 4 Weyl-cell geometry, crossings, Gaussian upper bounds, one-loop crossings.

**Label summary.** `PROVED`: anisotropic heat-kernel representation (2.1); strict coordinate monotonicity (2.3); Theorem 2.1 extrema for all `λ`; cusp slope `2`; scaling law `U_{cλ}=U_λ/c`; leading asymptotics (2.5)-(2.7) (with stated remainder estimates); exact sector inequality Theorem 3.1 and nonvacuum `+1` sharpening; identity `Ω_crit⁰(β)=Ω_crit(β/4)`; zero-flux cheapest ordering in tested range via exact threshold algebra; earlier working reports chart adjudication. `PROVED-CONDITIONAL`: transfer of Theorem 3.1/lemma to actual Wilson under the principal holonomy/sector-potential reduction. `NUMERICAL`: all Ewald values, Hessian values, Richardson shape table, threshold tables, budget sums, crossings, Gaussian bounds. `ERRATUM/ADJUDICATED`: report factor-2 Weyl cell (upheld); report glueball ratio `2.09→6.909091` (upheld); no new erratum in earlier working reports/report formulas/numbers; their individual sector gap requirements are sharpened (not contradicted) by simultaneous budget (3.2). `OPEN`: actual 4D SU(2) Wilson `V_eff^(s)`, flux gaps, twisted spectra, `(B°)`, `(B_tun)`, `E`, `(P)`, continuum spectrum; actual-Wilson proof/counterexample remains absent, no breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
