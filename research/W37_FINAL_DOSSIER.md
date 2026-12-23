# report Final Dossier - Inventory, Verdicts, Key Constants, Obstructions, Errata, Next-Wave Openings

**Slot:** report (final dossier support) · **Wave:** report · **Snapshot:** 2026-12-23 ≈05:35-05:45Z (wave still active; all counts are point-in-time)
**Method:** read-only synthesis of report reports/ops snapshots, report external survey, report baseline; all writes in `the working archive`; no the public repository edits; submission prepared for the permanent integrator via `the release process/submit_public.py` (see §9).
**Tooling status:** built-in shell/`shx` were intermittent during the session (several `Unable to execute command`/connection-closed errors). Later background execution succeeded: `checks.py` → `checks.log` (**55 PASS / 0 FAIL**) and `scan_w37.py` → `w37_inventory.json`/`w37_inventory_summary.md` at **2026-12-23T05:49:12Z**. `submit_public.py` also succeeded (see §9). All numerical values below are quoted from labelled source reports or checked by `checks.py`; a PASS only certifies the listed finite arithmetic.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every `PROVED` item below is finite algebra, finite-lattice/finite-group/spectral/model-class algebra, or a conditional transfer - **not** a proof of actual 4D SU(2) Wilson Yang-Mills existence, uniqueness, or mass gap. External claims are `CLAIMED`/unrefereed unless verified in report.

---

## 0. One-screen verdict

1. **Actual 4D SU(2) Wilson status: `OPEN`; Clay problem unsolved.** report (snapshot 04:20Z) confirms Clay "Unsolved", KITP statements 3/4 validate a formal existence statement only ("not an endorsement", no uniqueness/gap), an external public claim Oct package pin `319ecd5274241200b27bb5b143a59133fd670ea6` proves existence from Wilson lattice with **no unique infinite-volume limit and no mass gap**, and Alpöge-Sussman is subsequential SU(2), one observable, existence only. No report report reviewed closes or refutes an actual-Wilson target. **0 top-tier / 0 a candidate result-eligible closures** in the report snapshot.
2. **Both walls unchanged:**
   - **mass-gap route:** `E`, `(B°)`/`(B_tun)`, principal-box `(CTL)_s`/`(P)`/`(FV-LIM)`, Smith `E`, `(CF)_SN`, `(UCA*)`, `(O4c)`, `c_2^∞=B_L`, mass gap - **`OPEN`**.
   - **mass-gap routeI:** `(H2)_diag`, `BP_loc`, `M2`, `(W)`, SDPI/compressed-`κ` for actual Wilson, fibre margin `α_D`, seam orthogonality `(SO)`/common-mode condition `(CM)` - **`OPEN`**.
3. **report did change the route map and produced substantial rigorous model-class results:**
   - **Opening 6 (major correction):** the report R5 candidate criterion `−N log(λ_1/λ_0) ≥ a_*+ε` is **refuted for multi-state spectra (`d≥3`)** without a uniform degree/entropy correction; exact criterion is `S_M≤δ ⇔ q_M−log M_eff≥a_*`; two-state exact; sharp shift `log(d−1)`; zero-free strips cannot substitute; free Maxwell and massive free gas fail `B°` (`q_T=π<a_*`, `X>c`); actual Wilson `OPEN`.
   - **Opening 4:** finite-sampling barrier (PTE(4,3)/Thue-Morse), sharp rank-`K` tightness, escape dichotomy (`(CTL)_s` vs `(P)`/`(FV-LIM)`), odd-`L` restriction removed (block-spin equivariance all `L≥2`).
   - **Opening 13/15/22:** sharp product-Gaussian `R_coh` constant `C=1` (`n'^3` in report full-space; all-`g` `≤2n'^3` with optimum in `(1,2]` in report; scope nuance recorded), exact compact-operator `κ` sandwich and fibre-factor equivalence `(W)↔M2`, exact 16-offset seam Gram matrix and corrected overlap row sum, boundary-only dichotomy.
   - **Openings 9/10/12:** exact `β^16` conflict resolved (`−3427667/11415217766400`), exact `m_4/t^16=1/41472000`, connected bent two-plaquette coupling at `β^10` nonzero (`6r_1^10`), all fixed-`N` single-plaquette closures killed for `N≤29` (general `N` reduced to `_0F_3` cumulants).
   - **Openings 5/27/20/21/28/29/31/32/33/35/36/38:** sharp flux-twist polytope/master inequality; Wilson-rigidity classification (with exceptional center measure); R9 Gram-margin corrections; higher-chaos SDPI first-chaos failure and exact rational certificates; Balaban RG2 complex-`B` holomorphy and 463-monomial count; `c2` neutral-mode classification and scheme-covariance erratum; dilation `p>4` surjectivity repair; weighted `(I1')_varpi` exact channel theorem and `d_C≤5` minimal subtraction; repaired FVC multiplicity budget and finite-group separators; Borel critical-manifold exponent rule (nonabelian `S²` orbit gives pole not log).
4. **Inventory (report sweep 05:31:21Z):** 430 expected slots, 430 session IDs, 0 duplicate sessions; classes `substantive=177, skeleton=242, empty=10, missing=1` (missing = integrator report, exempt); 29 stall candidates flagged by heuristic; 183 old-but-active skeletons. Inbox: 91 report entries over 86 unique slots, 18 opening-overlap groups, 4 duplicate-slot groups (5 extra packages), 1 destination collision (`research/WEIGHTED_COHERENCE_FIBRE_FACTORS.md` submitted by both report and report). report processed; 11 duplicate packages rejected. Full per-slot detail is in `the working archive` and `the working archive`.
5. **Public-submission status:** **FILED** through `the release process/submit_public.py --wave report --slot report --theme principal --src the working archive --dest research/W37_FINAL_DOSSIER.md`; private-inbox package `W37__W37-415__20261223T062535543145Z__w37-final-dossier-inventory-verdicts-constants-obstructions-`. Integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; see §9.

---

## 1. report inventory and coverage

Point-in-time ops snapshot (report, 2026-12-23T05:31:21Z; re-run `python3 the working archive` for live values):

| Metric | Value |
|---|---:|
| Expected report slots | 430 (40×9 platoons + 55 support + 15 reserve; report/364 existing) |
| Session IDs in `report/sessions.json` | 430, 0 duplicates, 0 missing |
| Report classes | substantive 177 · skeleton 242 · empty 10 · missing 1 (report integrator, exempt) |
| Empty launched reports | report, 104, 129, 142, 199, 216, 316, 353, 406, 432 |
| Stall candidates (heuristic, OPEN) | 29 (report `followups.md`) |
| Inbox report entries / unique slots | 91 / 86 |
| Opening-overlap clusters | 18 |
| Duplicate/revision groups | 4 groups (5 extra packages; 2 exact-resubmission slots, 2 revised) |
| Destination collision | `research/WEIGHTED_COHERENCE_FIBRE_FACTORS.md` (report vs report) |
| Processed / rejected | report processed; 11 duplicate/superseded packages rejected |

**Opening coverage (substantive evidence reviewed in this dossier; "no landed report" means none identified by human reading at snapshot - recheck report scan).** Fresh report scanner at 05:49:12Z (looser classifier: label presence) gives `substantive=281, skeleton=141, empty=7, missing=1` of 430 slots, with every opening group containing ≥1 substantive-classified report (O34: 1; O39: 3; O40: 3; support: 17; cavalry/reserve: 7). This is classifier- and time-dependent; the report ops table above remains the authoritative stricter snapshot.

| Op | Opening / target | report substantive slots reviewed | Dossier status |
|---:|---|---|---|
| 1 | R7 toron near-threshold | 004 (Ritz), 005/007 (submitted) | Reduced-model `PROVED`/`NUMERICAL`; actual Wilson `OPEN` |
| 2 | Holonomy extrema / anisotropic shape | 016, 017/020 (submitted) | `PROVED` anisotropic one-loop extrema; Wilson `OPEN` |
| 3 | Fixed-box trace at crossover | 030 (scout) | Exact all-`T` inequalities + certified ceiling; Wilson `OPEN` |
| 4 | Principal-box asymptotic / `(CTL)_s` | 032, 034, 036, 038, 039 | Finite-sampling barrier, escape dichotomy, all-`L` equivariance; Wilson `OPEN` |
| 5 | Flux/twist sector splitting | 040, 043, 044, 045, 048 | Master inequality, cubic polytope, flux-vacuum inequality; Wilson `OPEN` |
| 6 | Zero-free → `B°` criterion | 049, 050, 051, 052, 053, 055, 057 | Exact `B°` criterion; multi-state naive criterion refuted; Wilson `OPEN` |
| 7 | Zero-free strip / Herglotz / transport | no substantive reviewed | IN PROGRESS / `OPEN` |
| 8 | Adaptive character truncation | no substantive reviewed | IN PROGRESS / `OPEN` |
| 9 | All-`N` closure / `m_4` / block factor | 080, 084 | Exact series, `t^16` coefficient, `N≤29` kills; Wilson `OPEN` |
| 10 | Exact series / spin networks / Borel | 091 | `β^16` conflict resolved; Wilson `OPEN` |
| 11 | Non-KP polymer frontier | 098 | Exact graph/polynomial, Sturm roots, corrected support search; Wilson `OPEN` |
| 12 | Constructive RG / strong coupling | 105, 111, 103/110 WIP | `β^10` connected coupling; `(UCA*)` spec; Wilson `OPEN` |
| 13 | `R_coh≤C n'^3` / seam orthogonality | 115, 117, 119, 120 | Product-Gaussian sharp constants; Wilson `OPEN` |
| 14 | Fibre margin `α_D` | no curated candidate found | IN PROGRESS / `OPEN` |
| 15 | Weighted coherence `(W)` vs M2 / Schur | 131, 133, 134, 135, 137, 138 | Sharp compact-operator equivalence; Wilson `OPEN` |
| 16 | Direct `X_avg` via `(LD)+(SC)` | no substantive reviewed | IN PROGRESS / `OPEN` |
| 17 | Hidden-holonomy pinning | 155 (and report snapshot) | Row/torus model replicated; actual Wilson `OPEN` |
| 18 | Higher-chaos exact truncation | 157 (160/161 WIP) | First-chaos not upper bound; exact certificates; Wilson `OPEN` |
| 19 | R8 fixed-margin cross/leakage | no curated candidate found | IN PROGRESS / `OPEN` |
| 20 | R9 optimized Gram margin / summability | 175, 183 (and 181/176 submitted) | Algebra exact; report erratum; smoothing conflict (E37-05); Wilson `OPEN` |
| 21 | Higher-chaos SDPI exact blocks | 184 (186/188 WIP) | Mode-resolved blocks, all-chaos `α=1`, chaos-2 exact; Wilson `OPEN` |
| 22 | Seam/offset weighted Gram | 193, 195, 196 | Exact 16-offset overlap matrix; boundary dichotomy; Wilson `OPEN` |
| 23 | H2 without uniform BL | no substantive reviewed | IN PROGRESS / `OPEN` |
| 24 | Lindeberg / cumulant boundary budget | no substantive reviewed | IN PROGRESS / `OPEN` |
| 25 | Nonlocal loop gas / global sign | no substantive reviewed | IN PROGRESS / `OPEN` |
| 26 | Gauge compression / torons / testbeds | 233 (and submitted 233 duplicate) | Full-space penalty budget; testbeds; Wilson `OPEN` |
| 27 | Intermediate-law classification / Wilson rigidity | 240, 245, 246 | `W_n` rigidity classification; Wilson `OPEN` |
| 28 | O4c/LOC2, complex-`B`, 23-pairing | 247-250, 252, 255 | Printed RG2 holomorphy, sharp Cauchy-min, 463 monomials; Wilson `OPEN` |
| 29 | `c2^∞=B_L`, history, tail attractor | 256, 257, 259, 260, 261, 264 | Neutral-mode spectral classification, scheme erratum, Dini frontier; Wilson `OPEN` |
| 30 | Literal L10 / E1 / L10-NF | 268 (reserve 424 WIP) | Repaired Theorem T package with `(SI+)`, CFN constants; Wilson `OPEN` |
| 31 | `p=0/p<4` dilation defect | 275, 276, 277, 280, 282 | Red-team repairs to report; Wilson `OPEN` |
| 32 | Weighted `(I1')_varpi` | 283, 285, 286, 287, 288, 290 | Exact admissibility, channel theorem, `d_C≤5` minimal; Wilson `OPEN` |
| 33 | I1/I2 OPE, Ward/F3, scalar reconstruction | 293, 299 | Replicated chain/errata; Wilson `OPEN` |
| 34 | UV-OS transfer / Balaban print locks | no substantive reviewed | IN PROGRESS / `OPEN` |
| 35 | UV-wing `(GC*)/(CD-poly-W)` | 311, 314 | Resampling-Poincaré formulation/barriers; Wilson `OPEN` |
| 36 | Borel `t=2` / worldsheet cancellation | 323 | Critical-manifold exponent rule; Wilson `OPEN` |
| 37 | Bessel recurrence / intermediate invariants | 330/331 WIP; 240/245/246 substantive | Same result as Op 27; Wilson `OPEN` |
| 38 | Wall bridges SC-W/FT-W / separators | 337, 338, 339, 340, 342 | Exact trace budget, repaired bridges, finite-group separators; Wilson `OPEN` |
| 39 | Existence-side theorem package / Lean | no substantive reviewed | IN PROGRESS / `OPEN` |
| 40 | Cross-opening red-team / synthesis | 355/356/360/362 WIP at snapshot | IN PROGRESS / `OPEN` |
| Cavalry/reserve | report..414, 418..432 | mostly WIP at snapshot; 407/409/413/414 skeletons | `OPEN` |

---

## 2. Executive table of rigorous report results (model-class/algebra; not actual Wilson)

| Area / slot | Result | Label |
|---|---|---|
| Op 1 report | Real-Wishart/LOE Ritz engine; K=4,7,11,16,20,23 allowances `Ω_allow=3.8260,3.9679,4.1667,4.2108,4.2683,4.2719` at `β=1,a=1`; scaling `Ĥ_cl(β)=β^{-1/3}Ĥ_cl(1)` in constant-mode model | `NUMERICAL` + `PROVED` algebra; actual Wilson `OPEN` |
| Op 2 report | Anisotropic one-loop holonomy potential exact global max at `d=(½,½,½)^3` for all `L_1,L_2,L_3,T>0`; `Ω_1l(L,T)` formula; cube `Ω_1l=2.06649415094156…`; exact thin-torus laws | `PROVED`; Wilson `OPEN` |
| Op 3 report | For any nonnegative transfer spectrum, `θ_T≤r_1^{T−k}θ_k` and `θ_T≤θ_k^{T/k}`; certified all-`T` bracket; `T_cert=T_min` at `nmax=4` for `β≤1.0`, degrades at `1.5/2` (`20 vs 16`, `78 vs 26`), `X_26^up=0.1188≫c` | `PROVED`/`PROVED-CONDITIONAL` finite checks; Wilson `OPEN` |
| Op 4 report/034/039 | PTE(4,3) spectra `r_A={1,5,8,12}/13`, `r_B={2,3,10,11}/13` same traces t=1,2,3, differ at t=4 by `720/28561`; rank-`K` tightness; escape dichotomy; block-spin equivariance all `L≥2` | `PROVED`; Wilson `OPEN` |
| Op 5 report/043/044/045 | Master flux-vacuum-twist inequalities; general-`M` all-twist threshold `r_all(M,A)=((M−1)−δ+MA)/((M−1)(1+δ))` (`M=2,0`: 0.999755874276; `M=8,0`: 0.999860499586); cubic orbit tetrahedron; finite-`N` flux-vacuum splitting | `PROVED` finite-`N`/real-compatible; continuum `PROVED-CONDITIONAL`; Wilson `OPEN` |
| Op 6 report..057 | `B°⇔S_M≤δ⇔q_M−log M_eff≥a_*`; two-state exact `q_M≥a_*`; `d`-state necessary `q_M≥a_*`, sufficient `q_M≥a_*+log(d−1)+ε`, sharp; naive multi-state criterion refuted; zero-free strips insufficient | `PROVED` + `COUNTEREXAMPLE` (analytic PF/models); Wilson `OPEN` |
| Op 9 report | Exact `m_n(t)=c_n t^{4n}+O(t^{4n+2})`, `c_n=1/[(n!)^4(n+1)^3]`: `c_1=1/8,c_2=1/432,c_3=1/82944`, `[t^16]m_4=1/41472000` (n=4 conditional on `A_4=1/125`); all-`N` single-plaquette closure obstruction reduced to cumulants of `_0F_3(;2,2,2;z)`, exact kills `N≤29` | `PROVED` finite series/reduction; Wilson `OPEN` |
| Op 10 report | Resolved `β^16`: area-10 amplitude `1/648` (not 61201/4251528), area-14 `1/2048` (not 263/55296), full coarse-activity `β^16` coefficient `−3427667/11415217766400`; area-16 distribution `7160/32768+3136/8192+6272/2048=15007/4096`; 52 mismatch orbits = 1976 supports | `PROVED` exact spin-network arithmetic; Wilson `OPEN` |
| Op 11 report | 78-neighbour cube graph: 1062 edges, degree `{22:12,24:48,34:6,42:12}`, 12 cliques size 11, `α=8`, independence polynomial `(1,78,1941,19624,88479,183258,170107,62136,7332)` (532,956 sets), 8 simple real negative roots by Sturm over `Q`; corrected support search `n≤11` | `PROVED` finite graph/algebra; `(G2-rest)` frontier `OPEN` |
| Op 12 report | Connected two-coarse-plaquette coupling present at `β^10`: `E_f[χ_1(W_bent)]=2r_1^8+6r_1^10`, prediction `β^8/32768−β^10/98304`, residual `6r_1^10=(3/524288)β^10≠0`; `(UCA*)` specification; 6j signs negative (`180/363` for twice-spins 1..4) | `PROVED` germ; `(CF)_SN`,`(UCA*)`,`E` `OPEN` |
| Op 13 report/117/119/120 | Product-Gaussian full space: report `sup R_coh=n'^3` (`C=1`; collinear `He_a(c_e)He_b(c_f)` attains; single-edge `He_2` gives `(2/3)n'^3`); report all-`g` all-chaos `≤2n'^3`, single-path `R_coh(He_m)=2n'^3(2^{m−1}−1)/(2^m−1)→n'^3`, optimal `C_*∈(1,2]` `OPEN`; common-mode Gaussian `R_coh~(2B(s)/3)n^4` | `PROVED` model-class; multi-edge sector gap `OPEN`; Wilson `OPEN` |
| Op 15 report/135/137 | Exact sharp sandwich for `T=[[A,C],[C*,D]]`: `W/c_0≤W/τ≤κ≤α_D W≤α W`, `κ≤1`; `Λ/d_max≤κ≤Λ/d_min`; S1/S2 counterexamples show fibre factors necessary; persistent non-Wilson RP leakage `κ(ρ,a)` formula | `PROVED` finite Hilbert algebra + `COUNTEREXAMPLE`; Wilson `OPEN` |
| Op 17 report | Row/torus cyclic-Ising ladder: conditional-independence `C_A^{min,line}≤n'/M`; exact rational closed forms at 18 parameter sets; sector-2 lower bound `C_A^{(2)}≥m²/(6π²(m+1))≥M/(16π²)`; staggered hidden-mode counterexample non-Wilson | `PROVED`/`NUMERICAL` ladder; actual Wilson `OPEN` |
| Op 18 report | First chaos **not** upper bound for SDPI `α,δ²,ℓ`: massive exact `α_1=110/117`, m=2 intervals `α∈[0.961862868305,0.9619]` (+0.0217), `δ²` 6.78×, `ℓ` 9.59×; exact `m=9` rational lower bound `α_9≥24696241311823676027112944968205381/25905780699878712611761729233223680=0.953310058397…>110/117`; product Gaussian exact through `m=12`, cumulative maxima at `D=2`: `(β,δ²,ε_D,ℓ)=(15/14,1/100,1/16,1/48)` | `PROVED` exact rational; Wilson `OPEN` |
| Op 20 report/183 | New operator lemma `δ²≤αβκ` (no `1/(1−κ)` loss); sharp conditional Gram closure; exact optimization; report boundary erratum `K=K_0+2K_1+8K_1/(1−a)=K_0+10K_1` at `a=0`; example `K_0=0,K_1=1,n_0=2,a=0`: `m^*=2+2√2`, `ϖ_max=1.857378×10⁻⁴=8.182297×` naive | `PROVED` algebra; discrepancy E37-05; Wilson `OPEN` |
| Op 21 report | Product-Hermite block rank-one per block-degree sector; all-chaos `α=1`; chaos-1 trivial; chaos-2 exact: `β=(16n−3)/(16n−4)`, `ε_D=1/(16n)`, `ℓ=1/[8n(n+1)]`, `δ²=max{1/[4(2n+1)^2],δ²_adj}`, `κ=1/(8n²+16n+7)`; n=2: `(29/28,1/100,1/32,1/48,1/71)`; m=3 max `κ=1/85` n=2 | `PROVED` exact enumeration; Wilson `OPEN` |
| Op 22 report | 16 offsets exact; `|T|=4n^4`, `|C|=4n^3`, `|I|=4n^3(n−1)`; overlap `N_h=4s^3−C(4−h,2)s^2+C(4−h,3)s−C(4−h,4)`, `s=n'−1`; `W_actual=64n'^3−216n'^2+248n'−97` with `(47,1535,7439,20831)` at `n'=2,4,6,8`; Krawtchouk eigenvalues `(1535,−364,−150,20,−1)`; `16R_w=64n'^3−288n'^2+448n'−240`; boundary bound `‖ΣD_x‖≤κM`, `λ_max(κ)=κn^3/[1+(κ−1)n^3/L^4]` | `PROVED` exact + conditional Schur; Wilson `OPEN` |
| Op 26 report | Full-space vs gauge-invariant transfer: `λ_⊥^full=min(λ_⊥^{gi},λ_min^⊥)`, `C_A^{min,full}=max(C_A^{min,gi},1/λ_min^⊥)`, `C_B` unchanged for `C_A≥1/λ_min^⊥`; exact 3D `Z_2` 't Hooft-flux table | `PROVED` linear algebra/testbed; Wilson `OPEN` |
| Op 27 report/245/246 | `W_n(r)=0` all `n≥1`, `r_n≠0` all `n` ⇒ Wilson curve `r_n=I_{n+1}(β)/I_1(β)` unique `β=2/λ≠0`, or exceptional center measure `μ_a=((1+a)/2)δ_I+((1−a)/2)δ_{−I}` with `r_{2k}=1,r_{2k+1}=a`; with `L^1` density singular mixture excluded ⇒ Haar or Wilson | `PROVED` classification; arbitrary zero patterns `OPEN`; Wilson `OPEN` |
| Op 28 report | Printed Balaban RG2 already carries complex-`B` holomorphy (OCR-level); sharp Cauchy-min: origin `1/R` and `δ/2` attained (factor-2 slack vs report; `2M/(3r)` uniform); exact `|F_2(A)|≤31A_0^3Γ_0^2D` (expectation `O(N_b)` sharp; pointwise/expectation `D²/15`); 23 pairings, 463 monomials; torus-split repairs | `PROVED` algebra/reading; `c_2^∞=B_L`, `(O4c)`, `E` `OPEN` |
| Op 29 report | Spectral/Abel tail classification: `B_eff=c_2^0+ℓ((I−M)^{-1}R_G)` if `1∉spec` on `ℓ`-visible generalized eigenspace; unit-circle `λ≠1` harmless; `λ=1` obstruction; scheme covariance `C'=C+Bc_0−Ac_1`; Dini frontier `F=c/(u log u)` gives `(c/A)log log N` divergence; analytic finite-jet hidden-attractor polynomial | `PROVED` model-class; Wilson `OPEN` |
| Op 30 report | Theorem T repaired with `(SI+)` full step-homogeneity (including order-`g²` functional), CFN normal-form constants, sharp non-homogeneity dichotomy, minimal local lemma `L_min^+`, thresholds T1-T6 (90 check assertions reported) | `PROVED-CONDITIONAL`; actual Wilson `OPEN` |
| Op 31 report | Repairs: `T` on `X_p` **surjective non-injective for `p>4`** with quotient norm `≤1/(2^p−16)` (`p=4` unique non-surjective monomial); repaired dyadic critical tower `D_N∈{0,1}` with `(R_4)` `C=1/16`, `(R_4^D)` `C=1`; integral-side thresholds `K=10,20,30,40`; two-state coexistence tower | `PROVED` abstract; Wilson `OPEN` |
| Op 32 report | Exact admissibility duality `C(w)=max_A max w/ν(A)`, maximal weight `w_*=ν(A_j(ω))` (`C=1`), `w=w_* b`; no `H`-fixed positive weight; `p_j` supermartingale; exact channel `σ(w,d,κ)=max(7−w,7−d+κ)`; minimal subtraction `w≥6`, `m≥floor(5+κ)`; `κ=0`: `{d_C≤5}` unique minimal, `w≥7` removes only critical `d_C=6` log; `B_4` dimensions 6,21,120, `(V_4)^{B_4}=1,(V_5)^{B_4}=0`; window `κ<1` | `PROVED` finite algebra/conditional; Wilson `OPEN` |
| Op 33 report | Smith TeX locators confirmed (hashes); `(I1)` `OPEN`; exact channel theorem `σ=max(7−w,7−d+κ)`; `d_C≤5` load-bearing (`d_C=4 σ=3`, `d_C=5 σ=2`); parity `w≥7` sharp; conditional scalar reconstruction chain; errata earlier working reports | `PROVED` locators/algebra; actual Wilson `OPEN` |
| Op 35 report/314 | Resampling-Poincaré `λ_n(μ)=inf E_n(f)/Var(f)`; `BP(n,ϖ)⇔λ_n(μ)≥ϖ`, `(GC*_1)⇔λ_{n_k}(μ_k)→0`; product measure exact `E_n(f)=Σ w_n(S)Var(f_S)`, `w_n(S)≥1`; no unconditional witness/no-go; full-range `(H2)_diag` no-go stays `PROVED-CONDITIONAL` on `(GC*)` | `PROVED` formulation/barrier; Wilson `OPEN` |
| Op 36 report | Critical-manifold exponent rule `B F(t)=Φ(t)+C_S(1−t/a)^{-s/2}+…`: only isolated `s=0` gives log; SU(2) `S²` conjugacy orbit `s=2` gives simple pole; abelian log does not transfer to nonabelian; `m=2`, `t=4` isolated log matches `Z_2=I_1(2β)/β`, `C=+1/π` | `PROVED` toy/compact-integral lemma; legal-torus `a=2` `OPEN` |
| Op 38 report/340 | Trace budget `f(X)≤b≤g_M(X)=2log(1+X)−log(1+X²/M)`, `f=g_1`; thresholds `u_M=4.86854994e−4` (`M=1`), `4.86736423e−4` (`M=∞`), `4.86753354e−4` (`M=7`); literal `FT-W` false with `D=7.49393046,28.22324622,10.35981676,29.94830823`; `Γ_∞(a)=∏(1+a2^{-r})`, `log Γ_∞(a)=Σ(-1)^{r+1}a^r/[r(2^r−1)]`, `Γ_∞(5.5)=181.8264` vs `e^{11}=59874.1` (factor 329.3), `ϖ: 8.3509e−6→2.7499e−3`; finite groups reverse `D=15log(c_4(G)/|G|)≥15log(3/2)=6.081977>2/137` (`Z2 31.1916,Z3 49.4376,S3 45.6678,D4/Q8 67.8268,A4 58.0680,S4 66.4623`); Theorem 1 full-support `E+FVC+(H1)+RP/rank-one↛(H2)_diag`, `C_A≥(9/64)(v/G_max²)(L0/n0)→∞` | `PROVED` finite algebra/constrained pure-link separators; actual Wilson `OPEN` |

---

## 3. Key constants ledger (authoritative values for report public text)

All quoted from the source reports; simple ones hand-checked (see `checks.py`).

| Constant | Value | Source |
|---|---|---|
| `c` | `1/8192 = 1.220703125×10⁻⁴` | report/050/051 |
| `δ=e^c−1` | `1.2207776338377108×10⁻⁴` | report |
| `a_*=log(1/δ)` | `9.0108523115021573060907973896759…` | report/051 |
| `log 8192 − a_*` | `6.10358×10⁻⁵` (also `a_*<13 log 2=9.010913347…`) | report/055 |
| `a_∞=a_*+log(1+δ)` | `9.010974381814657264…` | report |
| `a_M` (two-state report) | `9.011035400209525648` | report |
| `r_all(2,0)` | `0.999755874276` | report |
| `r_all(8,0)` | `0.999860499586` | report |
| `Ω_1l` (cube) | `2.066494150941561742…` | earlier working reports |
| Toron window at `β_eff=1` | `9.837231-12.091537` | report baseline |
| Weyl-period cell | `√3π=5.441398` (not `2√3π`); crossings `0.053345/0.213381` | report baseline |
| Ritz allowances K=4,7,11,16,20,23 (`β=1,a=1`) | `3.8260, 3.9679, 4.1667, 4.2108, 4.2683, 4.2719` | report |
| `E[χ1]` through `β¹⁴` | `β⁴/128 − β⁶/768 + β⁸/1536 + 509β¹⁰/1105920 − 165277β¹²/849346560 + 1515833β¹⁴/11890851840 + O(β¹⁶)` | earlier working reports |
| `β¹⁶` coarse coefficient | `−3427667/11415217766400` | report |
| `[t¹⁶]m_4` | `1/41472000` | report |
| `m_n` leading `c_n` | `c_n=1/[(n!)^4(n+1)^3]` (`c1=1/8,c2=1/432,c3=1/82944`) | report |
| Connected bent two-plaquette residual | `6r_1^10=(3/524288)β¹⁰+O(β¹²)` | report |
| `W_actual(n')` | `64n'^3−216n'^2+248n'−97`; `n'=2,4,6,8`: `47,1535,7439,20831` | report |
| `R_w(n')` | `(n'−1)^4−(n'−2)^4=4n'^3−18n'^2+28n'−15` (`65` at `n'=4`) | report |
| `D` FVC threshold | `2/137=0.01459854…` | baseline/report/340 |
| Trace-budget thresholds | `u_1=4.86854994e−4`, `u_∞=4.86736423e−4`, `u_7=4.86753354e−4` | report |
| `Γ_∞(5.5)` vs `e^{11}` | `181.8264` vs `59874.1` (factor `329.3`); `ϖ` `8.3509e−6→2.7499e−3` | report |
| Finite-group reverse defect | `15 log(c_4(G)/|G|) ≥ 15 log(3/2)=6.081977` | report |
| `σ(w,d,κ)` | `max(7−w,7−d+κ)` | report/299 |
| `W_n` invariant | `W_n=(n+1)r_n(r_n−r_{n+2})−(n+2)r_{n+1}(r_{n−1}−r_{n+1})` | report |
| R9 example (`K0=0,K1=1,n0=2,a=0`) | `K^*=4+2√2=6.828427`, `ϖ_max=1.857378×10⁻⁴` (`8.182297×` naive `2.269996×10⁻⁵`) | report |
| Chaos-2 product Gaussian `n=2` | `(β,ε_D,ℓ,δ²,κ)=(29/28,1/32,1/48,1/100,1/71)` | report |

---

## 4. Corrections to report baseline and report internal errata

| ID | Slot(s) | Finding | Status |
|---|---|---|---|
| E37-01 | report / report | Stale quotient `WQ/n'^6A→1/16` in report §0.5; correct `A_0=(n'+1)(n'+3)/n'^2→1`, `N_2/(n'^6A_0)=(2n'^2−2n'+1)/(128(n'+1)(n'+3))→1/64`; own `N_2/n'^6→1/64` and `C=1` remain correct | Confirmed (report, exact algebra) |
| E37-02 | report / report/157 | `W_actual` row sum is `64n'^3−216n'^2+248n'−97` (`47,1535,7439,20831`), not raw union `(2n'−1)^4−(2n'−4)^4` (`81,2145,10545,29889`; 39.7% overcount at `n'=4`); report printed `R_w` polynomial typo `4n'^3−6n'^2+4n'−1`; correct `4n'^3−18n'^2+28n'−15` (`65`), formula and leading `4n'^3` survive | Confirmed (earlier working reports) |
| E37-03 | report / `C2_UNIFORM` | Scheme covariance displayed formula wrong; correct `C'=C+Bc_0−Ac_1`; printed `C+c_1A+c_0c_1−c_2+2c_0B−c_0²c_1` fails `c_0=c_1=B=0,c_2≠0`; `A,B` invariance unaffected | `PROVED` erratum |
| E37-04 | report/340/175 / report | Boundary `K` formula: correct `K_0+2K_1+8K_1/(1−a)` (`K_0+10K_1` at `a=0`), not printed `K_0+2K_1+4K_1(1+a)/(1−a)` (`K_0+6K_1`); report table already used correct value `1.25` | `PROVED` erratum |
| E37-05 | report vs report/340 | `K_1^*` discrepancy: report prints `n_0(1−a)^2/[4(1+a)]` ("4× report"), report (155 checks) and report print `n_0(1−a)^2/[16(1+a)]`; likely normalization difference (`r=C_A^0/m` vs `u`). Prefer `/16(1+a)` pending final report reconciliation | `OPEN` reconciliation |
| E37-06 | report/250 / report | Product-rule count `437` wrong; correct `463=1·4+3·9+1·9+3·16+15·25` (report/221 had 463); wrong bases `2,3,2,3,5` undercounted `aaC` and `avCC` by `26` | `PROVED` erratum |
| E37-07 | report / report | `T` is **surjective non-injective for `p>4`** with quotient norm `≤1/(2^p−16)`; `p=4` is the unique non-surjective monomial case; critical tower `log I_N=Σ_{40m<N}(1/16)1_{S=3^{19m}}` violates `D_N∈[0,1]` (`D_N(3^{19m}/2)=−1/16`), repaired by dyadic rays; continuous vs integral `S_K` quantifier repair `K=10,20,30,40` | `PROVED` repairs |
| E37-08 | report / report,229 | Weight floor sign: consistent is decaying `w_min≥c s_j^{+κ}`, `1/w_min≤C s_j^{-κ}` (not `s_j^{-κ}`); `w≥8` table should scale as `β_N a^{d_C−5}` for `d_C<w`; `κ=1,d=6` has no log factor; report unremoved `d_C=5` gives `σ=2` only for `w≥5` (`σ=3` for `w=4`) | `PROVED` errata |
| E37-09 | report / report,307,031-02 | `β¹⁶` conflict resolved: area-10 `1/648`, area-14 `1/2048`; report "full β¹⁶ OPEN" closed with `−3427667/11415217766400`; old report mixed amplitudes wrong by factors ~9.3/9.7; mismatch counts `52` orbits `=1976` supports (not "8 at area 16") | `PROVED` |
| E37-10 | report / report/016 | report `θ_1` brackets contain report `nmax=4` values at only `5/10` matching `β`; exclusions are quadrature-grid variants (`q5/q6` order); compare only matched quadrature grids | `NUMERICAL` audit |
| E37-11 | report/036/039 / report/CTL_LIMIT | Odd-`L` restriction on block-spin equivariance unnecessary; straight-path block map gives exact sectorwise equivariance for every `L≥2` | `PROVED` correction |
| E37-12 | report / da Silva/arhancanli | `0.058` threshold is neither Smith `2/137≈0.0145985` nor exactly `8/137≈0.0583942` (ratio 3.973 coincidental); different functional/quantifier | Warning/comparator |
| E37-13 | report vs report/115/117 | Product-Gaussian `R_coh` scope nuance: report proves `C=1` for chaos≤2 and collinear two-edge monomials (general multi-edge support sketched), report proves all-`g` `≤2n'^3` and states optimal `C_*∈(1,2]` `OPEN`; not a contradiction if quoted with the sector restriction | Recorded, `OPEN` sharp constant |
| E37-14 | report §4 item 1 | 2D SU(2) exact torus weight-normalization conflict (an earlier working report vs `report/062/064/067`); no report report reviewed here resolves it | `OPEN` for report/integrator; do not cite 2D `D_n` thresholds publicly |

---

## 5. Obstructions ledger (dead/retired routes, model-class no-gos)

1. **Zero-free strips alone cannot imply `B°`** (`PROVED` counterexamples): analytic symmetric PSD primitive families with maximal strip `|Imβ|<π/2`, zero-free simple spectrum, or arbitrary strip width, can have `X_N>c` with `A_N` arbitrarily below/at `a_*+ε` (report, report, report).
2. **Naive two-state edge-exponent criterion fails for `d≥3`** without `log(d−1)`/entropy; parity loophole for negative `λ_1` (odd `N` automatic `X_N<0`) (report/051/052/055).
3. **Multi-state/polynomial finite-sampling**: `K` time samples insufficient without rank bound; PTE(4,3) exact pair; `rank-K` tightness sharp (report).
4. **`(CTL)_s` ⇏ `(P)` and `(P)` ⇏ `(CTL)_s`**; escape dichotomy (vacuum-only and finite-atom limits); `(P)`+`(CTL)_s` = spectral-trace content of `(FV-LIM)_s` (report/036).
5. **Product-Gaussian coherence**: raw `R_coh≤C n'^2` remains dead; sharp `C=1`/`≤2` behavior in product Gaussian; asymmetric-fibre common mode gives `Θ(n'^4)`; boundary-only covariance with condition number `κ=Θ(n')` gives `Θ(n'^4)` (report/117/196); actual Wilson hypotheses `(SO)`/`(CM)` unproved.
6. **`(W)` and `M2` are equivalent only up to fibre factors `(d_max,α_D)`/`(c_0,α_D,τ)`**; S1/S2 block families refute unfettered implications; RP Gaussian leakage is a persistent one-parameter family (report/135/137).
7. **First-chaos truncation is not an upper bound** for SDPI `α,δ²,ℓ` in massive Gaussian (`m=2`, exact m=9 witness) and product Gaussian defects; chaos-2+ carries nonzero defect (report/184).
8. **Lower-order closure kills:** single-Wilson/two-coupling/finite-density/fixed-cutoff/ultra-local/`N≤29` single-plaquette exponentials killed; remaining nonlocal growing-cutoff non-Wilson class `OPEN` (report/105).
9. **Local pairing-basis positivity dead; signed recoupling unavoidable**; `6j` negative entries `180/363` (twice-spins 1..4); `(CF)_SN` absolute-value cumulant norm strictly stronger than `I(A)≥0` and `OPEN` (report/111).
10. **Literal `FT-W` false** (four finite counterexamples `D` far above `2/137`); repaired `FT-W*` uses multiplicity budget; `SC-W*`/`FT-W*` remain `OPEN` for actual Wilson (report/340).
11. **Finite-group separators:** reverse defect `≥15log(3/2)>2/137` for all finite `|G|≥2`; forward `E`-holds-`(H2)`-fails separator for finite groups/cyclic; no actual finite-`β` Wilson bridge closed (report/340).
12. **`(GC*)/(CD-poly-W)`: no unconditional witness or no-go**; full-range `(H2)_diag` no-go conditional on `(GC*)`; resampling-Poincaré product theorem gives `λ_n≥1` at `β=0` only (report/314).
13. **`W_n` rigidity has a genuine exceptional center mixture** unless `L^1` density is assumed; arbitrary zero patterns `OPEN` (report).
14. **Balaban/Smith print locks:** `(I1)` pointwise not implied by averaged UVL; `(I1')_good` needs omitted envelope `(H4-lf)`; `d_C≤5` subtraction load-bearing; parity weight-6 only `σ=1` with log; literal weight-6 `O(β_N)` double-counts dimension (report).
15. **`c_2` neutral-mode obstruction is eigenvalue `1`**, not contraction; unit-circle `λ≠1` harmless; Dini `c/(u log u)` is first non-Laurent divergence; analyticity essential for finite-jet uniqueness (report).
16. **Nonabelian Borel log-to-pole transfer failure**: `S²` constant-holonomy orbit `s=2` yields simple pole, not log; U(1) log result does not transfer (report).
17. **Boundary-supported `Θ(n'^4)` exists iff `κ=Θ(n')`** (new strict boundary family); bounded `κ` gives `O(κ n'^3)` `L`-uniformly; product-cylinder local iid gives `Θ((L/n')^4 n'^3)` not `L`-uniform (report).

---

## 6. External integration (report, snapshot 04:20Z; verified survey)

- **Official state:** Clay "Unsolved"; KITP 3rd/4th statements validate formal existence statement only, release "not an endorsement"; no unique limit/gap in an external public claim Oct package pin `319ecd5274241200b27bb5b143a59133fd670ea6` (9,477 Lean files, Apache-2.0); Alpöge-Sussman (no licence; cite only) SU(2), subsequential, one observable, 12,591 Lean files; Shoal issues #8/#11 closed (rerun/build protocol).
- **New external assets with no 4D weak-coupling input:** Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs / scalar QED3, 396 Lean files ≈194,300 lines, no sorry, Hypotheses-free theorem; not pure 4D YM), Hexagon `2611.00321v2`, `2611.00369v2`; `balaban-lean` (Apache-2.0); Francescato 3D SU(2) Hexagon `2612.00919v3`, `2612.03348v2` (certified transfer gap, not 4D); rStation #2/#4/#10/#11/#20 (AI-generated, unrefereed, fixed-spacing strong coupling; cite only); arhancanli/yang-mills-mass-gap WIP conditional reduction, no licence, no gap; da Silva, SYLforge, Maloney, George, Rémondière, Smith, One Cube, v4, Agience: conditional reductions with open seeds; Yi Yu Zenodo 25530047 certified SU(3) plaquette bounds (no gap); Armstrong informalization/humanise; bharathsrivats strong-coupling area-law Lean (Apache-2.0); ColinBundschu mass-gap; AIdevsmartdata statement guards; Cohen one-phase equivalences; Meurice TRG roadmap; Misumi R²×T² flux; Shen anisotropic; Piazza-Shen 2D LSI; Nissim U(N) large-N.
- **Assessment:** no external development through 04:20Z closes 4D pure YM existence+mass gap or supplies a new estimate usable on our critical path. Best reusable external assets are Lean/verification templates and lower-dimensional/strong-coupling comparators, not `E`/`H1`/`H2`/`P` inputs.
- **Credit/licence lines required:** Shoal (`shoal/yang-mills-mass-gap`, issues #8/#11); an external public claim Oct package pin `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Alpöge-Sussman cite only (no licence, do not copy); KITP 3rd/4th statements; Goldstein-Guevara Apache-2.0 + Hexagon `2611.00321v2`/`2611.00369v2` CC-BY-4.0, S. Armstrong `balaban-lean` Apache-2.0; Hairer `humanise-yang-mills` CC-BY-4.0; Armstrong `yang-mills-informalization` Apache-2.0; Francescato Hexagon `2612.00919v3`/`2612.03348v2` CC-BY-4.0; Aronow-Lopatto Hexagon `2610.00512v1` CC-BY-4.0; Grover arXiv:2611.07400; an external public claim Haldane gap (Sept 24, 2026); rStation URLs (AI-generated, no explicit licence; cite only); arhancanli (no licence; cite only); Yi Yu Zenodo 25530047 (no licence; cite only); da Silva Jr Zenodo 25508176 (MIT); bharathsrivats Apache-2.0; ColinBundschu Apache-2.0; AIdevsmartdata Apache-2.0.

---

## 7. Recommended next-wave (report) openings and minimal missing lemmas

| # | Opening / target | Why now / minimal missing lemma | Source |
|---:|---|---|---|
| N1 | **Entropy-corrected `B°` along tuning** | Exact criterion `S_M≤δ` / `q_M−log M_eff≥a_*`; prove a uniform bound on `λ_tr=S_M^{1/M}` or `M_eff` (excited-trace spectral radius) for actual Wilson along `β_N→∞`, or bound a weighted trace norm. Zero-free strips no longer a target. Minimal lemma: `−log Σ_{j≥1} r_j^M ≥ a_*` uniformly for some tuned box. | report/050/051/055/057 |
| N2 | **Sharp product-Gaussian `R_coh` multi-edge sector & Wilson common-mode** | Prove the general multi-edge simultaneous-cut sector bound giving `R_coh≤n'^3` (currently `≤2n'^3` all-`g`; `C=1` for chaos≤2/collinear; optimal `C_*∈(1,2]`); and prove `(SO)` or `(CM)` (block-diagonal/decaying cross-covariance) for actual Wilson or a legal non-Wilson class. | report/117/120/196 |
| N3 | **Fibre margin `α_D` / `λ_min(D_block)`** | No curated report report landed (Op 14). Prove uniform `λ_min(D_block)≥λ_0>0` along dyadic tower and intermediate laws; consumer `κ≤C α_D/(2n_{j-1})` with N2. Minimal tools: vMF conditional variance/fibre gap, gauge compression `A'⊕H_⊥`, exact Gaussian `m≤4`/2D `Z_2`/Wilson trial computations. | report/134/330; report/135/233 |
| N4 | **R9/R10 canonical algebra: reconcile E37-05; formalize rational Gram core** | Resolve report vs report/340 `K_1^*` factor-4; publish single canonical R9 formula; finish Lean rational Gram/SDPI core (an earlier working report WIP) with axiom audit and no `sorry`. | report/183/340/377 |
| N5 | **Higher-chaos truncation tail** | Prove uniform-in-chaos tail/decay or exact majorant controlling cumulative maxima for massive Gaussian chaos; finish SU(2) character chaos exact series; determine whether higher-chaos defects sum to a usable SDPI bound. | report/184 |
| N6 | **Op 7 zero-free/Herglotz/transport + Op 8 adaptive truncation** | No curated report public candidate landed. Recover/re-launch: exact Carathéodory/Herglotz constants, MGF extremals, effectivity `N_closure`; rigorize `N_pos(β)~α_*β`, additive truncation Lemma T; combine with N1 entropy criterion. | report R4/R5; report/070 skeletons |
| N7 | **Unlanded mass-gap routeI platoons: O16 X_avg, O19 cross/leakage, O23 H2 without BL, O24 Lindeberg, O25 loop gas** | Minimal lemmas: all-layer depth contraction `(D2-op)` + uniform sector covering `(SC)`; fixed-margin `δ²≤mK_2/n_{j-1}` with `m=C_A^0−α>0`; low-D boundary-rank separators; boundary/global cumulant budget; global sign `I(A)≥0`/positive connected support or explicit negative closed support. | report; report slots |
| N8 | **Existence side: O28/O30/O31/O33/O35/O36/O39/O40** | Page-image audit of Balaban RG2 displayed constants; check `(SI+)` step-homogeneity and minimal local lemma `L_min^+`; exact `d_C≤5` subtraction; apply critical-manifold exponent rule to legal-torus `a=2`; finish Lean/statement-fidelity/axiom audit and hostile cross-opening synthesis (all WIP at snapshot). | report/268/280/299/311/323; report/377/378/379/380/395/396/397/362 |
| N9 | **External follow-up (bounded)** | Replay/audit Goldstein-Guevara Lean (3D abelian Higgs, Apache-2.0) and `balaban-lean` templates for Lean-RG reuse; monitor Shoal #8/#11 and rStation/arhancanli only as comparators; no external 4D seed exists. | report |
| N10 | **Curation/dedupe for integrator** | Choose one report per opening among 18 overlap clusters; resolve collision `research/WEIGHTED_COHERENCE_FIBRE_FACTORS.md` (report vs report); keep latest revisions report/045, one copy of report/340; run reproducibility runner on submitted `checks.py`. | report |

---

## 8. What report did **not** achieve / OPEN ledger for public honesty

- No actual 4D SU(2) Wilson estimate for `E`, `(B°)`/`(B_tun)`, `(CTL)_s`, `(P)`, `(FV-LIM)`, `(H1)`, `(H2)`, `BP_loc`, `M2`, `(W)`, `(CF)_SN`, `(UCA*)`, `(O4c)`, `c_2^∞=B_L`, `L10`, mass gap.
- No proof or refutation of the sharp product-Gaussian all-`g` constant `C_*` (in `(1,2]`; report scope-limited sketch).
- No resolution of 2D SU(2) torus weight normalization (E37-14) or report/183 `K_1^*` (E37-05).
- No unconditional `(GC*)` witness/no-go; no proof of Wilson `(SO)`/`(CM)`; no proof of fibre margin; no weak-coupling seed.
- Not all report reports are final: at 05:31Z, 242 skeletons/10 empty/1 missing; 29 stall candidates; 177 substantive. Re-run report scanner and report triage for final counts before public export of any candidate.

---

## 9. Files, reproducibility, and public submission

- `REPORT.md` - this dossier (public-safe; no absolute local paths, session IDs, or unlicensed copies).
- `scan_w37.py` - pure-stdlib slot/report inventory scanner; **executed 05:49:12Z** → `w37_inventory.json`, `w37_inventory_summary.md` (430 slots; `substantive=281, skeleton=141, empty=7, missing=1`).
- `checks.py` - pure-stdlib exact/Decimal assertions for §3/§4 constants and identities; **executed** → `checks.log` (**55 PASS / 0 FAIL**).
- `SUBMISSION.md` - prepared command and destination notes for the permanent integrator (kept for audit; submission already filed).
- **Submission status: FILED** via `the release process/submit_public.py --wave report --slot report` into private inbox package `W37__W37-415__20261223T062535543145Z__w37-final-dossier-inventory-verdicts-constants-obstructions-` (dest `research/W37_FINAL_DOSSIER.md`, theme `principal`, results-note "0 top-tier / 0 a candidate result actual-Wilson closures; exact algebra/model-class theorems, errata ledger and report openings."). The permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` is the only reviewer/committer; `the public repository` was not edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
