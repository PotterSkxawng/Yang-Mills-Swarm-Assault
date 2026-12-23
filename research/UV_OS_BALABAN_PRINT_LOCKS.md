# report REPORT - Opening 34: UV-OS transfer and Balaban print locks (B2 Breach-Independent)

**Slot:** report (B2 Breach-Independent, Opening 34) · **Date:** 2026-12-23 · **Workdir:** `[redacted]/yang-mills/the working archive`
**Method:** independent second method vs earlier working reports/earlier working reports: (i) raw-offset page-header reconstruction and concordance over the publisher-OCR extracts (not substring spot checks); (ii) parsed LaTeX environment graph plus clause-resolved TeX audit; (iii) exact bivariate-polynomial/rational audit of Smith's UV-transfer inequalities, dual threshold and sharp band-defect theorem; (iv) analytic B4-invariant counterexample separating E1/E4; (v) metadata/raw-file audit of the external Lean and Shoal artifacts named in the assignment.

**Label key:** `PROVED` = complete elementary/exact argument checked here; `PROVED-CONDITIONAL` = follows from explicitly named inputs; `PROOF SKETCH WITH GAPS`; `COUNTEREXAMPLE` = explicit analytic counterexample; `QUOTE` = primary OCR text with locator (OCR not page image); `CLAIMED` = author/external assertion not replayed; `NUMERICAL` = finite arithmetic sanity; `OPEN`. **No claim here is a 4D SU(2) Wilson mass-gap proof or a top-tier/a breakthrough; Clay problem remains OPEN.**

---

## 0. Bottom line

1. **No new analytic gap; all open inputs remain open.** The independent audit agrees with the earlier working reports ledger on the endpoints and upgrades three things: (a) a **clause-resolved** TeX dependency audit showing exactly which E1/E4/Wightman edges exist and why the naive environment graph over-approximates (55 back-edges from remarks and multi-clause blocks); (b) a **B4-invariant, reflection-positive Gaussian counterexample** with E4 (exponential clustering) but not E1 (O(4) covariance), plus the converse massless-scalar counterexample with E1 but not E4; (c) an exact **sharp worst-case window deficit `max(0, 2E − A_L/4)`** for the band system (refining report's loose `≤ 2E`) and an exact **dual threshold `β_min(γ)`** for the UV-transfer inequalities.
2. **Primary-text locators re-verified independently at OCR level**, with raw-offset page brackets (`concordance.log`): CRE p.246/p.255/p.256/p.262-264; LF2 p.355/p.356/p.389; RG1 p.259 (Theorem 2, not p.260), p.260, p.264; PBG p.422/423/432; UV3 p.272; VAR p.279/305; Bal85a p.24. **Formula-level caveat confirmed:** the OCR displays `(2.6)` at CRE p.255 only as `> β0)g n,(2.6)` and RG1 `(0.31)` only as `# 4 S K βg(y 1. (0.31)`; neither display is legible enough to print-certify the formula. The sentence "`βo>0` can be chosen arbitrarily small" (CRE p.255) and "`take β0 = 1/7`" (LF2 p.389, parenthetical example inside a `(1+β0)^{-1}` estimate) are legible prose.
3. **`E_±` independence is primary-supported at OCR level:** LF2 p.356 immediately after (0.1) prints `with the constants £ _ , E+ independent of fe, Tη, U k.` (OCR `fe` = `k`; the three tokens match the three arguments `k, T_η, U_k` of (0.1)). This is stronger than CRE Corollary 3 p.264, which says `independent of η and Γ, but depending on g k`. The only remaining caveat is OCR-vs-page-image.
4. **`β_B` / `B4` / Remark 4.7 print locks are still unfixed formal statement locks, not analytic gaps:**
   - `β_B>0` is necessary and sufficient for (4.28) feasibility; **both** the first and second inequalities fail at `β_B=0` (Smith's text mentions only the first); `β_B=1/7` is not a boundary (exact caps `D'γ²≤15/49`, `2Eγ²≤15/64`); `β_B` is introduced in §4.6 after `γ` is already fixed in §4.2 (`eq:gamma` precedes the `β_B∈(0,1/7]` declaration).
   - Smith Theorem 4.1(B4) still literally assumes the two-sided bound `\cite[(0.31)]{Bal87}`, whose proof is deferred in RG1 p.259 and whose Theorem-2 proof LF2 p.355 says "has not been published yet". Remark 4.7 correctly replaces it by a **reading** of CRE/LF1/LF2 comparisons (2.6)/(2.7)-(2.9), summation (2.44)-(2.46), and windows; it explicitly acknowledges the lower-half failure on the last `n_0` steps.
   - Current Lean still has **13 occurrences of non-strict `0 ≤ βB`** across 11 files (`BalabanB4.lean:80` and `Main10_1.lean:93` `B4C.body`, plus `Admission2.lean:369`, `Extensive1.lean:339`, `GEOx_5.lean:136`, `GEOx_6.lean:117`, `GEOx_8.lean:47`, `GEOy_3.lean:61`, `RUNx_1.lean:361`, `TLw_2.lean:186`, `TrajectoryVI.lean:517`, `UVStability.lean:71,179,262`) and only 3 strict `0 < βB` occurrences (`Main10_1.lean:184,238`, `MGw_8.lean:123`). Exact patch list in §3.
5. **Exact E1/E4 dependency edges (clause level):** E1 scalar ← Hyp 10.16 + `thm:euclidean(ii)` ← F4 gap + F3 Ward (I2); **does not use E4**. E4 coordinate ← `thm:mass-gap(iii)` coordinate clause ← translation + B4 covariance (`thm:euclidean(i)`) + spectral gap (`thm:mass-gap(i)`/`thm:rate`); **does not use E1**. Wightman scalar ← Hyp 10.16 + E1 + base OS + OS75 + `thm:mass-gap(i)` (vacuum uniqueness); **does not use E4 or (I1), and uses (I2) only through E1**. Existence Thm 1.1 does **not** reach Hyp 10.16, E1, E4 or Wightman. Nonscalar/frame E1 (`thm:euclidean(iii)`) additionally needs unproved `(SD)`, frame-list Ward and `(AN)`.
6. **E1/E4 logical independence is analytic, not merely syntactic:** counterexample A `C(x)=exp(-a∑|x_μ|)` is B4-invariant, translation-invariant, reflection-positive, exponentially clustering in every coordinate direction (E4) and has no spectral gap, yet fails E1 (`C(e_0)=e^{-a}≠e^{-2a}=C((½,½,½,½))`). Counterexample B (massless free scalar, `G_0(te_0)=1/(4π²t²)`) satisfies E1/OS/unique vacuum but fails E4 for every rate `m>0`. Thus E1 and E4 are mutually independent even with OS+translations, and neither implies the spectral gap/Hyp 10.16 input `E`.
7. **External Lean / verification audit (see §6):** an external public claim October pin `319ecd5` has 9,477 Lean files / 9,508 blobs in the submission folder (10,259 entries, 97,489,911 blob bytes; whole tree 10,600 entries / 9,564 `.lean` / 9,789 blobs); no path names Balaban/B4/beta_B; its `checks/YangMills/OSRecon` and provenance `osreconstruction` files vendor `xiyin137/OSreconstruction` commit `936defd3...` (Apache-2.0, ModularPhysics Contributors) with retained notices; vendored OS axioms use E0-E4 with E1=Euclidean invariance and E4=qualitative cluster property, so its labels must not be conflated with Smith's E1/E4. Goldstein-Guevara `qed3-mass-gap` tree has 396 Lean files including 28 `lean/Balaban/` Lean files from Armstrong's `balaban-lean` (Apache-2.0), latest snapshot commit `ae798153b56c`; README claims no hypotheses/no sorry/standard axioms, not unique/no gap size/not scattering/not strong coupling. `balaban-lean` is Apache-2.0, description "in progress" O(N) spin-model RG; its README says **unfinished: two main theorems stated and frozen, neither proved**, with two `declaration uses 'sorry'` warnings. `bharathsrivats/fisher-lorentz-formalization` README area-law strong-coupling claims (not gap). Shoal #8/#11 protocol quotes verified from snapshots.
8. **No the public repository edits; submission status recorded in §8.**

---

## 1. Independent primary-text concordance (OCR-level)

Script: `concordance.py` → `concordance.log` (pure stdlib). Page numbers are reconstructed from running-header tokens by raw character offset (not line heuristics); the log prints each passage's raw position and bracketing page headers.

| Source / locator | Passage / content (OCR-preserved) | Independent check | Status / residual |
|---|---|---|---|
| CRE CMP 119 p.246 | `coming from the inequality (0.33) [I]`; second `ε0` choice `7Q" 2 = y~ 2 + jSlogε" 1, β, y>0`; `The first choice is simpler ... we assume here that ε 0 is given by the first formula` | `0.33` count = 2 (p.246,p.262); `0.31` count = 0; page bracket 246 | `QUOTE`; formula OCR-garbled; second choice not adopted |
| CRE p.255 | `(2.6)` label fragment `> β0)g n,(2.6)`; `where n>m, and βo>0 can be chosen arbitrarily small, if g is sufficiently small` | raw line 276/278; page bracket 255; **no `g_m`/`g_n`/exponent in window** | `QUOTE` prose; formula content not print-certified |
| CRE pp.255-256 | `(2.7)-(2.9)` display fragments only | page 256 bracket; OCR garbled | `QUOTE` label only |
| CRE p.262 | Theorem 1 hypothesis `(I.0.33)` | page bracket 262 | literal two-sided (0.31) still a statement lock |
| CRE p.263 | `(2.44)`, `(2.45)`, OCR `2 46` | page bracket 263 | summation printed (content partly garbled) |
| CRE p.264 | Corollary 3: `E_ , E+ independent of η and Γ, but depending on g k` | page bracket 264 | weaker than LF2 p.356 |
| LF2 CMP 122 II p.355 | Theorem 1 conditional on `g_k∈]0,γ]`; `The proof of Theorem 2 ... has not been published yet`; `(0.1)` | `0.31` count=1 (intro cites RG1 II); brackets 355 | `QUOTE`; Theorem 2 proof unpublished |
| LF2 p.356 | `with the constants £ _ , E+ independent of fe, Tη, U k.` immediately after (0.1) | page bracket 356; `fe/Tη/U k` match the three arguments of (0.1); unique such statement in extracts | `QUOTE`; OCR-only |
| LF2 p.389 | `take β0 = 1/7` parenthetical example inside `2(1 + β0)^{-1} p0(gk)` bound | page bracket 389; `1+β0` occurs ≥3 times | `QUOTE`; example, not theorem/boundary |
| RG1 CMP 109 p.259 | Theorem 2 (SU(2), d=4); `(0.31)` fragment `# 4 S K βg(y 1. (0.31)`; proof deferred to separate paper | raw line 262/264/268; page bracket 259 (Theorem 2 is p.259, correcting p.260) | `QUOTE`; display unreadable |
| RG1 p.260/p.264 | `(1.1)` unique regular critical minimal orbit; Theorem 3 small-field; (1.22) beta second moment; ref [15] = VAR CMP 102 277-309 | page brackets 260/264; ref present | `QUOTE` |
| PBG CMP 99 p.422/423/432 | `We will not repeat these considerations here, let us write only bounds`; Theorem 3.12 with covariant-Laplacian exception `It does not hold for G, G ί`; Theorem 3.15 constants `Bo, δ0` depend only on d,L | page brackets 422/423/432; raw lines 973/1009/1263 | `(3.132)` proof not printed; Thm 3.12 exception real |
| UV3 CMP 102 p.272; VAR p.279/305; Bal85a p.24 | `(63)` + `generalized random walks`; Theorem 1; §G analyticity; locality `depends only on the bond variables` | page brackets 272/279/305/24 (avg header `J24 T. Balaban`) | `QUOTE` |
| `reg.txt` (CMP 99 75-102) | uses `β0` for a regularity exponent `0<β0≤1` | text scan | **symbol hazard:** cite CRE (2.6) p.255 + LF2 p.389 explicitly when defining `β_B` |

**Agreement/disagreement with prior audits:** agrees with report, report, report on every locator; independently confirms report's p.259 correction for RG1 Theorem 2 and the LF2 p.356 E± statement. Adds the explicit β0 symbol-collision warning and exact raw-offset brackets/legibility checks.

---

## 2. Independent TeX clause-level dependency audit

Script: `tex_dag.py` → `tex_dag.log` (**37 PASS, 0 FAIL**). It parses all 10 `gen/sec*.tex` files into 353 theorem-like blocks / 476 labels (0 duplicate labels), attaches proofs, extracts `\ref/\eqref/\cite`, and reports both the naive environment graph and a clause-resolved graph whose every edge is backed by a raw-TeX snippet check.

**Why the naive graph is misleading:** `thm:main` block-closure contains `hyp:terminal` only via a discussion-remark path `thm:main → s01:rem:inputs → hyp:terminal`, and contains `s10:os-axioms` only via `thm:main → s10:os-space → s10:os-axioms`; `s10:os-space`'s proof uses `s10:os-axioms` only for base clauses `(E2)` etc. and never mentions `(E1)/(E4)/hyp:terminal`. The parsed environment graph has 55 back-edges from such remarks/multi-clause blocks (reported, not a failure); the clause-resolved claim graph is acyclic.

| Target | Direct inputs in TeX (verified) | Does NOT depend on |
|---|---|---|
| Theorem 1.1 Existence (`thm:main`, sec01:79-178) | inputs `(I1)` OPE, `(I2)` stress/Ward, B4 reading (`s03:rem:B4coupling`); clauses (a) E0′,E2,E3, translations+B4, contacts; (b) local fields; (c) short distances; (d) stress tensor; (e) Hilbert space/H≥0 via `s10:os-space` using only base OS E0′,E2,E3+translation; (f) nontriviality | Hyp 10.16, E1, E4, Wightman reconstruction |
| Prop 11.2 base OS (`s10:os-axioms` before "Assume Hypothesis") | E0′ (linear growth), E2 (RP), E3 (symmetry), translations+B4 covariance, derivatives/contacts | statement/proof before `(E1)` has no `hyp:terminal`, `thm:euclidean(ii)`, `thm:mass-gap`; only unconditional `thm:euclidean(i)` may appear |
| E1 scalar (`s10:os-axioms` (E1), sec10:194-199) | `Hypothesis 10.16` + `thm:euclidean(ii)` | E4, `thm:mass-gap(iii)` |
| `thm:euclidean(ii)` (E1 proof, sec08) | Hyp 10.16 enters only through `F4` gap (`thm:mass-gap(i)`); uses `F3` Ward = `thm:ward` (assumes `(I2)`) + F1/F2 + analytic continuation | E4; `(I1)` |
| E4 coordinate (`s10:os-axioms` (E4), sec10:200-212) | `thm:mass-gap(iii)` for coordinate direction `e`; `thm:mass-gap(iii)` coordinate case uses only translation invariance + B4 covariance (`thm:euclidean(i)`, from lattice `W_4/B_4`) + spectral gap (`thm:mass-gap(i)`/`thm:rate`) | E1/`thm:euclidean(ii)`; `thm:wall` frame hypotheses |
| Wightman scalar (`s10:reconstruction-thm`, sec10:446-584) | Hyp 10.16 + `s10:os-axioms(E1)` + base OS + `OS73/OS75` + `thm:mass-gap(i)` (ker H=ℂΩ, vacuum uniqueness); proof uses `(E1)` not `(E4)`; `thm:mass-gap}(i)` not `(iii)/(iv)`; explicitly scalar `D_0` on `H_0`, disclaims spatial coincidences and individual sharp-time operator fields | E4; direct `(I1)`/`(I2)` (I2 only through E1) |
| Theorem 1.2 Mass gap (`thm:main-gap`) | Thm 1.1 + Hyp 10.16 + E1 + E4 + Wightman scalar | - (all gated by Hyp 10.16) |
| `thm:euclidean(iii)` nonscalar/frame E1 | additionally assumes unproved `(SD)`, frame-list Ward `(W_{K,Q})` with contact `K`, and `(AN)` | not delivered by Thm 1.2(a),(b) |

---

## 3. UV-transfer algebra, `β_B`, `B4`, Remark 4.7, and print locks

Scripts: `uv_transfer_independent.py` → `uv_transfer_independent.log`; current-source scan in `concordance.py` §6-7.

**Exact results (`PROVED`):**
- **Feasibility iff `β_B>0`.** For fixed `D',E,Cκ,θ_B>0`, conditions (4.28) have a solution `γ>0` iff `β_B>0`. With `R1=(1+β)²−1=β(2+β)` and `R2=1−(1+β)^{-2}=β(2+β)/(1+β)²`, exact polynomial identity `(1+β)² t − [1+R1 t]=t−1` proves the first comparison; exact rational equivalence `2Eγ²≤R2 ⇔ (1+β)²(1−2Eγ²)≥1` proves the second. At `β_B=0`, `R1=R2=0` so **both** `D'γ²≤0` and `2Eγ²≤0` fail for every `γ>0` (Smith's text only notes the first).
- **Monotonicity and exact `β=1/7` caps.** Exact difference identities: `R1(b2)−R1(b1)=(b2−b1)(2+b1+b2)`, `R2(b2)−R2(b1)=(b2−b1)(2+b1+b2)/((1+b1)²(1+b2)²)>0`. Thus `γ_max²(β)=min(R1(β)/D', R2(β)/(2E), x3)` is nondecreasing in `β`, where `x3>0` is the unique root of `x²(x+Cκ)=θ_B` (independent of `β`); as `β→0+`, `γ_max²/β→min(2/D', 1/E)`. At `β=1/7`: `R1=15/49`, `R2=15/64`, so (4.28) is `D'γ²≤15/49`, `2Eγ²≤15/64`, `(γ²+Cκ)γ⁴≤θ_B`. Sample `D'=1,E=1/4,Cκ=1,θ_B=1`: `γ_max²=15/49` exactly (`x2=15/32`, `(x1+1)x1²=14400/117649<1`); `1/7` is only the parenthetical LF2 example, not an algebraic threshold.
- **Dual threshold.** For `2Eγ²<1`, (4.28) holds iff `β_B ≥ β_min(γ):=max(√(1+D'γ²)−1, (1−2Eγ²)^{-1/2}−1)`; verified exact on a rational grid.
- **Sharp window defect (`PROVED`, band system).** Lemma 4.13 gives `u_m−u_n∈[½A_L(n−m)−2E, (3/2)A_L(n−m)+2E]` for `m<n`. Hence for `m≥1` along any admitted trajectory, the third (4.31) target satisfies
  `h + ¼A_L m − u_{N−m} ≤ 2E − ¼A_L m ≤ max(0, 2E − A_L/4)`,
  so the maximum positive deficit over all `m≥1` is at most `2E−A_L/4` (0 if `A_L≥8E`). It is **attained at `m=1`** by the explicit admissible band curve `u_N=h`, `u_{N−m}=h+½A_L m−2E` (`1≤m≤N`); e.g. `A_L=1,E=1,D'=7/2,γ=1/2,h=6,N=10` gives `u=[9,17/2,8,15/2,7,13/2,6,11/2,5,9/2,6]`, satisfies every band inequality, `u_k≥γ^{-2}=4`, all `|u_{k+1}−u_k|≤D'`, and has deficits `7/4,3/2,…,1/4,0` for `m=1..8`: third (4.31) fails exactly for `m=1..7` and max deficit is `7/4=2E−A_L/4`, refining report's `≤2E` bound. Smith Remark 4.7 lines 592-595 explicitly notes the last-`n_0` window obstruction; this is a bounded window defect, not a growing error.
- **Trajectory sharpening.** Along `β_N(h)`, `u_k≥γ^{-2}` gives `g_k² ≤ 1/h_1 = γ²/(1+2Eγ²)=:g_*²<γ²`; replacing `γ²` by `g_*²` in both comparison conditions suffices along the trajectory (same as report, independently rechecked).
- **Summation:** exact identity `g^κ+C g^{κ−2}=g^{κ−6}(g^6+C g^4)` and `g^4(g²+Cκ)≤γ^4(γ²+Cκ)≤θ_B` give `Σ g_j^{κ*}≤θ_B g_n^{κ*−6}`.

**Print-lock status (current sources, verified):**
| Lock | Current text / Lean | Exact patch |
|---|---|---|
| `(B1)` cite | Smith Thm 4.1(B1) still `\cite{Bal85b}` | add `\cite{Bal85v}` (VAR CMP 102 Thm 1 p.279, §G pp.305-308); Bal85b is regular spaces only |
| `(B2)` over-broad + `(3.132)` | `\cite[Theorems 3.1--3.12...]` though Thm 3.12 has covariant-Laplacian exception; `C^{-1}` walk clause not printed | narrow to Thms 3.1-3.4, 3.9-3.11 + Cor 3.5-3.6 (3.12 with exception); drop `C^{-1}` walk clause and use Lemma 4.22(O1) weighted coercivity (no `(3.132)` in Smith) |
| `(B3)(b)` margin | derived packaging `C^{-1}≥(2a+ϑ)1` | cite PBG Thm 3.15/(3.187) + RG2 Lemmas 1-2; constant-order check documented; not load-bearing |
| `(B4)` / `β_B` / `γ` order | Thm 4.1(B4) literal `\cite[(0.31)]{Bal87}` two-sided bound; §4.2 fixes `γ` (`eq:gamma` at sec03.tex:606) before `β_B∈(0,1/7]` is declared at sec03.tex:2673 | state `0<β_B≤1/7` and its citations (CRE p.255, LF2 p.389) before choosing `γ`; restate (B4) by Remark 4.7 comparison/summation/window properties (or explicitly make it a reading, not printed theorem); replace literal (0.31) hypothesis |
| `(B4)` E± | text says `E_± independent of k,torus,configuration` (LF2 p.356 supports `independent of k,T_η,U_k`; Remark 4.4's torus bookkeeping enlarges constants) | keep sentence; add LF2 p.356 locator + Remark 4.4 convention; note CRE Cor 3 only gives η,Γ independence depending on g_k |
| Lean `βB` weak bounds | **13 occurrences of `0 ≤ βB`** in 11 files (listed in §0.4); `B4C.body`/`BalabanB4.Statement` use `0 ≤ βB`; strict `0<` only in `Main10_1.lean:184,238`, `MGw_8.lean:123` | change `0 ≤ βB` → `0 < βB` in `BalabanB4.lean:80`, `Main10_1.lean:93`, `Admission2.lean:369`, `Extensive1.lean:339`, `GEOx_5.lean:136`, `GEOx_6.lean:117`, `GEOx_8.lean:47`, `GEOy_3.lean:61`, `RUNx_1.lean:361`, `TLw_2.lean:186`, `TrajectoryVI.lean:517`, `UVStability.lean:71,179,262` (or carry strict hypothesis explicitly and adjust `gamma_small`/`hyp_of_flow`); ensure `β_B` is declared/fixed before `γ` in `B4C` |

---

## 4. E1/E4 and spectral-gap independence: analytic counterexamples

Script: `os_independence.py` → `os_independence.log`.

**A. B4-invariant RP Gaussian with E4 but not E1 (`PROVED`).** On `R^4` with `a>0`, set
`C(x)=exp(−a(|x_0|+|x_1|+|x_2|+|x_3|))`.
- `C` is positive definite: product of 1D functions `e^{−a|t|}`, whose Fourier transform is the positive Cauchy density `2a/(a²+ω²)` (Bochner integral checked numerically to `2e-2` for `t=0..3`).
- `C` is invariant under all 384 signed permutations `B_4` (exact check to `1e-12`), translations, time reflection `Θ`; the time kernel `e^{−a|t|}` restricted to positive times is positive definite (Gram pivots positive), so the Gaussian generalized free field is reflection positive (E2), symmetric (E3), tempered/bounded (E0′).
- E4 holds: for unit coordinate `e_i`, `C(x+λe_i)≤C(x)e^{−a(λ−2|x_i|)}` (checked at sample points), and connected Gaussian words are products of such covariances.
- E1 fails: `C(e_0)=e^{−a}≠e^{−2a}=C((½,½,½,½))` though both vectors have Euclidean norm 1; no O(4) rotation covariance.
- The time spectral density `2a/(a²+ω²)` is positive at `ω=0`, so the OS Hamiltonian has no spectral gap even though E4 holds. Thus **E4 does not imply E1 even with B4+RP+translations, and E4 does not imply a spectral gap**. (Stronger than the anisotropic local Gaussian of report, which breaks B4 as well as O(4).)

**B. Massless free scalar: E1 but not E4 (`PROVED`).** `G_0(x)=1/(4π²|x|²)` is O(4)-covariant (E1), satisfies E0′,E2,E3, translation invariance and unique vacuum, but `G_0(te_0)=1/(4π²t²)`, effective rate `2log((t+1)/t)→0`; smeared positive tests have correlation asymptotic `c/λ²>0`, so no exponential rate `m>0` exists; E4 fails for every `m>0`. Massive free scalar satisfies both E1 and E4, so E1 alone is insufficient without the spectral-gap input.

**Conclusion:** E1 and E4 are logically independent even on top of base OS+translation+symmetry; neither implies `E` (Hyp 10.16) or a mass gap. **Scope caveat:** counterexample A is a Gaussian generalized free field (nonlocal covariance), not a local lattice/Gibbs measure; it proves logical non-implication among the listed OS-type predicates, not a counterexample satisfying every additional Smith-paper hypothesis. This agrees with the clause-level TeX DAG in §2 (E1 uses F3/Ward+I2 and gap, not E4; E4 coordinate uses translation+B4+gap, not E1) and with report's finite numerical testbeds (there labelled `NUMERICAL`; counterexample A is analytic and additionally `B4`-invariant).

---

## 5. Wightman / OS reconstruction chain

- `s10:reconstruction-thm` assumes Hyp 10.16, cites OS73/OS75, uses E1 (`s10:os-axioms(E1)`), base OS E0′/E2/E3 and `thm:mass-gap(i)` for `ker H=ℂΩ`/unique invariant vacuum; reconstructs operator-valued tempered distributions only for the scalar sector `D_0` on `H_0`.
- It explicitly disclaims (proof text) "neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields." Standard Wightman fields are smeared in all four coordinates; sharp-time operator fields do not follow even from E0′+E1+E2+E3+E4+unique vacuum (massless/massive free scalar Wick-square testbed in report remains `NUMERICAL`/analytic counterexample class).
- Nonscalar/frame covariance (`thm:euclidean(iii)`) needs extra unproved `(SD)`, Ward identity on frame lists, and `(AN)`. Full all-field OS/Wightman remains `OPEN`.

---

## 6. External Lean / verification audit (metadata + raw files; no full build replay)

Script: `external_lean_audit.py` → `external_lean_audit.log`; fetched raw files in `the working archive` with sha256 logged. All fetched content is untrusted data and was not executed.

| Artifact | Verified facts / audit result | Credit / license |
|---|---|---|
| **an external public claim October package** `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` | Local tree snapshot: total 10,600 entries / 9,789 blobs / 9,564 `.lean`; submission folder `submissions/openai-20261028/submission/`: **10,259 entries, 9,477 `.lean`, 9,508 blobs, 97,489,911 blob bytes**. Path keyword scan: 0 paths named Balaban/B4/beta_B (Wightman 1, OSRecon 29). Fetched raw `Wightman.lean`, vendored `Axioms.lean`, `OSAxioms-20261028.lean`, `ReflectionPositivity.lean`, package README (all HTTP 200; sha256 in log): Apache-2.0 headers retained; vendored OSRecon cites `xiyin137/OSreconstruction` commit `936defd39f199b38301c05e8caeae6b16eb7d167` (ModularPhysics Contributors, Apache-2.0); token scans: no `sorry`/`admit`, no `axiom` declaration (8 `axiom` hits are prose/comments or `#print axioms`); not a full build/replay. Vendored OS axioms are E0-E4 with E1 = translation + SO(4) rotation and E4 = qualitative cluster property; the example explicitly says it does **not** prove a rate, a mass gap, or unique infrared extraction. Root README: Wightman QFT from 4D Wilson lattice for any simple compact group; explicitly **no unique infinite-volume limit and no mass gap**. | an external public claim, `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; upstream OS formalization credit `xiyin137/OSreconstruction` commit `936defd39f199b38301c05e8caeae6b16eb7d167`, ModularPhysics Contributors, Apache-2.0. Not a bridge to Smith B4/Remark 4.7/Hyp 10.16; label semantics E1/E4 differ from Smith. |
| **Goldstein-Guevara qed3-mass-gap** `marikgoldstein/qed3-mass-gap` | Local tree: **441 entries, 396 `.lean` files, 28 `lean/Balaban/` `.lean` files** (37 path entries incl. directories) from `scottnarmstrong/balaban-lean`; latest snapshot commit `ae798153b56c` (2026-12-22T23:23:48Z); raw `README.md` + `lean/README.md` fetched (HTTP 200): 396 files, ~194,300 lines, v4.35.0-rc2, claims `no sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`, without hypotheses; "What is not claimed": not unique infinite volume/subsequence, not gap size, not scattering, not strong coupling; "Is the theory actually scalar QED3?" not shown. Paper `paper/mass_gap_abelian_higgs_3d.pdf`, Theorem 1.1; 3D abelian Higgs, **not 4D pure YM**. `sorry` mentions in READMEs are only no-sorry claims. | M. Goldstein & A. Guevara, `marikgoldstein/qed3-mass-gap`, Apache-2.0; companion Hexagon `2611.00321v2`, `2611.00369v2` CC-BY-4.0; `scottnarmstrong/balaban-lean` Apache-2.0. |
| **Armstrong balaban-lean** `scottnarmstrong/balaban-lean` | GitHub metadata: description "Lean 4 formalization (in progress) of Balaban's low-temperature renormalization group for O(N) spin models", license Apache-2.0, created 2026-10-13, pushed 2026-10-22; README fetched (14,760 bytes): **"Status: unfinished. The two main theorems are stated in Lean and frozen, but neither is proved."**; two `declaration uses 'sorry'` warnings for the main theorems; mentions Balaban's Yang-Mills papers only as historical ancestors. Reusable partial RG/block-average infrastructure, not a 4D gap proof; qed3 uses 28 files under Apache-2.0. | S. Armstrong, `scottnarmstrong/balaban-lean`, Apache-2.0. |
| **Srivats fisher-lorentz-formalization** `bharathsrivats/fisher-lorentz-formalization` | README fetched (main/master) + report triage record; claims machine-checked Wilson area law & exponential clustering at strong coupling, `SU(N)`, `d≥2`, `4n|β_W|<1`, zero `sorry`, axiom gate; prototype explicitly not Clay mass gap. | Bharat G. Srivats, `bharathsrivats/fisher-lorentz-formalization`, Apache-2.0; not a gap input. |
| **Shoal** `shoal/yang-mills-mass-gap` | Local issue snapshots #8 (V-2) and #11 (V-5): #8 records isolated Linux rerun + second-party rerun and says all group-recorded Comparator passes were Mac development mode with a Landrun stand-in and no second kernel; notes "a free field satisfies it. Uniqueness and the mass gap are not in it."; #11 records full Alpöge-Sussman build in Chinese comment: `本机用 Lean 4.33.1 完整编过上游四个库共 12,589 个模块，约 9 小时 54 分钟；两条定理都只依赖 propext、Classical.choice 和 Quot.sound，结果已补到 PR #144` (our translation: 12,589 modules, ~9h54m, standard axioms), SU(2), one observable, subsequential, no mass gap; both closed. Map snapshot in report: construction 17/21, statement 15/16, ladder 3/4, conditional 1/1, claims 2/3 (38/45 closed). | Shoal, `https://shoal.club/shoal/yang-mills-mass-gap`, issues #8 and #11; no mass-gap proof; verification-protocol only. |
| **Alpöge-Sussman** | Cite-only, **no license file**; do not copy. SU(2), subsequential, one renormalized Lagrangian-density observable, OS axioms, no gap. | L. Alpöge & E. Sussman, `https://github.com/ethanwsussman/Yang--Mills--LLM-experiment` (cite only; unlicensed). |

---

## 7. Files and reproducibility

All under `[redacted]/yang-mills/the working archive`:

- `REPORT.md` (this report)
- `concordance.py` / `concordance.log` - **98 PASS / 0 FAIL**: raw-offset page-bracket primary-text audit + current Smith TeX/Lean statement-lock scan
- `tex_dag.py` / `tex_dag.log` - **37 PASS / 0 FAIL**: parsed TeX environment graph + clause-resolved claim DAG (all edges backed by raw TeX checks)
- `uv_transfer_independent.py` / `uv_transfer_independent.log` - **41 PASS / 0 FAIL**: exact polynomial/rational UV-transfer audit, dual threshold, sharp band-defect witness
- `os_independence.py` / `os_independence.log` - **24 PASS / 0 FAIL**: analytic E1/E4/RP/B4 counterexamples with finite exact/numeric corroboration
- `external_lean_audit.py` / `external_lean_audit.log` - **37 PASS / 0 FAIL**: an external public claim/QED3/balaban-lean/Srivats/Shoal audit and raw fetch cache `raw_external/` (5 an external public claim files cached, sha256 in log)
- `run_all.py` - runs all five scripts and writes the `.log` files (total **237 PASS / 0 FAIL**)
- exploration helpers `explore_tree.py`, `explore_pages.py`, `explore_external.py`, `debug_dag.py` (kept for provenance; not part of the audit verdict)

Run from anywhere with `python3 the working archive<script>.py`; pure Python 3 stdlib; read-only outside this slot (except `raw_external/` and submission inbox).

---

## 8. Public submission status

**Submitted to private inbox** via `the release process/submit_public.py --wave report --slot report --theme existence --src the working archive --dest research/UV_OS_BALABAN_PRINT_LOCKS.md` (latest inbox id recorded in `submission.log`; this is the final submission after the scope-caveat wording edit). Integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` notified via `session.prompt` (delivered=true). No the public repository edits by this slot; integrator owns review/commit/push.

---

## 9. OPEN / blockers / limits

- **Open inputs unchanged:** `(I1)` (OPE joining-scale local norm), `(I2)` (Ward/FT residual), `E = Hypothesis 10.16` (terminal clustering/mass gap), `(B5)/(B6)` full line sweeps, literal L10 and Balaban Theorem 2 second-order proof (LF2 p.355 unpublished), nonscalar/frame E1 hypotheses `(SD)`/frame Ward/`(AN)`, actual-Wilson crossover steps; Clay mass gap `OPEN`.
- **OCR limit:** all primary Balaban checks use publisher-PDF OCR extracts in `the working archive`, not human page images. The formula displays CRE (2.6)-(2.9) and RG1 (0.31) are garbled; only labels/prose/sentences are OCR-verified. OCR page-header ordering is itself nonmonotone in `rg1/rg2/reg/avg` (layout/reading order), although every audited passage's bracketing page check passes; a human page-image check remains needed to upgrade the formula reading to print-certified.
- **External Lean limit:** no `lake build`, Comparator/Lean kernel replay, or full 9,477-file source scan performed here; metadata/tree counts, license/provenance headers, selected raw files and statement READMEs audited. Author claims (`no sorry`, standard axioms) are labelled `CLAIMED`/README-reported, not independently replayed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
