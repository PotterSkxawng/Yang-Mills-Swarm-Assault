# report - Local hidden-phase counterexample to uniform fibre margin, fibre/SDPI boundary cases, and inherited-claim audit

**Slot:** report (Campaign C11 X3, adversarial/red-team 3) · **Date:** 2026-12-23
**Scope labels:** `PROVED` (exact finite algebra/geometry and the explicit non-Wilson model theorem below), `COUNTEREXAMPLE` (stated non-Wilson local-Gibbs class only), `NUMERICAL` (floating-point Lanczos, exact rational inputs), `PROVED-CONDITIONAL` (consumer algebra conditional on unproved actual-Wilson inputs), `OPEN` (actual 4D SU(2) Wilson uniform fibre margin; Clay problem). No actual-Wilson counterexample, a Clay-level result/a candidate result closure, or mass-gap claim is made.

## 0. Verdict at a glance

| # | Result | Label |
|---|---|---|
| 1 | **Local-Gibbs bounded-aspect hidden-phase counterexample.** 1D nearest-neighbour ferromagnetic Ising on an even cycle of `M` fine sites, coarse blocks of 2 sites with product coarse variable `c_y = s_{2y}s_{2y+1}`, cube side `n' <= M/2`, coupling `K` with wall fugacity `z=e^{-2K} <= 1/(2M)`. The model is strictly positive full-support, finite-range, translation-invariant, reflection-positive Gibbs. The exact odd vertical function `f=s_0` satisfies `E[s_0|c]=0` and `lambda_min(D_block) <= <s_0,Ts_0> <= 2(Mz)^2`. Taking `z=1/(2M^2)` (`K = (1/2) log(2M^2)`) gives `lambda_min(D_block) <= 1/(2M^2)` and `alpha_D >= 2M^2 -> infinity` along a bounded-aspect dyadic tower (`n' | M`, e.g. `M=4n'`, `n'=2^j`). | `PROVED` / `COUNTEREXAMPLE` (non-Wilson local Gibbs class) |
| 2 | **Exact exclusions from the counterexample.** It has full support for every finite `K`, finite range, positive Gibbs weights, reflection positivity, translation invariance, and bounded aspect `M/n'=2` or `4`. Thus no uniform `lambda_min(D_block)>=lambda_0` can follow from those properties alone; Wilson-specific curvature/compactness structure must be used. It is not a Wilson measure and does not contradict actual 4D SU(2) Wilson `OPEN` status. | `COUNTEREXAMPLE` scope |
| 3 | **Audit erratum on product-Haar baseline.** report item 2/§1.1 states `lambda_min(L'|_{1^\perp})=lambda_min(D_block)=1` with single-link eigenfunctions. That equality is correct **only on the full (gauge-variant) space**. On the physical gauge-invariant compression `D_block^{gi}`, report's base-in-cube count gives `lambda_min(D_block^{gi})=(1+1/n')^2>1` (attained by an all-fibre unit-plaquette orbit sum): `25/16` at `n'=4`, `81/64` at `n'=8`. report's single-link eigenfunctions (`ReTr U_e`, etc.) are not gauge invariant and cannot be quoted for `D_block^{gi}`. The valid gauge-invariant lower bound remains `>=1`. | `PROVED` erratum |
| 4 | **Fibre/Schur/SDPI boundary failure.** For `T=[[A,C],[C^*,D]]>0`, `S_V=D-C^*A^{-1}C`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `alpha_D=1/lambda_min(D)`, `alpha=1/lambda_min(S_V)`: `(1-kappa)D <= S_V <= D`, hence `alpha_D <= alpha <= alpha_D/(1-kappa)`, sharp. Uniform fibre margin alone (`alpha_D<=1`, `lambda_min(D)=1`) does **not** bound SDPI `alpha`: the exact scalar family `A=D=1`, `C=1-1/n'^2` has `alpha_D=1`, `kappa=(1-1/n'^2)^2 -> 1`, and `alpha=n'^4/(2n'^2-1) ~ n'^2/2 -> infinity`. One needs `kappa<=kappa_0<1`, or `(W)`/`M2`, in addition to `alpha_D`. | `PROVED` |
| 5 | **Inherited constants audited.** Exact rational recomputation confirms earlier working reports/report RP-Gaussian values at `rho=1/16`: `r=1/46`, `A_0=47/1472`, `D_0=77/1472`, `C_0^2=675/1472^2`, `kappa=675/3619`, `W=Lambda=675/69184`, `alpha_D=1472/77`, and sharpened R9 equality `675/124`. S1/S2 scalar families and exact product-Haar counts are confirmed. Note report's nonzero-mode formulas `D_j=rho+beta_j >= rho > D_0` supply the full RP-Gaussian `D_block` spectrum minimum, closing report OPEN item 7 at the formula level. | `PROVED` / `NUMERICAL` cross-check |
| 6 | **Actual Wilson and consumer constants.** Conditional on proved uniform fibre margin `lambda_min(D_block)>=lambda_0>0` (`alpha_D<=1/lambda_0`): `(W)_K => M2_{K/lambda_0}`; `R_coh<=C n'^3 => kappa<=C/(lambda_0 n')`; with `kappa<=kappa_0<1`, SDPI `alpha<=1/[lambda_0(1-kappa_0)]`. All actual-Wilson inputs (`lambda_min(D_block)>=lambda_0`, `(W)`, `M2`, `R_coh<=C n'^3`, SDPI) remain `OPEN`. | `PROVED-CONDITIONAL` algebra; actual Wilson `OPEN` |

## 1. Explicit local-Gibbs counterexample (`PROVED` theorem)

### 1.1 Model and definitions

Let `M=2L >= 4` be even and let the fine torus be the cycle `Z_M` with Ising spins `sigma_i in {+1,-1}` (periodic). For `K>0`, put
`mu_K(sigma) = Z^{-1} exp(K sum_{i=0}^{M-1} sigma_i sigma_{i+1})`, weight ratio across a disagreeing bond `z=e^{-2K} in (0,1)`.
Coarse blocks are the `L` pairs `(2y,2y+1)`, `y=0,...,L-1`, with coarse variables
`c_y := sigma_{2y} sigma_{2y+1}` (a product over the 2-site block, the scalar analogue of a path link).
Let `Q=E_mu[ . | c ]`, `P=I-Q`, `H_v=ran P`, and for cube side `n'` with `2 <= n' <= M/2`,
`P'_x=E_mu[ . | sigma_i : i notin V'_x ]`, `V'_x={x,...,x+n'-1} (mod M)`, `T = n'^{-1} sum_{x in Z_M} (I-P'_x)`.
Then `D_block = P T P|_{H_v}` and `alpha_D = lambda_min(D_block)^{-1}`.

### 1.2 Theorem

**Theorem 1 (`PROVED`, non-Wilson local Gibbs class).** *For every even `M>=4`, every `n'` with `2<=n'<=M/2`, and every `K` with `z=e^{-2K}` satisfying `Mz<=1/2`, the vertical function `f=sigma_0` satisfies*
\[
f\in H_v,\quad \|f\|_2=1,\quad
\lambda_{\min}(D_{\rm block})\le \langle \sigma_0,T\sigma_0\rangle
\le 2(Mz)^2.
\]
*In particular, taking `z_M=1/(2M^2)` (`K_M = (1/2) log(2M^2)`) gives*
\[
\lambda_{\min}(D_{\rm block})\le \frac{1}{2M^2},\qquad \alpha_D=\frac1{\lambda_{\min}(D_{\rm block})}\ge 2M^2.
\]
*Along the dyadic tower `n'_j=2^j`, `M_j=4n'_j` (bounded aspect `M_j/n'_j=4`, strictly legal cube; or `M_j=2n'_j` aspect 2), `K_j=(1/2)log(2M_j^2)` is finite and the family is full-support, nearest-neighbour, positive, reflection-positive and translation-invariant, while `lambda_min(D_block) <= 1/(32 n'_j^2) -> 0` and `alpha_D >= 32 n'_j^2 -> infinity`.*

### 1.3 Proof

**Step 1 (verticality).** Global spin flip `F(sigma)=-sigma` preserves `mu_K` (all bonds `sigma_i sigma_{i+1}` unchanged) and leaves every `c_y=sigma_{2y}sigma_{2y+1}` unchanged. Since `sigma_0` is odd under `F`, `E_mu[sigma_0|c]=0` and `sigma_0 in H_v`; `||sigma_0||_2=1`. Because `f in H_v` is fixed by `P`, `lambda_min(D_block) <= <f,D_block f> = <f,T f>`.

**Step 2 (wall representation).** Assign to a configuration its domain-wall set `D={i: sigma_i != sigma_{i+1}}`. On the periodic cycle `|D|` is even, and `mu_K(D) = z^{|D|}/Z_even` with `Z_even = ((1+z)^M+(1-z)^M)/2`. By the binomial upper bound `C(M,2j)<=M^{2j}/(2j)!`,
\[
P_{\rm wall}:=P(|D|>0)=1-\frac1{Z_{\rm even}}\le Z_{\rm even}-1
=\sum_{j\ge1}\binom{M}{2j}z^{2j}\le \cosh(Mz)-1.
\]
For `0<=x<=1/2`, `(cosh x-1)/x^2 <= (cosh(1/2)-1)/(1/4) = 0.5105038... < 0.511` (coefficients of the even entire series are positive, so the ratio increases with `x`).

**Step 3 (one-cube variance bound).** Fix a cube `V'_x` containing site `0` (if `0 notin V'_x`, then `sigma_0` is measurable from the exterior and `(I-P'_x)sigma_0=0`). By the nearest-neighbour Markov property of the 1D Ising chain, `P'_x sigma_0 = m_x(h_-,h_+)` depends on the exterior only through the two exterior spins `h_-,h_+` adjacent to the two ends of `V'_x`. Since `sigma_0^2=1`,
\[
E_\mu[(\sigma_0-P'_x\sigma_0)^2]=E_{h_-,h_+}[1-m_x(h_-,h_+)^2].
\]
If `h_- != h_+`, then the exterior path connecting them contains at least one domain wall, an event of probability `<= P_wall`; on that event `1-m_x^2<=1`. If `h_-=h_+=s`, spin-flip symmetry gives `m_x=s(1-2p_s)` with `p_s=P(sigma_0=-s | h_-=h_+=s)`. The `n'+1` bonds from the left boundary spin through the cube to the right boundary spin have an even domain-wall count; conditioning on boundaries `s,s` gives each even wall set weight `z^{|D|}` with partition function `>=1`. Hence
\[
p_s\le \cosh((n'+1)z)-1,
\qquad 1-m_x^2=4p_s(1-p_s)\le 4(\cosh((n'+1)z)-1).
\]
Combining the two boundary-spin cases,
\[
E[(\sigma_0-P'_x\sigma_0)^2]\le (\cosh(Mz)-1)+4(\cosh((n'+1)z)-1).
\]

**Step 4 (average and constants).** Exactly `n'` cube anchors `x` have `0 in V'_x`, so
\[
\langle \sigma_0,T\sigma_0\rangle=\frac1{n'}\sum_{x:\,0\in V'_x} E[(\sigma_0-P'_x\sigma_0)^2]
\le (\cosh(Mz)-1)+4(\cosh((n'+1)z)-1).
\]
If `Mz<=1/2` and `n'<=M/2`, then `(n'+1)z <= (M/2+1)z <= (3/4)Mz` (using `z <= (Mz)/4` for `M>=4`), and `(n'+1)z<=3/8<1/2`. Applying the `0.511 x^2` bound to both terms gives
\[
\langle \sigma_0,T\sigma_0\rangle \le 0.511\left(1+4\left(\frac34\right)^2\right)(Mz)^2
=1.661\ldots (Mz)^2 < 2(Mz)^2. \qquad \square
\]

**Remark (why this is sharp as a mechanism).** The decay is quadratic in the wall fugacity `z`, not linear, because on a periodic ring domain walls must occur in pairs. The hidden mode is the global `Z_2` phase of the low-temperature ordered phase, invisible to the coarse pair-products and almost determined by every cube exterior. The same mechanism is the scalar, local, full-support analogue of the nonlocal hidden-holonomy obstructions; it shows that even bounded aspect does not rescue uniformity.

### 1.4 Exact finite-volume certificates and odd-sector spectra

Exact rational arithmetic (`Fraction`; all configurations enumerated for `M=8,12`, pairing state sums by the coarse map for verticality and by cube-exterior groups for `P'_x`) gives:

| `M`, `n'` | `z=1` | `z=1/4` | `z=1/16` | `z=1/256` |
|---|---:|---:|---:|---:|
| `8,4` | `1` (exact) | `0.70971041` | `0.11277688` | `0.00048808` |
| `12,6` | `1` (exact) | `0.81079239` | `0.20185978` | `0.00097566` |

All displayed values are exact rationals `<sigma_0,T sigma_0>`; the full fractions are stored in `checks.log` (e.g. `M=8,z=1/256`: `830924695750321941190601247071141888 / 1702450464801902252362437569597271441413`). Verticality `E[sigma_0|c]=0` is checked exactly for every row. The product baseline `z=1` returns `1` exactly; the values decrease strictly with `z`. The theorem bound `2(Mz)^2` holds in every row with `Mz<=1/2`.

Floating-point Lanczos on the global-flip-odd subspace (`M=8, n'=4`, 44 steps, exact rational weights before float conversion) gives `lambda_min^odd = 1.00000000` at `z=1`, `0.03767933` at `z=1/16`, and `0.00015257` at `z=1/256`; the odd-sector minimum is below the single trial `sigma_0` quotient, confirming `lambda_min(D_block) <= lambda_min^odd -> 0` (`NUMERICAL`).

### 1.5 Relation to prior local/nonlocal obstructions

- **Flat-fibre** and **cyclic-Ising hidden-line** examples (report and sources there) are singular or nonlocal (winding-line coupling).
- **report / report** prove `C_A^{min,line} -> infinity` in a full-support nearest-neighbour 2-leg Ising ladder with path coupling at **fixed `n'=4` and `M->infinity`** (unbounded aspect; rare two-wall sector). Since on that line subalgebra `C_A^{min,line}=(n'/M)/lambda_min(D_block|_line)`, that already implies `lambda_min(D_block)->0` in the unbounded-aspect `M->infinity, n'=4` limit.
- **earlier working reports OPEN items:** the narrower question of a local finite-range full-support bounded-aspect/dyadic-tower counterexample to `lambda_min(D_block)>=lambda_0` is answered negatively by Theorem 1. The stronger simultaneous requirement of a local witness that also satisfies `(W)` or `R_coh<=C n'^3` with `alpha_D->infinity` is not addressed here and remains `OPEN`. No actual-Wilson counterexample is supplied.

## 2. Red-team audit of inherited fibre-margin claims

### 2.1 report product-Haar item (erratum)

report §0 item 2 and §1.1 state that at `beta_W=0` on any compact group and torus `lambda_min(L'|_{1^\perp})=lambda_min(D_block)=1` with single-link eigenfunctions (`ReTr U_e` minus mean). The calculation is correct on the full space `L^2_0` (a single link lies in exactly `n'^d` cubes, so its ANOVA component has `T`-eigenvalue `n'^d/n'^d=1`). It is **not** the gauge-invariant fibre operator: `ReTr U_e` is not gauge invariant, and compression to the gauge-invariant algebra removes all single-link modes. report's base-in-cube loop count gives the sharp gauge-invariant value:
\[
\lambda_{\min}(D_{\rm block}^{gi})=(1+1/n')^2>1
\]
attained by an all-fibre unit-plaquette orbit sum (it is non-path, hence vertical, and hits `(n'+1)^2 n'^{d-2}` cubes). Numerically `(1+1/n')^2=25/16=1.5625` at `n'=4` and `81/64=1.265625` at `n'=8`, versus `1` on the full space. Correction: quote `lambda_min(D_block^gi)=(1+1/n')^2`; keep `lambda_min(T|1⊥)=1` only as a full-space statement. Under the older link-interior convention the same count changes by `O(1/n')` terms (convention note of report remains open); the base-in-cube convention is used here. report's weaker product-Haar statement `lambda_min(D_block)>=1` after compression is valid and not affected.

### 2.2 RP-Gaussian and scalar constants (no erratum; full spectrum note)

Exact rational recomputation of the reflection-positive all-to-all Gaussian block/fibre model (`rho=V/N=1/16`, `r=rho/(3-2rho)=1/46`) gives:
`A_0=47/1472`, `D_0=77/1472`, `C_0^2=675/1472^2`, `kappa=C_0^2/(A_0D_0)=675/3619`, `W=Lambda=C_0^2/A_0=675/69184`, `alpha_D=1/D_0=1472/77`, `W/D_0=kappa=alpha_D W`, and sharpened R9 equality `delta^2=alpha_D beta_0 kappa/(1-kappa)^2=675/124` with `beta_0=1472/1457`. All match earlier working reports/report. report's nonzero-mode formulas `A_j=D_j=rho+beta_j`, `C_j=beta_j` (in the `C`-orthonormal split) give `D_j>=rho>D_0` since `D_0=rho(5+r)/6<rho`; hence the exact full RP-Gaussian `D_block` spectrum minimum is `D_0`, closing report OPEN item 7 for that model. S1/S2 exact values (`W=1/n'^2,kappa=1,alpha_D=n'^2`; `W=1,kappa=1/n'^2,alpha_D=1/n'^2,tau=n'^2`) and product-Gaussian hit-count minimum `n'` (1D `M=8,n'=4`, attained only on single-site supports) are independently confirmed.

## 3. Fibre-factor/SDPI boundary cases and consumer constants

### 3.1 Exact inequalities (`PROVED`)

On `H_c oplus H_v`, `T=[[A,C],[C^*,D]]>0`, set `S_V=D-C^*A^{-1}C`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `alpha_D=||D^{-1}||=1/lambda_min(D)`, `alpha=||S_V^{-1}||=||T^{-1/2}PT^{-1/2}||`, `W=||A^{-1/2}CC^*A^{-1/2}||`, `tau=||D||<=c_0=|Lambda|/n'^d`. Then
\[
\frac{W}{\tau}\le\kappa\le\alpha_D W,\qquad
(1-\kappa)D\preceq S_V\preceq D,\qquad
\alpha_D\le\alpha\le\frac{\alpha_D}{1-\kappa},\qquad \kappa\le1.
\]
The first chain follows from `D^{-1/2}C^*A^{-1}CD^{-1/2}\preceq\kappa I`; the scalar block `A=Z=D=1`, `C=1/2` attains `W/tau=kappa=alpha_DW=1/4` while `alpha=4/3=alpha_D/(1-kappa)>alpha_D`. Non-scalar `A=2,C=(1,1),D=diag(1,4)` gives `W=1,tau=4,alpha_D=1,kappa=5/8` with `1/4<5/8<1`, so both inequalities are sharp.

### 3.2 Uniform fibre margin alone does **not** control SDPI `alpha`

Take the scalar family at step `n'`:
\[
A=D=1,\qquad C=1-n'^{-2},\qquad
\kappa=(1-n'^{-2})^2,\qquad \alpha_D=1,\qquad
\alpha=\frac1{1-\kappa}=\frac{n'^4}{2n'^2-1}\sim\frac{n'^2}{2}\to\infty.
\]
Thus a uniform fibre margin `lambda_min(D_block)>=1` (`alpha_D<=1`) holds while the SDPI constant `alpha` diverges; for `n'=4,8,16,32,64`, `alpha=8.2581, 32.2520, 128.2505, 512.2501, 2048.2500`. This family has `(W)=W=kappa->1` (not `O(1/n'^2)`), so it is consistent with the combined bound: if `(W)_K` also holds, then `kappa<=alpha_D K/n'^2` and `alpha<=alpha_D/(1-alpha_D K/n'^2)`. Boundary conditions for consumers: one needs fiber margin **plus** either `(W)`/`M2`, or an independent `kappa<=kappa_0<1`. Conversely `M2` alone does not give a sharp lower gain without a `D` upper bound: S2 (`W=1,kappa=1/n'^2,alpha_D=1/n'^2,tau=n'^2`) satisfies M2 while `(W)_1` fails; S1 (`W=1/n'^2,kappa=1,alpha_D=n'^2`) satisfies `(W)_1` while M2 and `alpha` fail.

### 3.3 Consumer chain for mass-gap routeI (`PROVED-CONDITIONAL` algebra; actual Wilson `OPEN`)

If along a dyadic tower `lambda_min(D_block)>=lambda_0>0` uniformly (equivalently `alpha_D<=1/lambda_0`), then:
- `(W)_K` (`W<=K/n'^2`) implies `M2` with constant `K/lambda_0`: `kappa<=K/(lambda_0 n'^2)`;
- `R_coh<=C n'^3` implies `W<=C/n'` and hence `kappa<=C/(lambda_0 n') = C/(2 lambda_0 n_{j-1})`; for `n_{j-1}>=1` this gives the dyadic `K_1= C/(2 lambda_0)` coarse-side Gram input;
- if in addition `kappa<=kappa_0<1`, then SDPI `alpha<=1/[lambda_0(1-kappa_0)]`; with `(W)_K`, `kappa_0=K/(lambda_0 n'^2)` and `alpha<=alpha_D/(1-alpha_D K/n'^2)`.
The exact Schur constant is `alpha=1/lambda_min(S_V)`, not `alpha_D`; `alpha_D<=alpha` with equality only when `C=0`, and the Z2 toy/2D examples separate `lambda_min(D_block)` from the coarse margin `lambda_min(A)` (report). Every actual-Wilson hypothesis above (`lambda_min(D_block)>=lambda_0`, `(W)`, `M2`, `R_coh<=C n'^3`, SDPI, `(H2)`, gap) remains `OPEN`; the only new theorem here is for the stated non-Wilson local Gibbs family, and the only new counterexample is in that same non-Wilson class.

## 4. Reproduction and final labels

`python3 checks.py` (pure Python 3 stdlib, deterministic, reads no files) outputs `checks.log`: **113 PASS / 0 FAIL**. Sections: A exact rational 1D-Ising hidden-phase theorem checks (verticality, exact quotients, wall partition identity, `cosh` bound, odd-sector Lanczos); B fibre/Schur/SDPI scalar algebra, S1/S2, boundary `alpha` divergence family, RP-Gaussian and R9 exact Fraction constants; C product-Haar full-space vs gauge-invariant plaquette counts (including direct 2D cube-hit enumeration); D product-Gaussian minimum hit count. `explore_ising.py` is an exploratory companion (exact Fractions and Lanczos).

**Labels once:** Theorem 1 and its Corollary are `PROVED` in the explicitly stated non-Wilson 1D local Gibbs class and give a `COUNTEREXAMPLE` to uniform fibre margin in that class (not a Wilson counterexample). The report full-space/gauge-invariant correction and all exact algebra/constant verifications are `PROVED`; odd-sector Lanczos values are `NUMERICAL`; consumer chains are `PROVED-CONDITIONAL` on unproved actual-Wilson inputs; actual 4D SU(2) Wilson uniform `lambda_min(D_block)>=lambda_0`, fibre margin `alpha_D<=a_0`, `(W)`, `M2`, SDPI, `(H2)`, and the mass gap remain `OPEN` (Clay unsolved).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
