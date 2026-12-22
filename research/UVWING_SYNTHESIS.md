# UV-wing witness search: shift-origin averaging and class obstruction

**Labels (strict):** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **No unconditional proof of `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, or `(GC*_1)` for actual 4D SU(2) Wilson is obtained or exists in the audited corpus.** All remain **OPEN** for actual Wilson on the UV-wing sequence. Consequently the full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on `(GC*)`/`(CD−_subexp)`; there is no breakthrough upgrade in this report.

2. **Averaged-loop route is dead in a slightly larger class than previously recorded (`PROVED` given `QUOTE` Cor. 166).** report and report refute the two averaged winding-loop observables of report. The shift-origin averaging lemma below packages the argument into a class statement covering every coordinate-direction straight torus-winding average, its spatial loop averaged over all time slices, and any weighted average with bounded `ℓ1` weight. The sharp constants are
   \[
   \operatorname{Var}_{\mu_k}(\bar W_{0,k})\le \frac{32}{L_{0,k}^2}=32\,2^{-k},
   \qquad
   \operatorname{Var}_{\mu_k}(\bar W_{1,k})\le \frac{16}{L_{0,k}}=16\,2^{-k/2}.
   \tag{0.1}
   \]
   No such witness can meet report's sufficient condition `Var ≥ c_k`, `c_k/2^{-k/2}→∞`. This does **not** refute `(GC*_1)` or `(CD−)`: local fine plaquettes and genuinely fibre/fine observables lie outside the shift-origin coarse-pullback class.

3. **Reconciliation of the two winding-loop proofs.** report's constants `8n_0^2 2^{-k}` and `8n_0 2^{-k/2}` are valid but not sharp for `n_0>2`; report's `32·2^{-k}` and `16·2^{-k/2}` coincide with report at `n_0=2` and are strictly smaller for `n_0>2` (ratio `n_0^2/4`, `n_0/2`). The improvement comes from using `BP(n,1/2)` at coarse cube side `n=2` (Cor. 165 consequence of Cor. 166) and all shifted block origins. Both proofs use the same elementary coset/triangle-inequality averaging step; report supersedes report only in constants.

4. **All abstract lower-bound architectures are obstructed at class level (`PROVED`/`COUNTEREXAMPLE`).** Reflection positivity + a free-field-scale gap `1/L_k` + fixed variance + boundedness do not imply any polynomial covariance lower bound: the exact reversible 4-state chain of report has `Var(f)=1`, gap `1/L_k`, strictly positive entries, positive-semidefinite transfer matrix, and `Cov(f(X_0),f(X_{d_k}))` smaller than `k^{-A}d_k^{-B}` for every fixed `A,B`. At `β_W=0` actual Wilson is product Haar, RP, gauge-invariant, satisfies Cor. 166's coarse BP, and has zero plaquette covariance at all nonzero separations. Random-walk expansions have exact SU(2) sign cancellations; Balaban/UV/L9/L10 are action-cost/UV estimates, phase-blind, volume-nonuniform and give no two-point or cube-Dirichlet lower bound; U(1) TV fails along the sequence (`6\log2-\pi^2/12=3.336416`); fixed-torus large-`β` Laplace is nonuniform (`V_k/β_k=2^{6k}/(k+2)→∞`). A proof must supply **quantitative near-vacuum spectral weight** or a Wilson-specific weak-coupling low-momentum two-point theorem.

5. **Exact open targets (in order of usefulness).**
   - **`(CD−_subexp-subseq-W)`** (report sharpened target): fixed bounded local real gauge-invariant `O`, an infinite even subsequence `k_m→∞`, distances `3n_{k_m}-2≤r_m≤L_{k_m}/4` with `r_m/n_{k_m}→∞`, and `c_m>0` with `|Cov_{μ_{k_m}}(O_0,O_{r_me_0})|≥c_m`, `\log(1/c_m)+\log(1+r_m)=o(r_m/n_{k_m})`. Polynomial `c_m=c_0 k_m^{-A}r_m^{-B}` suffices; the free Gaussian benchmark calibrates `A=2,B=8`. Proving this for actual Wilson refutes full-range `(H2)_diag` and is **OPEN**.
   - **Direct `(GC*_1)`** via a genuinely fine/fibre bounded gauge-invariant witness `f_k` with `E'_{n_k}(f_k)/Var(f_k)→0`; averaged straight winding loops and shifted coarse-pullbacks are excluded by §3. **OPEN**.
   - **`(SVG-W)`**: quantitative small-volume weak-coupling Gaussian comparison / low-momentum gauge-invariant two-point theorem; `CONSTRUCTIVE_RG`'s `(GI-LM)` identifies the same missing low-momentum comparison. **OPEN** (`PROOF SKETCH WITH GAPS`).

6. **Errata recorded.** (i) report's fixed-`c_0` `|Cov|≥c_0 d_k^{-8}` target is superseded by the polynomial/subexponential `c_k` target; free Gaussian scales as `β_k^{-2}d_k^{-8}`. (ii) report §3 averaged-loop variance hypothesis (3.5) is not merely OPEN: it is **false** given Cor. 166 (report, sharpened report). (iii) report's description of its four-state `P` as having entries "3/4, 1/4 blockwise" is only approximate; exact entries are `1/2+λ_1/4` (diagonal), `λ_1/4` (same-sign off-diagonal), and `(1-λ_1)/4=1/(4L_k)` (cross-block, positive and tiny). All nonnegativity, stochasticity, eigenvalues and RP conclusions are unchanged (`checks.log` §3). (iv) No later erratum changes the UV-wing status; report's covariance-identity correction is unrelated but is another warning not to import claimed exact covariance identities without checking.

---

## 1. Pinned UV-wing sequence and target ladder

### 1.1 Sequence and quoted Cor. 166 (`QUOTE`/`PROVED`)

For even `k≥12` (earlier working reports/earlier working reports):
\[
\beta_k=k+2,\qquad b_k=2^k,\qquad L_{0,k}=2^{k/2},\qquad L_k=b_kL_{0,k}=2^{3k/2},\qquad
n_k=2^kn_0\ (n_0\ge2),
\]
\[
d_k:=\lfloor\sqrt{n_kL_k}\rfloor,\qquad
\mu_k:=\mu^{\rm Wilson}_{\Lambda_{L_k},\beta_k},\qquad
c_G=\frac{11}{3\pi^2}=0.371511006689\ldots
\]
Then
\[
\frac{d_k}{n_k}=\sqrt{\frac{L_{0,k}}{n_0}}+o(1)\to\infty,\qquad
\frac{d_k}{L_k}=\sqrt{\frac{n_0}{L_{0,k}}}+o(1)\to0,\qquad
\delta_k:=\beta_k-c_G\log L_k=2+0.613732289750\ldots k\to\infty.
\tag{1.1}
\]
For every fixed `n_0≥2`, all even `k≥12` satisfy `3n_k-2≤d_k≤L_k/4` and `2n_0+4≤L_{0,k}≤e^{2^k/(17k)}`. `QUOTE` Cor. 166 (v7 p. 87; as recorded in `UV_H2_NOGO` §1.1 and `UV_NOGO_PROOF` §1.2): for `k≥12`, `b=2^k`, `0≤β_W≤k+2`, every integer `n≥2`, and even `L` with `2n+4≤L≤e^{2^k/(17k)}`, the straight-path coarse block law on `Λ_L` satisfies `BP(n,1/2)`; moreover the proof's column-sum condition gives `BP(n,1/2)` for every `n≥2` (Cor. 165 consequence used in report). By translation invariance the same holds for every shifted block origin (`PROVED` shift remark in report §1.2).

### 1.2 Exact target ladder

- **`(GC*_1)`:** along (1.1), there exist bounded real gauge-invariant `f_k` with `E'_{n_k}(f_k)/Var_{\mu_k}(f_k)→0`. **`(BP-fail_1)`:** for every fixed `\varpi>0`, `BP_{\mu_k}(n_k,\varpi)` fails for all large even `k`. `PROVED` (report Lemma 1.1): `(GC*_1) ⇔ (BP-fail_1)`. `PROVED-CONDITIONAL` (report Prop. 1.2): `(GC*_1)` plus Cor. 166 + Cor. 102 contradicts full-range `(H2)_diag`.
- **Covariance target (report):** fixed bounded local real gauge-invariant `O` with `|Cov_{\mu_k}(O_0,O_{d_ke_0})|≥c_k`, `log(1/c_k)=o(d_k/n_k)`; `c_k=c_0k^{-A}d_k^{-B}` sufficient. **`PROVED` implication:** this implies `(GC*_1)` via Theorem 64 (`CORE_REDERIVATION` §2.3) because the BP covariance bound is `O((1+d_k)e^{-c_\varpi d_k/n_k})` for every fixed `\varpi>0`.
- **Sharpened mesoscopic target (report):** `(CD−_subexp-subseq-W)` of §0(5); the extra `log(1+r_m)` term is required to beat Theorem 64's polynomial prefactor for every fixed `\varpi>0`. The all-`k` version `(CD−_subexp-W)` also yields `(BP-fail_1)` and `(GC*_1)`. Polynomial `c_m=c_0 k_m^{-A}r_m^{-B}` at `r_m=k_m^\alpha n_{k_m}`, `\alpha>1`, is more than sufficient (`\log r_m=O(k_m)=o(k_m^\alpha)`).
- **Fixed-`c_0` correction:** literal `|Cov|≥c_0d_k^{-8}` is not natural for the canonical plaquette: free nonabelian Maxwell gives `Cov(O_0,O_r)∼C\beta^{-2}r^{-8}`, hence `c_0(k+2)^{-2}d_k^{-8}` along `\beta_k=k+2`. The `k^{-2}` factor matters only logarithmically in the Theorem 64 comparison (`log(1/c_k)` shifts by `2\log k`), but fixed `c_0` is the wrong hypothesis.

---

## 2. Deliverable map: prior reports, survivors, corrections

| Report | What is `PROVED` / usable | What is superseded, corrected, or dead | Status for opening 30 |
|---|---|---|---|
| **report / report `UV_H2_NOGO.md`** | UV-wing sequence legality; `(GC*_1)⇔(BP-fail_1)`; conditional `(GC*)⇒¬(H2)_diag`; free nonabelian Maxwell `(GC*_1)` via `r^{-8}` (nonconstructive); naive SU(2) bilinear contact-term obstruction; `(SVG-W)` named | `(CD−)` fixed-`c_0` form later relaxed by report; averaged-loop alternative added later and then killed | `PROVED-CONDITIONAL` no-go; `(GC*)` **OPEN**; no breakthrough |
| **report `GC_STAR_PROOF.md`** | Corrected subexponential/polynomial covariance target and its implication; two averaged winding-loop test functions with deterministic Dirichlet bounds `4n_k^2/L_k^2`, `4n_k/L_k`; coarse-block variance `O(1/L_{0,k})→0`; RP/Jensen/random-walk/Balaban/U(1)-TV obstructions; free Gaussian `\rho≈0.01898` | Fixed-`c_0` target superseded; §3 hypothesis (3.5) **refuted** (not OPEN) by earlier working reports; O(1) toron heuristic corrected | `PROVED` targets/obstructions; `(CD−_poly-W)` **OPEN**; averaged-loop route **DEAD** |
| **report `CD_POLY_PROOF.md`** | First proof that averaged winding-loop variance lower bound (3.5) is impossible given Cor. 166: `Var≤8n_0^2 2^{-k}`, `8n_0 2^{-k/2}`; coset/Cauchy-Schwarz variance lemma; sharpened subsequence/mesoscopic `(CD−_subexp-subseq-W)` and implication; product-Haar obstruction to abstract BP/positivity derivations | Constants valid but weaker for `n_0>2` than report; Fourier-positivity remark not needed (Cauchy-Schwarz proof suffices) | Rewriting of target valid; loop witness **IMPOSSIBLE**; `(CD−_poly)` **OPEN** |
| **report `UV_NOGO_PROOF.md`** | Sharp constants `32·2^{-k}`, `16·2^{-k/2}` via `BP(n=2,1/2)` and all shifted origins; explicit reversible 4-state RP counterexample with `Var=1`, gap `1/L_k`, super-polynomial covariance; θ-tensor sign check; free Gaussian check | Minor wording: exact `P` entries are `1/2+λ_1/4`, `λ_1/4`, `(1-λ_1)/4=1/(4L_k)`, not literally `3/4,1/4` blockwise. No theorem affected | Sharp route no-go; `(GC*_1)/(CD−_poly)` **OPEN**; class counterexample `PROVED` |
| **report `WALLS_EQUIVALENCE.md`; report `H2_WEAKKILL.md`; report `ROUTE_MAP_UPDATE.md`** | Walls I/II separation; toron/winding holonomies horizontal under straight-path block map; only conditional UV-wing no-go; route map `II-8` | None for opening 30; confirms no cross-wall shortcut and no actual-Wilson counterexample | Context; no change |
| **report `CIRCULARITY_REDTEAM.md`; report/TRIAGE; `DEADLINE_DOSSIER.md`** | Independent verdict `II-8`: conditional no-go, averaged-loop witness impossible, `(CD−)` lower bound missing; breakthrough count 0 | report covariance identity correction is unrelated to UV-wing but warns against unverified exact identities | `VERIFIED` obstruction; `GAP` actual; no breakthrough |

**Bottom line of map:** the only logical change since report is (a) replacing fixed-`c_0` by polynomial/subexponential `c_k` and sharpening to mesoscopic subsequences, (b) killing the averaged winding-loop witness with sharp constants, and (c) constructing the 4-state RP class counterexample. No report proves an actual-Wilson lower bound or an unconditional no-go.

---

## 3. Shift-origin averaging obstruction: impossibility in a loop-witness class

### 3.1 General lemma (`PROVED` given `QUOTE` Cor. 166)

Let `c_s` be the shifted straight-path block map on the fine torus `Λ_{L_k}` with block side `b_k=2^k` and origin `s` (an element of the relevant residue torus modulo `b_k`), and let `μ^c_s=(c_s)_*μ_k` be its coarse law on `Λ_{L_{0,k}}`. By the shift remark, Cor. 166/165 gives `BP_{\mu^c_s}(2,1/2)` for every `s` whenever `L_{0,k}≥8` (`k≥6`, in particular all legal `k≥12`).

> **Shift-origin averaging lemma.** Let `F_s` be real coarse gauge-invariant functions on the shifted coarse tori with side-2 coarse cube energies `E^c_2(F_s)≤ε`, and let weights `λ_s` satisfy `Σ_s|λ_s|≤1`. Define the fine observable `φ:=Σ_s λ_s (F_s∘c_s)`. Then
> \[
> \operatorname{Var}_{\mu_k}(\phi)\le \max_s \operatorname{Var}_{\mu_k}(F_s\circ c_s)=\max_s \operatorname{Var}_{\mu^c_s}(F_s)\le 2\varepsilon .
> \tag{3.1}
> \]

*Proof.* `c_s` is gauge covariant and measure pushforward preserves variance: `Var_{\mu_k}(F_s∘c_s)=Var_{\mu^c_s}(F_s)`. `BP(2,1/2)` gives `(1/2)Var_{\mu^c_s}(F_s)≤E^c_2(F_s)≤ε`. For the average, `Var(Σ_sλ_sX_s)=Σ_{s,t}λ_sλ_t\operatorname{Cov}(X_s,X_t)≤Σ|λ_s||λ_t|\sqrt{V_sV_t}≤(Σ|λ_s|)^2\max_sV_s≤2ε`. `∎`

This is the same Cauchy-Schwarz/coset mechanism as report Lemma 2.3 and report (2.7); it abstracts the proof and covers all shifts uniformly.

### 3.2 Class corollary: all coordinate-direction straight winding averages

On the coarse torus `Λ_{L_0}` (`L_0:=L_{0,k}`), let
\[
F_0:=\frac1{L_0^3}\sum_{y_\perp\in(\mathbb Z/L_0)^3}\Re\Tr\prod_{t=0}^{L_0-1}V_0(t,y_\perp),\qquad
F_1:=\frac1{L_0^2}\sum_{y_2,y_3\in\mathbb Z/L_0}\Re\Tr\prod_{x_1=0}^{L_0-1}V_1(0,x_1,y_2,y_3).
\]
For a coarse cube of side `n=2`: `F_0` changes by at most `4·2^3/L_0^3=32/L_0^3`, conditional variance `≤(32/L_0^3)^2/4=256/L_0^6`; with `L_0^4` cubes and `n^{-4}=1/16`,
\[
E^c_2(F_0)\le \frac{16}{L_0^2},\qquad E^c_2(F_1)\le\frac{8}{L_0}.
\tag{3.2}
\]
(For `F_1`, a cube meets the fixed time slice for `2` choices of `x_0`, affects `2^2=4` planes, changes by at most `16/L_0^2`, conditional variance `≤64/L_0^4`; `2L_0^3` cubes divided by `2^4` gives `8/L_0`.) The counts were independently enumerated at `L_0=8,n=2` (`checks.log` §2). Decomposing the fine transverse positions into the `b_k^3` (respectively `b_k^2`) residue classes `r+b_ky` gives the fine winding-loop averages `\bar W_{0,k}`, `\bar W_{1,k}` as unweighted averages of `F_j^{(r)}∘c_r`. Applying (3.1) with `ε=16/L_0^2` or `8/L_0` yields
\[
\operatorname{Var}_{\mu_k}(\bar W_{0,k})\le\frac{32}{L_{0,k}^2}=32\,2^{-k},\qquad
\operatorname{Var}_{\mu_k}(\bar W_{1,k})\le\frac{16}{L_{0,k}}=16\,2^{-k/2}.
\tag{3.3}
\]
The same argument covers: (i) spatial-winding averages in any coordinate direction `1,2,3` at a fixed time slice (by permutation symmetry); (ii) spatial-winding averages over all time slices (`\tilde W_1`: average over `L_0` time translates of fixed-slice averages; Cauchy-Schwarz preserves `Var≤16/L_0`); (iii) any observable of the form `Σ_sλ_sF_s∘c_s` with `Σ|λ_s|≤1` (including weighted averages of the temporal and spatial loop families) whenever `E^c_2(F_s)≤ε`; (iv) any linear renormalization that remains a bounded `ℓ1` combination of shifted coarse-pullback observables with bounded `E^c_2`.

**Consequence (`PROVED` given Cor. 166):** report's averaged-loop variance witness cannot exist in this entire class. Since `(3.3)` gives `Var(\bar W_{1,k})/2^{-k/2}≤16` and `Var(\bar W_{0,k})/2^{-k/2}≤32·2^{-k/2}→0`, no `c_k` with `c_k/2^{-k/2}→∞` can satisfy `Var≥c_k`.

**Scope / non-claim.** The lemma covers only observables that are (weighted) averages of pullbacks under shifted straight-path block maps with uniformly small side-2 coarse cube energy. A fine local plaquette `O_p` is not a function of the sparse straight-path coarse links of any single shifted map; its fibre fluctuation component is not controlled by `μ^c_s`. Therefore (3.3) is not a counterexample to `(GC*_1)` or `(CD−)`; it is a sharp impossibility theorem for the loop-witness class.

---

## 4. Method-by-method lower-bound obstruction audit

| Route | Exact obstruction (status) | What would still be needed |
|---|---|---|
| **Gauge-invariant covariance lower bound `(CD−_poly-W)`** | **OPEN** for actual Wilson. Free nonabelian Maxwell benchmark: `|Cov(O_0,O_{re_0})|∼c_\beta r^{-8}`; our `L=24` momentum sums give `r^8C_F(r)^2=0.031851,0.033627,0.024161,0.018071,0.015323` for `r=2..6`, and `L=16` gives `C_F^{01}(0)=0.499992371`, `C_F^{01}(1)=-0.068882573`, `C_F^{12}(1)=+0.068867315`, `\rho=(C_F(1)/C_F(0))^2=0.01897981`. No transfer to interacting Wilson (`(SVG-W)` open). | Wilson-specific small-volume weak-coupling two-point theorem at mesoscopic `r_m`; equivalently near-vacuum spectral weight `ν_k([1-\delta,1])≥c_k/2`, `\delta=O((\log(1/c_k)+O(1))/r)`. |
| **Reflection positivity / transfer spectrum / SPIN-positivity / hyperbolic-gap class** | `COUNTEREXAMPLE` class. The report four-state chain: `P=1/2 I+1/8 J+(λ_1-1/2)uu^T`, `λ_1=1-1/L_k`, `u=(1,1,-1,-1)/2`; exact eigenvalues `1,λ_1,1/2,1/2>0`; strictly positive entries; uniform reversible stationary law; `Var(f)=1`; gap `1/L_k`; `Cov(f(X_0),f(X_{d_k}))≤e^{-4(\log d_k)^2}+2^{-d_k}=o(k^{-A}d_k^{-B})` for all fixed `A,B`. Exact check at `k=20`: `\log_{10}Cov=-542.74` (natural log `-1249.7`), while `\log_{10}(k^{-2}d_k^{-8})=-64.01`. At `β_W=0` actual product-Haar Wilson is gauge-invariant, RP, satisfies Cor. 166 coarse BP, has `Var(O_p)=1/4`, and zero covariance for disjoint plaquettes. | Any positivity-only or gap-only inference is false; prove quantitative near-vacuum spectral weight (or Wilson-specific soft-mode density). |
| **Random-walk / resolvent lower bounds** | `COUNTEREXAMPLE` to termwise positivity: on a four-cycle with SU(2) centre holonomy `-I`, individual length-2 walks cancel, `(P^{2m})_{AB}=0`, `((I-tP)^{-1})_{AB}=0` (report §4.3); free tensor component `C_F^{01}(1)<0` even though the gauge-invariant square is positive. Balaban's kernels are upper bounds with signs. | Sign-resolved gauge-invariant bilinear control; none in corpus. |
| **Balaban / UV RG / L9 / L10 / constructive RG** | `QUOTE`/`PROVED` obstructions: `(B1)-(B4)`/L9/LF1-LF2 give background minimisers, Gaussian upper/decay bounds and action-cost/free-energy stability; no gauge-invariant two-point or cube-Dirichlet lower bound, no volume-uniform constants in print, action-cost norms do not embed in unweighted `L^\infty`/`L^2` covariance (bump counterexample), phase-blind (4D compact U(1) Coulomb), large fields/torons uncontrolled, L10 open. Even a future `BR-L10∞` does not imply H2 or `(CD−)`. `CONSTRUCTIVE_RG`'s `(GI-LM)` is the same open low-momentum Gaussian comparison. | A new low-momentum gauge-invariant soft-mode estimate / `(SVG-W)`; not a derivative of UV stability. |
| **U(1)-type TV-to-Gaussian comparison** | `PROVED` arithmetic obstruction: U(1) Villain bound gives `4\log L_k-a\beta_k=k(6\log2-\pi^2/12)+O(1)=3.336416\,k+O(1)→+∞` (`checks.log` §7), and compact U(1) has a massless Coulomb phase (abelian-blind). No SU(2) compactness/TV analogue. | Nonabelian-specific argument. |
| **Fixed-torus large-`β` Laplace asymptotics** | `QUOTE`/`PROVED` scale mismatch: `D_n=22.5\logβ+15\log\logβ+O_n(1)` has nonuniform `O_n(1)` errors and requires `β→∞` at fixed torus; along (1.1), `V_k/\beta_k=2^{6k}/(k+2)→∞` (e.g. `3.37×10^{20}` at `k=12`, `4.07×10^{178}` at `k=100`). Free-energy asymptotics, not covariance or BP. | Uniform-in-`L` expansion around flat connections, which is `(SVG-W)`. |
| **Coarse BP + positivity alone** | `COUNTEREXAMPLE`: product Haar at `β=0` satisfies Cor. 166 coarse BP and RP but has zero disjoint covariance; the 4-state chain also satisfies RP with tiny gap and fixed variance. | Wilson-specific quantitative lower bound, not abstract theorems. |
| **Averaged winding-loop / shifted coarse-pullback witnesses** | `PROVED` impossible (given Cor. 166) in the class of §3: `Var≤32·2^{-k}` (temporal) and `16·2^{-k/2}` (spatial fixed slice and full-slice/time-averaged version). | Genuinely fine/fibre observable outside shifted coarse-pullback algebras with `E'_{n_k}/Var→0`. |

### 4.1 Theorem 64 vs the polynomial target: quantitative thresholds (`NUMERICAL`)

For `\varpi=0.5`, `0.1`, `0.01`, `0.001`, with `c_\varpi=16\varpi/(625e^2)` and target `c_k=k^{-2}d_k^{-8}`, the conservative comparison `\log(1+r)-\frac{c_\varpi}{2}\frac{d_k}{n_k}<-\log(1/c_k)` (taking `C_0=1`; any fixed `C_0` shifts the threshold by only a few `k`) first holds at even `k≈80, 90, 106, 120` respectively in the scanned range up to `k=400`, and remains positive thereafter (`checks.log` §5). At `k=100`: `\log(1/c_k)=705.13`, `\log(1+d_k)=86.99`, and `[\log(1/c_k)+\log(1+d_k)]/(d_k/n_k)=3.34×10^{-5}`; at `k=200` it is `1.98×10^{-12}`. Thus the Theorem 64 exponential upper bound beats the free-Gaussian-calibrated polynomial lower bound by an enormous margin on the legal sequence. This is why proving `(CD−_poly)` (not fixed `c_0`) would be decisive, and why the problem is entirely the missing Wilson lower bound.

---

## 5. Hot leads / what a future proof must add

1. **Only three viable shapes remain** (all `OPEN`; consistent with `ROUTE_MAP_UPDATE` `II-8` and `DEADLINE_DOSSIER` `O-G1`):
   - **(CD−) direct:** prove `(CD−_subexp-subseq-W)` for one fixed bounded local real gauge-invariant `O` (plaquette class observable is the calibrated choice). Equivalently via the RP spectral representation, exhibit near-vacuum spectral weight `ν_k([1-\delta_k,1])≥c_k/2` with `\delta_k=O((\log(1/c_k)+O(1))/r_k)`, i.e. a quantitative two-gluon/soft-mode density from the finite-volume gap `~1/L_k` up to `~k/d_k`. No audited tool supplies this. This is the single highest-leverage analytic target for opening 30.
   - **`(SVG-W)` / `(GI-LM)`:** a uniform small-volume weak-coupling Gaussian-comparison theorem for actual Wilson (or for the first blocked non-Wilson law at the mesoscopic scale), quantitative in the low-momentum quadratic field-strength mode. `CONSTRUCTIVE_RG` identifies `(GI-LM)` as the same family; `GAUSSIAN_TO_WILSON_H2` shows the gauge-invariant free-Maxwell corner is non-singular (`C_A^{min}≈1.40`, `C_B^∞≈0.87` numerically) and that the earlier `K_*` corner obstruction was a gauge artifact, so no known Gaussian obstruction blocks this route. Status `PROOF SKETCH WITH GAPS`/`OPEN`.
   - **Direct `(GC*_1)` fine witness:** must be a genuinely fine/fibre bounded gauge-invariant `f_k` not approximable by shifted coarse-block algebras; a renormalized smeared local field-strength/plaquette composite with contact term removed is the natural candidate. The naive additive local bilinear has `E_n/Var=1` in independent/short-range surrogates and the 1D Gaussian quadratic smooth-mode ratio stays `≈0.827` at `m^2=1,n=2` (report §3.1), so contact subtraction and nonlocal smearing are essential. No explicit witness is known.

2. **Do not spend further compute on:** averaged straight winding loops (dead by §3), RP/Jensen/moment one-step bounds (dead by 4-state chain), random-walk positive-term lower bounds (sign cancellation), U(1) TV comparisons (arithmetic divergence), fixed-torus Laplace (scale mismatch), or abstract BP+positivity derivations (β=0 product Haar). Do not import report's corrected stochastic-localization identity or stale β-series coefficients (earlier working reports) as shortcuts.

3. **Integrator flag:** This scouter-synthesizer report changes **no** breakthrough verdict: the breakthrough count remains `0`. Its public value is the reconciled deliverable/erratum map, the class-level impossibility lemma for the loop-witness class, and the exact numeric/errata checks. The actual-Wilson target remains `OPEN`.

---

## 6. Checks and reproducibility

Files in the working archive:
- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib, deterministic (`~0.5 s`); run `python3 checks.py > checks.log`.
- `checks.log` - captured output, **121 assertions, 0 failures**.

What `checks.py` verifies:
1. **§1 Sequence:** `c_G=0.371511006689`, slope `0.613732289750`, legality `3n_k-2≤d_k≤L_k/4`, Cor. 166 log inequality for `k=12,16,20,40,64,100,200`, asymptotic ratios `d_k/n_k=\sqrt{L_0/n_0}`, `d_k/L_k=\sqrt{n_0/L_0}`.
2. **§2 Winding loops:** exact enumeration of `L_0=8,n=2` cube/loop counts (`n^3` affected time-lines, `nL_0^3` slice-meeting cubes, `n^2` affected planes); exact rational `E_2`/variance bounds `32/L_0^2`, `16/L_0` and `32·2^{-k}`, `16·2^{-k/2}`; reconciliation `8n_0^2`/`8n_0` vs `32`/`16` (equal at `n_0=2`, weaker for `n_0>2`); shifted-origin coset bijections (`512=8·64`, `64=4·16`); exact random-shift mixture toy with `Var(g_0)=Var(g_1)=5/16` and `Var((g_0+g_1)/2)=1/4`, confirming the coset variance inequality.
3. **§3 RP 4-state chain:** exact `Fraction` matrix at `k=20`, symmetry/stochasticity/nonnegativity, exact entry formulas (`3221225471/4294967296`, `1073741823/4294967296`, `1/4294967296`), eigenvectors/eigenvalues `1,λ_1,1/2,1/2`, positive semidefiniteness, and super-polynomial covariance bounds at `k=12,20,40` (`log10 Cov=-542.74` at `k=20` vs polynomial target `-64.01`).
4. **§4 β=0 Haar:** `E O=1`, `Var O=1/4`, disjoint covariance `0`, Cor. 166 range includes `β=0`.
5. **§5 Theorem 64 thresholds:** first even `k` and persistence for `\varpi=0.5,0.1,0.01,0.001`; mesoscopic margins at `k=100,200`.
6. **§6 Free 4D SU(2) Maxwell:** `L=16` lattice sums reproduce `C_F^{01}(0)=0.499992371`, `C_F^{01}(1)=-0.068882573`, `C_F^{12}(1)=+0.068867315`, `\rho=0.01897981`; `L=24` gives `r^8C_F(r)^2∈[0.0153,0.0336]` for `r=2..6`; Jensen one-step bound `\rho^{d_k}` vs `k^{-2}d_k^{-8}` at `k=20,40`.
7. **§7 U(1)/large-β/target arithmetic:** `6\log2-\pi^2/12=3.336416050`; `4\log L_k-a(k+2)>0` and growing; `V_k/\beta_k=2^{6k}/(k+2)` enormous; polynomial `k^{-2}` factor logged.

All checks are finite arithmetic/algebra or lattice momentum sums; no MC, no external data, no shared-file edits.

---

## 7. Scope and non-claims

- No proof of `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, `(GC*_1)`, or `(SVG-W)` for actual 4D SU(2) Wilson is claimed; all are `OPEN`.
- `(3.3)` and the shift-origin averaging lemma hold conditional on quoted Cor. 166/165 and prove impossibility only for the shifted coarse-pullback/averaged straight-winding-loop class; they are not a counterexample to `(GC*_1)` or `(CD−)` for actual Wilson.
- The four-state RP chain and β=0 product Haar are class-level counterexamples, not 4D SU(2) Wilson measures at `\beta_k=k+2`. No unconditional no-go for full-range `(H2)_diag` is claimed.
- No a breakthrough claim; no edits outside the working archive.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
