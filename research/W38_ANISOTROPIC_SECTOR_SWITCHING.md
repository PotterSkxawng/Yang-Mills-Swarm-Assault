# report - Anisotropic flux/twist sector calculus, sharp all-shape twist-budget LP, and reduced-model flux-vacuum switching

**Role:** Proof/Breach 3 (P3), Campaign C04. **Workdir (all writes):** `the working archive`.

**Labels:** `PROVED` = exact finite algebra / finite-dimensional theorem under the displayed hypotheses; `PROVED-CONDITIONAL` = transfer under a named unproved hypothesis; `NUMERICAL` = deterministic float/Decimal evaluation of exact formulas; `COUNTEREXAMPLE` = explicit counterexample in the stated reduced model or positive-sector class (never an actual 4D SU(2) Wilson counterexample); `OPEN` = actual 4D SU(2) Wilson dynamics. **No actual 4D SU(2) Wilson theorem or counterexample is claimed.**

---

## 0. Verdict at a glance

1. **Exact anisotropic sector calculus (`PROVED`, reduced free-rotor/holonomy model; isotropic case reproduces report).** For a rectangular spatial torus with anisotropy parameters `x=(x_1,x_2,x_3)>0` (`x_j = T L_j^2/(2β V)`, so `∏θ_3(x_j)` is the anisotropic free trace of report), put
   `A_0 := ∏_j θ_3(4x_j)`, `Z_0 := (A_0+1)/2`, `Z_e := (1/2)∏_j [θ_3(4x_j) if e_j=0 else θ_2(4x_j)]` (`e∈{0,1}^3\{0}`).
   Then `∑_e Z_e = 1+θ_free(x)`, the sector-`e` free ground energy is `x·e`, and the excited traces are
   \[
   \theta_0^{\rm exc}=\frac{A_0-1}{2},\qquad
   \theta_e^{\rm exc}=e^{x\cdot e}Z_e-1=\frac{A_0}{2}\prod_{j:e_j=1}b(x_j)-1\quad(e\ne0),
   \qquad b(x):=\frac{e^x\theta_2(4x)}{\theta_3(4x)} .
   \tag{0.1}
   \]
   Consequently, with `B_e:=∏_{j:e_j=1}b(x_j)`,
   \[
   \boxed{\ \theta_e^{\rm exc}<\theta_0^{\rm exc}\iff B_e<1+\frac1{A_0}\ } \qquad(e\ne0).
   \tag{0.2}
   \]
   This exact factorization is the anisotropic refinement of report Lemma 3.1. Also `0<Z_e<Z_0` for every `e≠0` and every `x>0`: **full-weight vacuum dominance survives arbitrary anisotropy** (since `0<θ_2(4x)<θ_3(4x)`), so there is no full-weight flux-vacuum switch in the free rotor.

2. **Sharp twist-budget LP for arbitrary subsets and arbitrary shapes (`PROVED`, finite-`N` Wilson algebra).** For any nonempty `S⊆Z_2^3\{0}`, let `K_S` be the sharp constant in `1-p_0 ≤ K_S ε` when `1-r_k≤ε` for all `k∈S` over all positive sector weights. Then `K_S=∞` if `span S≠Z_2^3`; otherwise `K_S` depends only on the `GL(3,2)` orbit of `S`:
   \[
   \begin{array}{c|cccccc}
   S\text{ type}&\text{basis }(3)&\text{4-set containing a line}&\text{4-cap}&\text{5-set}&\text{6-set}&\text{all 7}\\\hline
   K_S&3/2&5/4&1&1&1&7/8
   \end{array}
   \tag{0.3}
   \]
   Hence on **any** spatial torus (cubic or not), if `z≤A` and `r_k≥1-ε` for all `k∈S`, then `(B°)` holds whenever
   \[
   r_k\ge 1-\frac{\delta-A}{K_S(1+\delta)}=:r_S(A),\qquad\delta=e^{1/8192}-1,
   \tag{0.4}
   \]
   sharp in the positive-sector class. `S`=all seven gives `r_7(A)=(7-δ+8A)/(7(1+δ))`; a three-element basis gives `r_3(A)=(3+δ+2A)/(3(1+δ))`; cubic symmetry reduces (0.3) to report's `K=(3/2,1,1,5/4,7/8)`. Non-spanning twist sets never bound `(B°)`.

3. **Anisotropy-driven flux-vacuum switching in the reduced sector-scalar model (`COUNTEREXAMPLE` to isotropic Lemma 3.1 on anisotropic tori; `NUMERICAL` certified brackets).** The reduced-model sector oscillation threshold is `τ_e=log(θ_e^exc/δ)`. For the FVC transverse shapes at `T=1/2` (`x_j=L_j^2/(4βV)`):
   - Cubic `T_3=(1,1,1)`: isotropic ordering `θ_0^exc<θ_e^exc` holds; zero flux is the cheapest vacuum threshold.
   - `T_1=(2,1,1)`: at `β=1/2`, `x=(1,1/4,1/4)`, `θ_0^exc=1.128673865`, `θ_{010}^exc=θ_{001}^exc=1.090826017` (thin-direction flux cheaper); at `β=1`, `x=(1/2,1/8,1/8)`, `θ_0^exc=3.494037229 < θ_{010}^exc=3.526…` (zero cheaper). Exact switching root `β_*^{T_1}=0.829867143714526…` (`NUMERICAL`, 40-digit Decimal bracket): thin flux cheaper for `β<β_*`, zero cheaper for `β>β_*`.
   - `T_2=(2,2,1)`: at `β=1`, `x=(1/4,1/4,1/16)`,
     \[
     \theta_0^{\rm exc}=5.069480103,\qquad \theta_{001}^{\rm exc}=4.928680709<\theta_0^{\rm exc}
     \tag{0.5}
     \]
     (strict difference `0.1408`; `τ_{001}=10.605924 < τ_0=10.634091`). Switching root `β_*^{T_2}=2.000443671854695…`: thin-direction flux is the cheapest threshold for `β<β_*`, zero flux for `β>β_*`. Thus at `β=1` the two mixed-aspect FVC tori `T_1=(2,1,1)` and `T_2=(2,2,1)` are in **opposite** phases (`T_1` zero, `T_2` flux), refuting any shape-uniform "zero-flux cheapest vacuum" reading of earlier working reports.
   - At `β=1` `T_2`, unit flux in the thin direction is also the global minimizer among all eight sectors (weight-2/3 products `B_e` are larger).

4. **Anisotropic twisted-ratio constraints (`PROVED` exact identities; `NUMERICAL` table values).** For all `k∈Z_2^3\{0}`,
   \[
   r_k(x)=\frac{\prod_j\bigl(\theta_3(4x_j)+(-1)^{k_j}\theta_2(4x_j)\bigr)+1}{\prod_j\theta_3(x_j)+1}
   =\frac{A_\theta\prod_{j:k_j=1}\rho_j+1}{\prod_j\theta_3(x_j)+1},\qquad
   \rho_j:=\frac{\theta_4(x_j)}{\theta_3(x_j)}\in(0,1),\quad A_\theta:=\prod_j\theta_3(x_j).
   \tag{0.6}
   \]
   Thus anisotropy splits the seven twists: `r_k` is increasing in `R_k=∏_{j:k_j=1}\rho_j`, `r_{111}` is still the unique smallest, while the most stringent weight-1/weight-2 twist switches with shape. At `T_2, β=1`: `r_{111}=0.0110996`, `max r_k=0.0112019` (at `k=(0,0,1)`? table in `checks.log`); at `T_1, β=1`: `r_{111}=0.0156254`, `max r_k=0.0297844`.

5. **Red-team audit.**
   - *No overclaim to actual Wilson.* Actual finite-`N` Wilson still satisfies `p_0>p_e` for every `e≠0` (conditional only on strict twist positivity / Smith Lemma 4.39) and zero-flux ground state by Perron-Frobenius. The switching in (3) is **not** a sector-probability switch: it is a switch of the minimizer of the reduced free excited trace `θ_e^exc` / scalar-model threshold `τ_e`; `Z_0>Z_e` always in the free rotor too. No 4D Wilson counterexample or Clay claim is made.
   - *Sharpness of (0.3) is in the positive-block class*, not claimed Wilson-realizable; spanning conditions are exact and one/two twists are provably insufficient.
   - *Monotonicity of `b(x)` is not needed* for (0.2), (0.5), or the `β=1` phase statements; root counts were obtained by sign scan plus high-precision bisection (`NUMERICAL`). At tiny `β` double-precision cancellation was ignored; Decimal brackets are at the moderate roots reported.
   - *Conventions.* Isotropic specialization reproduces report's `θ_w^exc=(2.285028123,2.575307114,3.589835505,4.892246258)` and `∑Z_e=1+θ_free` to `<1e-8` (`checks.py` S1); anisotropic `x_j` matches report's `theta_free=1/2(∏θ_3(x_j)-1)`.

6. **Consumer bridge (C02/C03/C04).** (i) Any anisotropic sector-scalar budget must use the shape-specific `θ_e^exc` and `τ_min=min_e τ_e`; at `T_2, β=1` the zero-flux formula overstates the required oscillation by `0.028` and misidentifies the cheapest vacuum. (ii) The joint trace budget of report should be indexed by the sector achieving `τ_min`, with `Δ_e` measured from that sector, subject to the usual Perron-Frobenius zero-flux restriction for actual Wilson. (iii) Cross-shape twisted-ratio bounds must use `K_S` from (0.3): on non-cubic tori the cubic class reduction is unavailable; three twists suffice only when independent (`K=3/2`), all seven give the sharpest `7/8`. (iv) Low-dimensional/truncation teams should test the `T_1/T_2` switch at `β_*` as a sharp benchmark for shape-dependent sector truncations.

---

## 1. Proofs of the exact statements

### 1.1 Theorem A (anisotropic sector calculus)
Expand `θ_3(x_j)=θ_3(4x_j)+θ_2(4x_j)` (even/odd mode splitting). Then
`∏_j θ_3(x_j)=∑_{e∈{0,1}^3}∏_j f_{e_j}(4x_j)` where `f_0=θ_3`, `f_1=θ_2`. The global Weyl quotient identifies modes `m~−m`; only the zero mode in `e=0` is fixed, so `Z_0=(∏f_0+1)/2` and `Z_e=(1/2)∏f_{e_j}` for `e≠0`. Summing gives `∑_e Z_e=(∏θ_3(x_j)+1)/2=1+1/2(∏θ_3(x_j)-1)`. The minimum of `∑x_jm_j^2` on the parity class `m≡e (mod 2)` is `x·e` (choose `m_j=1` when `e_j=1`), giving `θ_e^exc=e^{x·e}Z_e−1`. For `e≠0`, `e^{x·e}Z_e=(A_0/2)∏_{j:e_j=1}(e^{x_j}θ_2(4x_j)/θ_3(4x_j))=(A_0/2)B_e`. Subtracting `(A_0−1)/2` gives `θ_e^exc−θ_0^exc=(A_0/2)(B_e−1)+1/2`, proving (0.2). `θ_2(4x)<θ_3(4x)` termwise (odd vs even positive series with shifted half-integers) gives `Z_e≤(1/2)A_0<Z_0`. Twisted ratios follow from `∑_e(-1)^{e·k}Z_e=1/2[∏_j(f_0+(-1)^{k_j}f_1)+1]` and `∑_e Z_e`; with `f_0−f_1=θ_4(x_j)` for `k_j=1` this yields (0.6). `∎`

### 1.2 Theorem B (sharp `K_S`)
For sector weights `p_e≥0`, put `q_e=2p_e` (normalizing `d_k≤1`); the LP is `max 1/2∑_e q_e` subject to `q_e≥0` and `∑_{e:e·k=1}q_e≤1` for `k∈S`. Its dual is `min ∑_{k∈S} y_k` subject to `y_k≥0` and `∑_{k:e·k=1}y_k≥1/2` for every `e≠0`. If `span S≠Z_2^3`, choose `0≠e∈S^⊥`; putting mass in `q_e` leaves all constraints zero, so `K_S=∞`. For spanning `S`, `GL(3,2)` preserves the incidence structure and acts transitively on bases/4-caps/5-sets/6-sets and on 4-sets containing a line; exact `Fraction` vertex enumeration gives primal optima and dual certificates:
- basis `{1,2,4}`: primal `q=(1,1,0,1,0,0,0)`, dual `y=(1/2,1/2,1/2)`, `K=3/2`;
- line-4 `{1,2,3,4}`: primal `q=(1/2,1/2,1/2,1,0,0,0)`, dual `y=(1/4,1/4,1/4,1/2)`, `K=5/4`;
- cap-4 `{4,5,6,7}`, 5-set, 6-set: dual `y=1/4` on four points (with zeros permitted), `K=1`;
- all 7: `y_k=1/8`, `K=7/8`.
Weak duality gives the universal bounds; primal feasibility gives sharpness. With `z≤A` and `q≤q_allow=(δ−A)/(1+A)`, `Φ≤K_Sε` implies `q=Φ/(1−Φ)≤K_Sε/(1−K_Sε)≤q_allow` iff `K_Sε≤(δ−A)/(1+δ)`, which is (0.4). (`K_S` vertex/dual arithmetic all checked exactly in `checks.py` S3.) `∎`

### 1.3 Switching criterion and tables
Evaluating (0.2) at `T_1,T_2,T_3` yields the tables in §0 and `checks.log`; the identity `θ_0−θ_e=(1+A_0(1−B_e))/2` is verified directly to `1e-10` in `checks.py` S1. At `T_2, β=1`, `θ_0−θ_{001}=0.1407994>0`, proving (0.5) without asymptotic assumptions. Root brackets were obtained by 40-digit `Decimal` theta sums and bisection (`checks.py` S5); bracket width `<1e-30` internally (printed at 15 digits).

---

## 2. Reproducibility
```
cd the working archive && python3 checks.py > checks.log   # SUMMARY PASS=52 FAIL=0
```
Sections: S0 constants; S1 isotropic benchmark + exact anisotropic identity + `Z_0>Z_e`; S2 `T_1/T_2/T_3` counterexample/table; S3 exact `Fraction` LP `K_S` for all six orbits + threshold consistency; S4 twisted-ratio identity; S5 Decimal root brackets and phase signs.

## 3. Status
- `PROVED` (finite algebra/reduced model): anisotropic sector calculus (0.1)-(0.2), full-weight `Z_0>Z_e`, twisted-ratio identity (0.6), exact all-subset LP constants (0.3) and sharp sufficient thresholds (0.4) for finite-`N` Wilson algebra.
- `COUNTEREXAMPLE` (reduced sector-scalar model): `T_2=(2,2,1), β=1` has `θ_{001}^exc<θ_0^exc`; `T_1=(2,1,1), β=1/2` likewise; isotropic `θ_0<θ_e` ordering is not shape-uniform.
- `NUMERICAL`: switching roots `β_*^{T_1}=0.829867143714526…`, `β_*^{T_2}=2.000443671854695…`, table values, twisted-ratio table.
- `OPEN`: all actual 4D SU(2) Wilson principal-box sector traces/gaps/twists, `(P_sec)`, `(B°)`, `(B_tun)`, Smith `E`, Clay mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
