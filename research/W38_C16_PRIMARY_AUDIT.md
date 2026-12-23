# C16 Scout/Literature Report: Primary-Source Complex-B Audit, Exact Constant Ledger, and Residual Map for `(O4c)`, `c2^inf = B_L`, History, and `B_eff`

**Scope:** C16 existence-side renormalization chain (`(O4c)/(LOC2)`, complex-`B`, 23-pairing/`N_b`, `c2^inf=B_L`, history independence, `B_eff`). This report is an independent primary-source and certified-computation audit; it does not claim an unconditional 4D SU(2) Wilson theorem.

**Labels:** `PROVED` = exact algebra/combinatorics/proof or exact rational arithmetic given here; `PROVED-CONDITIONAL` = conditional on explicitly named printed/local inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite illustration only; `COUNTEREXAMPLE` = explicit construction in a stated model/abstract class; `OPEN` = not proved for actual 4D SU(2) Wilson.

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson existence-side targets remain `OPEN`:** `(O4c)`, `(LOC2*)`, complex-`B` print-only outside the stated reading, `c2^inf=B_L`, history independence, `B_eff <= B_L`, and `B_eff = B_L`. No breakthrough or mass-gap result is claimed.
2. **Primary-source complex-`B` audit (`PROVED-CONDITIONAL` reading; strict page-image residual):** Smith's printed `(B3)(b)` (`sec03.tex:168-181`) states that `V_U,W_U` are holomorphic and independent of `g` on the complex polydisc `{|z(b)|<varepsilon_1}` with `|V_U(z)| <= (a/2)||z||^2`, `|W_U(z)| <= a'N_b`. Balaban RG2 Lemmas 1-2 (`rg2.txt:186-194,222-232`) state joint analyticity on the product space `U^c x {B: |B| < varepsilon_1 g_k^{-1}}`, and the proof body uses complex `s(Y_0)`, complex `B` with `g_k|B|<varepsilon_1`, and Cauchy's formula (`rg2.txt:88-132`). The missing secondary note `BP_RG2_COMPLEX_B.md` is textual only; its `C_1 -> 2C_1` factor is absorbable into `a'`. Residual: OCR displays of `(1.36)/(1.43)` are garbled and no page-image audit was done; published metadata/abstract for Balaban, Comm. Math. Phys. **116** (1988) 1-22, DOI `10.1007/BF01239022`, Project Euclid `cmp/1104161193`, were checked via search metadata only (no PDF copied).
3. **Certified pure-stdlib audit (`PROVED` arithmetic/combinatorics):** `checks.py` -> `checks.log` gives **50 PASS / 0 FAIL**. It certifies rational enclosures and exact identities for `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `gamma_2=51/121`, `c_G^2 gamma_2=c_*`, `B_L/A_L=17/(11pi^2)`, `B_L(13) in (149/1000, 3/20)`; independently enumerates the **23** Wick pairings, **463** differentiated monomials, **271** Wick-weighted mass, **101 same-factor / 362 distinct-factor** split, and all pairing graphs connected; verifies the sharp row-sum constant **15** and the `31/2` display slip; verifies the exact scheme covariance `C' = C + B c_0 - A c_1` and its old-formula counterexample; and checks exact spectral/orbit/forcing witnesses.
4. **Actual-Wilson residual is a short, explicit list (not a generic disclaimer):** (i) prove the four local readings `(W),(H),(A),(TL)` plus `(B5')` from printed Balaban/Smith random-walk statements (or accept them as named readings); (ii) supply actual `(M_0,R_G)`, exclude visible eigenvalue `1`/unstable/Jordan unit-circle modes or prove quadratic-resonance invisibility; (iii) evaluate `B_eff=c_0+ell((I-M_0)^{-1}R_G)+Q(...)` and decide `B_eff <= B_L` / `= B_L`; (iv) prove real-analyticity on a connected tube containing the bare point and the tail attractor if finite-jet data are to decide tuning; (v) prove step-homogeneity `(SI+)`.

---

## 1. State map for C16 components

| Component | Current exact status | Certified content here | Exact residual to actual 4D Wilson |
|---|---|---|---|
| Complex-`B` holomorphy | `PROVED-CONDITIONAL` on printed RG2 Lemmas 1-2 + Smith `(B3)(b)` reading; strict OCR/page-image `OPEN` | Smith holomorphy line verified from local TeX; RG2 complex-`B` proof-body locators verified from local OCR; absorbable factor `2`; dangling note confirmed textual | Page-image check of RG2 `(1.36)/(1.43)` and derived `(B3)(b)` packaging; or retain `(A1-C)` as named hypothesis |
| 23 pairings / `N_b` bounds | `PROVED` finite combinatorics; `(O4c)` conditional on `(LOC2*)` | Exact 23/463/271/101-362 counts and connectivity; sharp polydisc `N_b` exponent; row-sum channel sum `15` (not `31/2`) | `(W),(H),(A),(TL),(B5')` print readings; row-sum realization; `(L2_T)` second background derivative/uniform torus locality |
| `c2^inf = B_L`, history, `B_eff` | Finite-dimensional classification `PROVED`; actual Wilson `OPEN` | Scheme covariance `C'=C+Bc_0-Ac_1`; exact spectral/orbit checks; non-normal and theta=pi caveats; boundary-spike and Abel checks | Actual `(M_0,R_G)`, tail contraction/total-contraction or spectral exclusions, `(SI+)`, and sign/value `B_eff-B_L` |

### 1.1 Exact combinatorial and constant ledger (`PROVED`)

- **Constants.** With `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `gamma_2=51/121`: `c_G^2 gamma_2 = c_*` and `c_*/c_G=17/11` exactly; hence `B_L/A_L=17/(11pi^2)`. The stale half-value `17/(22pi^2)` is rejected. Exact rational enclosures place `B_L(13)` strictly between `149/1000` and `3/20`.
- **Wick pairings.** For `W_1=a_iB_i+v_{ijk}B_iB_jB_k`, `W_2=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l`, the five channel pairings are `qC:1, rCC:3, aaC:1, avCC:3, vvCCC:15`; all 23 factor graphs are connected. Product-rule assignments of `D_0 D_x` give `1*2^2 + 3*3^2 + 1*3^2 + 3*4^2 + 15*5^2 = 463`; same/distinct split `101/362`; Wick-weighted mass with prefactors `(1,1,1/2,1,1/2)` is `271`.
- **Sharp row-sum channel constant.** At `A_0=Gamma_0=1` diagonal saturation, exact per-component channel values are `1, 3, 1/2, 3, 15/2`, summing to **15** (`z_2=15D`, `D=d_G N_b`). Retaining `1` instead of `1/2` in `aaC` gives `31/2`; this is a constant-only display slack (independent confirmation of the correction to the earlier `K_exp` display).
- **Sharp polydisc `N_b` exponent.** For the printed polydisc class `{|z(b)|<varepsilon_1}`, the sharp pointwise coefficient bound is `N_b varepsilon_1^{-n}((a/2)Xi^{n+2}+a'Xi^n)`. The Euclidean-ball class has the different sharp exponent `N_b^{1+n/2}`; conflating the two caused the invalid `C14` counterexample. Both are not 4D Wilson estimates, only classification of the printed hypotheses.

### 1.2 Scheme covariance and tail classification (`PROVED` in stated model class)

- **Scheme covariance.** Formal Laurent conjugation of `T(u)=u-A-B/u-C/u^2+O(u^{-3})` by `phi(u)=u+c_0+c_1/u+c_2/u^2+...` gives exactly `A'=A`, `B'=B`, `C'=C+B c_0-A c_1` (verified over `Q` on four tuples). Minimal witness `phi(u)=u+1/u^2` leaves `C'=C=0` while the superseded displayed formula produces `-1`. Hence `B_eff-B_L` invariance (the load-bearing part) is intact.
- **Spectral/orbit classification.** For `R_{j+1}=M R_j+G`, `c_2(j)=c_0+ell(R_j)+Q(R_j,R_j)` in finite dimension: contractive blocks contribute `O(1/N)`; visible eigenvalue `1` (semisimple or Jordan) gives `log` or `N^p log N`; visible unit-circle Jordan blocks of size `r` with `lambda != 1` give `N^{r-1}`; visible `|lambda|>1` gives exponential growth; semisimple unit-circle modes in the bounded regime give `W_N(c_2)=(bar c/A) log N+O_h(1)+O(1/N)` with `bar c=c_0+ell(V_*)+Q(V_*,V_*)+\lim_J J^{-1}\sum_j Q(M_rot^j A,M_rot^j A)`. History dependence in the bounded regime is exactly controlled by `ell|_{V_1}+2Q(V_*,\cdot)|_{V_1}=0`, `Q|_{V_1xV_1}=0`, `Tr(P_theta Q P_theta)=0` for generic rotation planes, and full `Q|_{E_{-1}xE_{-1}}=0` for `lambda=-1`.
- **Verified caveats.** At `theta=pi` (`M_rot=-I`), the orbit mean is `Q(A_{-1})`, not `(tr Q)|A|^2/2`: for `Q=[[1,1/2],[1/2,-1/2]]`, `A=(2,1)`, the mean is `11/2` while the trace formula gives `5/4`; direction matters (`Q(1,0)=1` vs `Q(0,1)=-1/2`). For non-normal diagonalizable `M` with eigenvalues on the unit circle, the naive orthonormal trace formula fails: exact order-6 `M=[[0,-1],[1,1]]` has orbit mean `0` vs `5/4`; use the invariant-form average. For forcing, top-boundary spikes refute bulk-only convergence conditions (exact `W_100` check); the Abel bounded-partial-sum criterion gives `|sum e_j/(h+A(N-j))| <= 2M/(h+A)`, verified on alternating residues and period-2 neutral cycles.
- **Finite-jet/tuning obstructions.** Analytic polynomial and flat `C^inf` families with identical jets at the pure point straddle `B_L(13)`; real-analytic identity theorem makes finite-jet obstruction sharp only within the analytic class, while actual 4D Wilson analyticity on a tube to the attractor remains `OPEN`.

---

## 2. Top three concrete attacks

1. **Print-derived `(LOC2*)` attack (removes the four named readings).** Starting literally from Balaban RG2 Lemmas 1-2 (`rg2.txt:186-232`), PBG Theorems 3.12/3.15 and Smith Lemma 4.11/4.22, derive `(RW2)` second coarse-background derivative locality and `(LOC5)` differentiable localized activities/torus difference line-by-line. Deliverable: a line-numbered proof of `(W),(H),(A),(TL),(B5')` or an explicit counterexample to one reading. Kill test: a printed estimate lacking either the second background derivative or the `g`-differentiable torus comparison.
2. **Actual `(M_0,R_G)` and `B_eff-B_L` attack.** Specify the straight-path Balaban/Smith one-step tail chart at `g=0` in a fixed scheme; compute `M_0` and the Gaussian-determinant source `R_G` on the first admissible finite torus/block to identify visible eigenvalue `1`, unstable modes, or quadratic resonances; then test whether `B_eff = c_0+ell((I-M_0)^{-1}R_G)+Q(...)` satisfies `B_eff <= B_L` or `=B_L`. Kill test: a visible neutral direction or an actual determinant sign that contradicts `B_eff <= B_L`; any finite toy alone does not decide actual Wilson.
3. **Analyticity/finite-jet + `(SI+)` attack.** Prove or refute that the actual block-map tail transition is real-analytic on a connected tube containing the pure point and the attracting tail profile; if true, reduce `B_eff` to a finite computable jet plus a certified remainder, and pair with the step-homogeneity condition `(SI+)` and total-contraction criterion. Alternative branch: prove that a genuine actual-Wilson-compatible neutral/oscillatory mode or non-analytic (flat) perturbation exists, producing a sharp obstruction to finite-jet tuning. Kill test: failure of real-analyticity on the tube, or a visible unit-circle quadratic channel.

---

## 3. External literature and credit boundary

- Primary Balaban source: T. Balaban, *Renormalization group approach to lattice gauge field theories. II. Cluster expansions*, Comm. Math. Phys. **116** (1988) 1-22, DOI `10.1007/BF01239022`, Project Euclid `cmp/1104161193`; publisher metadata/abstract and links checked via web search; local OCR extract used for line locators; no PDF copied and no page-image verification claimed.
- Smith: Zenodo 24094979 (CC-BY-4.0; local TeX used for exact `(B3)(b)` and Lemma 4.13 locators).
- External comparators from the verified external survey snapshot (all treated as context only; none supplies actual 4D `R_G,M_0`, `B_eff`, `(O4c)`, or mass gap): the external public October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Wightman-from-Wilson, no unique infinite-volume limit and no mass gap); Alpoge-Sussman (no licence; cite only, no files copied); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; KITP statements 3-4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` and Hexagon `2611.00321v2`/`2611.00369v2` (Apache-2.0/CC-BY-4.0; 3D abelian Higgs/scalar QED3, not 4D pure YM); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0; 3D SU(2)); Smith Zenodo 24094979; One Cube `2610.00341v7`; rStation and arhancanli items (cite only, unrefereed); Cohen one-phase note; Piazza-Shen/Shen/Nissim/Misumi arXiv items. No external theorem closes C16 for actual 4D SU(2) Wilson.
- Internal credit: prior C16/Opening-28/29 reports and checks (O4C/LOC2, O4AB, prior reports, prior reports). This report independently checks the stated exact claims and does not count duplicate conditional routes twice.

---

## 4. Reproducibility

From the slot directory: `python3 checks.py` (pure Python 3 stdlib, deterministic, no network, no file reads except self-contained arithmetic) -> `checks.log`, last line `SUMMARY PASS=50 FAIL=0 TOTAL=50`. Exact rational arithmetic is used for all constants, Wick counts, scheme conjugation, and spectral/forcing identities; decimal displays are formatting only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
