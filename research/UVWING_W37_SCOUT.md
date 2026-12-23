# report - S Scout, Opening 35: UV-wing `(GC*)`/`(CD-poly-W)`

**Slot:** report (S Scout) · **Opening 35:** UV-wing `(GC*)/(CD-poly-W)` · **Snapshot:** 2026-12-23 (after report 04:20Z survey; report opening-35 B1/B2/E2 reports as of 05:24Z).
**Role:** scout internal/external state, reconcile proved/claimed/open, identify top three concrete attacks, and leave actionable notes for the next slots. **Work dir (all writes):** `[redacted]/yang-mills/the working archive`.
**Labels strict:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `CLAIMED` (external/author assertion), `FACT` (report verified metadata).

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: `(GC*_1)`, `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, and `(SVG-W)` are `OPEN`.** No unconditional fine/fibre witness and no unconditional no-go exists in the earlier working reports audited corpus. Full-range `(H2)_diag` no-go remains **`PROVED-CONDITIONAL`** on `(GC*)`/`(CD−_subexp)` (plus quoted v7 Cor. 166/102 and Theorem 64); strict a candidate result count remains **0**. The Clay problem is `OPEN`.

2. **report opening-35 platoon has already produced three substantive, mutually independent result packages** (report B1, report B2, report E2; all three have private-inbox submissions):
   - **report (`PROVED` given Cor. 166):** coarse-oscillation master bound `Var_{\mu^c}(f) ≤ (2n_0^4)^{-1} Σ_x osc_x(f)^2`, covering all bounded coarse-visible local observables averaged over coordinate subtori (`Var ≤ 2M²(n_0/L_0)^{d'} → 0`), `ℓ1`-bounded affine coset combinations, and bounded Lipschitz functions of finitely many such averages; plus a fine/fibre necessity dichotomy. It also gives an explicit **abelian linear-Gaussian** witness (`E_n/Var = O(n²/L²)→0`), proves SU(2) gauge-invariant first-chaos = 0, and gives optimized second-chaos Gaussian numerics (min ratio `≈0.021-0.024`, bounded away from 0).
   - **report (`PROVED`):** exact resampling-Poincaré formulation `BP(n,ϖ) ⇔ λ_n ≥ ϖ`, `(GC*_1) ⇔ λ_{n_k}→0`; sharp **product-measure theorem** `E_n(f) ≥ Var(f)` for all bounded `f`, every product measure and every `n` (`λ_n=1` at β=0 product Haar, attained by one site); **linear-Gaussian barrier** `E_n(f_a)/Var(f_a) ≥ σ²/(σ²+M)>0` for covariance `C=σ²I+R`, `R⪰0` bounded; 4D lattice-Maxwell quadratic  min/max `≈0.71`; own SU(2) β=1 rational Bessel certificate (Yi Yu-style format only).
   - **report (`PROVED`):** operator/Dirichlet formulation `Q_n=n^{-4}Σ_x(I-P_x)`, `(GC*_1) ⇔ bottom spectrum λ_k→0`; independent proof of product-measure block Efron-Stein barrier (`β=0` universal no-witness in full `L²`); exact **quadratic Wick conditional-variance identity** `E[Var(f_A|X_{Q^c})]=4Tr(AK_zAC)-2Tr((AK_z)^2)`; exact two-site linear/quadratic checks; explicit low-momentum witness in a critical Gaussian toy + Lipschitz bounded transfer; exact fibre/coarse decomposition.

3. **All abstract lower-bound architectures are dead or blocked at class level (`COUNTEREXAMPLE`/`PROVED`):** averaged winding loops (`Var≤32·2^{-k}`, `16·2^{-k/2}`), shifted coarse-pullback `ℓ1` averages, product Haar at β=0, RP+Beta/power-law/four-state chain (`Var=1`, gap `1/L_k`, super-polynomial covariance), SPIN/re-coupling positivity (negative 6j), random-walk termwise positivity (exact holonomy `-I` cancellation), U(1) TV comparison (arithmetic divergence), fixed-torus Laplace (scale mismatch), Balaban/UV-RG (upper bounds only, no lower bound, phase-blind). The report additions now also kill **linear-Gaussian additive** observables in covariance-gap fields and **product-measure** test functions of any kind at β=0.

4. **The only surviving actual-Wilson target** is a **nonlinear/nonlocal gauge-invariant low-momentum spectral-weight statement**: either prove `(CD−_subexp-subseq-W)` for a fixed bounded local real gauge-invariant `O` (equivalently near-vacuum RP spectral weight `ν_k([1−δ_k,1]) ≥ c_k/2`, `δ_k=O((log(1/c_k)+1)/d_k)`), or exhibit a genuinely fine/fibre (or rapidly oscillating coset-Fourier) bounded gauge-invariant `f_k` with `E'_{n_k}(f_k)/Var(f_k)→0`, or prove the small-volume weak-coupling Gaussian comparison `(SVG-W)`. All three are `OPEN`.

5. **report external findings integrated and tested:** **no external source closes `(GC*)`, `(CD−)`, `(SVG-W)`, or any `E/H1/H2/P` input.** rStation strong-coupling LSI/BE/Dobrushin claims (#2/#10/#11) have windows `β_W<1/8`, `β<1/9`, `β_W<9/56≈0.1607`; the UV wing has `β_k=k+2≥14` for even `k≥12`, i.e. `112×`, `126×`, `87.11×` above them - no overlap. Even if true, strong-coupling LSI/BE gives BP-type variance upper control (opposite of a lower-bound witness), not a weak-coupling two-point lower bound. Yi Yu Zenodo `25530047` (SU(3), β=6, fixed spacing, no licence, cite only) has no SU(2)/UV-wing transfer; only its certificate+two-checker packaging is a workflow template. No external item is imported as a proof.

---

## 1. Pinned sequence and target ladder (reconciled)

For even `k≥12`, `n_0≥2` (`QUOTE` earlier working reports/earlier working reports/earlier working reports; legality rechecked `checks.log` A1-A7):
\[
\beta_k=k+2,\quad b_k=2^k,\quad L_{0,k}=2^{k/2},\quad L_k=2^{3k/2},\quad n_k=2^k n_0,\quad d_k=\lfloor\sqrt{n_kL_k}\rfloor,
\]
\[
c_G=\frac{11}{3\pi^2}=0.371511006689\ldots,\quad \delta_k=\beta_k-c_G\log L_k=2+0.613732289750\ldots k\to\infty,
\]
\[
\frac{d_k}{n_k}=\sqrt{\frac{L_{0,k}}{n_0}}+o(1)\to\infty,\qquad \frac{d_k}{L_k}=\sqrt{\frac{n_0}{L_{0,k}}}+o(1)\to0.
\]
**Quoted inputs:** v7 Cor. 166 (p. 87): for `k≥12`, `0≤β≤k+2`, every `n≥2`, even `L_0` with `2n+4≤L_0≤e^{2^k/(17k)}`, the straight-path coarse block law satisfies `BP(n,1/2)`; Cor. 102 composes dyadic split inequalities; Theorem 64 converts `BP_\mu(n,ϖ)` to `|Cov(f,g)|≤C(1+r)e^{-c_ϖ r/n}`; report Lemma 1.1 `(GC*_1)⇔(BP-fail_1)`; `(CD−_subexp-subseq-W)⇒(GC*_1)⇒¬(H2)_diag` full-range (`PROVED-CONDITIONAL` on Cor. 166/102 + earlier working reports).

| Target | Exact statement | Status | Notes |
|---|---|---|---|
| `(GC*_1)` | bounded real gauge-invariant `f_k` with `E'_{n_k}(f_k)/Var_{\mu_k}(f_k)→0` | **OPEN** | report Lemma O: `⇔` bottom of `Q_{n_k}→0`; report `⇔ λ_{n_k}→0` |
| `(BP-fail_1)` | `∀ϖ>0`, `BP_{\mu_k}(n_k,ϖ)` fails eventually | **OPEN** | equivalent to `(GC*_1)` |
| `(CD−_poly-W)` / `(CD−_subexp-subseq-W)` | fixed bounded local real gauge-invariant `O`, subsequence `k_m`, `3n−2≤r_m≤L/4`, `r_m/n→∞`, `|Cov(O_0,O_{r_m e_0})|≥c_m`, `log(1/c_m)+log(1+r_m)=o(r_m/n)`; polynomial `k^{-A}r^{-B}` sufficient | **OPEN** | implies `(GC*_1)`; free Gaussian calibration `c_k∼β_k^{-2}d_k^{-8}` |
| `(SVG-W)` / `(GI-LM)` | uniform small-volume weak-coupling Gaussian comparison / low-momentum gauge-invariant two-point theorem | **OPEN** (`PROOF SKETCH WITH GAPS`) | same missing soft-mode input |
| full-range `(H2)_diag` false for actual Wilson | `(GC*)`+Cor.166+Cor.102 contradiction | **`PROVED-CONDITIONAL`** | no unconditional no-go |

**Consumer calibration (`NUMERICAL`, checks A8-A12):** with `c_k=k^{-2}d_k^{-8}`, `log(1/c_k)=705.13` and `δ_k=log(2/c_k)/d_k≈1.17×10^{-35}` at `k=100`; the target spectral window is tiny, `δ_k d_k=O(k)`, while Theorem 64's exponential scale is `d_k/n_k`. Conservative comparison (`C_0=1`, `c_ϖ=16ϖ/(625e²)`) first flips in favour of lower bound at even `k=80, 90, 106, 120` for `ϖ=0.5,0.1,0.01,0.001` and stays positive thereafter (matches report); at `k=100` the ratio `[log(1/c_k)+log(1+d_k)]/(d_k/n_k)=3.34×10^{-5}`. Thus a polynomial covariance lower bound would beat Theorem 64 decisively; the entire gap is the missing Wilson lower bound.

---

## 2. report deliverable map (opening 35) vs report synthesis

| Report | New `PROVED` / exact content | Relation to report | Actual-Wilson status |
|---|---|---|---|
| report `UVWING_SYNTHESIS.md` | reconciled ledger; shift-origin averaging lemma `Var(\bar W_0)≤32·2^{-k}`, `Var(\bar W_1)≤16·2^{-k/2}`; 4-state RP counterexample; class obstructions | baseline map | `OPEN`; no a candidate result |
| **report B1** | coarse-oscillation master bound `Var≤(2n_0^4)^{-1}Σ osc²`; subtorus/local averages `Var≤2M²(n_0/L_0)^{d'}→0`; `ℓ1` coset + Lipschitz extensions; fine/fibre dichotomy; abelian linear witness; SU(2) first-chaos `=0`; second-chaos Gaussian eigen certificate min `≈0.021-0.024`; exact RP Beta(1,2) `Cov(d)=2/((d+1)(d+2))`; negative 6j `-1/3`, `180/363`; random-walk exact cancellation; 50 PASS | strictly extends loop class to all bounded coarse-visible subtorus averages and `ℓ1` coset combinations | `OPEN`; no a candidate result |
| **report B2** | resampling-Poincaré constant `λ_n`; product-measure ANOVA/block theorem `E_n≥Var` all product measures, `λ_n=1`; linear-Gaussian theorem `≥σ²/(σ²+M)>0` for `C=σ²I+R`; 4D Maxwell quadratic  `≈0.71`; own β=1 SU(2) Bessel rational certificate; 58 PASS | independent formulation; kills product/linear-additive toy routes | `OPEN`; no a candidate result |
| **report E2** | operator criterion `Q_n`/bottom spectrum; product-measure block Efron-Stein `E'_n≥Var` (independent proof; β=0 universal no-witness; `Var(ReTr U)=1`); exact quadratic Wick identity; exact two-site ratios `6/5≥2m/M=2/3`; critical Gaussian toy `E'_n(Y)/Var∼c/L²` table + bounded Lipschitz transfer; fibre/coarse variance decomposition; 53 PASS | operator target + sharp product barrier + quadratic benchmark + explicit critical toy | `OPEN`; no a candidate result |
| report B3 / 313 E1 | skeletons only at this snapshot; planned rank-one nonlinear Gaussian barrier, SPIN character-mass bound, BE obstruction | not yet integrated; avoid duplicate if later delivered | `OPEN` |
| report E3 / 316 R1 / 317 R2 | skeletons only at this snapshot | pending | `OPEN` |

**Scout assessment:** 310/311/314 are consistent and complementary; no conflict found except wording: report's "4D Maxwell  min/max ≈0.71" is a covariance-symbol heuristic (`NUMERICAL`) for a Gaussian , not an actual Wilson bound; report's second-chaos table is 1D massive scalar (`NUMERICAL`), not 4D Wilson. Neither is a proof target closure.

---

## 3. Verified report external state integrated (no usable UV-wing input)

Snapshot `the working archive` (2026-12-23 04:20Z) and `external_research/HANDOFF.md` (04:05Z). `FACT` = verified metadata/fetch; `CLAIMED` = author assertion, unrefereed.

| External source (locator) | Verified facts / claims | Bearing on Opening 35 | Credit / licence |
|---|---|---|---|
| **Clay CMI** Yang-Mills page | still **Unsolved**; "no proof of this property is known" | baseline; no input | cite CMI |
| **KITP** 3rd (Nov 9) & 4th (Nov 25) statements | validates an external public claim Lean existence under standard statements; 4th: initially "a bit too weak", release "not an endorsement"; no uniqueness/mass gap | no covariance/BP input | cite KITP committee (Douglas, Gross, Jaffe, Klebanov, Nekrasov) |
| **an external public claim Oct package** `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` | 9,477 Lean files / 9,508 blobs, README: Wightman QFT from 4D Wilson for simple compact G; **no unique infinite-volume limit, no mass gap** | existence comparison only; no `(GC*)`/`(CD−)` | an external public claim, Apache-2.0; keep LICENSE/NOTICE; cite pin + Shoal #8 |
| **Shoal** `shoal/yang-mills-mass-gap`, issues #8 (V-2), #11 (V-5) | mode-separated/second-party rerun; full Alpöge build 12,589 modules ~9h54m, standard axioms, SU(2), one observable, subsequential; no mass gap; free field satisfies frozen statement | verification protocol/statement fidelity only | cite Shoal, issues #8/#11 |
| **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (commit `3932084a`) | 12,591 Lean files; SU(2), subsequential, one observable, OS axioms, AF; no gap; no licence file | statement table only | **cite only; unlicensed; do not copy files** |
| **rStation** 20 AI papers (#2/#4/#10/#11/#19/#20; `rstation.ai/problems/yang_mills/papers`) | `CLAIMED` strong-coupling 4D SU(2): #2 `β_W<1/8`; #11 forced Hessian `β_W<9/56≈0.1607`; #10 Dobrushin `β<1/9`; #4 purity recursion `1−Q≤1/69`, gap `≥1.658/β_0` at `1/450`; all fixed spacing/strong coupling | **no overlap**: `β_12=14` is `112×`, `87.11×`, `126×` above windows; LSI/BE is positive variance/BP control, not a lower-bound witness; no continuum/gap | AI-generated, unrefereed; no explicit licence; **cite URLs only** |
| **Yi Yu** Zenodo `25530047` | certified SU(3) β=6 plaquette bounds `[0.262983,0.721948]` all translation-invariant Gibbs, narrower `[0.428520,0.638572]` under RP/equations/uniqueness; 16 exact rational certificates, two checkers; no continuum/gap/SU(2)/Lean; no licence | no input; only rational-certificate workflow template (our own toy check uses Fraction, nothing copied) | unrefereed, no licence; cite only |
| **arhancanli/yang-mills-mass-gap** (`8e419872`) | WIP conditional reduction vs an external public claim Nov 15; threshold 0.058; `step-a` 1/46; small box `2×4³` b≤0.91; "mass gap NOT proved"; AI referees only; no licence | candidate cross-check only; no `E/H1/H2/P` input | no licence; cite only |
| Conditional reductions: Smith `24094979`, One Cube `2610.00341v7`, v4 `202611.1282.v4`, da Silva Jr `25508176` (MIT), SYLforge, Rémondière `24287758`, Maloney `24628312`, George `23227070`, Agience/Sessford | all have open seeds/hypotheses; no weak-coupling seed | no input | cite each; licences per report |
| Adjacent rigorous/formalized: Goldstein-Guevara `marikgoldstein/qed3-mass-gap` + `balaban-lean` (Apache-2.0) + Hexagon `2611.00321v2`/`2611.00369v2`; Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2`; Aronow-Lopatto `2610.00512v1`; Misumi `2612.00849`; Shen `2611.39042`; Piazza-Shen `2610.35286`; Nissim `2510.22788`; Adhikari-Cao 2025 | 3D abelian Higgs / 3D SU(2) / 2D LSI / anisotropic / R²×T² / large-N / finite-group results | method templates only; **not 4D SU(2) Wilson** | cite authors/arXiv/DOI; Apache-2.0/CC-BY-4.0 as listed by report |
| an external public claim Haldane gap (Sept 24) + Grover `2611.07400`; Meurice `2612.06189`; tensor geometry follow-ups; full-claim flood (Wirkung, umpolungfish, Eriksson, `math-commons/sym`, etc.) | purity/bootstrap adjacent; roadmap/numerics; no 4D continuum proof; flood unverified | no input; `NO-BEARING`/`CLAIMED` | cite only; do not treat mirrors/flood as corroboration |

**Conclusion:** no external estimate closes or directly bounds `E`, `(H1)`, `(H2)`, `P`, `(GC*)`, `(CD−)`, or `(SVG-W)`. rStation and Yi Yu are comparators/format templates only. All required credit lines in the table apply to any public text.

---

## 4. Barriers ledger (what is dead vs open)

| Route / class | Exact obstruction / result | Status | What still survives |
|---|---|---|---|
| Averaged winding loops | shift-origin lemma `Var(\bar W_{0,k})≤32·2^{-k}`, `Var(\bar W_{1,k})≤16·2^{-k/2}`; all bounded `ℓ1` weights/complex weights and shifted coarse pullbacks | `PROVED` given Cor. 166; **class dead** | observables outside shifted straight-path coarse-pullback algebra |
| Coarse-visible local averages over subtorus | report master bound `Var≤(2n_0^4)^{-1}Σ osc²`; `Var(\bar Φ_{d'})≤2M²(n_0/L_0)^{d'}→0`; bounded Lipschitz of finitely many | `PROVED` given Cor. 166; **dead** | rapidly oscillating `ℓ2` coset combinations outside `ℓ1`; fibre components |
| Product measure / β=0 Haar | report Theorem A1 and report Theorem 2.1: `E_n(f)≥Var(f)` for all `f∈L²`; `λ_n=1` full space, product Haar `Var(ReTr U)=1`; gauge-invariant `≥1` | `PROVED` exact; **universal no-witness at β=0** | non-product correlations at β_k→∞ only |
| Linear-Gaussian additive | report Theorem B1: `C=σ²I+R`, `R⪰0`, `λ_max(R)=M` ⇒ `E_n(f_a)/Var(f_a)≥σ²/(σ²+M)>0`; earlier working reports stationary spectral `m/M` bound | `PROVED`; **linear additive class dead in covariance-gap fields** | non-additive/nonlinear or spectral density with `m=0` (critical soft mode) |
| Quadratic Wick / second chaos | report exact identity (3.1); two-site ratio `6/5≥2m/M`; report all-real-combinations generalized eigen min `0.021-0.024` (1D Gaussian, `m²=0.01`, L=12-20); report 4D Maxwell quadratic symbol min/max `≈0.71` | identity `PROVED`; concrete bounds `NUMERICAL`; uniform all-chaos **OPEN** | nonlinear bounded functions; nonlocal/higher-chaos; critical `m=0` |
| Critical Gaussian soft mode | report 1D `μ=L^{-2}` lowest Fourier mode ratio `∼c_n/L²` (`2.88e-1` at L=16 → `4.93e-3` at L=128, n=2); bounded Lipschitz `h(Y)` inherits `→0` by conditional-variance contraction | toy `NUMERICAL` + transfer `PROVED`; **not gauge-invariant** | gauge-invariant SU(2) analogue missing (`(SVG-W)`) |
| RP / transfer spectrum | RP only gives positive `ν` on `[0,1]`; β=0 Haar zero covariance; Beta(1,2) `Cov(d)=2/((d+1)(d+2))`; 4-state reversible RP chain `Var=1`, gap `1/L_k`, covariance `o(k^{-A}d^{-B})`; necessity `ν_k([1−δ_k,1])≥c_k/2` | `PROVED`/`COUNTEREXAMPLE`; **RP alone cannot force exponential decay or lower bound** | quantitative near-vacuum spectral weight |
| SPIN / character / strong coupling | `β_k≥14` vs `β<2/9` classical, `0.3637` star, `0.539` hybrid; negative 6j `-1/3` (positive control `1/6`), `180/363` negative for twice-spins 1..4; exact link pair coefficients `(1/3,-1/6,-1/6,1/3)` | `PROVED`/`QUOTE`; **termwise-positive spin bound dead** | non-positive/recoupled or weak-coupling analysis |
| Random-walk / resolvent | exact centre-holonomy `-I` four-cycle: `(P^{2m})_{AB}=0`, truncated resolvent off-diagonal 0; Balaban kernels carry signs | `PROVED` exact; **termwise positivity dead** | sign-resolved bilinear control |
| Balaban / UV RG / L9/L10 | upper bounds, background minimizers, action-cost; no gauge-invariant two-point or cube-Dirichlet lower bound; no volume-uniform constants; phase-blind | `QUOTE`/`PROVED` obstruction | new low-momentum lower bound / `(SVG-W)` |
| U(1) TV; fixed-torus Laplace | `4log L_k−aβ_k = k(6log2−π²/12)+O(1)=3.336416k+O(1)→∞`; `V_k/β_k=2^{6k}/(k+2)→∞`; compact U(1) massless | `PROVED` arithmetic | nonabelian-specific argument |

---

## 5. Fine/fibre witness classes: scout scaling audit

After report/311/314, the remaining candidate classes and their exact status:

| Candidate class | Definition / example | Scout scaling / exact test | Verdict |
|---|---|---|---|
| **(i) `ℓ2`-oscillatory coset Fourier pullbacks** | `φ=Σ_{r∈cosets} c_r F_r∘c_r`, `c_r=b^{-s/2}e^{iθ·r}` (`s=3` temporal, `s=2` spatial), `F_r` bounded coarse gauge-invariant with oscillation budget | Cauchy-Schwarz bound `(Σ|c_r|)^2 V`: temporal `=8n_0²2^{2k}`, spatial `=8n_0 2^{3k/2}` (`checks.log` C5) - grows, so `ℓ1` proof cannot touch it; only genuine covariance cancellation across shifts could make `Var` small. Not covered by report master bound (different shifted algebras) nor shift-origin lemma (`Σ|c|` huge). **`OPEN`** | **Highest-value explicit-witness probe** (§6 Attack B1) |
| **(ii) Single-block fine/fibre defect** | `D_b(y)=ReTr(loop_1)−ReTr(loop_2)` inside block `y`, same coarse boundary/routing difference; bounded gauge-invariant | local support: every cube containing block yields conditional variance `≈Var`; `E_n/Var≈1` contact-dominated | **dead as local observable** (same mechanism as product/L2 barriers) |
| **(iii) Block average of fibre defects** | `f=(1/L_0^4)Σ_y D_b(y)` | exact 1D product toy (blocks of size 2, `D_y=s_{2y}s_{2y+1}`, L=8,n=2): `Var=1/4`, `E=3/8`, `E/Var=3/2` (`checks.log` C6-C8), not `→0`; general product theorem report A1 forces `E/Var≥1` for any product measure. Coherent long-range fibre correlations across blocks would be required; none known for Wilson | **not a categorical no-go for Wilson, but product toy kills independent-block intuition; `OPEN`** |
| **(iv) Nonlinear bounded function of gauge-invariant soft mode** | e.g. `h(Y_k)` with `Y_k` a low-momentum gauge-invariant field-strength/Wilson-loop mode; Lipschitz transfer lemma report | critical Gaussian toy proves mechanism `E'_n/Var→0`; but SU(2) gauge-invariant **linear** functional = 0 (first-chaos barrier) and local gauge-invariant `F²`/plaquette composite is contact-dominated (`r^{-8}` covariance; second-chaos eigen/numeric bounds). Need a genuinely nonlinear gauge-invariant soft mode; none constructed | **`OPEN`, main conceptual target** |
| **(v) Contact-subtracted wavelet/smeared local composite** | linear combination of smeared bounded `O_x` with zero-sum/derivative weights | contact diagonal scales as `Σa_x² Var(O)∼R^{-4}` in 4D vs tail covariance `r^{-8}`; finite differences cannot beat diagonal unless nonlinear/nonlocal; report/311 linear/quadratic barriers confirm | **expected dead for linear averages; `PROOF SKETCH` only** |
| **(vi) Direct covariance witness `(CD−)`** | local plaquette-class `O`, separation `d_k`, `|Cov|≥c_k=k^{-2}d_k^{-8}` | Free Maxwell calibration matches `β^{-2}d^{-8}`; Theorem 64 margin flips in favour at `k≈80-120` (`checks.log` A12); target spectral window `δ_k=O(k/d_k)` | **`OPEN`; highest-leverage analytic target** |

---

## 6. Top three concrete attacks (actionable)

### Attack A (P0, highest leverage): prove `(CD−_subexp-subseq-W)` via a mesoscopic weak-coupling gauge-invariant two-point lower bound

**Target:** for the canonical plaquette-class bounded gauge-invariant observable `O` (e.g. `O_p=1-½ReTr U_p` or a smeared/block-averaged version), prove along an infinite even subsequence `k_m→∞` and distances `r_m` with `3n_k−2≤r_m≤L_k/4`, `r_m/n_k→∞`:
\[
|\mathrm{Cov}_{\mu_{k_m}}(O_0,O_{r_m e_0})|\ \ge\ c_m,\qquad c_m=k_m^{-2}r_m^{-8}\ \text{(or any polynomial)},\qquad \log(1/c_m)+\log(1+r_m)=o(r_m/n_k).
\]
Equivalently (report §4.2 / report), exhibit RP spectral weight `ν_k([1−δ_k,1]) ≥ c_k/2` with `δ_k=\log(2\mathrm{Var}(O)/c_k)/d_k=O((\log(1/c_k)+1)/d_k)`.

**Why this is plausible / where to work:**
- The UV wing has `β_k=k+2→∞`, `a~L_k^{-1}e^{-δ_k/(2b_0)}`, and `d_k=√(n_kL_k)≪L_k`, so at the separation `d_k` the running coupling is small, while `d_k` is still mesoscopic (`d_k/n_k→∞`). Free nonabelian Maxwell already exhibits `Cov∼cβ^{-2}r^{-8}` (report), and `c_k` is exactly its scaling; Theorem 64's exponential upper bound cannot compete with polynomial lower bound at large `k` (checks A12).
- **Concrete sub-targets for a dedicated slot/platoon:**
  1. **UV→mesoscopic RG control:** use Balaban/Jaffe block RG or a rigorous finite-volume weak-coupling expansion (cluster/heat-kernel/loop expansion around the Gaussian fixed point) to prove a two-point lower bound for renormalized `O` at distances `n_k≪r≪L_k` with relative error `o(1)`, controlling `O(β_k^{-2}r^{-8})` corrections. Key pitfalls: asymptotic (not convergent) weak-coupling series/renormalons; finite-volume toron/zero modes; gauge-fixing/Gribov; contact terms requiring a renormalized observable.
  2. **Spectral-weight form:** instead of position-space covariance, construct an explicit trial/approximate low-energy vector or spectral projector forcing `ν_k([1−δ_k,1])≥c_k/2`. Check whether reflection positivity plus a lower bound on `∫_0^1 λ^d dν` from a *positive* spectral representation (e.g. via the transfer matrix's Perron-Frobenius eigenvector and a Wilson-loop trial state) can work; a Wilson loop of area `A~r²` has overlap with the vacuum and lowest glueball; in finite volume with gap `~1/L_k`, any state has `1−λ=O(1/L_k^2)`; target `δ_k` is much larger than `1/L_k^2` for large `k`, so even crude trial-state spectral weight could suffice if lower-bounded by `c_k/2` - **but `c_k` decays like `k^{-2}d_k^{-8}`, extremely small; check if any trial loop overlap can beat it.** This is a promising concrete calculation for a follow-up slot.
  3. **Free-torus benchmark and counterexample hunt:** test the method in free nonabelian Maxwell/U(1) and in 2D SU(2)/3D SU(2) (where exact/rigorous phase data exist) before claiming 4D.
- **Success criterion:** a `PROVED` theorem with explicit constants `c_0,A,B` and explicit dependence on `k`, `n_0`; then earlier working reports gives full-range `(H2)_diag` refutation (`PROVED-CONDITIONAL` on Cor. 166/102). **Failure/obstruction:** any sign-indefinite/contact term or volume-nonuniform estimate; document exact gap.

### Attack B (P0/P1): explicit direct `(GC*_1)` witness in the two surviving classes

**B1 - `ℓ2`-oscillatory coset-Fourier pullback:** test `f=Σ_r c_r F_r∘c_r` with `c_r=b^{-s/2}e^{iθ·r}`, `F_r` a bounded coarse gauge-invariant observable (e.g. coarse plaquette `ReTr`, block action density, or coarse Wilson loop), and then a bounded Lipschitz clipping if `Σ|c_r|` is large.
- First compute exact covariance matrix `C_{r,s}=\mathrm{Cov}(F_r∘c_r,F_s∘c_s)` on a manageable surrogate: free Maxwell Gaussian gauge field, product/weakly-coupled coarse Gaussian, or a small 2D/3D exact gauge toy. The `ℓ2` Fourier eigenvalue of `C` is `Σ_h \hat C(h)e^{iθ·h}`; ask whether the minimum eigenvalue is `o(V_r)` (so `Var(f)` small) while `E_n(f)` is not correspondingly small. Necessary for witness: actual cancellations make `Var` much smaller than the Cauchy-Schwarz scale `8n_0²2^{2k}` (temporal) or `8n_0 2^{3k/2}` (spatial) - check exact eigenvalues in surrogate, then test on Wilson via small-torus exact/character expansion or transfer matrix.
- **Deliverable next slot:** exact `C` and Fourier spectrum in free Maxwell  and 2D SU(2) toy (pure-stdlib/rational if possible); either find a θ/coset family with `E_n/Var→0` in a controlled model (new toy witness) or prove the Fourier eigenvalues are bounded below by contact/product barrier. This directly probes the boundary left open by report §2.2 and report.

**B2 - coherent nonlinear fibre mode:** construct a genuinely block-local gauge-invariant fibre defect (e.g. block-curvature/staircase loop difference `D_b(y)` or a bounded `sign/tanh` of a smeared block field strength), then seek a **low-dimensional collective average** (e.g. over a 2D plane of blocks, or a nonlinear threshold of the full 4D block average) that has `E'_n/Var→0`. Scout toy audit shows single block and independent block averages fail (`E/Var≈1`-`3/2`); the only hope is long-range coherent fibre correlation or a lower-dimensional support average with a non-product measure. Test on a small lattice gauge model with a known phase (2D SU(2) exact/3D SU(2)) first; record exact failure/success. Do not claim actual Wilson without a proof.

### Attack C (P1, clean barrier): all-chaos bounded-spectrum Gaussian block-Poincaré theorem (or counterexample)

**Question left open by report/314:** For a centered Gaussian vector `X` on a `d`-dimensional torus with covariance `C` satisfying `mI ⪯ C ⪯ MI` (`0<m≤M<∞`), is there a constant `c(m,M)>0` such that **for every bounded real `f`** (all chaos, not only linear/quadratic),
\[
E_n(f):=\frac1{n^d}\sum_x \mathbb E\,\mathrm{Var}(f(X)\mid X_{V_x^c})\ \ge\ c(m,M)\,\mathrm{Var}(f)
\]
uniformly in `n,L`? report proves it for linear `f` with `c=σ²/(σ²+M)` when `C=σ²I+R`; report proves the exact quadratic identity (3.1) and two-site/numerical evidence. A uniform all-chaos bound would rigorously kill every Gaussian-toy route to `(GC*_1)` and force any Wilson witness to exploit genuinely non-Gaussian/holonomy structure (or spectral density touching 0). Conversely, an explicit bounded nonlinear counterexample `f` with `E_n(f)/Var(f)→0` at fixed `m/M>0` would identify a concrete nonlinear mechanism to emulate in Wilson.
- **Attack strategy:** (i) try to prove by Efron-Stein + Brascamp-Lieb/Poincaré: condition on outside cube; Gaussian conditional covariance `K_x⪰mI`, but need a *lower* bound on `Var(f|X_{V_x^c})`; for bounded `f`, use Gaussian isoperimetry/Herbst or `f` approximated by chaos, or use self-bounding/entropy method; (ii) search finite counterexamples numerically for 2-site/1D/2D Gaussian with `ρ=0.5,0.8,0.9` over bounded nonlinear functions (indicator, sign, threshold, piecewise); (iii) if all-chaos bound is false, characterize the counterexample and export it as a toy witness mechanism.

---

## 7. Exact checks, files and reproducibility

Files in `the working archive`:
- `REPORT.md` - this scout synthesis (state map, report integration, barrier ledger, candidate scaling audit, top three attacks).
- `checks.py` - pure Python 3 stdlib, deterministic; run `python3 checks.py > checks.log`; **78 PASS / 0 FAIL** (`checks.log`).
- `checks.log` - captured output.

What `checks.py` verifies (all finite arithmetic/algebra or exact enumeration; no MC/external data):
- **A:** `c_G=0.371511006689`, slope `0.613732289750`, legality `3n_k−2≤d_k≤L_k/4`, Cor.166 log bound, `δ_k` linear formula, `d/n`,`d/L` asymptotics, `β_k≥14` for `k=12,16,20,40,64,100,200`; target calibration `c_k=k^{-2}d_k^{-8}`, spectral window `δ_k=log(2/c_k)/d_k`, calibration values `log(1/c_k)+log(1+d_k)=165.0687`, `d/n=22.6274` at `k=20`, `3.339e-5` ratio at `k=100`; Theorem 64 first even thresholds `80,90,106,120` for `ϖ=0.5,0.1,0.01,0.001`.
- **B:** rStation #11 algebra `K_inv=9/7−32|β|` → `β_W<9/56`, ratios `784/9,112,126`; `1/9<1/8<9/56<14`; Yi Yu interval containment/width sanity (metadata decimal check only, not certificate replay).
- **C:** subtorus master-bound formulas and `log10` values; exact `F0/F1` master-bound fraction arithmetic at `k=12`; coset-Fourier Cauchy-Schwarz growth `8n_0²2^{2k}`, `8n_0 2^{3k/2}`; exact 1D binary product block-defect toy (`Var=1/4`, `E=3/8`, `E/Var=3/2`, checking product barrier `E≥Var`).
- **D:** exact two-site Gaussian linear min `=1−ρ=1/2 > m/M=1/3`; Wick-square variance `5/4`, `E=3/2`, ratio `6/5 ≥ 2m/M=2/3`; RP Beta(1,2) covariance `2/((d+1)(d+2))` at `d=0,10`; Haar moments `E Tr²=1`, `E Tr⁴=2` (Simpson).
- **E:** scope guards (no external overlap; loop bounds quoted; linear-Gaussian barrier bounds).

---

## 8. Open items, blockers and submission status

- **`(CD−_poly-W)` / `(CD−_subexp-subseq-W)`, `(GC*_1)`, `(CD−)`, `(SVG-W)`: OPEN for actual 4D SU(2) Wilson.** No actual-Wilson proof, counterexample, or a candidate result is claimed. Full-range `(H2)_diag` no-go stays `PROVED-CONDITIONAL` on Cor. 166/102 plus `(GC*)`/`(CD−)`.
- **Blockers:** no weak-coupling gauge-invariant two-point/spectral-weight lower bound; no explicit fine/fibre or oscillatory coset-Fourier witness; no proof of all-chaos bounded-spectrum Gaussian barrier; no external theorem from report usable as input.
- **Public submission:** pending/optional; existing report opening-35 strong packages (report, report, report) already submitted to the private inbox. This scout report is a synthesis/attack map; submit via `the release process/submit_public.py --wave report --slot report` if the integrator wants a public scout note (do not edit `the public repository`).
- **Credits:** report survey (`the working archive`, `PUBLIC_SURVEY.md`), Shoal `shoal/yang-mills-mass-gap` issues #8/#11, an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, unlicensed), KITP statements 3/4, rStation (AI-generated, unrefereed, cite URLs only), Yi Yu Zenodo `25530047` (cite only, no licence), arhancanli/yang-mills-mass-gap (cite only, no licence), Goldstein-Guevara `marikgoldstein/qed3-mass-gap` + `balaban-lean` (Apache-2.0), Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0), Piazza-Shen `2610.35286`, Shen `2611.39042`, Nissim `2510.22788`, Misumi `2612.00849`, Grover `2611.07400`, an external public claim Haldane gap, Meurice `2612.06189`, and all other sources with URL/licence as listed in report §7 and the table in §3.

---

### Scout one-line handoff

> `GC*`/`CD−` remain open; averaged loops, product Haar, linear-Gaussian additive, local fibre defects and independent block averages are dead; **go after (A) a mesoscopic weak-coupling `(CD−)` two-point/spectral-weight lower bound, (B) an `ℓ2`-coset-Fourier/coherent nonlinear fibre witness, or (C) the all-chaos bounded-spectrum Gaussian block-Poincaré barrier**. No external source helps; rStation/Yi Yu are cite-only comparators out of range.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
