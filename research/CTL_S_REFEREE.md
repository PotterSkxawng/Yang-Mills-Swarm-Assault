# Referee replication: principal-box CTL_s, block-spin equivariance, and 2D SU(2) erratum

**Date:** 2026-12-23

---

## 0. Verdict card

| Item | Verdict / label | Basis |
|---|---|---|
| Actual 4D SU(2) Wilson principal-tuned `(CTL)_s` | **OPEN** (no proof, no counterexample) | Not proved or refuted in `CONTINUUM_HAM`, `CTL_LIMIT`, `CTL_RG`, this replication, or any verified external source |
| Actual 4D SU(2) Wilson principal-tuned `(P)` / no-escape | **OPEN** | Equivalent remainder characterized below |
| `(FV-LIM)` / sector-resolved continuum trace convergence | **OPEN**; no single canonical definition across reports (exposition gap) | See §5 |
| Exact block-spin transfer/spectral equivariance and physical `E`, sector-trace invariance (odd `L`) | **PROVED** (independently re-derived and finite-model replicated) | `CTL_RG` Thm 1.1; `CTL_LIMIT` §2.1; checks §3, §4 |
| `(CTL)_s` along cofinal `N_K=L^K N_0` ⇔ fixed-coarse-spacing trace convergence `(RG-LIM)_s` | **PROVED** (exact identity) | `CTL_RG` Cor. 1.2; `CTL_LIMIT` (2.4); checks §3 |
| Reflection positivity preserved by exact block pushforward | **PROVED**; does **not** supply compactness or a limit | `CTL_RG` §2.1-2.2; checks §3 |
| Abstract RP + exact block-spin escape and nonconvergence families | **COUNTEREXAMPLE** (not actual 4D SU(2)) | `CTL_RG` §3.1; `CONTINUUM_HAM` §3; checks §8 |
| Exact 2D `Z_2` Wilson block identity, fixed-`β` escape, oscillating-tune failure, coarse stiffening | **PROVED** / **COUNTEREXAMPLE** (reduced model) | `CTL_RG` §3.2; `CTL_LIMIT` §5; checks §3 |
| Exact 2D SU(2) Wilson transfer spectrum, principal tuning, `E_{1/2}=2σs`, traces, `X_cont`, threshold `s*=2.122598951/√σ` | **PROVED** (standard Bessel bounds; numerically replicated; reduced model) | `CTL_LIMIT` §3; checks §4 |
| 2D SU(2) fixed-`β` total escape and oscillating-`σ` failure | **PROVED** / **COUNTEREXAMPLE** (reduced model) | `CTL_LIMIT` §5.2-5.3; checks §4 |
| 4D SU(2) fixed strong coupling `0≤β_W<β_c=0.00183686636…`: all-level/all-`t` escape; `β=0` rank-one | **PROVED-CONDITIONAL** on quoted KP/FVC bounds; `β=0` **PROVED**; **not** principal tuning | `CTL_RG` §3.3; constants/table replicated, checks §7 |
| Fixed-spin truncation non-uniformity (`mass(j≤1)~O(β^{-3/2})`, `j~√β`) | **PROVED** for one-link convolution; **NUMERICAL** on finite tori | `CTL_LIMIT` §4; checks §5 |
| `(B_tun)` criterion `X_N(s)=log(1+Σ e^{-sE})`, `c=1/8192`, `δ=1.2207776338e-4`, `log(1/δ)=9.0108523115` | **PROVED** finite-`N`; continuum conclusions **PROVED-CONDITIONAL** on `(CTL)_s`/`(P)` | `CONTINUUM_HAM` §1-2, §4; checks §0, §4, §9 |
| **Erratum E1:** report 2D SU(2) torus formula `Z_n=e^{-βn²}Σ a_m^{n²}` | **COUNTEREXAMPLE** to that formula; report/062/064/067 (and `CTL_LIMIT`/`CTL_RG`) formula correct | See §3.1; checks §2 |
| **Erratum E2:** `CTL_LIMIT` (3.10) claim `E_j≥c_σ j²` for all `j≥3, N≥N_0` | **FALSE AS WRITTEN** for large `j` (`E_j/j²→0`); conclusion (3.11) survives with corrected tail bound | See §3.2; checks §6 |
| External comparator: Cohen, “One phase or many?” | **CLAIMED** (local-machine Lean build, author-reported, not independently rebuilt); **does not** settle U1/U2 or gap; CC BY 4.0 | §4.1; `audit_sources.log` |
| External comparator: `arhancanli/yang-mills-mass-gap` | **CLAIMED** WIP conditional reduction; “mass gap NOT proved”; no licence → cite only; no input to `(CTL)_s`/`(P)`/`(FV-LIM)` | §4.2; `audit_sources.log` |
| External comparator: an external public claim Oct/Nov packages | Oct archive pin `319ecd5`, 9,477 Lean files, Apache-2.0; no unique infinite-volume limit and no mass gap. Nov 15 informal not peer reviewed. Not a proof input for Opening 4 | §4.3; `audit_sources.log` |

---

## 1. Scope and method

Opening 4 asks: prove or obstruct `(CTL)_s` and fixed-coarse trace convergence along principal tuning; classify spectral equivariance and tightness/escape barriers for `(P)`/`(FV-LIM)`; audit external comparators and statement fidelity. This slot is R2 referee/replication:

1. Independently re-derived and numerically replicated the core exact identities and reduced-model benchmarks of `CONTINUUM_HAM` (report), `CTL_LIMIT` (report), and `CTL_RG` (report), using a new pure-stdlib script `checks.py` (no imports from other slots).
2. Adjudicated the conflicting 2D SU(2) torus formulas flagged in an earlier working report §4 item 1 (an earlier working report vs `report/062/064/067`).
3. Refereed internal labels and found two substantive errata (E1, E2) plus minor wording issues.
4. Audited external comparator statements, proof status, and licences against read-only raw evidence in `the working archive` with `audit_sources.py`.
5. Did **not** replay large-scale external Lean builds (Cohen, arhancanli, an external public claim, Alpöge-Sussman), nor the large 2+1D Z2 matrices of `2P1D_PRINCIPAL.md`; those remain `QUOTE`/`CLAIMED` and are explicitly treated as not independently verified.

No actual 4D SU(2) Wilson principal-tuning theorem is proved here; no 4D principal-tuned counterexample is claimed. The main new referee outputs are E1/E2 and the external statement/label corrections.

---

## 2. Exact replication results (`checks.py` → `checks.log`: 108 PASS / 0 FAIL)

### 2.1 Threshold/principal-box dictionary (`checks` §0, §9)
- `c=1/8192=1.220703125×10^{-4}`, `δ=e^c−1=1.220777633837711×10^{-4}`, `log(1/δ)=9.010852311502`, `log(1+δ)=c` to 1e-13; all PASS.
- Free transverse-gluon trace `X_free=6Σ_{n∈Z³\0}−log(1−e^{−π|n|})=2.9541078011` (R≤8; quoted 2.9541078015), `24200×` above `c`; PASS.
- Holonomy rotor `X_tor(x)=log[(θ_3(x)^3+1)/2]` crosses `c` at `x*=10.1095459776`, `β_eff=1/(4x*)=0.024729`, `g²=4/β_eff=161.753`; PASS.
- Laplace-reconstruction sanity toys (`CONTINUUM_HAM` §3.1-3.2): escaping `E_j^N=log N+(j−1)` diverges for fixed `j`; low-level convergence with UV blow-up gives `L_N(0.5)` growing (`8.85, 56.1, 405` at `N=4,8,12`), `L_N(1)−low=0.9997,0.9999,1.0000`, and residual at `t=1.5` small; PASS.

### 2.2 Exact 2D SU(2) Wilson benchmark (`checks` §1, §4)
- Bessel identities `e^β=Σ_{n≥1} n²(2/β)I_n(β)` and `e^β=Σ_m d_m a_m` hold to `≤4.4e-15` at `β=0.5,1,5,20`; PASS.
- Tuning `N²[−log(I_2(β_N)/I_1(β_N))]=1`, `s=1``: `β_N=24.494210, 96.498663, 384.499672, 1536.499918, 6144.499971` for `N=4,8,16,32,64`; `N²/β_N→0.666612`; `E_{1/2}=2.0000000000` to 1e-9; PASS.
- Ordered levels converge: at `N=64`, `E_1=5.33333→16/3`, `E_{3/2}=10.00000→10`, `E_2=16.00000→16`; PASS.
- Sector traces at `s=t=1`: neutral `L_0` error `1.98e-5 → 1.18e-6 → 7.31e-8 → 4.55e-9 → 2.76e-10`; flux `L_1` error `8.42e-7 → 5.00e-8 → 3.09e-9 → 1.93e-10 → 1.15e-11` (`N=4,8,16,32,64`); limits `L_0=0.004828063`, `L_1=0.135380683`; PASS.
- `X_cont(1)=0.1312113560`; threshold root `s*=2.1225989508`, `X_cont(s*)=1.220703124999e-4=c`; PASS.
- Fixed-`β=1` escape: `E_{1/2}=45.642,182.568,730.270,2921.082` for `N=4,8,16,32`; `e^{-E}=1.507e-20,5.151e-80,7.040e-318,0`; PASS.
- Oscillating `σ_N∈{1,2}`: `E_{1/2}=2σs` alternates `2` vs `4`; traces at `s=1,t=0.5` alternate `0.367879` vs `0.135335`; PASS.

### 2.3 Exact 2D `Z_2` Wilson benchmark (`checks` §3)
- Raw partition function `Z_{n×T}=(coshβ)^{nT}+(sinhβ)^{nT}` and normalized `X=log(1+tanhβ^{nT})` verified; isotropic block map `tanhβ_c=(tanhβ_f)^{L²}` gives exact normalized identity `X_{Ln_c}(LT_c;β_f)=X_{n_c}(T_c;β_c)` to `≤4.9e-32` for `L=3,5`, `(n,T)=(1,1),(2,1),(1,2),(2,2)`; raw partition functions differ by the exact bulk constant `[L²log coshβ_f−log coshβ_c]nT` (residual 0); PASS.
- Fixed-`β` escape table (`β=0.3,0.5,1.0`, `s=1`): `X` drops from `7.24e-18/1.87e-11/1.64e-4` at `N=4` to `0/0/5.89e-243` at `N=32`, while `E_1` grows to `2525.92/1580.93/557.76`; PASS.
- Principal-like tuning: `β_N=log N+0.5 log(2/σ)` to `≤2e-6` at `N=16`; `E_1=2σ`, `X=log(1+e^{-2σs²})`; alternating traces as above; PASS.
- Coarse stiffening `log tanhβ_coarse=N²log tanhβ` at `β=0.3`: `−4.93,−19.73,−78.93,−315.74` for `N=2,4,8,16`; PASS.

### 2.4 Fixed-spin truncation and Bessel bounds (`checks` §5)
- Normalized single-link weights `w_n=n²(2/β)I_n(β)e^{-β}`, `Σw_n=1.000000000000` at `β=1,10,100,1000`; `mass(j≤1)=0.962127,0.250812,0.010799,0.000352`; `n_99=4,11,34,107`; `β^{3/2}mass(j≤1)=0.96,7.93,10.80,11.13`; PASS.
- Bessel ratio bounds (3.9) hold on grid `x=1..100`, `n=1..20`: `max excess` `−4.97e-3` and `−7.47e-5` (no violation); PASS.

### 2.5 Strong-coupling 4D constants/algebra (`checks` §7)
- `s*=0.626357893966946`, `β_c=0.00183686636165052`; PASS.
- At `β_W=0.001`, `t=0.5 log(β_c/β_W)=0.304031`, `S=100,1000,2000`: `δ_i=4.178e-5, 6.110e-120, 8.941e-251`, `φ^{-1}(δ_i)=2.089e-5, 3.055e-120, 4.471e-251`, `γ_min=0.1078, 0.2752, 0.2882`, `Nγ_min=5.39,137.60,288.23`; matches `CTL_RG` checks §5; PASS.
- Low-`β` ratios `(I_2/I_1)/β→0.25`, `(I_3/I_1)/β²→1/24`; PASS.

### 2.6 Abstract escape/nonconvergence families (`checks` §8)
- `L_K(t)=K^{-t}/(1−e^{-t})` decreases to 0 for `t=0.5,1,2`; crossing `δ` at `t=1` is `K=12958.76`; alternating first level gives `0.367879` vs `0.135335`; PASS. (Abstract RP/exact block-spin class, not 4D Wilson.)

---

## 3. Errata and statement/label corrections

### 3.1 E1 - 2D SU(2) torus formula conflict resolved (`COUNTEREXAMPLE` to report)
Derivation: on a 2D torus of `n` spatial links and `T` time layers, gauge-fixing leaves a single holonomy `h∈SU(2)` modulo conjugation; gauge-invariant wavefunctions are class functions with basis `{χ_j}`. Each time step applies the one-link convolution with eigenvalues `e_j(β)=2I_{2j+1}(β)/β` on the `n` spatial links, so `T_n` has eigenvalues `e_j(β)^n` and
`Z_{n×T}=Tr(T_n^T)=Σ_{j∈½N_0} e_j(β)^{nT}=Σ_{m≥0}(2I_{m+1}(β)/β)^{nT}`.
Writing `a_m=2(m+1)I_{m+1}/β`, `(a_m/(m+1))=2I_{m+1}/β=e_{m/2}`, so for `n×n`, `Z=Σ_m(a_m/(m+1))^{n²}` = `report/062/064/067` formula = `CTL_LIMIT`/`CTL_RG` 2D benchmark. an earlier working report instead states `Z_n=e^{-βn²}Σ_m a_m^{n²}` (equivalently `Σ_m(a_m e^{-β})^{n²}`), adding `d_m^{n²}` per term and an extra `e^{-βn²}`.

Replicated evidence (`checks` §2):
- `β=1, n=2`: exact = `1.637747939127`; report = same; report = `0.0314947328` (ratio `0.019231`).
- `β=2, n=2`: exact `6.6288831011`; report `0.0034129402` (ratio `0.000515`).
- `β=0.01, n=2`: exact `1.0000500012`; report `0.9608374803`.
- Small-`β` derivative at `n=2`: exact `Z=1+O(β²)` (numeric derivative `+1.0e-4`; exact is `0`), whereas report has derivative `−n²=−4` (numeric `−3.9983`); indeed `Z` would decrease linearly below 1 while exact plaquette weights are positive and `Z=1+2β²+… >1`.
- `1×1` exact identity `Z=Σ_m e_m=(e^β−I_0(β))/β` matches `1.452215950707` to `1e-12`.

**Consequence:** all 2D `D_n`/threshold numbers computed from the report formula (e.g. `D_3>2/137` for `β>1.12750`, `D_2` for `β>0.49681`) are **not** values of the exact 2D SU(2) Wilson torus and should not be cited. The exact formula and `D_n → +∞` divergence conclusions of report/062/064/067 stand. This resolves an earlier working report §4 item 1 in favor of report/062/064/067 and against report.

### 3.2 E2 - `CTL_LIMIT` (3.10) `E_j ≥ c_σ j²` bound is false as written
In `CTL_LIMIT` §3.2, after (3.9) the text asserts `E_j^{(N,s)} ≥ c_σ j²` for all `j≥3, N≥N_0` with `c_σ>0` independent of `j,N`. This is impossible: for fixed `N`, `β_N`, as `j→∞`, `I_{2j+1}(β_N)~(β_N/2)^{2j+1}/(2j+1)!`, so
`E_j=-2N²s log(I_{2j+1}/I_1) ~ 2N²s·(2j+1) log((2j+1)/(eβ_N)) = Θ(j log j)`, hence `E_j/j²→0`.
Replicated at `N=8, σ=1, β_N=96.498663, s=1` (`checks` §6): `E_3=31.9868`, `E_3/9=3.554`; `E_100=21946.1`, ratio `2.1946`; `E_1000=710350.6`, ratio `0.7104`; `E_20000/j²=0.07325`; `E_100000/j²=0.01877`. Likewise the explicit (3.9)-derived expression `2N²s[n²/(2(β_N+n))−1/β_N]` is valid (`≤E_j`) but grows only linearly in `j` for `j≫β_N`, and its `/j²` falls to `6.385e-3` at `j=20000`.

**Repair:** replace the `c_σ j²` claim by a correct tail bound (e.g. `E_j ≥ c N² s log j` for large `j` from factorial/superexponential Bessel decay, or split `j≤Cβ_N` and `j≫β_N` using the (3.9) bound and the elementary factorial bound). The conclusion (3.11) (dominated convergence of sector traces) remains **PROVED**; only the printed inequality and its one-line proof need correction. No downstream conclusion audited here depends on quadratic growth; `CTL_RG` and `CONTINUUM_HAM` do not use it.

### 3.3 Minor wording points
- `CTL_RG` Theorem 1.1 proof says a coarse centre twist pulls back to an “`L`-fold fine twist, equal modulo 2”. The sector invariance for odd `L` is correct, but the cleaner statement is: a coarse cycle holonomy is the product of the fine links along the lifted cycle (the same group element, not an `L`-th power); with the conventional cut definition of centre twist, coarse twist `k` pulls back to fine twist `k`, and odd `L` ensures compatibility if a twist is instead distributed over all `L` constituent links. The total-trace identity holds for all `L` (as the Remark already notes). No mathematical result changes.
- `(FV-LIM)` appears in an earlier working report/route-map notes as a sector-resolved continuum trace/spectrum limit but is not defined in one canonical numbered place analogous to `(CTL)_s` (Definition 2.2 of `CONTINUUM_HAM`) and `(P)` (report §1.2). For public use, adopt: `(CTL)_s` = all sector excited traces converge finite for all `t>0`; `(P)` = ordered per-sector spectra converge to finite limits with no escape; `(FV-LIM)` = sector-resolved finite-volume continuum trace limits (and, if intended, uniqueness of the limit/every cofinal sequence). Distinguish subseq/resequence articles.

---

## 4. External comparator audit (statement fidelity, labels, licences)

Verified with `audit_sources.py` against `the working archive` evidence; no external Lean build was replayed here. All external claims remain `CLAIMED` unless noted.

### 4.1 Cohen, “One phase or many?” (Other Mindset / Alexander Ross Cohen)
- **Source/metadata:** preprint v1 dated 27 Nov 2026, DOI `10.5281/zenodo.24614275` (stated in paper), distributed CC BY 4.0; Lean files at `OtherMindset/congress-lean`, folder `lean/yang-mills/OP_onephase`, commit `601d8641a7100675c65d16742f58767824de18ce`, built against `yang-mills-group/an external public claim-YM-20261028` at commit `3456e5e7` (Lean 4.32.0, Mathlib `81a5d257`).
- **Verified wording:** author reports ~130 theorems/lemmas in 8 files built on his machine, Lean 4.32.0, standard axioms (`propext`, `Classical.choice`, `Quot.sound`), no `sorry`; files were **not** rebuilt by the site runner or another party; no person has checked proofs/statements; cross-family checks (an external system/GPT/Gemini) were of statements, some `unsure`, and depend on the author’s local build; ledger statuses: Theorem A and condensate corollary “conditional”, dimension-four result “open”, convexity route no entry.
- **Exact statement fidelity:** For an external public claim’s own hierarchy (a `Reads` interface plus `openaiReads` instance), Theorem A equates `SinglePhase ⇔ Clusters(lattice limit) ⇔ F.α.room.UniqueHeat ⇔ |X|≤1` (at most one character; equivalently `DiracPhase`). Important nuances: `room.UniqueHeat` concerns the lattice limit’s reconstructed chamber, not the submission’s selected-phase `heat` field; “Clusters” is rate-free clustering of the lattice limit; “no added hypotheses” is relative to an external public claim’s hierarchy/`Reads`; the paper’s dimension-four short-distance reduction is **conditional on an external public claim’s Core** and was ledger-“open”; Section 5 (“where the construction stops”, no separating hypothesis found, convexity not applicable) is explicitly **evidence from reading source, not a theorem** and no countermodel was built.
- **Scope:** does not settle (U1) whether the construction is one phase; does not touch (U2) subsequence/cofinal uniqueness; says nothing about mass gap. Therefore it is **not** a proof of `(CTL)_s`, `(P)`, `(FV-LIM)`, or fixed-coarse trace convergence; at most a statement-fidelity comparator for uniqueness/phase vocabulary. Opening text “Lean-checked inside an external public claim hierarchy” should be qualified as **author-reported local build, not independently replayed**.

### 4.2 `arhancanli/yang-mills-mass-gap` (WIP conditional reduction)
- **Metadata:** GitHub `arhancanli/yang-mills-mass-gap`, created 2026-12-22T14:12:53Z, pushed 2026-12-23T02:16:50Z, `license: null` (no licence file) → **cite only, do not copy**. Description itself: “The mass gap is not proved here.” README: “**Where it stands: the mass gap is NOT proved.**” “written with AI systems and read by internal AI referees only. No outside mathematician has checked them.”
- **Exact claim:** conditional relative to an external public claim “Continuum Yang-Mills theory” (15 Nov 2026), whose estimates the summary says “we take as given and did not check”; open one-box inequality `limsup_N max_{|b−bbar|≤ε(R0)} [2logZ(n;(2n)^3)−logZ(2n;(2n)^3)] < 0.058`; conclusion gap ≥ `0.035/R0`, one vacuum/one phase, period-sequence independence. For SU(2), length-bound `σ≤4.037` (summary; older expert page says `σ<4.03`, superseded) or transport `d>0.1717` also suffice, but “we have no method for any of them.”
- **Lean status:** step-a finite-box implication with threshold `1/46` built in Lean (standard axioms; one internal AI referee) and a `q`-near-degenerate version with tiny constants; step-b continuum implication checked with facts C0-C2 as hypotheses; README explicitly: “The threshold 0.058 is not proved in our Lean files so far.” “Nothing in Lean says that the space is larger than the vacuum line.” Slab removal of last lattice hypothesis not refereed.
- **Numerical/seed status:** README (latest) claims the `2×4³` SU(2) box test holds for `0<b≤0.91` with threshold `0.0445` (earlier `0.77,0.85`), paper proof + two programs + proved rounding errors, internal AI referee; summary (23 Dec) is stale saying `b≤0.77` with `0.85` being refereed. Strong coupling `b≤0.515` on large box. No continuum gap proved.
- **Opening 4 relevance:** the one-box inequality is a `(B_tun)`/purity-bootstrap-*shape* finite-box defect condition under a different (Nov 15) construction, not a proof of fixed-coarse trace convergence, `(CTL)_s`, `(P)`, or `(FV-LIM)`. Its open transport/length-bound/weak-coupling join remains `OPEN`; only candidate cross-check/threshold context.

### 4.3 an external public claim October/November packages and Shoal
- **`yang-mills-group/YM`** archive pin `319ecd5274241200b27bb5b143a59133fd670ea6` (2026-11-25T14:43:55Z), submission folder `openai-20261028/submission`: 9,477 Lean files / 9,508 blobs, Apache-2.0; README states Wightman QFT from 4D Wilson lattice for every simple compact gauge group and **“does not prove that the infinite-volume limit is unique or that there is a mass gap”**; committee assessment statements 3/4 (Nov 9/25) confirm no uniqueness/gap; not peer-reviewed conventionally. Original-submission repo `an external public claim-YM-20261028` at `3456e5e7` is the object Cohen’s Lean built against; do not conflate pins. Nov 15 informal package (`an external public claim-informal-20261115`, `continuum-yang-mills-theory.pdf`) is not peer reviewed and is the base assumed by arhancanli; Nov 4 matching has a four-leg ghost-loop equality unproved in Lean per Shoal (report).
- **Shoal** `shoal/yang-mills-mass-gap` (snapshot 2026-12-23 02:33Z): open verification/reading project, not a proof; issue #8 (V-2) closed (isolated Linux rerun + second-party rerun; mode separation); issue #11 (V-5) closed (Alpöge-Sussman full build 12,589 modules ~9h54m, axioms `propext/Classical.choice/Quot.sound`, SU(2), one observable, subsequential, no mass gap). Alpöge-Sussman repo has **no licence file**, cite only, do not copy.
- **Opening 4 relevance:** none of these closes or bounds `(CTL)_s`, fixed-coarse trace convergence, `(P)`, or `(FV-LIM)`; they constrain statement fidelity/consumer chain only.

---

## 5. Opening 4 logical map: `(CTL)_s`, `(P)`, `(FV-LIM)`, tightness/escape

1. **`(CTL)_s` vs fixed-coarse trace convergence (`PROVED`).** Along `N_K=L^K N_0` (odd `L≥3`), exact block-spin equivariance gives `L_{e,N_K}^{(s)}(t;A_W(β_{N_K}))=L_{e,N_0}^{(s)}(t;A_K^{(N_0)})` for all `e∈Z_2^3,t>0`, where `A_K^{(N_0)}=B_L^K A_W(β_{N_K})` is the exact coarse action at fixed lattice spacing `1/N_0` and fixed physical torus `(2s)^3`. Thus `(CTL)_s` is **exactly** `(RG-LIM)_s`: convergence of normalized transfer spectral traces of the coarse-action sequence at fixed coarse spacing (`CTL_RG` Cor. 1.2; `CTL_LIMIT` (2.4)). Proving convergence of `A_K` itself (`(ALIM)_s` with uniform analytic/Schatten bounds) or compactness `(UB)_s` is a sufficient condition; terminal strong-coupling landing `(TL)`/`(CB0)` is strictly stronger. Actual principal-tuned Wilson `A_K` convergence/compactness/trace convergence is **OPEN**.
2. **`(CTL)_s` vs `(P)`, no-escape, and `(B_tun)`.** Theorem 2.1 (`CONTINUUM_HAM`) proves all-`t` sector trace convergence (unit weights, finite trace) yields unique locally finite atomic limit measures with integer multiplicities and extended-real ordered eigenvalue convergence `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}∈[0,∞]`; an operator `H^{(s)}` is constructed. Under `(CTL)_s`, `(P)`/no-escape is equivalent to every limit sector measure having infinitely many atoms; finite atoms mean tail escape to `+∞` while all traces still converge. Escape actually helps the single-time `(B_tun)` upper bound `X_N(s)≤1/8192`, so `(P)` is strictly stronger than needed for `(B_tun)`. Conversely `(B_tun)` alone cannot reconstruct a nontrivial continuum spectrum.
3. **Tightness/escape barriers.** Abstract RP + exact block-spin transfer families realize (i) total escape `L_{e,K}(t)=K^{-t}/(1-e^{-t})→0`; (ii) nonconvergence when an `O(1)` coarse level alternates. Exact 2D `Z_2`/SU(2) Wilson realize fixed-`β` total escape and oscillating-`σ_N` principal-scale nonconvergence (failure of `(CTL)_s` caused by nonconvergent `O(1)` coarse parameter, not by failure of exact RG/RP). Actual 4D SU(2) Wilson at fixed strong coupling `0≤β_W<β_c` realizes all-level/all-`t` total escape (`PROVED-CONDITIONAL` on quoted KP/FVC bounds; exact at `β=0`). **Barrier:** no principal-tuned 4D SU(2) counterexample is known; by the exact equivalence any such counterexample must show nonconvergence/escape of the exact coarse-action spectral traces at fixed coarse spacing - a dynamical assertion about the actual Wilson RG trajectory, not a positivity/block-spin bookkeeping fact.
4. **External comparators cannot supply the missing input.** Cohen’s equivalences are about phase uniqueness/clustering of an external public claim’s reconstructed lattice limit (and not replayed); they do not give fixed-coarse trace convergence or `(CTL)_s`, and do not touch sequence independence `(U2)`. arhancanli’s conditional one-box seed is a different finite-box defect implication relative to the Nov 15 construction with open 0.058 hypothesis, no proof of `(CTL)_s`/coarse convergence. an external public claim Oct/Nov packages prove existence (per committee) without uniqueness or gap. Missing input remains Wilson-specific uniform control of exact coarse-action traces/compactness at one fixed `s`, or direct all-spin uniform trace bounds; `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)`, and `E` remain **OPEN**.

---

## 6. OPEN items / blockers

- **OPEN-1 (central):** Prove or disprove `(CTL)_s` / `(RG-LIM)_s` for actual 4D SU(2) Wilson along principal tuning `ℓ(β_N)=log N+C(h)+o(1)` at any fixed `s>0`. Equivalently prove/refute fixed-coarse trace convergence of `A_K^{(N_0)}`. No proof or counterexample here.
- **OPEN-2:** Establish `(UB)_s`/`(ALIM)_s` (compactness/uniform action convergence of exact coarse actions) or a direct all-spin uniform bound; currently `PROOF SKETCH WITH GAPS`/`OPEN`.
- **OPEN-3:** Determine no-escape `(P)` / full sector-resolved `(FV-LIM)` (including uniqueness across cofinal sequences) conditional on `(CTL)_s`; need infinite-atom/injectivity control of limit transfer operators. `OPEN`.
- **OPEN-4:** Give a canonical, numbered definition of `(FV-LIM)` matching `(CTL)_s`/`(P)` conventions; clarify cofinal-sequence/uniqueness quantifiers publicly. `OPEN` (exposition).
- **OPEN-5 (downstream):** Apply to `(B_tun)`/`E`/mass gap; escape shows `(P)` is stronger than necessary, and `(B_tun)` needs only one `s,t` limit `<c`, still open for Wilson.
- **Blockers/limits of this replication:** external Lean builds not replayed (no network/build budget here; licenses restrict copying anyway: Cohen CC BY 4.0 code public, arhancanli no licence cite only, Alpöge-Sussman no licence cite only); 2+1D large Z2 matrices (report) and 4D KP/FVC proof internals not re-proved, only constants/algebra replicated; no actual 4D Wilson principal-tuning data or counterexample produced.

---

## 7. Reproducibility and labels

- `python3 checks.py > checks.log`: pure Python 3 stdlib, deterministic, no file reads; **108 PASS / 0 FAIL**, `ALL CHECKS PASSED`. Covers constants, exact SU(2) Bessel/character identities, 2D SU(2) exact torus formula and report refutation, 2D Z2 raw/normalized block identity and escape, 2D SU(2) tuning/spectra/traces/threshold, fixed-spin weights/Bessel bounds, E2 countercheck, strong-coupling constants/table, abstract escape, free-gluon/rotor obstructions, Laplace/UV toy checks.
- `python3 audit_sources.py > audit_sources.log`: pure stdlib read-only audit of `the working archive` and `external_research/HANDOFF.md`; **55 PASS / 0 FAIL**; checks exact licence metadata (arhancanli `license: null`), “mass gap NOT proved” / no-outside-referee / 0.058/4.037/0.1717/0.91/0.0445/1/46 strings, Cohen DOI/CC BY/no-person-rebuilt/scope phrases, an external public claim README no uniqueness/gap phrase and report pin metadata.
- Labels used: `PROVED` for re-derived finite algebra/exact identities and exact reduced-model checks; `PROVED-CONDITIONAL` where KP/FVC or continuum hypotheses are quoted; `COUNTEREXAMPLE` for refuted formulas/families; `NUMERICAL` for floating tables; `CLAIMED` for external authors’ un-replayed assertions; `OPEN` for unresolved items. No overclaim of 4D SU(2) Wilson mass gap/existence or a breakthrough.

---

## 8. Public submission

Submitted via `submit_public.py --wave report --slot report --theme principal --src the working archive --dest research/CTL_S_REFEREE_W37-038.md` (private inbox; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; `the public repository` was not edited). Results note: Independent referee replication of Opening 4 (block-spin spectral equivariance, 2D SU(2)/Z2 CTL_s benchmarks, escape families); two errata: report 2D SU(2) torus formula refuted and CTL_LIMIT (3.10) c_sigma j^2 bound false for large j; actual 4D principal-tuned (CTL)_s/(P)/(FV-LIM) remain OPEN; Cohen/arhancanli/an external public claim external claims audited (conditional/not replayed, no gap input).

**Credit:** Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); an external public claim 2026 Yang-Mills Lean package archived in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), `an external public claim-YM-20261028` at `3456e5e7`; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence); KITP statements 3/4; Alexander Ross Cohen, “One phase or many?” (DOI `10.5281/zenodo.24614275`, CC BY 4.0, OtherMindset/congress-lean commit `601d8641a7100675c65d16742f58767824de18ce`); `arhancanli/yang-mills-mass-gap` (no licence, cite only, WIP conditional, AI-assisted/internal AI referees only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0/CC-BY-4.0, 3D abelian Higgs not 4D pure YM); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D not 4D); Grover arXiv:2611.07400; an external public claim Haldane gap (Sept 24 2026); rStation papers (AI-generated, no explicit licence, cite only, unrefereed); da Silva Jr Zenodo 25508176 (MIT); SYLforge; Rémondière Zenodo 24287758 / Maloney Zenodo 24628312 / George Zenodo 23227070 (CC-BY-4.0); Yi Yu Zenodo 25530047 (no licence, cite only); internal campaign reports report/05, report, report, report, report, report (read-only).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
