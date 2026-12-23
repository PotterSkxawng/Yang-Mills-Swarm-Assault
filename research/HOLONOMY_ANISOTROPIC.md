# Corrected holonomy extrema, anisotropic shape scaling, and sector budgets

**Slot:** report (B1 Breach-Direct, Opening 2) · **Wave:** report · **Date:** 2026-12-23
**Work directory:** `[internal archive]` (internal archive; public copy via submission pipeline)
**Labels:** `PROVED` (finite algebra or exact reduced-model theorem), `PROVED-CONDITIONAL` (transfer under a stated reduction), `NUMERICAL`, `ERRATUM`, `OPEN`, `COUNTEREXAMPLE` (reduced model only unless stated).

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson remains `OPEN`; no candidate-result claim.** Everything below is about the reduced scalar holonomy/rotor model, the continuum one-loop determinant, and its exact saddle/threshold arithmetic. No actual Wilson `(B°)`, `(B_tun)`, `E`, or principal-box trace/gap is proved or disproved.

2. **`PROVED` - exact anisotropic one-loop holonomy extrema.** For arbitrary spatial sides `L_1,L_2,L_3>0`, Euclidean time `T>0`, `V=L_1L_2L_3`, `d=α/π ∈ R^3/Z^3`,
   \[
   U_{L,T}(d):=\frac{2TV}{\pi^2}\sum_{m\in\mathbb Z^3\setminus\{0\}}
   \frac{1-\cos(2\pi m\cdot d)}{\bigl(\sum_j m_j^2L_j^2\bigr)^2},
   \tag{0.1}
   \]
   one has for **every** shape
   \[
   0=U_{L,T}(0)\ \le\ U_{L,T}(d)\ \le\ U_{L,T}\bigl(\tfrac12,\tfrac12,\tfrac12\bigr)=:\Omega_{1\ell}(L,T),
   \tag{0.2}
   \]
   with equality iff `d∈Z³` (minimum) or `d_j∈½+Z` for all `j` modulo signs/permutations (maximum). The proof (§2) factorizes the heat kernel and uses Jacobi triple-product monotonicity in each coordinate; it extends report's cubic theorem to all anisotropic shapes and turns report's grid-max checks at `r=0.33,0.40` into a theorem. Corollary: `Ω_1ℓ(L,T)=(4TV/π²) Σ_{m: m_1+m_2+m_3 odd} 1/(Σ_j m_j²L_j²)²`. Independent Ewald evaluation reproduces the certified cubic value `Ω_1ℓ=2.066494150941562` and the report anisotropic table; the shape crossing for `L=(1,1,r), T=1/2, β=1` is `r*=0.343995490` (aspect `1:2.907`, crossing value `Ω_1ℓ=Ω_crit^shape=11.541657`), with the expected thin-torus law `Ω_1ℓ∼π²/(24r³)`.

3. **`PROVED` algebra + `NUMERICAL` - report shape-scaling law survives, but its Ritz/threshold corollary is an `ERRATUM`.** The operator identity `H_aniso(L,T;β)=κ H_iso(β)` on the local `R^9` chart with `κ=2T/V^{1/3}` is verified algebraically. However, the claimed consequence “the dimensionless trace is shape-independent and `Ω_allow(K,shape;β)=κΩ_allow(K,β)`” is **false**: the log-threshold cannot be pulled through the trace. Eigenvalues scale, `λ_j^{aniso}=κλ_j^{iso}(β)`, so the correct Ritz threshold is
   \[
   \Omega_{\rm allow}^{\rm aniso}(K,\beta)=\log\frac{\sum_{j=1}^{K-1}e^{-\kappa\lambda_j^{iso}(\beta)}}{\delta},
   \tag{0.3}
   \]
   not `κ log(Σ e^{-λ_j}/δ)`. With the `K=84` local-chart spectrum at `β=1` (`B_84=0.070551932`, `Ω_allow(84,1)=6.359446`):
   - `T=ℓ/32` (`κ=1/16`): corrected `Ω_allow^{aniso}=12.8787` vs report's `0.3975`;
   - `T=2ℓ` (`κ=4`): corrected `−8.6620` vs report's `25.44`;
   - `κ=0.5` (torus `(2,2,2)` at `T=ℓ/2`): corrected `9.4833` vs report's `3.1797`.
   On a dense scan of `T∈[10^{-3},50]` the corrected Ritz threshold stays below the free-rotor threshold `Ω_crit^shape(T)` (minimum gap `2.7948`), so the claimed cubic-torus crossover `T/ℓ=0.881364` and the “non-adiabatic dominates at `T=2ℓ`” conclusion are artifacts of the invalid linear-log formula and must be withdrawn; the corrected FVC table has the free-rotor bound dominant on all four tori, all three time slices (§3.2). The operator scaling law itself (0.5)-(0.6) and all local-chart caveats are unchanged.

4. **`ERRATUM` (notation) + `NUMERICAL` verification - report sector traces.** The displayed formula (report (2.1)) calls its odd-momentum sum `θ_2(4x)=Σ_n e^{-x(2n+1)^2}`; with the standard `θ_2(4x)=Σ_n e^{-4x(2n+1)^2}` the literal formula gives negative excited traces at `β=1` (`0.4848, −0.2084, −0.5780`). The correct expression is `θ_2(x)=Σ_{n∈Z}e^{-x(2n+1)^2}` in `θ_w^{exc}=e^{xw}θ_3(4x)^{3-w}θ_2(x)^w/2−1` (`w=1,2,3`), and `θ_0^{exc}=(θ_3(4x)^3−1)/2`. With this reading all report table values reproduce exactly: at `β=1`, `θ_w^{exc}=(2.285028123, 2.575307114, 3.589835505, 4.892246258)` for `w=0,1,2,3`; direct lattice orbit sums and the identity `Z_0+3Z_1+3Z_2+Z_3=1+θ_free` hold to `<1e−12`.

5. **Sharpened flux/vacuum sector budgets (`PROVED` reduced scalar-sector model; `PROVED-CONDITIONAL` for Wilson).** Exact sector thresholds at `β=1`:
   \[
   \tau_0=9.83723064\ (w=0),\quad \tau_1=9.95682111\ (w=1),\quad
   \tau_2=10.28895869\ (w=2),\quad \tau_3=10.59850387\ (w=3),
   \tag{0.4}
   \]
   with `zero-flux` the cheapest vacuum at every `β` on the tested grid (nonzero-flux vacua cost `+0.11959/+0.45173/+0.76127` at `β=1`). For a **common** `π`-periodic bounded sector potential (as for any gauge-invariant holonomy potential, including one-loop) with oscillation `Ω` and flux gaps `Δ_e=E_{e,0}−E_0≥0`, the exact sector min-max lower bounds give the joint necessary condition for `θ≤δ`:
   \[
   e^{-\Omega}\theta_{e^*}^{exc}
   +\sum_{e\ne e^*} e^{-\Delta_e}\bigl(1+e^{-\Omega}\theta_e^{exc}\bigr)\ \le\ \delta ,
   \tag{0.5}
   \]
   where `e*` is the vacuum sector (`Δ_{e*}=0`) and `θ_w^{exc}` is the free excited trace of a weight-`w` sector. Consequences, numerically at `β=1`:
   - `Ω≥τ_{e*}`; equality `Ω=τ_{e*}` is impossible in (0.5) because the vacuum term alone equals `δ`.
   - Every nonvacuum sector separately needs `Δ_e ≥ g_e(Ω):=log((1+e^{-Ω}θ_e^{exc})/δ) ≈ L=9.010852` (e.g. `g_e(τ_0)=(9.01099,9.01104,9.01111)` for `w=1,2,3`), not merely the weaker trade-off `Ω+Δ_e≥τ_e`.
   - The joint budget (0.5) is stronger: with residual `R(Ω)=δ−e^{-Ω}θ_{e^*}^{exc}`, minimizing `Σ_{e≠e*}Δ_e` subject to (0.5) equalizes the seven sector contributions, giving `Δ_e^{min}=log(7(1+e^{-Ω}θ_e^{exc})/R(Ω))`. For zero-flux vacuum: at `Ω=τ_0+0.01` the equal-share gaps are `(15.5671,15.5671,15.5672)`; at `Ω=10` `(12.853,12.853,12.853)`; at `Ω=12.091537` `(11.068,11.068,11.068)`; as `Ω→∞` each tends to `L+log7=10.956778` (total `Σ_eΔ_e ≥ 7log(7/δ)=76.697` asymptotically). At `Ω=Ω_crit=12.091537` the residual is `R/δ=0.8951`, so even the all-sector benchmark still requires flux gaps `≈11.07` per nonzero sector under a common scalar potential.
   - Hence the “all-sector `12.09`” number is neither the true vacuum-sector threshold when flux gaps are allowed (zero-flux vacuum needs only `Ω≥τ_0=9.837` plus gaps) nor a sufficient no-gap criterion in the exact sector-resolved class (exact degeneracy `Δ_e=0` forces `θ≥1`). The corrected window statement is: **vacuum-sector oscillation window at `β=1` is `9.837≤Ω` (zero-flux; nonzero-flux vacua need `9.957/10.289/10.599`), the common-oscillation no-flux-splitting benchmark is `12.091537`, and every nonzero sector additionally needs flux gap `Δ_e≳9.01` (individual) or `≈11.0` equal-share under the joint budget (0.5).**

6. **Corrected threshold window and budget constants re-verified.** `δ=e^{1/8192}−1=1.220777633837710765×10^{-4}` (use `expm1`, not `exp−1` in double precision), `L=log(1/δ)=9.010852311502157`; exact `Ω_crit(1)=12.091537310562`, `Ω_crit^0(1)=9.837230643343` (window `9.84-12.09`); `Ω_crit^0(β)=Ω_crit(β/4)`; `Ω_crit(β)=12.12` at `β=1.018728`; `x*=10.1095459776195`, `β_eff^{all,*}=0.0247291026277`, `β_eff^{0,*}=0.0989164105108` (solving `θ_free=δ`, not `1/8192`, which gives the wrong `10.1096070084`); one-loop crossings `β=0.0310805617` (all) and `0.1243222468` (zero-flux); `Ω_1ℓ=2.066494150941562`; residuals `Ω_crit−Ω_1ℓ=10.0250431596` (all) and `Ω_crit^0−Ω_1ℓ=7.7707364924` (zero-flux). Corrected glueball entry `m_g/Λ=3.8/0.55=6.9091` gives at `β=1` `u=e^{-1/c1}=0.067765`, `sm_g=0.468194`, `Ω_glue=2.352247` (old `2.09` ratio gave `4.519955`); corrected total model budget `4.418742` vs old `6.586449`, both `≪Ω_crit^0=9.837` (`Ω_inst=1.605×10^{-8}`, `Ω_vort=9.138×10^{-8}`).

7. **Thin-torus one-loop counterexample scope.** For `L=(1,1,r), T=1/2, β=1`, `Ω_1ℓ(r)>Ω_crit^shape(r)` iff `r<r*=0.343995490`. This is a `COUNTEREXAMPLE` only to an all-shape extrapolation of the reduced-model statement “one-loop alone cannot beat the oscillation threshold”; it is **not** a proof of lift: the oscillation criterion is only necessary, the one-loop potential is `π`-periodic/common across sectors (so the sector budget (0.5) still requires flux structure/gaps), and the aspect-dependent RG matching remains `OPEN`.

---

## 1. Inputs read (read-only)

`report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `[internal archive]`; Opening-4/toron and threshold reports `[internal archive]`, `[internal archive]`, `[internal archive]`, `[internal archive]`, `[internal archive]`, `research/TORON_POTENTIAL.md`, `research/TORON_DYNAMICS.md`, `research/report.md`, `research/TORON_PRINCIPAL.md`. External inputs: none used as theorem; report's survey found no direct external theorem (see its credits: Shoal, OpenAI October package pin `319ecd5…`, Alpöge-Sussman cite-only, etc.). All fetched/source content treated as data.

---

## 2. `PROVED`: exact extrema on arbitrary anisotropic tori

**Theorem 2.1.** Let `L_j>0`, `T>0`, `V=L_1L_2L_3`, and define `U_{L,T}(d)` by (0.1) for `d∈R³/Z³`. Then (0.2) holds with the stated equality cases.

*Proof.* Since `Q_m^{-2}=∫_0^∞ s e^{-sQ_m}ds` and the subtracted series is absolutely convergent for `d∉Z³`,
\[
U_{L,T}(d)=\frac{2TV}{\pi^2}\int_0^\infty s\bigl[\tilde K_s(0)-\tilde K_s(d)\bigr]\,ds,
\qquad
\tilde K_s(d)=\prod_{j=1}^3 k_{sL_j^2}(d_j),
\]
where `k_t(x)=Σ_{n∈Z}e^{-tn²}e^{2πinx}`. Each `k_t` is positive, even, 1-periodic and strictly decreasing on `[0,1/2]`: by Poisson summation and the Jacobi triple product (`q=e^{-t}`), `k_t(x)=∏_{n≥1}(1-q^{2n})(1+2q^{2n−1}cos2πx+q^{4n−2})`, and each factor `1+2r cos2πx+r²` (`0<r<1`) is positive and strictly decreasing on `(0,1/2)` since its derivative is `−4πr sin2πx<0`. Hence for every `s>0` and every `d`, reducing each coordinate into `[0,1/2]`, `k_{sL_j²}(0)≥k_{sL_j²}(d_j)≥k_{sL_j²}(1/2)`, with strict inequalities unless `d_j≡0` or `1/2` modulo signs; multiplying the three positive factors gives `\tilde K_s(0)≥\tilde K_s(d)≥\tilde K_s(1/2,1/2,1/2)`. Integrating against `s ds>0` yields (0.2); equality in the integral forces equality a.e. in `s`, hence the equality cases. ∎

**Corollary 2.2.** `Ω_1ℓ(L,T)=U_{L,T}(½,½,½)=(4TV/π²)Σ_{m: m_1+m_2+m_3\ \mathrm{odd}} Q_m^{-2}`; at `L=(1,1,1), T=1/2` this is `π^{-2}Σ_{odd}(4)/|m|⁴=π^{-2}Σ_{odd}2/|m|⁴=2.0664941509415617…`, matching report's certified interval and the Ewald check (M-independent split). The same formula holds for every shape, so the maximizer is always `d=(½,½,½)` and never moves with anisotropy (the report coarse-grid verification at `r=0.33,0.40` is thereby proved for all `r`).

**Minor notation erratum (report (1.4)).** The displayed `k_t(x)=θ_3(πx|it/π)` with `q=e^{-t}` mixes theta conventions; the convergent identity used is `k_t(x)=Σ_n e^{-tn²}e^{2πinx}=θ_3(πx,e^{-t})=θ_3(x|it/π)` (or `θ_3(πx|it/π²)`), with triple product `cos(2πx)`. The proof and conclusion of report are unaffected.

**Numerical table (`r` for `L=(1,1,r), T=1/2`; Ewald at `η=1`, `Qmax=Bmax=40`, verified stable against `η=1.2, Qmax=Bmax=48` to `<1e−10`):**

| `r` | `Ω_1ℓ(L,T)` | `Ω_crit^shape(r)` | `Ω_1ℓ−Ω_crit^shape` |
|---:|---:|---:|---:|
| 1.000 | 2.066494 | 12.091537 | −10.025043 |
| 0.500 | 4.744371 | 11.735406 | −6.991035 |
| 0.400 | 7.867567 | 11.619957 | −3.752391 |
| 0.360 | 10.253890 | 11.565287 | −1.311397 |
| 0.344 | 11.541260 | 11.541664 | −0.000404 |
| 0.330 | 12.881898 | 11.520058 | +1.361840 |
| 0.300 | 16.669028 | 11.470437 | +5.198591 |
| 0.250 | 27.756751 | 11.375375 | +16.381376 |

Root: `r*=0.343995490` (aspect `1:2.90701`), `Ω_1ℓ=Ω_crit^shape=11.54165725`; thin-torus ratio to `π²/(24r³)` at `r=0.25` is `1.0547`. All Table values match report to `10^{-3}`. Random/grid tests across four shapes corroborate `0≤U≤U(½,½,½)`, periodicity and evenness (checks.log §1).

---

## 3. Anisotropic shape scaling: operator law valid; Ritz threshold correction (`ERRATUM`)

### 3.1 What is verified (`PROVED` local-chart algebra)

With `c_j=T L_j²/(2βV)`, `q_{ij}=2βTV/(L_i²L_j²)`, the local constant-mode operator is `H_aniso=−Σ_j c_j Δ_{v_j}+Σ_{i<j}q_{ij}|v_i×v_j|²`. Setting `v_j=λ_j w_j`, `λ_j=L_j/(2βV)^{1/3}`, gives `c_j/λ_j²=A` and `q_{ij}λ_i²λ_j²=A` with `A=(T³/(2βV))^{1/3}`, hence `H_aniso≅A[−Δ_w+W(w)]`. Since `H_iso(β)≅4^{−2/3}β^{−1/3}[−Δ_w+W(w)]`, one gets `H_aniso=κH_iso(β)` with `κ=2T/V^{1/3}`; for the cube `L=1,T=1/2`, `κ=1`. Checked numerically to `<1e−13` (§2 of checks.py). Thus eigenvalues scale as `λ_j^{aniso}=κ λ_j^{iso}(β)`; at the local-chart level `H_iso(β)` eigenvalues are `β^{-1/3}κ_j`, so `H_aniso` eigenvalues depend on shape and `β` only through `κβ^{-1/3}`.

### 3.2 Correction: `Ω_allow` is logarithmic (`ERRATUM` to report §0(6), §4.2-4.3, (4.2), (6.1))

For any `K`-dimensional trial subspace with Ritz values `λ_0≤…≤λ_{K−1}`, min-max gives `θ_cl(U)=Σ_{j≥1}e^{-E_j}≥e^{-Ω}B_K^{aniso}` for any added bounded `SO(3)`-invariant potential `U` of dimensionless oscillation `Ω`. Hence the failure threshold is `Ω_allow^{aniso}(K,β)=log(B_K^{aniso}/δ)` with `B_K^{aniso}=Σ_{j=1}^{K-1}e^{-κλ_j^{iso}(β)}`. report wrote `Ω_allow(K,shape;β)=κΩ_allow(K,β)`; that is not a valid manipulation of a logarithm. (Sanity check: as `κ→0`, `B_K^{aniso}→K−1`, so `Ω_allow^{aniso}→log((K−1)/δ)`; the claimed `κΩ_allow→0` is manifestly impossible.)

Using the exact `K=84, a=1.05, β=1` Ritz eigenvalues (84 entries, `λ_0=3.274510`, `λ_max=14.258483`, `B_84=Σ_{j≥1}e^{-λ_j}=0.0705519317`, `Ω_allow(84,1)=6.359446`, reproduced from the report moment-Ritz engine at `a=1.05`):

| setting | `κ` | `Ω_crit^shape` | corrected `Ω_allow^{aniso}` | report naive `κΩ_allow` |
|---|---:|---:|---:|---:|
| cube `T=ℓ/32` | 0.0625 | 16.2728 | **12.8787** | 0.3975 |
| cube `T=ℓ/2` | 1.0000 | 12.0915 | 6.3594 | 6.3594 |
| cube `T=ℓ` | 2.0000 | 11.0089 | **1.1121** | 12.7189 |
| cube `T=2ℓ` | 4.0000 | 9.8372 | **−8.6620** | 25.4378 |
| FVC `(2,1,1), T=ℓ/2` | 0.7937 | 12.4448 | **7.5769** | 5.0475 |
| FVC `(2,2,1), T=ℓ/2` | 0.6300 | 12.7961 | **8.6099** | 4.0062 |
| FVC `(2,2,2), T=ℓ/2` | 0.5000 | 13.1460 | **9.4833** | 3.1797 |
| FVC `(2,2,1), T=ℓ/32` | 0.0394 | 16.9661 | 13.0805 | 0.2504 |
| FVC `(2,2,2), T=ℓ/32` | 0.0313 | 17.3127 | 13.1520 | 0.1987 |
| FVC `(2,1,1), T=2ℓ` | 3.1748 | 10.2619 | −4.6553 | 20.1900 |
| FVC `(2,2,1), T=2ℓ` | 2.5198 | 10.6341 | −1.4573 | 16.0248 |
| FVC `(2,2,2), T=2ℓ` | 2.0000 | 11.0089 | 1.1121 | 12.7189 |

Corrected facts (`NUMERICAL` on the K=84 local chart):
- `Ω_allow^{aniso}(κ)` **decreases** from `log(83/δ)=13.4297` at `κ→0` to `−∞` as `κ→∞` (because eigenstates are Boltzmann-suppressed), the opposite qualitative behavior from `κΩ_allow`.
- On a dense scan `T∈[10^{-3},50]` (121 values, log-spaced path), `Ω_crit^shape(T)−Ω_allow^{aniso}(2T) ≥ 2.7948 >0`; the free-rotor threshold dominates on every tested time slice and on all four FVC spatial tori at `T=ℓ/2, ℓ/32, 2ℓ` (corrected table in `checks.log`).
- The naive formula's cubic-torus “crossover” `T/ℓ=0.881364` is reproduced exactly from `2TΩ_allow(84,1)=Ω_crit^shape(T)` (bisection gives `0.881364`), confirming it is an artifact of the linear-log error; it must not be cited as a regime boundary. Likewise the claimed ratios `κΩ_allow/Ω_crit=2.586` (cube `T=2ℓ`) and `0.011-0.024` (`T=ℓ/32`) are invalid; the corrected values are `1.112/9.837=0.113` and `12.879-13.152` vs `16.27-17.31` (ratios `0.79-0.76`, with `Ω_Ritz<Ω_crit`).
- **What survives:** exact operator law (0.5)-(0.6) and the direction of the constant-mode trace bound: because `κ` multiplies the Ritz eigenvalues, `B_K^{aniso}(κ)=Σ_{j≥1}e^{-κλ_j}` is \emph{decreasing} in `κ`; at fixed `β=1` it exceeds `δ` (fails `(B°)`) precisely for `κ<κ_c(K)`, where `Ω_allow^{aniso}(κ_c)=0`. For `K=84`, `Ω_allow^{aniso}(2)=1.1121>0` and `Ω_allow^{aniso}(4)=−8.6620<0`, so `κ_c(84)∈(2,4)` (numerically `κ_c(84)=2.22390`); small aspect/time (`κ` small) strengthens the constant-mode obstruction, the opposite of report's table where short times had tiny `Ω_allow`. The exact `K=84` spectrum at `β=1` is embedded in `checks.py` for reproduction.

**Scope:** all Ritz statements are local `R^9`-chart statements (compact-domain cutoff control remains `PROOF SKETCH WITH GAPS` as in report); the correction is to the deduced shape threshold and FVC/crossover conclusions, not to the operator scaling identity.

---

## 4. Sector-resolved thresholds and exact flux/vacuum budgets

### 4.1 Sector traces and thresholds (`PROVED` model algebra; `NUMERICAL` values)

For the free rotor on `T³` with flux sector `e∈Z_2^3` (Hamming weight `w=|e|`), momenta `m≡e mod 2`, Weyl orbit `m∼−m`, `x=1/(4β)`:
\[
Z_w^{free}=e^{-xw}\bigl(1+\theta_w^{exc}(x)\bigr),\qquad
\theta_0^{exc}=\frac{\theta_3(4x)^3-1}{2},\qquad
\theta_w^{exc}=e^{xw}\frac{\theta_3(4x)^{3-w}\theta_2(x)^w}{2}-1\ (w=1,2,3),
\tag{4.1}
\]
with `θ_2(x)=Σ_{n∈Z}e^{-x(2n+1)²}` (the report text's `θ_2(4x)=Σe^{-x(2n+1)²}` is a notation slip; see §0.4). Identity `Z_0+3Z_1+3Z_2+Z_3=(θ_3(x)^3+1)/2=1+θ_free`. Sector thresholds `τ_w=log(θ_w^{exc}/δ)` (positive part) at `β=1` are (0.4). Across `β=0.05…10` (`checks.log §3`), `τ_0≤τ_w` for all `w`, so zero-flux is the cheapest vacuum wherever thresholds are positive; `w=1,2,3` vacua cost the positive shifts above at `β=1` (`+0.1196,+0.4517,+0.7613`).

### 4.2 Exact common-potential sector budget (`PROVED` reduced scalar model; `PROVED-CONDITIONAL` for Wilson)

Let `H=⊕_e H_e` with `H_e=−xΔ_e+V` (same bounded `π`-periodic scalar `V` in every flux sector; gauge-invariant holonomy potentials, in particular the one-loop `U_1ℓ`, are `π`-periodic and commute with centre twists, report). Let `Ω=osc V`, `E_{e,0}` the ground energy in sector `e`, `E_0=min_eE_{e,0}`, `Δ_e=E_{e,0}−E_0≥0`, and `θ=Σ_{k≥1}e^{-(E_k−E_0)}`. Min-max in each sector gives, exactly as report (2.3):
\[
\theta\ \ge\ e^{-\Omega}\theta_{e^*}^{exc}\quad(\text{vacuum sector }e^*,\ \Delta_{e^*}=0),
\qquad
\theta\ \ge\ e^{-\Delta_e}\bigl(1+e^{-\Omega}\theta_e^{exc}\bigr)\quad(e\ne e^*).
\tag{4.2}
\]
Summing the lower bounds over all eight sectors gives (0.5) whenever `θ≤δ`. (Dropping all but one term recovers report's individual inequalities; retaining the sum is strictly stronger.)

**Individual consequences at `β=1`:** vacuum choice `e*` requires `Ω≥τ_{e*}`; for any fixed `Ω`, each nonvacuum sector requires `Δ_e≥g_e(Ω)=log((1+e^{-Ω}θ_e^{exc})/δ)`. At `Ω=τ_0=9.83723064`, `g_e=(9.01099,9.01104,9.01111)` for `w=1,2,3` (all `≈L=9.01085`); at `Ω→∞`, `g_e→L`. This improves the tempting approximate condition `Ω+Δ_e≥τ_e` (whose right side is `9.9568/10.2890/10.5985` at `Ω=9.837`, whereas the exact condition is `Δ_e≥9.011` for every sector; the `+1` ground-state term, not the free excitation trace, controls the gap budget). Conversely if `Δ_e=0` for any nonvacuum sector, (0.5) gives `θ≥1>δ` for every `Ω`; exact flux degeneracy is incompatible with `(B°)`.

**Joint equal-share budget (zero-flux vacuum):** with `R(Ω)=δ−e^{-Ω}θ_0^{exc}`, the minimal total gap `Σ_{e≠0}Δ_e` under (0.5) is attained when the seven nonvacuum contributions are equal; then `Δ_e^{min}=log(7(1+e^{-Ω}θ_e^{exc})/R(Ω))`:

| `Ω` | `e^{-Ω}θ_0^{exc}/δ` | `R/δ` | `Δ_1^{min}` | `Δ_2^{min}` | `Δ_3^{min}` |
|---:|---:|---:|---:|---:|---:|
| `τ_0+0.01=9.84723` | 0.9900 | 0.0100 | 15.5671 | 15.5671 | 15.5672 |
| 10.0 | 0.8498 | 0.1502 | 12.8526 | 12.8526 | 12.8527 |
| 11.0 | 0.3126 | 0.6874 | 11.3317 | 11.3317 | 11.3317 |
| 12.0 | 0.1150 | 0.8850 | 11.0790 | 11.0790 | 11.0790 |
| `Ω_crit=12.091537` | 0.1049 | 0.8951 | 11.0676 | 11.0677 | 11.0677 |
| →∞ | 0 | 1 | `L+log7=10.956778` | same | same |

As `Ω↓τ_0`, `R→0` and the required gaps diverge; `Ω=τ_0` is impossible. As `Ω→∞`, total `Σ_eΔ_e→7log(7/δ)=76.697`. For nonzero-flux vacua the same formula applies with `θ_{e*}^{exc}` in `R` and the other seven sectors (including zero-flux) in the sum; the vacuum threshold rises to `τ_1,τ_2,τ_3` and the minimum total budget is no smaller (checks.log §3).

**Relation to Walsh/cubic flux dictionary (quoted report, re-verified):** under `X≤c` and cubic symmetry, sector traces satisfy individual bounds `Z_1,Z_2≤δ/3`, `Z_3≤δ`, giving `sE_{e,0}≥L+log m_e` etc. (`L+log3=10.10946` for `w=1`, `L+log6=10.8030` for `w=2`, `L+log4=10.3968` for `w=3` with the displayed multiplicities `m_e`; report C8 clarifies that `log(7/t_i)` is not universal when the bottom multiplicity is unknown). The sector budget (0.5) is independent of the Walsh dictionary and applies even without `(B°)`; it shows the exact trade-off between the vacuum oscillation `Ω` and the seven flux gaps.

---

## 5. Corrected threshold window, crossings and budget constants

All numbers below are in the reduced holonomy/rotor model and verified by `checks.py` (`SUMMARY` at end of `checks.log`). `δ=e^{c}−1`, `c=1/8192`, `L=log(1/δ)`:

| quantity | value |
|---|---:|
| `δ` | `1.220777633837710765×10^{-4}` |
| `L=log(1/δ)` | `9.010852311502157` |
| `Ω_crit(1)` (all-sector, common potential) | `12.091537310561987` (`12.09`) |
| `Ω_crit^0(1)` (zero-flux) | `9.837230643342695` (`9.84`) |
| `Ω_1ℓ` (cube, `T=1/2`, Ewald/certified) | `2.066494150941562` |
| residuals `Ω_crit−Ω_1ℓ` / `Ω_crit^0−Ω_1ℓ` | `10.0250431596` / `7.7707364924` |
| `x*`: `θ_free(x*)=δ` | `10.1095459776195` |
| `β_eff^{all,*}=1/(4x*)` / `β_eff^{0,*}=4β_eff^{all,*}` | `0.0247291026277` / `0.0989164105108` |
| wrong `x*` if `θ_free=1/8192` | `10.1096070084` (shift `6.1×10^{-5}`) |
| one-loop crossings `β` (all / zero-flux) | `0.0310805617` / `0.1243222468` |
| `β` where `Ω_crit=12.12` | `1.018728` |
| sector thresholds `τ_0,τ_1,τ_2,τ_3` at `β=1` | `9.83723064, 9.95682111, 10.28895869, 10.59850387` |
| `g_e(τ_0)` (`w=1,2,3`) / equal-share at `Ω_crit` | `9.01099, 9.01104, 9.01111` / `11.068` |
| `u=e^{-1/c1}`, `sm_g` (`m_g/Λ=6.9091`) | `0.067765`, `0.468194` |
| `Ω_glue` corrected / old (`2.09`) | `2.352247` / `4.519955` |
| `Ω_inst`, `Ω_vort` at `β=1` | `1.605×10^{-8}`, `9.138×10^{-8}` |
| model budget sum corrected / old | `4.418742` / `6.586449` (both `≪9.837`) |

**Corrected threshold-window statement.** At `β_eff=1` the exact free-rotor/oscillation window is `9.83723064≤Ω_crit^0<Ω_crit=12.09153731` (rounded `9.84-12.09`; `12.12` is at `β=1.01873`, not `1`), with the sector-resolved refinement: zero-flux vacuum needs vacuum-sector oscillation `Ω≥9.83723`, nonzero-flux vacua need `9.95682/10.28896/10.59850`, and every nonvacuum sector needs a flux gap `Δ_e≥g_e(Ω)≥L≈9.011` (joint equal-share `≥10.9568` as `Ω→∞`, `≈11.07` at `Ω_crit`). The old all-sector threshold `12.0915` is the no-flux-splitting common-potential benchmark, not the vacuum-sector threshold when gaps are available.

---

## 6. Breach-direct assessment and OPEN items

- **No actual-Wilson breach.** Nothing here proves or disproves actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, or principal-box trace/gap. The reduced-model obstruction survives: at `β=1`, one-loop contributes only `2.0665`; the corrected model envelope `4.4187` is far below both `9.837` and `12.0915`; and the sector budget shows a common potential needs `Ω≥9.837` plus `~9-11` flux gaps (or `Ω≈12.09` plus the same gaps), which no controlled Wilson computation supplies.
- **Thin-torus reduced-model counterexample.** At `L=(1,1,r), T=1/2, β=1`, one-loop alone beats `Ω_crit^shape(r)` for `r<r*=0.3439955`; this refutes only the all-shape extrapolation of “one-loop cannot lift” in the crude oscillation criterion. Whether an actual lift occurs for thin tori is `OPEN`: the one-loop potential is `π`-periodic and common to all flux sectors, so (0.5) still requires flux gaps/sector splitting, and the aspect-dependent running of `β_eff` (one-loop coupling at scale `1/L_3`) is not included (report open item (iv)).
- **OPEN:** actual Wilson `V_eff^{(s)}`, one-loop/nonperturbative uniform control at `β_eff=O(1)`, anisotropic RG matching, compact-torus cutoff control for `K=84/210` local-chart statements, and exact sector potentials `V_e` for actual Wilson. No top-tier claim.

---

## 7. Files, reproduction, labels

```
cd [internal archive]
python3 checks.py > checks.log
```
`checks.py` is pure Python 3 stdlib, deterministic, reads no files (`checks.log`: PASS=47, FAIL=0, ~59 s); sections: 0 threshold window/constants; 1 anisotropic one-loop extrema/table/r*; 2 shape-scaling operator law + K=84 Ritz correction/FVC table; 3 sector traces/thresholds/budgets; 4 residuals/glueball budget. `lam84_a105.txt` stores the K=84 `a=1.05, β=1` eigenvalues; `scratch_shape.py`, `scratch_ritz.py`, `scratch_sector.py`, `scratch_diag.py` are exploratory scripts (not needed for reproduction).

**Label summary.** `PROVED`: anisotropic one-loop extrema theorem (2.1)-(2.2); exact sector algebra (4.1)-(4.2); joint budget (0.5) in the reduced scalar sector model; theta identities/periodicity/evenness. `PROVED` local-chart algebra: `H_aniso=κH_iso(β)`, eigenvalue scaling. `NUMERICAL`: all Ewald tables (`r*`, anisotropic one-loop), K=84 corrected Ritz/FVC tables and scan, sector thresholds and budgets, threshold constants/table. `ERRATUM`: report linear-log `Ω_allow(shape)=κΩ_allow` (and the `T/ℓ=0.881364` crossover, FVC ratios, `T=2ℓ` dominance); report `θ_2(4x)` notation slip; report theta notation typo (cosmetic); report printed `β_all*=0.02472895` is the old `θ_free=c` root, correct `0.0247291026` (already noted report F5). `COUNTEREXAMPLE` (reduced model only): one-loop exceeds `Ω_crit^shape` for `r<r*` (thin anisotropic tori), refuting only all-shape extrapolation of the crude bound. `OPEN`: actual 4D SU(2) Wilson theory and all actual-Wilson threshold statements.

**Credits.** Internal: report (cubic extrema theorem/certified constants), report (shape-scaling law, anisotropic one-loop table, K=84 Ritz spectrum), report (sector traces/theorem), report (twist-grading/Weyl-cell adjudications, glueball correction), report (consumer audit/errata), earlier working reports (one-loop formula and thresholds), report (rotor oscillation theorem), report (external survey, no direct external theorem used). External survey context only (no external theorem used as input): Shoal `shoal/yang-mills-mass-gap`, issues #8/#11; OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman cite-only (no license); other survey items as listed in `[internal archive]`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
