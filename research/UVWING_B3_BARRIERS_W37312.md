# report - B3 Breach-Constructive/Adversarial: UV-wing `(GC*)/(CD-poly-W)`

**Slot:** report (B3 Breach-Constructive/Adversarial) · **Opening 35:** UV-wing `(GC*)/(CD-poly-W)`
**Labels (strict):** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual-Wilson status unchanged (`OPEN`).** No unconditional proof of `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, or `(SVG-W)` for actual 4D SU(2) Wilson is obtained, and no Wilson counterexample is constructed. The full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on the quoted Cor. 166 + a covariance/fine witness. No a candidate result or Clay claim; no breakthrough in this slot.

2. **External integration (`QUOTE` from report verified survey).** report's primary-source survey finds **no external 4D weak-coupling covariance/BP/witness theorem**. The newest relevant external items are adjacent or strong-coupling only:
   - **rStation #2** (AI-generated, unrefereed, no explicit licence; cite only) claims a corner inequality and strong-coupling Bakry-Émery range `β_W < 1/8` (4D SU(2), fixed spacing), with counter-caveats on the `β=0` Hamiltonian endpoint and an unavailable companion `[CO26b]`; **#11** claims a linkwise forced-Hessian range `β_W < 9/56` (unrefereed, cite only).
   - **Yi Yu, Zenodo 25530047** (created 2026-12-22; DOI `10.5281/zenodo.25530047`; no licence listed; cite only; AI agents, no human peer review) certifies exact rational SU(3) plaquette bounds at `β=6`; fixed spacing, no covariance/BP/gap content.
   - **arhancanli/yang-mills-mass-gap** (no licence; cite only; AI-assisted, internal AI referees) remains a WIP conditional reduction (threshold `0.058`, small box up to `b≤0.91`, explicit `mass gap NOT proved`); its obstructions are candidate constraints, not inputs.
   - Lower-dimensional results (Goldstein-Guevara 3D abelian Higgs/scalar QED3, `marikgoldstein/qed3-mass-gap` Apache-2.0 and Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0; Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0; Misumi arXiv:2612.00849; Piazza-Shen arXiv:2610.35286) and existence/statement-fidelity assets (an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Shoal `shoal/yang-mills-mass-gap` issues #8, #11; Alpöge-Sussman cite-only unlicensed; `hairer/humanise-yang-mills` CC-BY-4.0 PR #339 free-field control; Cohen one-phase equivalences) supply no 4D UV-wing covariance or fine/fibre witness. Full credit ledger is in `the working archive` §7-§8.

3. **New Gaussian linear-mode barrier (`PROVED`, non-stationary extension).** Let `O` be **any** centered Gaussian vector on the fine torus with covariance `C` satisfying `m I ⪯ C ⪯ M I` (`0<m≤M<∞`). Then for every linear functional `F = ∑ a_x O_x` (real or complex `a`), every cube side `n≥1`, and every torus size,
   \[
   E'_n(F)\ge m\sum_x|a_x|^2,\qquad \operatorname{Var}(F)\le M\sum_x|a_x|^2
   \quad\Longrightarrow\quad
   \frac{E'_n(F)}{\operatorname{Var}(F)}\ge \frac{m}{M}>0 .
   \tag{0.1}
   \]
   This removes stationarity/translation-invariance and the diagonal-Fourier assumption from earlier working reports, and covers complex linear modes. No linear additive mode in any bounded-covariance Gaussian field (including non-stationary) can witness `(GC*_1)`. Exact finite check on a non-circulant rank-one covariance on 1D torus `L=8, n=2`: 30 random coefficient vectors give minimum ratio `0.458678 ≥ m/M = 0.225806` (`checks.log` §4). See §2 for the proof; it is Gaussian-specific (conditional covariance formula) and does **not** extend automatically to interacting Wilson.

4. **Bounded fine/fibre witness repair for the report alternating-fibre Gaussian toy (`PROVED` in the abstract Gaussian toy; NOT Wilson/gauge).** report's counterexample to "coarse BP + RP forbids a fine/fibre witness" used the **unbounded** linear statistic `F_k = ∑_y a_y h_y`, leaving boundedness open. Replacing it by the bounded observable
   \[
   \phi_k:=\tanh(F_k/\sigma_k),\qquad \sigma_k^2:=\operatorname{Var}(F_k),
   \tag{0.2}
   \]
   preserves the witness: since `|tanh u - tanh v|≤|u-v|/σ_k` and the conditional variance of `F_k` given any fine cube exterior is bounded by `C(n_0)` (uniform in `L_0`; Dirichlet Green sum `S_{n_0}`, with `S_2=4` exact), one gets
   \[
   E'_{n_k}(\phi_k)\le \frac{L_0^4}{n_0^4}\frac{C(n_0)}{\sigma_k^2},\qquad
   \operatorname{Var}(\phi_k)=\operatorname{Var}(\tanh N(0,1))=0.394294\ldots,
   \tag{0.3}
   \]
   and since `σ_k^2 ≍ L_0^5`, the ratio is `O(n_0/L_0)→0`. Idealised aligned-cube bound `≤ λ(p)S_{n_0}/(8v) ≈ 25.03/L_0` (`checks.log` §5: 0.299 at `k=12`, `2.39e-5` at `k=40`, `2.33e-8` at `k=60`). The toy is an abstract Gaussian/RP measure with product coarse law `BP(n_0,1)` and **not** a gauge-invariant SU(2) Wilson model; a genuine bounded gauge-invariant fine/fibre Wilson witness remains `OPEN`.

5. **Adversarial checks of rStation / Yi Yu / product-Haar (`PROVED` finite checks).**
   - **rStation #2:** independently checked the SU(2) corner inequality `|H|≤∑_i‖σ_i‖²` on 300 deterministic random samples (max `|H|/RHS=0.7956`), the sharp `V=-I` aligned value `H/|v|²=4`, the vertex-sum constant `4d` on a random 4D `L=2` lattice (`0.742` of bound), and a direct exact `t²`-coefficient Hessian of `Σ_p ReTr U_p` on random `L=2` SU(2) configuration (`0.0116` of bound). Threshold arithmetic verified exactly: `|β|<1/32 ⇔ β_W<1/8` (`β_W=4β`), old `β_W<1/12`, factor `3/2`. **Not** a re-proof of every step in rStation #2; its own stated limits (fixed spacing, strong coupling, no continuum) are accurate.
   - **rStation #11:** threshold arithmetic verified: `K_inv=N/2+N/(2d-1)-4dN|β|` at `N=2,d=4` gives intercept `9/7`, `|β|<9/224`, `β_W<9/56≈0.160714` (forced-Hessian derivation itself not independently proved here; `CLAIMED`).
   - **No UV-wing bearing:** along the UV-wing sequence `β_W=β_k=k+2≥14` for all even `k≥12`; `β_W` exceeds `1/8` by factor `112` at `k=12`, exceeds `9/56`, lies `6.28×` above the crossover `β_co≈2.23`, and both curvature constants are strictly negative (`1-8β_W≤-111`; `K_inv=-775/7` at `k=12`). Neither rStation claim reaches `(GC*)`/`(CD-poly-W)`.
   - **Yi Yu:** conditional interval `[0.428520,0.638572]` is nested in unconditional `[0.262983,0.721948]` (widths `0.210052`, `0.458965`), but is SU(3), `β=6`, fixed spacing, no covariance/gap; no bearing.
   - **β=0 product-Haar fine plaquette:** for the centered plaquette `O_p` on a torus `L≥2n`, exact cube-union count gives `E'_n(O_p)/Var(O_p)=(n^4+2n^3)/n^4=1+2/n` (`n=2,4,8,16` enumerated exactly), tending to `1`, not `0`. A local fine plaquette is not a `(GC*_1)` witness at `β=0`.

6. **Surviving open targets (unchanged).** `(CD-subexp-subseq-W)` for a fixed local bounded gauge-invariant observable, equivalently near-vacuum spectral weight `ν_k([1-δ_k,1])≥c_k/2` with `δ_k≈(log(1/c_k)+O(1))/d_k`, or `(SVG-W)/(GI-LM)` (quantitative small-volume weak-coupling Gaussian comparison), or a genuinely fine/fibre **bounded gauge-invariant Wilson** witness with `E'_{n_k}(f_k)/Var(f_k)→0` outside the shifted-coarse-pullback class. All remain `OPEN`.

---

## 1. Pinned UV-wing sequence and quoted inputs

For even `k≥12` (`QUOTE` earlier working reports/earlier working reports, rechecked in `checks.log` §1):
\[
\beta_k=k+2,\quad b_k=2^k,\quad L_{0,k}=2^{k/2},\quad L_k=b_kL_{0,k}=2^{3k/2},\quad
n_k=2^kn_0\ (n_0\ge2),
\]
\[
d_k:=\lfloor\sqrt{n_kL_k}\rfloor,\qquad
c_G=\frac{11}{3\pi^2}=0.371511006689\ldots,\qquad
\delta_k:=\beta_k-c_G\log L_k=2+0.613732289750\ldots k\to\infty .
\]
At `k=12`: `β=14, L0=64, L=262144, n_k=8192, d_k=46340, δ_k=9.364787`; `d_k/n_k→√(L0/n0)→∞`, `d_k/L_k→0`; `3n_k-2≤d_k≤L_k/4` and Cor. 166 range `2n_0+4≤L_0≤e^{2^k/(17k)}` hold.

Quoted inputs used only as in prior reports: Cor. 166 (straight-path coarse block law satisfies `BP(n,1/2)` for all `n≥2` and allowed `β∈[0,k+2]`, all shifted origins); Theorem 64 covariance bound `|Cov(f,g)|≤B exp(-ϖκ/(e²q_n))`, `κ=⌊(d+2)/n⌋-2`, `q_n=(2+1/n)^4`; Cor. 102 dyadic BP propagation; Lemma 1.1 `(GC*_1)⇔(BP-fail_1)`; OS spectral representation. None is strengthened here.

Target definitions: `(GC*_1)` bounded real gauge-invariant `f_k` with `E'_{n_k}(f_k)/Var_{μ_k}(f_k)→0`; `(CD-poly-W)` fixed bounded local real gauge-invariant `O` with `|Cov_{μ_k}(O_0,O_{d_ke_0})|≥c_0k^{-A}d_k^{-B}`; `(CD-subexp-subseq-W)` subsequence/mesoscopic `r_m` version with `log(1/c_m)+log(1+r_m)=o(r_m/n_{k_m})`.

---

## 2. New barrier: non-stationary Gaussian linear-mode theorem

**Theorem 2.1 (`PROVED`).** Let `O=(O_x)_{x∈Λ_L^d}` be a centered Gaussian vector with covariance matrix `C` satisfying `m I ⪯ C ⪯ M I` for `0<m≤M<∞`. For every real linear functional `F=∑_x a_xO_x` and every integer `n≥1`,
\[
\frac{E'_n(F)}{\operatorname{Var}(F)}\ge\frac{m}{M}>0,\qquad
E'_n(F):=\frac1{n^d}\sum_{z∈Λ_L^d}\mathbb E\bigl[(F-P_zF)^2\bigr].
\tag{2.1}
\]

*Proof.* Put `A=C^{-1}`, so `M^{-1}I⪯A⪯m^{-1}I`. For a cube `V_z` of side `n`, conditioning a Gaussian on `V_z^c` gives conditional covariance `Σ_z=(A_{V_z,V_z})^{-1}`. From `A_{V_z,V_z}⪯m^{-1}I` follows `Σ_z⪰mI`, hence `E[(F-P_zF)^2]=a_{V_z}^TΣ_za_{V_z}≥m∑_{x∈V_z}a_x^2`. Each site belongs to exactly `n^d` cubes, so `∑_z∑_{x∈V_z}a_x^2=n^d∑_xa_x^2`. Thus `E'_n(F)≥m∑_xa_x^2`. Also `Var(F)=a^TCa≤M∑_xa_x^2`; divide. Complex coefficients follow by applying the real inequality to real and imaginary parts (or directly with Hermitian covariance). ∎

**Remarks.** (i) No stationarity, translation invariance, or Fourier diagonalisation is used; the covariance need not be circulant. (ii) It strictly contains the stationary-symbol result of report/265 (`c≤\hat C(p)≤C`). (iii) Exact finite check (`checks.log` §4): 1D torus `L=8`, cube `n=2`, non-circulant rank-one covariance `C=mI+(M-m)vv^T` with `m=0.70,M=3.10`; 30 random `a`, minimum `E'_2(F)/Var(F)=0.458678≥m/M=0.225806`; uniform mode `0.715565`. (iv) Sharpness in the class: product/diagonal `C=cI` gives ratio `1` for localized modes; no linear additive mode can witness `(GC*_1)` in any bounded-covariance Gaussian model. (v) It does **not** rule out nonlinear/indicator witnesses or non-Gaussian Wilson measures; indeed the next section exhibits a bounded nonlinear toy witness.

---

## 3. Constructive repair: bounded fine/fibre witness in the report alternating-fibre Gaussian toy

report §3 (`COUNTEREXAMPLE`, abstract Gaussian class) defined on block coordinates `(y,r)∈Λ_{L_0}^4×{0,…,b-1}^4` (with `b=2^k` even, `L_0=L_{0,k}`, `n_0≥2`, `n_k=b n_0`):
\[
\phi_{y,r}=V_y+s(r)h_y,\qquad s(r)=(-1)^{r_1+\cdots+r_4},
\]
with `V_y` iid `N(0,1)` and `h` an independent massless Gaussian field on `Λ_{L_0}` (`\hat C_h(p)=1/\lambda(p)`, zero mode removed). Because `b` is even, `∑_rs(r)=0` (`checks.log` §5 exact for `b=2,4,8`), so the anchored block average equals `V_y`; the coarse law is product Gaussian, satisfying `BP(n_0,1)` and RP. With `F_k:=b^{-4}∑_{y,r}s(r)a_y\phi_{y,r}=∑_ya_yh_y`, `a_y=cos(p·y)`, `p=2πm/L_0`, `m=⌊√(L_0/n_0)⌋`, report proved `E'_{n_k}(F_k)/Var(F_k)=O(n_0/L_0)→0`, but `F_k` is unbounded.

**Proposition 3.1 (`PROVED` in the abstract Gaussian toy; `NOT WILSON/GAUGE`).** Set `σ_k^2:=Var(F_k)` and `φ_k:=\tanh(F_k/σ_k)`. Then `φ_k` is bounded (`|φ_k|≤1`), real, and
\[
\frac{E'_{n_k}(\phi_k)}{\operatorname{Var}(\phi_k)}\longrightarrow0
\quad\text{as }k\to\infty\ (\text{even}).
\tag{3.1}
\]

*Proof sketch (complete finite algebra in `checks.log` §5).* On a fine cube `V_x` of side `n_k=b n_0`, conditioning on `φ` outside `V_x` leaves at most the blocks overlapping `V_x` random: at most `O(n_0^4)` coarse blocks (boundary blocks included in a constant `C(n_0)`). On those blocks, the conditional covariance of `F_k` is bounded by the 4D Dirichlet Green quadratic form of a cube of side `n_0+O(1)`, giving `Var(F_k | V_x^c)≤C(n_0)` uniformly in `L_0`; the ideal aligned-cube constant is `S_{n_0}=1^T(-Δ_D)^{-1}1`, with exact value `S_2=4.000000` (`n_0=2`), `S_3=32.470982`. Since `|tanh u-\tanh v|≤|u-v|/σ_k`, conditional variance of `φ_k` is at most `C(n_0)/σ_k^2`. Averaging over `L_k^4=b^4L_0^4` fine cube origins and dividing by `n_k^4=b^4n_0^4` yields `E'_{n_k}(φ_k)≤(L_0^4/n_0^4)C(n_0)/σ_k^2`. Now `σ_k^2≍L_0^4\lambda(p)^{-1}≍L_0^5` (`\lambda(p)≍1/(n_0L_0)`), while `Var(\tanh(F_k/σ_k))=\operatorname{Var}(\tanh N(0,1))=0.39429449\ldots>0` by symmetry and Gaussianity. Hence `E'_{n_k}(φ_k)/Var(φ_k)=O(n_0/L_0)→0`. ∎

**Numerical table (ideal aligned cube, `n_0=2`, `L_0=2^{k/2}`, `m=⌊√(L_0/2)⌋`, `p=2πm/L_0`, `\lambda(p)=4\sin^2(p/2)`, `\operatorname{Var}(\tanh N)=0.39429449`; `checks.log` §5):** upper bound `\lambda(p)S_2/(8v)`:

| `k` | `L_0` | `m` | `λ(p)` | bound | `L_0·bound` |
|---:|---:|---:|---:|---:|---:|
| 12 | 64 | 5 | 2.3616e-1 | 2.9947e-1 | 19.17 |
| 20 | 1 024 | 22 | 1.8195e-2 | 2.3073e-2 | 23.63 |
| 32 | 65 536 | 181 | 3.0112e-4 | 3.8185e-4 | 25.03 |
| 40 | 1 048 576 | 724 | 1.8821e-5 | 2.3866e-5 | 25.03 |
| 60 | 1 073 741 824 | 23 170 | 1.8383e-8 | 2.3311e-8 | 25.03 |

**Scope / limits.** This is an abstract probability counterexample to the black-box implication "anchored coarse BP + RP ⇒ no bounded fine/fibre witness"; it is **not** a gauge-invariant SU(2) measure and the field `φ_{y,r}` is not a lattice gauge link. The witness uses a `k`-dependent rescaling `F_k/σ_k`; all constants depend only on `n_0`. It establishes that **boundedness alone** does not repair the report gap; a bound on actual Wilson would still need gauge-specific fibre control. The analogous gauge-invariant construction remains `OPEN`.

---

## 4. Adversarial audit: rStation #2/#11, Yi Yu certificates, β=0 product Haar

### 4.1 rStation #2
Source: rStation paper #2, `u/claude_ospina_2`, 2026-12-01 (AI-generated, unrefereed, no explicit licence; cite URL `https://rstation.ai/problems/yang_mills/papers/2/v1`, do not copy; HTML text in `the working archive`). Claims inspected:
- **Corner inequality (Theorem 4.1):** for `V∈U(N)`, `Y_1,…,Y_4∈u(N)`, `|H(Y;V)|≤‖σ_1‖²+‖σ_2‖²+‖σ_3‖²+‖σ_4‖²` with `σ_1=Y_1+Y_2`, `σ_2=Y_2+Y_3`, `σ_3=Y_3+Y_4`, `σ_4=Y_4+VY_1V^{-1}`. Our SU(2) quaternion checks (`checks.log` §2): 300 deterministic random `(V,Y_i)`, max `|H|/RHS=0.795592`; multiplication convention validated against 2×2 complex matrices. At `V=-I` and aligned `Y_i`, `H=2|∑z_i|²=32|z|²`, norm `|v|²=8|z|²`, ratio `4` (sharp per-plaquette constant matches the paper's Proposition 3.2).
- **Sharp global Hessian bound (Theorem 4.3):** follows from the corner inequality by regrouping at vertices: at a vertex `Σ_{e<e'}‖b_e-b_{e'}‖²=2d∑_e‖b_e‖²-‖∑_eb_e‖²≤2d∑_e‖b_e‖²`, and summing over vertices gives `≤4d|v|²` (`L=2,d=4` random config ratio `0.7420`; direct exact `t²` Hessian `Σ_p ReTr U_p` ratio `0.0116`). This part is a convincing finite algebra check; we did not re-verify every analytic/measure step of the paper's downstream LSI/uniqueness/transfer claims.
- **Thresholds:** for SU(N) with action `NβΣ_p ReTr U_p`, `K=C_G-4dN|β|`, `C_G=N/2`; `|β|<1/(8d)`. In 4D SU(2), `β_W=4β`, giving `β_W<1/8` (vs old SZZ `1/12`, factor `1.5`). For SU(3), SU(2) in `d=2` the formula gives `1/32,1/16` for `|β|` as printed (`checks.log` §2).
- **Limits and caveats:** the paper itself says all results are fixed-lattice-spacing strong-coupling (`β_W<1/8`, crossover `β_co≈2.23`), no continuum/Clay claim. HTML reviewer text flags (i) `β=0` should be separated from Hamiltonian statements because `-log(T_L/λ_0)` is not densely defined there, and (ii) companion `[CO26b]` is unavailable/not inspectable, so bootstrap columns are conditional. These do not affect our finite Hessian checks.

**No bearing on Opening 35:** along the UV wing `β_W=k+2≥14` for all even `k≥12`; `K=1-8β_W≤-111<0`, `14/(1/8)=112`, `14` is `6.28×` the crossover. Bakry-Émery curvature methods are small-`|β|` by construction (`K>0`), so they say nothing about `(GC*_1)` or `(CD-poly-W)`.

### 4.2 rStation #11
Source: rStation paper #11 (AI-generated, unrefereed, no explicit licence; cite only; as verified in report and its raw `the working archive`). Claimed forced-Hessian constant `K_inv=N/2+N/(2d-1)-4dN|β|` (`CLAIMED`; derivation not re-proved here). Arithmetic verified (`checks.log` §3): for `N=2,d=4`, intercept `1+2/7=9/7`, `|β|<(9/7)/32=9/224`, `β_W=4β<9/56=0.160714`; at `β_W=14`, `K_inv=9/7-8·14=-775/7<0`. Also far below the UV wing; no bearing.

### 4.3 Yi Yu rational certificates
Source: Yi Yu, Zenodo 25530047 (created 2026-12-22T19:17:53Z; DOI 10.5281/zenodo.25530047; no licence listed → cite only; AI agents; no human peer review; no Lean, per report). Certified SU(3) plaquette bounds at `β=6`: `0.262983≤P≤0.721948` for all translation-invariant Gibbs states; narrower `0.428520≤P≤0.638572` under RP/loop equations/uniqueness. Arithmetic check (`checks.log` §7): conditional interval is nested in the unconditional one; widths `0.210052` and `0.458965`. This is fixed-spacing SU(3), far from SU(2) `β_k=k+2`; it certifies only a global plaquette bracket (no covariance lower bound, no BP, no gap, no continuum). `CLAIMED`/cite-only; no bearing on Opening 35. Their certificate+two-checker packaging remains a useful format model for finite rational certificates, not an input.

### 4.4 β=0 product Haar: fine plaquette ratio is `1+2/n`
For centered `O_p=1-½ReTr U_p` at `β=0` (product Haar), `Var(O_p)=1/4`. Conditioning on links outside a fine cube of side `n` leaves all links of `O_p` random if the cube contains all four support links; if it contains only some, at least one link remains independent Haar so the conditional expectation of `ReTr U_p` is still `0` and conditional variance is still `1/4`. Hence `E'_n(O_p)=(1/n^4)·#{cube origins meeting support}·(1/4)`, and the ratio equals the count/n^4. Exact union enumeration (`checks.log` §6) gives `#{origins}=n^4+2n^3` for `n=2,4,8,16` on `L=64`, hence `E'_n(O_p)/Var(O_p)=1+2/n→1` (not `0`). So a local fine plaquette (and its fibre component at `β=0`) is not a `(GC*_1)` witness; product Haar also remains the standard `COUNTEREXAMPLE` to coarse-BP/positivity-only derivations.

---

## 5. Integration with prior UV-wing ledger and report

- **Prior survivors unchanged:** earlier working reports all-`n`, all-`β`, all-spin, bounded-weight coset-averaged winding-loop no-go (`Var≤32·2^{-k}`, `16·2^{-k/2}`, more generally `8d_j²/L_0²`, `4d_j²/L_0`), report complex/Fourier/class-function averaged-loop extensions, and earlier working reports/report class obstructions stand; our Theorem 2.1 sharpens the Gaussian linear-mode side and Proposition 3.1 sharpens the abstract-Gaussian fibre counterexample side. No previous theorem is overturned.
- **report external survey integration (verified facts only):** no external source proves a 4D weak-coupling fine/fibre covariance witness, `(CD-poly)`, or a non-strong-coupling BP bound; rStation #2/#11 are strong-coupling fixed-spacing; Yi Yu fixed SU(3) `β=6`; arhancanli conditional WIP; lower-dimensional/free-field/humanise/statement-fidelity assets are not 4D Wilson proofs. Credit/URLs are in §0 and `the working archive` §7-§8; no unlicensed material copied.
- **No breakthrough upgrade:** strict a candidate result remains `0`; `(GC*_1)` / `(CD-poly-W)` / `(CD-subexp-subseq-W)` for actual Wilson remain `OPEN`; full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL`.

---

## 6. Exact open targets and what would close them

1. **Covariance route (`(CD-subexp-subseq-W)`):** exhibit fixed bounded local real gauge-invariant `O`, even subsequence `k_m`, mesoscopic `r_m/n_{k_m}→∞`, `3n_{k_m}-2≤r_m≤L_{k_m}/4`, with `|Cov_{μ_{k_m}}(O_0,O_{r_me_0})|≥c_m`, `log(1/c_m)+log(1+r_m)=o(r_m/n_{k_m})`. Equivalently via OS: near-vacuum spectral weight `ν_{k_m}([1-δ,1])≥c_m/2`, `δ=O((log(1/c_m)+O(1))/r_m)`. `OPEN`.
2. **Direct bounded fine/fibre Wilson witness (`(GC*_1)`):** bounded real gauge-invariant `f_k` outside the shifted-coarse-pullback algebra with `E'_{n_k}(f_k)/Var(f_k)→0`. Our toy repair does not produce a gauge-invariant Wilson observable; the natural candidate remains a renormalized nonlocal field-strength/plaquette composite with contact subtraction. `OPEN`.
3. **Small-volume weak-coupling Gaussian comparison `(SVG-W)/(GI-LM)`:** quantitative low-momentum gauge-invariant two-point theorem uniform along the UV wing. `OPEN`.
4. **New barrier directions:** our Theorem 2.1 is Gaussian-only; extending quantitative linear-mode barriers to log-concave/non-Gaussian measures or testing bounded nonlinear observables in actual Wilson is `OPEN` (not claimed).

---

## 7. Files and reproducibility

All files in `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib, deterministic, no external reads/files written; quaternion SU(2) arithmetic, corner/Hessian checks, rStation threshold arithmetic, non-stationary Gaussian barrier check, alternating-fibre bounded toy scaling (4D Dirichlet Green + Simpson Gaussian constants), β=0 exact cube-union count, Yi Yu interval arithmetic.
- `checks.log` - captured output: **811 PASS, 0 FAIL** (`python3 checks.py`).
- `extract.py`, `find.py` - helper read-only scripts used on `the working archive*.html` (data only; not needed to reproduce `checks.py`).

Reproduce: `cd the working archive && python3 checks.py` (about 12-25 s; no network, no shared-file writes). All quoted external claims are labelled `QUOTE`/`CLAIMED`; new finite/algebraic results are labelled `PROVED` in their stated class; numerical tables are `NUMERICAL`; actual-Wilson statements remain `OPEN`.

---

## 8. Scope and non-claims

- No actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, or mass-gap proof is claimed; no counterexample to `(GC*_1)` or `(CD-poly-W)` for actual Wilson is constructed.
- Proposition 3.1 is about an abstract Gaussian alternating-fibre toy, not gauge theory; Theorem 2.1 is a Gaussian barrier, not a theorem about Wilson measures.
- rStation #2/#11 and Yi Yu are unrefereed external sources cited/cross-checked only; our checks verify the stated finite SU(2) corner/Hessian inequalities and threshold arithmetic, not their full proofs or all external dependencies. No unlicensed files copied.
- No a candidate result / Clay claim; no edits outside `the working archive`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
