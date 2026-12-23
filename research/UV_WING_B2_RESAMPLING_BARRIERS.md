# report - B2 Breach-Independent, Opening 35 (UV-wing `(GC*)/(CD-poly-W)`): resampling-Poincare formulation, linear-Gaussian barrier, and exact certificates

**Slot:** report · **Wave:** report · **Role:** B2 Breach-Independent (Opening 35)
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, plus `QUOTE` for cited corpus/external statements.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged: `(GC*_1)`, `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, and `(SVG-W)` are `OPEN`.** This independent B2 attack obtains **no unconditional fine/fibre witness and no unconditional no-go**; full-range `(H2)_diag` no-go stays `PROVED-CONDITIONAL` on `(GC*)` / `(CD−_subexp)`, and strict a candidate result remains 0. **Agrees with report and with the B1 target statement.**

2. **New independent formulation (`PROVED`).** Define the resampling-Poincare constant
   \[
   \lambda_n(\mu):=\inf\{\,E_n(f)/\mathrm{Var}_\mu(f):\ f\ \text{nonconstant bounded real gauge-invariant}\,\},\qquad
   E_n(f)=\frac1{n^4}\sum_{x\in\Lambda_L}\mu\bigl((f-P_xf)^2\bigr).
   \]
   Then `BP(n,\varpi) ⇔ λ_n(μ) ≥ ϖ`, and `(GC*_1) ⇔ λ_{n_k}(μ_k)→0`. This replaces the loop-witness search by the exact spectral question "can the best resampling-Poincare constant tend to 0?".

3. **Sharp product-measure theorem (`PROVED`, new in this slot).** For any product measure (in particular β=0 SU(2) Wilson, product Haar) and *every* bounded real f,
   \[
   E_n(f)=\sum_{\varnothing\ne S\subseteq\Lambda_L} w_n(S)\,\mathrm{Var}(f_S),\qquad
   w_n(S)=\frac{\#\{x: V_x\cap S\ne\varnothing\}}{n^4}\ge 1,
   \]
   where `f=Σ_S f_S` is the ANOVA decomposition and each site lies in exactly `n^4` anchored cubes. Hence **E_n(f) ≥ Var(f) for all f**, i.e. `BP(n,1)` holds sharply at every n and torus size; the infimum is attained by a one-site function (`w=1`). This is an exact, stronger form of the β=0 contact/product barrier and an exact finite-volume certificate (verified by exhaustive subset/binary-function arithmetic in `checks.py` §B).

4. **Linear-Gaussian barrier (`PROVED` theorem; `NUMERICAL` free-Maxwell ).** If a centered Gaussian field has covariance `C = σ² I + R` with `R ⪰ 0` and `λ_max(R)=M<∞`, then **for every linear statistic `f_a=Σ a_i X_i` and every family of resampling cubes**,
   \[
   \frac{E_n(f_a)}{\mathrm{Var}(f_a)}\ \ge\ \frac{\sigma^2}{\sigma^2+M}\ >\ 0
   \qquad\text{uniformly in } n,\ L,\ a .
   \]
   Proof: the conditional covariance is `C_{I|I^c}=σ² I_I + R_{I|I^c} ⪰ σ² I_I` because `R_{I|I^c}` is a Schur complement of a PSD matrix; sum over anchors and use that every site lies in `n⁴` cubes. Thus **no additive linear fine/fibre statistic can witness `(GC*_1)` in a covariance-gap Gaussian field**, independently of the contact-dominated intuition in report. In the 4D lattice-Maxwell quadratic-field  the plaquette-bilinear Fourier symbol has `min/max = 0.7147` (L=4) and `0.7318` (L=6), so the bound is `≈0.71` on the additive linearized plaquette class; any explicit free-Maxwell `(GC*_1)` witness must therefore be nonlinear/non-additive or exploit non-plaquette global structure.

5. **Certified rational interval certificate (own toy, `PROVED` arithmetic).** In Yi Yu-style packaging (cite only; no licence, no files copied) we certify the exact SU(2) single-plaquette identity `⟨½ReTr U⟩ = I_2(1)/I_1(1)` at β=1 using two independent rational Bessel-series checkers with rigorous positive-tail Fraction bounds:
   `I_1(1) ∈ [0.565159103992…, …]`, `I_2(1) ∈ [0.135747669767…, …]`, ratio `= 0.240193723870…`, interval width `2.87×10^{-48}`, plus an explicit corruption test. All arithmetic is pure Python `fractions.Fraction` (`checks.py` §E). This validates the certificate workflow on a finite object; it is not a step toward actual-Wilson `(GC*)`.

6. **External claims integrated and checked (`FACT`/`CLAIMED`/`NUMERICAL`).** report (2026-12-23 04:20Z) finds **no external estimate closing `E`, `(H1)`, `(H2)` or `P`**; its table is integrated in §5. Our arithmetic check on rStation #11 (AI-generated, unrefereed, cite only): `K_inv = N/2+N/(2d−1)−4dN|β| = 9/7−32|β|` for `N=2,d=4`, zero at `|β|=9/224` (`β_W=4|β|<9/56≈0.160714`); along the UV wing `β_k=k+2≥14` for even `k≥12`, which is `≥87×` above `9/56` (and above rStation #2 `β_W<1/8` and #10 `β<1/9`), so rStation strong-coupling LSI/Dobrushin windows have **no overlap** with the UV wing and yield no covariance lower bound. Even if a fine-measure LSI held on the wing it would imply BP/exponential decay and contradict a hypothetical `(CD−)`, but it is not claimed there. Yi Yu Zenodo 25530047 (SU(3), β=6, fixed spacing, unrefereed, no licence) likewise has no transfer to 4D SU(2) weak coupling.

7. **Fine/fibre witness beyond averaged winding loops remains `OPEN`.** We isolate the candidate class: observables outside the shifted straight-path coarse-pullback algebra, e.g. a **block-curvature/staircase fibre loop defect** (difference of two closed Wilson-loop holonomies with the same coarse endpoint path but different inside-block routing). Simple additive local/block averages are contact-dominated (`PROVED` product/L2 barriers; `NUMERICAL` ); no nonlinear/threshold candidate is refuted by our linear-Gaussian theorem, and none is proved for Wilson. Explicit blocker in §6.

---

## 1. Pinned UV-wing setup and equivalent formulations

Use the earlier working reports/earlier working reports sequence (even `k≥12`):
\[
\beta_k=k+2,\quad b_k=2^k,\quad L_{0,k}=2^{k/2},\quad L_k=2^{3k/2},\quad n_k=2^k n_0\ (n_0\ge2),
\]
\[
d_k=\lfloor\sqrt{n_kL_k}\rfloor,\qquad \mu_k=\mu^{\rm Wilson}_{\Lambda_{L_k},\beta_k},\qquad c_G=\frac{11}{3\pi^2},
\]
so that `d_k/n_k→√(L_{0,k}/n_0)→∞`, `d_k/L_k→0`, `δ_k=β_k−c_G log L_k = 2+0.613732289750…k→∞`. `checks.log` §A re-verifies legality `3n_k−2≤d_k≤L_k/4`, the Cor. 166 log inequality, and the slope for k=12…200.

For a fine cube `V_x=x+[0,n-1]^4` (mod L) let `P_x f = E_μ(f | links outside V_x)`, and let
`E_n(f)=n^{-4}Σ_{x∈Λ_L} μ((f−P_xf)²)`. Then `(GC*_1)` is the assertion that along the sequence there exist bounded real gauge-invariant `f_k` with `E_{n_k}(f_k)/Var(f_k)→0` (`QUOTE` report). Define
\[
\lambda_n(\mu):=\inf_{f\ \text{nonconstant bounded gauge-invariant}} \frac{E_n(f)}{\mathrm{Var}_\mu(f)}\in[0,\infty].
\]
Two elementary identities (`PROVED`):
- `BP_μ(n,ϖ) ⇔ ϖ Var(f) ≤ E_n(f) ∀f ⇔ λ_n(μ) ≥ ϖ`.
- `(GC*_1) ⇔ λ_{n_k}(μ_k)→0 ⇔ (BP-fail_1)` (the last equivalence is report Lemma 1.1).
Thus `(GC*_1)` is exactly the statement that the sharp cube-resampling Poincare constant of the fine Wilson measure degenerates along `(n_k,L_k,β_k)` (for product measures it equals 1; for general μ it is nonnegative).

---

## 2. Independent method A: ANOVA/product-measure theorem and the resampling-Poincare barrier

**Theorem A1 (`PROVED`).** Let `μ=⊗_{i∈Λ_L} μ_i` be any product probability measure on a finite product space, and let `f∈L²(μ)` with ANOVA decomposition `f=Σ_{S⊆Λ_L} f_S` (centered conditional components; orthogonal under product measure). Then
\[
\mu\bigl((f-P_xf)^2\bigr)=\sum_{S:\,S\cap V_x\ne\varnothing}\mathrm{Var}_\mu(f_S),
\]
hence
\[
E_n(f)=\sum_{\varnothing\ne S} w_n(S)\,\mathrm{Var}(f_S),\qquad
w_n(S)=\frac{|\{x: V_x\cap S\ne\varnothing\}|}{n^4}\ge 1.
\]
Consequently `E_n(f)≥Var(f)` for all f, `λ_n(μ)=1` exactly, and `BP(n,1)` holds sharply for every `n` and torus size.

*Proof.* Under product measure, `P_xf_S=0` if `S∩V_x≠∅` and `=f_S` otherwise (the variables of `f_S` include at least one variable inside the resampled cube, whose centered conditional integral vanishes). Orthogonality of ANOVA components gives the variance sum. For any nonempty S choose `i∈S`; exactly `n^4` anchors x satisfy `i∈V_x`, so `w_n(S)≥n^4/n^4=1`; a singleton S has exactly `w_n=1`. ∎

This is stronger than the β=0 observation of report (which checked zero covariance and a two-state chain): it identifies the exact sharp resampling-Poincare constant and shows the product/contact barrier is not merely an absence of covariance but an exact Poincare inequality. It also explains why **averaged winding loops are not the issue**: in a product measure no fine/fibre test whatever can beat `λ_n=1`; failure of BP (i.e. `(GC*)`) requires both non-product correlations and a nonlocal test.

**Exact finite-volume certificate (`checks.py` §B, `PROVED` arithmetic).** For dims `d=1`, `L∈{(6,),(8,)}` and `d=2`, `L=(3,3)`, `n=2,3`, we enumerate all nonempty site subsets S and all anchors, verify `min_S w_n(S)=1`, all `w≥1`, singletons `w=1`, and the exact sum identity `Σ_{S≠∅}w_n(S)=(|Λ_L|/n^d)(2^{|Λ_L|}−2^{|Λ_L|−n^d})`. For the 6-site binary product measure (`2^6` states, all subsets of size 1,2,3) we exhaustively verify `E_n(H_S)=w_n(S)Var(H_S)` in exact `Fraction`/smoothed arithmetic (`H_S=∏_{i∈S}(2x_i−1)`). All checks PASS.

---

## 3. Independent method B: linear-Gaussian barrier theorem

**Theorem B1 (`PROVED`).** Let `X=(X_i)_{i=1}^N` be centered Gaussian with covariance `C=σ²I+R`, `R⪰0` PSD, `λ_max(R)=M<∞`. Let `{I_x}` be any finite family of coordinate subsets (here the anchored cubes) with multiplicity normalization `c` such that `c^{-1}Σ_x a_{I_x}^T a_{I_x}=Σ_i a_i²` for all a (true for cubes with `c=n^4`, since each site lies in `n^4` anchors). Define `E_n^G(f)=c^{-1}Σ_x E Var(f|X_{I_x^c})`. Then for every linear statistic `f_a=Σ_i a_iX_i`,
\[
\frac{E_n^G(f_a)}{\mathrm{Var}(f_a)}\ \ge\ \frac{\sigma^2}{\sigma^2+M}>0,
\]
uniformly in `N,n,L` and `a`.

*Proof.* For Gaussian `X`, `Var(f_a|X_{I_x^c})=a_{I_x}^T C_{I_x|I_x^c}a_{I_x}` with Schur complement `C_{I|O}=C_{II}−C_{IO}C_{OO}^{-1}C_{OI}` (`O=I^c`). Since `C−σ²I=R⪰0`, the bordered matrix `[[R_II,R_IO],[R_OI,σ²I_O+R_OO]]=R+diag(0,σ²I_O)⪰0`; its Schur complement w.r.t. O is PSD, hence `C_{I|O}=σ²I_I+R_{I|O}⪰σ²I_I`. Therefore `E_n^G(f_a)≥σ² c^{-1}Σ_x ||a_{I_x}||²=σ²||a||²`. Also `Var(f_a)=a^TCa≤(σ²+M)||a||²`. Divide. ∎

**Consequences.**
- `R=0` (i.i.d. standard Gaussian): ratio `≥1`; the exact generalized eigenvalue of `(E_n,C)` computed on L=8,n=3 is `1.0000000000` (`checks.py` §C1).
- Rank-one smooth covariance `C=I+εuu^T`: bound `1/(1+ε||u||²)` verified strictly below the computed minimum for `(ε,u)=(0.7,(1,2,2,1))` (`λ=0.2714≥0.1250`) and `(5,(1,1,1,1))` (`λ=0.0909≥0.0476`), and single-site exact Schur ratios match the closed form (`checks.py` §C2).
- Smooth-spectrum tail `C=I+εΣ_{m=1}^3 m^{-8}u_mu_m^T`, L=12,n=3: computed linear min ratio `0.966295≥0.952197` (`NUMERICAL`, `checks.py` §C3).
- **Interpretation.** In any Gaussian field whose covariance is identity plus a bounded-PSD part, **no additive linear statistic** (hence no linearized additive local plaquette/field-strength composite) can drive `E_n/Var→0`; `λ_n` over the linear subspace is bounded away from 0 by a spectral-gap ratio. This is a clean, new barrier complementing report's i.i.d. additive calculation and 1D-Gaussian `0.827` benchmark.

**4D lattice-Maxwell quadratic-field  (`NUMERICAL`, not actual Wilson).** On the 4D torus with `L=4,6`, momenta `k=2πm/L`, take the Gaussian gauge-field  covariance `C_A(k)=P(k)/D(k)` (`D=Σd_μ²`, `d_μ=2sin(πm_μ/L)`, implemented in `checks.py` §D), field-strength symbols `C_F^{μν}(k)=(d_μ²+d_ν²)/D` for `k≠0` (`0` at k=0), and the gauge-invariant quadratic symbol `Ĉ_O(k)=Σ_q Σ_{μ<ν} C_F^{μν}(q)C_F^{μν}(k−q)`. `Ĉ_O(k)>0` everywhere; `min/max = 0.714684` (L=4, min 326.571, max 456.945) and `0.731819` (L=6, min 1672.76, max 2285.75). Treating `O_x` as centered Gaussian coordinates with this covariance, Theorem B1 gives `E_n/Var≥min/max≈0.71` for every additive linear plaquette statistic `Σa_xO_x`. The `O` field is not literally Gaussian in Wilson/free Maxwell (it is Wick-square), so this is a `NUMERICAL` ; it agrees with the report warning that additive bilinears are contact-dominated and cannot be the explicit `(GC*)` witness. Note this does **not** contradict the nonconstructive free-Maxwell `(GC*_1)` result (`QUOTE` report): that existence proof produces some bounded test function outside the additive-linear class.

---

## 4. Other independent barriers and certificates

### 4.1 RP / spectral / SPIN / random-walk (`COUNTEREXAMPLE` class + necessary condition)
- Reflection positivity gives a positive spectral measure `ν` on `[0,1]` with `Cov_μ(O_0,O_{de_0})=∫λ^d dν(λ)`, `ν([0,1])=Var(O)`; it puts no lower bound near `λ=1`. A covariance lower bound `C(d_k)≥c_k` forces near-vacuum mass `ν_k([1−δ_k,1])≥c_k/2` with `δ_k=O((\log(1/c_k)+1)/d_k)` (`QUOTE`/`PROVED` report §4.2), which no RP/transfer-matrix argument in the audited corpus supplies. The exact reversible 4-state RP chain of report (fixed `Var=1`, gap `1/L_k`, super-polynomial covariance) and β=0 product Haar (sharpened here to `λ_n=1`) are class counterexamples. Spin/SPIN positivity and random-walk resolvent expansions face the same sign-cancellation issue (exact centre-holonomy `−I` four-cycle: `(P^{2m})_{AB}=0`, `((I−tP)^{-1})_{AB}=0`, `QUOTE` report §4.3; `C_{F_{01},F_{01}}(1)<0` in the free benchmark).
- **Quantitative unique-endpoint target:** any non-loop proof of `(GC*_1)` must produce a bounded gauge-invariant `f_k` with `λ_{n_k}`-ratio `<1/j(k)`; equivalently near-vacuum mass of the relevant RP spectral measure or a genuinely nonlinear/non-additive fine/fibre statistic. Our Theorem B1 rules out the linear-additive route in covariance-gap Gaussian models; it leaves nonlinear bounded functions and non-additive/fibre algebras open.

### 4.2 Certified rational interval certificate (own toy, `PROVED` arithmetic; Yi Yu-style packaging)
We implement exact rational interval arithmetic (`Fraction`) and two independent checkers for the SU(2) single-plaquette expectation at β=1 (`checks.py` §E):
- Haar/Weyl reduction: `Z(β)∝e^{−β} 2I_1(β)/β`, `⟨½ReTr U⟩=d/dβ log(2I_1(β)/β)=I_2(β)/I_1(β)` (using `I_0−I_2=2I_1/β`).
- Checker A: positive-tail rational series bounds for `I_1(1)` and `I_2(1)` directly; Checker B: independent series for `I_0(1)`, `I_1(1)` and recurrence `I_2=I_0−2I_1`. Both produce certified intervals; intersection nonempty; ratio `=0.240193723870…` to `10^{-12}`; interval width `2.873×10^{-48}`; shifted-bound corruption test is rejected; `0<ratio<1` is certified. All 10+ assertions PASS.
- Credit/packaging note: this emulates only the *format* of Yi Yu, Zenodo `25530047` (certified SU(3) plaquette bounds at β=6, two checkers; unrefereed, no licence, cite only, no files copied). It is an independent toy certificate, not an input to 4D SU(2) Wilson.

### 4.3 Exact arithmetic checks of sequence and external thresholds (`checks.py` §A, §F)
All 58 assertions in `checks.py` PASS (`checks.log`). Key values: `c_G=0.371511006689`, slope `0.613732289750`; legality and Cor. 166 hold for k=12…200; `K_inv=9/7−32|β|`, zero `|β|=9/224`, `β_W<9/56=0.160714`; UV-wing `β_12=14` exceeds `9/56` by factor `87.11`; `1/8<9/56`, `1/9<9/56`; U(1) TV slope `6log2−π²/12=3.336416050>0`.

---

## 5. Integration of verified report external findings (and credit constraints)

All external items below are `CLAIMED`/unrefereed as stated in `the working archive` (snapshot 2026-12-23 04:20Z); none supplies a 4D weak-coupling estimate for `E`, `(H1)`, `(H2)`, `P`, or `(GC*)`.

| External item (locator, date) | Verified status / relevance | Credit / licence |
|---|---|---|
| Clay page, fetched 2026-12-23 ~03:06Z (`clay_ym.html`) | Still "Unsolved"; no proof known | Cite CMI |
| KITP 3rd (2026-11-09) and 4th (2026-11-25) statements | Existence validation only; no uniqueness/mass gap; "not an endorsement" | Cite KITP committee |
| an external public claim Oct package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` | 9,477 Lean files; Wightman QFT construction for all simple compact G; README: no unique infinite-volume limit, no mass gap | an external public claim, Apache-2.0; cite commit/Shoal #8 |
| Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5) | Verification protocol; #11 build 12,589 modules ~9h54m standard axioms, SU(2) subsequential one observable, no gap | Cite Shoal URLs/issues |
| Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (pushed 2026-11-21, commit `3932084a`) | 12,591 Lean files; SU(2) subsequential one observable; no licence file | **Cite only; do not copy** |
| Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0) | 3D abelian Higgs/scalar QED3 continuum+gap+Lean; not 4D pure YM | Cite authors/Armstrong `balaban-lean` Apache-2.0 |
| Francescato 3D SU(2) Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0) | 3D transfer gap/certified seeds; not 4D | Cite A. Francescato |
| rStation `rstation.ai/problems/yang_mills/papers` #2,#4,#10,#11,#19,#20 (AI-generated, 2026-11-30→12-23) | Strong-coupling LSI/Dobrushin/purity claims β_W<1/8, <9/56, <1/9 etc.; fixed spacing, no 4D continuum; our §F arithmetic shows threshold 9/56≪14=β_12 (UV wing), no overlap | No explicit licence; **cite URLs only, do not copy** |
| Yi Yu Zenodo `25530047` (2026-12-22T19:17Z) | SU(3) β=6 certified plaquette intervals; fixed spacing, no continuum/gap; exact rational certificate style (emulated in §4.2) | No licence; **cite only** |
| arhancanli/yang-mills-mass-gap (commits to 2026-12-23T02:16Z) | WIP conditional reduction (threshold 0.058 SU(2), small-box b≤0.91, claimed obstructions); "mass gap NOT proved", internal AI referees only | No licence file; cite only |
| Smith Zenodo 24094979; One Cube Hexagon `2610.00341v7`; v4 Preprints `202611.1282.v4`; da Silva Jr Zenodo 25508176 (MIT); SYLforge; Rémondière; Maloney; George; Agience | All conditional reductions with open seeds; no external `E/H1/H2/P` estimate | Cite each per report table/licences |
| Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Shen-Zhu-Zhu; Adhikari-Cao | 2D/anisotropic/U(N)/R²×T²/strong-coupling results; not 4D R⁴ weak coupling | Cite authors/arXiv/DOI |
| an external public claim Haldane gap (Sept 24, 2026), Grover arXiv:2611.07400 | Purity-bootstrap finite-system criteria; not gauge-specific | Cite an external public claim/Grover |
| Meurice arXiv:2612.06189; tensor geometry follow-ups | TRG roadmap / no YM inequality; no bearing | Cite authors |

**Synthesis:** report's verified finding that **no external estimate closes any of `E/H1/H2/P`** is consistent with our `OPEN` verdict; rStation/Yi Yu are useful only as strong-coupling/format comparators, and all full-claim flood items (Eriksson, Wirkung, umpolungfish, etc.) are `NO-BEARING` per report. No public claim of actual 4D Wilson proof is made here.

---

## 6. Fine/fibre witness beyond averaged winding loops: candidate, blockers, OPEN

**Why averaged winding loops are dead (`QUOTE`/consistent with report).** Fine straight winding loops are coarse winding loops pulled back under shifted straight-path coarse maps; the shift-origin averaging lemma bounds their variances `≤32·2^{-k}` (temporal) and `≤16·2^{-k/2}` (spatial fixed slice), so no variance `≥c_k` with `c_k/2^{-k/2}→∞` is possible under Cor. 166. Our independent L2/ANOVA/linear-Gaussian barriers explain the contact mechanism but do not reopen that class.

**Candidate outside the class (`OPEN`).** Fix `b=b_k=2^k` and a coarse generator; define a **block-curvature/staircase fibre defect**: take two closed loops with the same coarse straight-path boundary data but different inside-block routing (e.g. the fine boundary loop of a coarse plaquette versus a stair-step loop inside one coarse block), and set
\[
D_b(x):=\Re\Tr P\exp(\text{loop}_1)-\Re\Tr P\exp(\text{loop}_2),
\]
or its bounded normalization `sign/tanh` of an average over blocks. `D_b` is bounded, gauge-invariant, and involves fine links not determined by the straight coarse links (it is not a function of shifted coarse-block links of any straight-path map). No explicit `(GC*_1)` ratio is known:
- A single-block defect is local: every cube containing its support gives conditional variance of order its variance, `E'_n≈Var`, ratio `≈1` (same contact phenomenon as Theorem A1/B1).
- A block average over `L_0^4` blocks reduces both `Var` and `E'_n`; in an independent/weak-correlation block surrogate `E'_n/Var→1`, not 0; coherent long-range fibre correlations would be needed.
- A nonlinear bounded candidate (e.g. threshold/sign of a smeared fibre defect) is not ruled out by Theorem B1 (which is linear), but no quantitative lower bound or near-vacuum spectral mass is available for Wilson.

**Exact blockers (all `OPEN`):**
1. Prove `(CD−_poly-W)` / `(CD−_subexp-subseq-W)` for a fixed bounded local gauge-invariant observable at mesoscopic `d_k`: needs Wilson-specific weak-coupling low-momentum two-point/Dirichlet lower bound or near-vacuum RP spectral mass; absent from Balaban L9/L10, RP, random-walk, U(1)-TV, fixed-torus Laplace (`QUOTE`/obstructions audited in earlier working reports/report).
2. Prove `(SVG-W)` small-volume weak-coupling Gaussian comparison for Wilson; our Theorem B1 shows the linear-Gaussian additive part can only give `λ_n≥σ²/(σ²+M)>0`, so any upgrade must use nonlinear/holonomy/non-additive structure.
3. Explicitly exhibit bounded fine/fibre `f_k` with `E'_{n_k}(f_k)/Var(f_k)→0` (or prove a stronger barrier ruling out all bounded nonlinear `f` under a Wilson-specific assumption).

---

## 7. Files, reproducibility, non-claims

- `the working archive` - this report.
- `the working archive` - pure Python 3 stdlib deterministic checks (§A sequence, §B ANOVA/product measure, §C linear-Gaussian, §D 4D lattice-Maxwell , §E certified rational Bessel certificate, §F external thresholds); run `python3 checks.py > checks.log` (~19 s, no third-party packages).
- `the working archive` - captured output, **58 PASS / 0 FAIL**.

**Non-claims / scope.** No actual 4D SU(2) Wilson `(GC*_1)`, `(CD−)`, `(SVG-W)` or unconditional `(H2)_diag` no-go is proved; no a breakthrough claim. Theorem A1 is for finite product measures; Theorem B1 is for centered Gaussian linear statistics; the 4D Maxwell Fourier  and 1D/tail Gaussian checks are `NUMERICAL`; the Bessel certificate is a single-plaquette SU(2) toy; external rStation/Yi Yu/arhancanli/an external public claim/Alpöge/Shoal/Francescato/Goldstein-Guevara items are cited `CLAIMED`/`FACT` as in report, not imported as proofs. All writes outside the submission inbox are confined to `the working archive`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
