# earlier report - Smooth hidden-mode counterexamples for every cube size and finite-order independence: no-go for non-Gaussian barrier extensions and a gauge-compression separator

## Integrator card

- **Slot / wave:** earlier report (High-Risk Wildcard H1), Campaign C16 (UV-wing `(GC*)/(CD-poly-W)`), Wave report.
- **Opening exploited:** earlier report smooth isotropic non-Gaussian counterexample (singleton cubes n=1 only) and its stated open direction (log-concavity / independence structure); earlier report bounded-spectrum Gaussian all-chaos barrier; earlier report bounded-density product barrier and Gaussian composition; earlier report operator criterion.
- **Ledger item moved:** C16-L3 primary (smooth non-Gaussian/covariance counterexamples and barrier scope); C16-L5/C16-L7 secondary (hidden modes; gauge-compression separator).
- **Exact claims / labels:**
  1. **Theorem A (`PROVED` / `COUNTEREXAMPLE`, abstract probability models only).** For every even-or-odd `m≥3`, every `ε>0`, and every cube side `1≤n<L/m` on the 4D torus with well-separated sites `p_1,…,p_m` (cyclic spacing `≥n+1` in one coordinate), the measure `X=Y+Z` (parity code `Y` on the `m` sites, iid `N(0,ε²)` noise, independent Gaussian fill elsewhere) has `C^∞` strictly positive density, covariance `(1+ε²)I` (condition number 1), yet `f=X_{p_1}` satisfies
     `E_n(f)/Var(f) ≤ R_m(ε) := ((1+ε²)^{m−1}−1+ε²)/(1+ε²) → 0` as `ε→0`.
     This extends earlier report from `n=1` to every cube side and to legal UV-wing-style scaling.
  2. **Theorem B (`PROVED` / `COUNTEREXAMPLE`).** For every fixed `k`, choosing `m≥k+1`, the same family is `k`-wise independent (in fact `(m−1)`-wise independent), has all moments finite, scalar covariance, smooth full-support density, and still `E_n/Var→0`. No fixed-order independence can replace Gaussianity.
  3. **Theorem C (`PROVED` density-ratio calibration).** Relative to the matching Gaussian `γ_ε=N(0,(1+ε²)I)`, the block density ratio equals `C_m(ε) e^{−|x|²/(2ε²(1+ε²))} (1/|E_m|)Σ_{y∈E_m} e^{x·y/ε²}`, `C_m(ε)=((1+ε²)/ε²)^{m/2}e^{−m/(2ε²)}`. It tends to `0` as `|x|→∞` for each fixed `ε` and blows up at the block modes as `ε→0`; both uniform density-ratio bounds of earlier report fail, explaining exactly how the counterexample evades the bounded-density/Gaussian composition.
  4. **Gauge-compression separator (`PROVED`, exact finite).** The parity hidden mode is invariant under the Z2 flip of two coordinates, the invariant algebra is nonconstant (`x_3=x_1x_2`), and the gauge-invariant observable `f=x_3` has `E_1(f)=0` (noiseless) and `E_1(f)/Var≤(3ε²+ε⁴)/(1+ε²)→0` (noisy). Gauge compression kills the obstruction only if the symmetry acts transitively on modes.
  5. **Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)`:** `OPEN` (unchanged; no Wilson theorem or Wilson counterexample here).
- **Constants:** `R_3(ε)=(3ε²+ε⁴)/(1+ε²)`; exact `ε=1/2,1/10,1/100` values `13/20, 301/10100, 30001/100010000`; general `R_m`; anchor count `n^4`; separation `s=n+1`, torus side `L=ms`; UV-wing admissible choice `m=12,n_0=2,L_0=36`.
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/checks.py`, `the working archive report/checks.log`, `the working archive report/REPORT.md` (scratch: `slc_probe.py`, not part of the certificate).
- **One-line public summary:** Smooth isotropic hidden-mode measures with scalar covariance, full-support densities, and arbitrary fixed-order independence still give resampling-Poincaré ratio `→0` for every cube size, and the parity mode survives a Z2 gauge-invariant sector; Gaussian/ bounded-density barriers cannot be extended to these hypotheses.

---

## 1. Setting and inherited facts (quoted, with credit)

On the 4D torus `Λ_L=Z_L^4`, for a probability measure `μ` and `1≤n≤L`, let `V_x` be the cube of side `n` anchored at `x`, and
`E_n(f) := n^{-4} Σ_{x∈Λ_L} E_μ Var_μ(f | X_{V_x^c})`, `λ_n(μ)=inf_{f nonconstant} E_n(f)/Var_μ(f)`.
This is the earlier report/earlier report/earlier report normalization: every site lies in exactly `n^4` anchored cubes. By earlier report Lemma O, `(GC*_1)` along the UV-wing sequence `β_k=k+2, b_k=2^k, n_k=b_k n_0, L_k=b_k L_0` (`k even≥12`) is equivalent to `λ_{n_k}(μ_k)→0`.

Inherited, not re-proved here:
- earlier report Theorem 2.1: centered Gaussian with `mI≼C≼MI` satisfies `E_n(f)≥(m/M)Var(f)` for all `f∈L²`, all `n`.
- earlier report Theorem 1.1: `μ≪ν` product with `0<a≤ρ≤b` satisfies `E_n^μ(f)≥(a/b)Var_μ(f)`; composed with Gaussian reference gives `(m/M)(a/b)`.
- earlier report: the `m=3` parity construction with singleton cubes `n=1` gives `λ_1≤(3ε²+ε⁴)/(1+ε²)→0`; its theorem is stated for `n=1` and it left all-cube-size relevance and independence hypotheses open.

## 2. Theorem A: smooth isotropic hidden-mode counterexample for every cube size

### 2.1 Construction

Fix `m≥3`, `ε>0`, and a cube side `n≥1`. Choose pairwise distinct sites `p_1,…,p_m∈Λ_L` such that `p_i,p_j` have cyclic distance `≥n+1` in coordinate 1 for all `i≠j`; this requires `L≥m(n+1)` (e.g. `p_j=(j(n+1),0,0,0)` and `L=m(n+1)`, or any larger `L`). Let `E_m={y∈{±1}^m: ∏_{i=1}^m y_i=1}`, `Y~Unif(E_m)` on the selected sites, `Z_s~N(0,ε²)` iid for all sites `s∈Λ_L` (including the selected ones), independent of `Y`, and set
`X_{p_i}=Y_i+Z_{p_i}` for `i=1..m`. On all other sites put independent `N(0,1+ε²)` (or equivalently independent Rademacher `Y_s` + `Z_s`).

**Density and covariance.** The law of `X_{p_1},…,X_{p_m}` has density
`p_ε(x)=(1/|E_m|) Σ_{y∈E_m} φ_ε(x−y)`, `φ_ε(z)=(2π ε²)^{-m/2}e^{−|z|²/(2ε²)}`,
which is a finite average of strictly positive `C^∞` Gaussians, hence strictly positive and `C^∞`; the remaining coordinates are Gaussian of positive variance, so the full density on `R^{Λ_L}` is `C^∞` and strictly positive. Since `E_m` is a single parity check, every proper subset of `Y_1,…,Y_m` is uniform on `{±1}^{|S|}` (verified exhaustively for `m=3,4,6` in `checks.py` S1). Hence `E Y_i=0`, `E Y_iY_j=1_{i=j}` (`m≥3`), and with `Z` centered independent, `E X=0`, `Cov(X_{p_i},X_{p_j})=(1+ε²)δ_{ij}`; together with the independent fill, `Cov(X)=(1+ε²)I_{Λ_L}`, condition number `1`.

### 2.2 Cube-size bound

Let `f=X_{p_1}` (`Var(f)=1+ε²`) and `1≤n<L/m`. For any anchor `x∈Λ_L`:
- If `p_1∉V_x`, then `p_1∈V_x^c`, so `f` is `σ(X_{V_x^c})`-measurable and `Var(f|X_{V_x^c})=0`.
- If `p_1∈V_x`, pairwise separation implies no other `p_j` (`j≥2`) lies in `V_x` (a cube of side `n` spans an arc of length `n` in each coordinate, containing no two points at cyclic distance `≥n+1`). Hence `X_{p_2},…,X_{p_m}∈V_x^c`. The function `g=∏_{j=2}^m X_{p_j}` is `σ(X_{V_x^c})`-measurable, so
  `E Var(f|X_{V_x^c}) = min_{h ∈ σ(V_x^c)} E[(f−h)²] ≤ E[(X_{p_1}−∏_{j=2}^m X_{p_j})²]`.

**Exact moment identity.** On `E_m`, `Y_1=∏_{j=2}^m Y_j`. Expanding,
`E[(X_{p_1}−∏_{j=2}^m X_{p_j})²] = E[X_{p_1}²] − 2E[X_{p_1}∏_{j=2}^m X_{p_j}] + E[∏_{j=2}^m X_{p_j}²]`.
Now `E X_{p_1}²=1+ε²`; by independence and zero mean of `Z`, `E[X_{p_1}∏_{j=2}^m X_{p_j}]=E[Y_1∏_{j=2}^m Y_j]=1`; and `E[∏_{j=2}^m X_{p_j}²]=∏_{j=2}^m E[(Y_j+Z_j)²]=(1+ε²)^{m−1}`. Therefore
`E[(X_{p_1}−∏_{j=2}^m X_{p_j})²] = (1+ε²)^{m−1} −1 + ε² =: B_m(ε)`.
At `m=3` this is `3ε²+ε⁴`, recovering earlier report exactly; `checks.py` S2 verifies the identity by brute-force exact Gaussian-moment expansion over `E_m` for `m=3,4` at `t=1/4,1/100` and the polynomial coefficients for `m=3..8`.

Exactly `n^4` anchors contain `p_1` (every site lies in `n^4` anchored cubes), so
`E_n(f) = n^{-4} Σ_{x: p_1∈V_x} E Var(f|X_{V_x^c}) ≤ n^{-4}·n^4·B_m(ε) = B_m(ε)`.
Hence
`E_n(f)/Var(f) ≤ R_m(ε) := ((1+ε²)^{m−1}−1+ε²)/(1+ε²) → 0 (ε→0)`.
This proves Theorem A for every cube side `n<L/m`, with no `n=1` restriction. `checks.py` S4 exhaustively verifies on finite 4D tori (`n=1,2,3`, `m=3`, `s=n+1`, `L=3s`) that exactly `n^4` anchors contain `p_1` and no cube contains two block sites.

### 2.3 Actual UV-wing scaling

Take any `m≥11` (e.g. `m=12`), `n_0=2`, `L_0=m(n_0+1)=36`, `n_k=b_k n_0`, `L_k=b_k L_0`, `b_k=2^k`, `k even≥12`. Place `p_j=(j(n_k+1),0,0,0)` for `j=0..m−1`; since `m(n_k+1)=m(b_k n_0+1) ≤ b_k m(n_0+1)=L_k`, all points lie on the torus with pairwise cyclic distance `≥n_k+1>n_k` in coordinate 1 (including between `p_{m−1}` and `p_0`). Legal UV-wing inequalities hold at `n_0=2,L_0=36`: `2n_0+4=8≤36`, `36≤e^{2^k/(17k)}` for `k≥12`, `3n_0−2≤√(n_0L_0)=√72≈8.49≤L_0/4=9` (scaling by `b_k` preserves `3n_k−2≤d_k≤L_k/4` for `b_k≥2`). Thus the witness also exists on the actual UV-wing cube-side scaling. It is a counterexample to any non-Gaussian barrier stated under covariance/smoothness/finite-order independence alone, not a Wilson model.

## 3. Theorem B: no fixed-order independence suffices

Fix any integer `k≥1`. Choose `m≥max(3,k+1)` (any parity works; take `m` even if an "even-parity code" is desired). Every proper subset of the coordinates of `Y~Unif(E_m)` is uniform, so `Y` is `(m−1)`-wise independent, hence `k`-wise independent. Since `X=Y+Z` with independent coordinatewise Gaussian noise, the pairs `(Y_i,Z_i)` for `i∈S` are independent for any `|S|≤m−1`, and each `X_i` has the same scalar law; therefore `X` is `(m−1)`-wise independent (in particular `k`-wise independent) with all moments finite, smooth full-support density, and covariance `(1+ε²)I`. Theorem A applies with `m≥k+1`:
`E_n(f)/Var(f) ≤ R_m(ε)→0` as `ε→0`.
Thus **for every fixed `k`**, `k`-wise independence + smooth positive density + scalar covariance + finite moments do not imply any positive resampling-Poincaré lower bound, even for singleton cubes and any cube side `n<L/m`. Any valid non-Gaussian barrier must use a genuinely global hypothesis (e.g. bounded density ratio, log-concavity/strong curvature with quantified constants, product/independence structure, or a quantitative weak-dependence condition), not any fixed-order independence. `checks.py` S1 verifies exact `(m−1)`-wise uniformity for `m=3,4,6` by exhaustive subset-marginal enumeration.

## 4. Theorem C: density-ratio calibration against the matching Gaussian

Let `γ_ε=N(0,(1+ε²)I_m)` be the centered Gaussian with the same covariance as the block `X_{p_1..p_m}`. Direct algebra gives, for every `x∈R^m`,
`p_ε(x)/γ_ε(x) = C_m(ε) · e^{−|x|²/(2ε²(1+ε²))} · (1/|E_m|)Σ_{y∈E_m} e^{x·y/ε²}`, with `C_m(ε)=((1+ε²)/ε²)^{m/2} e^{−m/(2ε²)} >0`.
(At `x=0`, Jensen gives ratio `C_m(ε)` exactly; `checks.py` S6 verifies the log-ratio algebra numerically for `m=3,4,6` and `ε=1/2,1/10,1/100`.)
- **At the block modes (`x=y_0∈E_m`):** keeping only `y=y_0` in the sum,
  `p_ε(y_0)/γ_ε(y_0) ≥ (1/|E_m|) ((1+ε²)/ε²)^{m/2} e^{m/(2(1+ε²))} → ∞` as `ε→0` (verified in S6 via log lower bounds and growth check).
- **At infinity for fixed `ε>0`:** `p_ε(x)≤(2π ε²)^{−m/2}e^{−(dist(x,E_m))²/(2ε²)}` and `dist(x,E_m)≥|x|−√m`, so
  `log(p_ε/γ_ε) ≤ const −(|x|−√m)²/(2ε²)+|x|²/(2(1+ε²)) → −∞` as `|x|→∞`. Hence `inf_x p_ε/γ_ε=0` (no uniform positive lower density bound), while `sup_x p_ε/γ_ε=∞` as `ε→0`. `checks.py` S6 gives explicit negative log-ratio upper bounds for `R=5,10,20`.
Therefore, relative to the matching Gaussian, the family fails both a uniform positive lower density bound (`a=0`) and any uniform upper bound across the family (`b_ε→∞`), so earlier report's composition `(m/M)(a/b)` does not apply. This pinpoints the density-ratio mechanism of the counterexample.

## 5. Gauge-compression separator (exact finite, `m=3`)

On `E_3={y∈{±1}^3: y_1y_2y_3=1}`, let `g_{12}` flip coordinates `1,2` and fix coordinate 3: `(y_1,y_2,y_3)↦(−y_1,−y_2,y_3)`. Then `g_{12}` preserves `E_3` and the uniform measure, and leaves `y_3` invariant; the invariant algebra is nonconstant (contains `y_3` and `y_1y_2`, equal on `E_3`).
- **Noiseless:** `f(y)=y_3` is `g_{12}`-invariant, `Var(f)=1`, and every two coordinates determine the third (all four fibers of the map `E_3→{±1}^2` omitting any coordinate are singletons). Hence `E_1(f)=Σ_{i=1}^3 E Var(f|Y_{-i})=0`. `checks.py` S5 verifies closure of `E_3` under `g_{12}`, invariance of `f`, singleton fibers, and `Var(f)=1`.
- **Noisy (`X=Y+Z`):** the density `p_ε` is invariant under the simultaneous Z2 flip of coordinates `1,2` (it permutes `E_3` and preserves the isotropic Gaussian law), and `f=X_3` is invariant. `E_1(f) = Σ_{i=1}^3 E Var(f|X_{-i})`: for anchors `i=1,2`, `f=X_3` is measurable with respect to `X_{-i}` (which contains `X_3`), so the term is `0`; for `i=3`, `E Var(X_3|X_1,X_2) ≤ E[(X_3−X_1X_2)²] = 3ε²+ε⁴` by the S2 identity. Hence `E_1(f)/Var(f) ≤ (3ε²+ε⁴)/(1+ε²)→0` (S5 checks the moment identity and monotone ratio).

**Separator statement.** Gauge compression by a Z2 symmetry that leaves a nonconstant invariant algebra does **not** remove the hidden-mode witness: the gauge-invariant cycle product `x_1x_2=x_3` still has `E_1→0`. The obstruction is removed only when the symmetry acts transitively on the hidden modes: the full even-flip group `K={id,flip12,flip13,flip23}` of order 4 acts transitively on `E_3`, so every `K`-invariant function is constant on `E_3` (and any `K`-invariant smooth function of `X` is `O(ε)`-constant around the modes). Thus neither "gauge-variant" alone nor pairwise/smooth covariance data is the right separator; the separator is whether the invariant algebra can distinguish the hidden modes. This is an abstract hidden-mode/gauge-invariance statement, not an actual lattice gauge or Wilson construction.

## 6. Ledger status change and scope

- **C16-L3:** moves from "bounded-density barrier (earlier report) + smooth `n=1` counterexample (earlier report)" to: counterexample exists for **every cube side `n<L/m`**, on actual UV-wing-style scaling, and under **any fixed-order independence**; the bounded-density/Gaussian density-ratio route is calibrated sharply (both uniform bounds fail). No non-Gaussian barrier extension based on covariance, smoothness, finite moments, or fixed-order independence can hold. The positive bounded-density barrier of earlier report and Gaussian barrier of earlier report remain valid in their stated classes.
- **C16-L5/C16-L7 (secondary):** hidden parity mode survives a Z2 gauge-invariant sector when invariant functions remain mode-separating; transitively-acting symmetry compresses it to constants. This is a separator between the hidden-mode mechanism and gauge compression.
- **Scope/labels:** Theorem A, its cube-size bound and exact moment identity and finite torus checks: `PROVED` exact algebra/computer-assisted enumeration; the family itself: `COUNTEREXAMPLE` (explicit smooth probability measures on finite-dimensional `R^{Λ_L}`, not 4D SU(2) Wilson). Theorem B: `PROVED`/`COUNTEREXAMPLE` (abstract probability models). Theorem C: `PROVED` algebra + `NUMERICAL` sample checks. Gauge separator: `PROVED` exact finite enumeration. **Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)_diag`, mass gap: `OPEN`.** No Clay-level or Wilson claim is made.

## 7. Reproducibility

`cd the working archive report && python3 checks.py > checks.log 2>&1` (pure Python 3 stdlib, deterministic, exact `Fraction` arithmetic for S1-S5; `math` for S6 density-ratio samples). Expected exit code `0` and `TOTAL PASS=80 FAIL=0` (exact count printed in `checks.log`). Files: `CLAIM.md`, `checks.py`, `checks.log`, `REPORT.md`. Scratch only: `slc_probe.py` (exploratory strongly-log-concave numerical probe; not part of the certificate and no claim relies on it).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
