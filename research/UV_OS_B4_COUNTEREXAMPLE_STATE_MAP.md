# UV-OS transfer, constructive continuum, and Balaban/Smith print locks: full-B4 E1-independence counterexample, exact certificates, and state map

**Scope:** Campaign C18 scout/literature + independent certificates.
**Reproducibility files:** this report; `checks.py` (pure Python 3 stdlib, deterministic, reads no files) -> `checks.log` (**64 PASS / 0 FAIL**, exit 0).
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`ERRATUM` are audit flags. None of the results below is an actual 4D SU(2) Wilson existence, uniqueness, or mass-gap theorem; Clay remains `OPEN`.

---

## 0. Verdict card

| # | Result | Label |
|---|---|---|
| 1 | **Full-B4 E1-independence counterexample.** For every m>0 the Gaussian measure with covariance `C_m(x,y) = exp(-m sum_{i=0}^3 |x_i-y_i|)` satisfies E0/E0', E2 reflection positivity, E3 symmetry, translations, full B4 covariance (all 384 signed coordinate permutations), mass gap m, and E4 exponential clustering at rate m in every direction, but fails E1 O(4) covariance. This **settles a prior report L10 / PL-10** (full-B4 E1 independence) and shows no B4/E4 shortcut can supply E1. | `PROVED` / `COUNTEREXAMPLE` |
| 2 | **Exact finite rational certificates.** `checks.py` certifies: B4 order 384 and closure; B4 invariance and rational SO(4) breaking `C(5,0,0,0)=1/32 != 1/128=C(3,4,0,0)`; exact LDL positivity of the 8x8 `{0,1}^3` spatial kernel and of torus Green kernels `G_3,G_4`; L=4 time-reflection block `[[2/3,8/15],[8/15,2/3]]` PD; L=3 reflected scalar `+6/7`; inherited `beta_B` thresholds `T1(1/7)=15/49`, `T2(1/7)=15/64`, sharp equalities, `beta_B=0` obstruction, feasible `gamma>0` samples, a prior report stabilizer order 96. | `PROVED` (finite algebra) |
| 3 | **UV-transfer status unchanged.** Prop. 4.30 / Thm 4.8(v) algebra is exact conditional on the Remark 4.7 reading (`PROOF SKETCH WITH GAPS` at line-audit level); Smith Thm 4.1(B4) still needs the formal lock `0<beta_B<=1/7` + Remark 4.7 form; E1_scalar needs `E+(I2)`, E4_coord needs `E`, frame E1 and all-field Wightman remain open. | `PROVED-CONDITIONAL` / `OPEN` |
| 4 | **External constructions add no 4D weak-coupling input.** the external public Oct package (pin `319ecd5`, Apache-2.0; 9,477 Lean files in submission folder; README: no unique infinite-volume limit, no mass gap), Goldstein-Guevara qed3 (3D abelian Higgs), Armstrong `balaban-lean` (classical O(N) RG, 2 frozen `sorry` roots), bharathsrivats (strong-coupling area law/clustering, not gap), Shoal map 38/45 closed. | `FACT` / `CLAIMED` |

---

## 1. Theorem: E1 is independent of OS-minus-E1 + full B4 + mass gap + E4

### 1.1 Statement

**Theorem 1 (`PROVED`; `COUNTEREXAMPLE` to full-B4 E1 independence).**
Fix `m>0`. Let
`C_m(x,y) = exp(-m ||x-y||_1)`, `||z||_1 = sum_{i=0}^3 |z_i|`, and let `mu_m` be the centered Gaussian measure on tempered distributions on `R^4` with covariance `C_m`. Its Schwinger functions `S_n` (Wick pairings of `C_m`) satisfy:

1. **E0/E0':** `S_n` are tempered; in fact `|S_{2n}| <= (2n-1)!!` and odd functions vanish (constant bound, hence linear growth).
2. **E2 (reflection positivity):** for `theta(t,x)=(-t,x)` and every real test function `f` supported in `t>0`,
   `int f(x) C_m(x, theta y) f(y) dx dy >= 0`; equivalently the Gaussian measure is reflection positive in the time direction.
3. **E3 + translations:** symmetric Wick functions, translation invariant.
4. **Full B4 covariance:** invariant under all `2^4 * 4! = 384` signed coordinate permutations (including time-space swaps).
5. **Mass gap m:** the OS transfer generator `H` is nonnegative with `inf(spec(H)\{0}) = m` (indeed `H = m N` on the reconstructed scalar Fock space, spectrum `{0,m,2m,...}`; on a finite spatial box the same gap `m` holds).
6. **E4 exponential clustering at rate m in every direction:** for every unit vector `u` and `lambda>0`, `C_m(lambda u) = exp(-m lambda ||u||_1) <= exp(-m lambda)`, and all connected Gaussian functions of order `n != 2` vanish; multi-point clustering decays at least as `exp(-m lambda)` for a cross-pair.
7. **Not E1:** `S_2(x,y)=C_m(x-y)` is not O(4) invariant. The rational rotation `R` in the `(0,1)`-plane with `cos=3/5, sin=4/5` satisfies `R^T R=I_4`, `det R=1`, maps `x=(5,0,0,0)` to `Rx=(3,4,0,0)` (both Euclidean norm 5), but
   `S_2(x,0)=exp(-5m) != exp(-7m)=S_2(Rx,0)`.

### 1.2 Proof

- **Existence/positive definiteness.** On `R`, `e^{-m|t|}` is positive definite by Bochner with Fourier transform `2m/(m^2+p^2)>0`. Hence `C_m` is positive definite on `R^4` (product of positive-definite kernels; Fourier multiplier `prod_{j=0}^3 2m/(m^2+p_j^2)>0` a.e.), so the Gaussian measure exists and has Wick Schwinger functions. This also gives item 1.
- **E2.** For `f` supported in `t>0`,
  `int f(t,x) f(t',x') C_m((-t,x)-(t',x')) dt dx dt' dx'`
  `= int_{R^3} int_{R^3} F(x) K_sp(x-x') F(x') dx dx'`,
  with `F(x)=int_0^infty f(t,x)e^{-mt}dt` and `K_sp` convolution with `prod_{j=1}^3 e^{-m|x_j|}`. The Fourier multiplier of `K_sp` is `prod_{j=1}^3 2m/(m^2+p_j^2)>0`, so the form is nonnegative. For Gaussian measures this is exactly OS reflection positivity.
- **E3/translations/B4.** `C_m` depends only on `x-y` and on the unordered quadruple `(|z_0|,...,|z_3|)`; signed permutations preserve `||z||_1`.
- **Mass gap.** On a spatial torus of side `L`, spatial Fourier modes decouple; each mode `p` has time covariance `k_p e^{-m|t-t'|}` (`k_p>0`). The kernel `e^{-m|t-t'|}` is the Euclidean two-point function of a 1D harmonic oscillator of frequency `m`; its transfer eigenvalues are `1, e^{-m Delta t}, e^{-2m Delta t},...`, so the excitation energies are `m,2m,...`. Tensoring over spatial modes gives `H = m N` (`N` total occupation), spectrum `{0,m,2m,...}`, infimum of positive spectrum `m`. Nothing in this argument uses O(4) invariance; the one-particle energy is `m` for every spatial momentum (Lorentz-breaking dispersion).
- **E4.** For Gaussian fields the truncated `n`-point functions vanish for `n != 2`; the connected two-point function is `C_m`. Since `||z||_1 >= ||z||_2`, `C_m(z) <= e^{-m|z|_2}`. For arbitrary clusters separated by `lambda u` (`|u|=1`), every pairing that connects the clusters contributes a factor `C_m` decaying at least as fast as `e^{-m lambda}`, while internal pairings stay bounded by 1. Hence exponential clustering with rate `m` uniformly in direction.
- **Failure of E1.** Direct evaluation above: `5` vs `7` in the exponent; `m>0` makes the two values distinct.

### 1.3 Consequence and relation to prior work

- a prior report L10 / PL-10 asked whether `E1` follows from E0,E2,E3 + translation + **full B4** + mass gap + coordinate E4, and left it `OPEN` because the prior report Lemma A family (`m^2+|p|^2+lambda sum_{i=1}^3 p_i^4`) has only a 96-element stabilizer `B_4^sp` (face-to-time swaps break it; re-certified here by `checks.py`). Theorem 1 answers the full-B4 question negatively with a different, fully symmetric family. Thus:
  - the prior report Lemma A correction to `B_4^sp` remains valid for that family;
  - the full-B4 independence statement is now `PROVED` (`COUNTEREXAMPLE`), closing a prior report L10/PL-10;
  - any proof of E1 must use O(4)/rotation input beyond finite hypercubic symmetry, reflection positivity, mass gap, and clustering. In Smith's chain that input arrives only through `(I2)` (stress-tensor Ward identity `F3`, canonical `K=0`) plus `(AN)` from `E`.

---

## 2. Certified computation (`checks.py` -> `checks.log`: 64 PASS / 0 FAIL)

Part A (full-B4 counterexample, exact rational):
- B4 order 384; closure under all `384^2` compositions; `||Qx||_1=||x||_1` and `C_Z(Qx)=C_Z(x)` for all 384 `Q` on sample `(5,-3,2,-7)`.
- Rational `R`: `R^T R=I_4`, `det R=1`, `R(5,0,0,0)=(3,4,0,0)`, `C_Z(5,0,0,0)=1/32 != 1/128=C_Z(3,4,0,0)` (with `C_Z(x)=2^{-||x||_1}`, the `m=log 2` integer-lattice normalization).
- Fourier multipliers `2/(1+p^2)` and product positivity on sample rational `p`; time-reflection kernel `q^{t_i+t_j}=v_i v_j` rank one (`q=1/2`), exact square quadratic form; 8x8 spatial kernel on `{0,1}^3` PD by exact rational LDL; combined reflected 2x2 block PD.
- Torus `G_L(x)=sum_{n in Z} r^{|x+nL|}` with `r=1/2`: symmetric positive entries and exact-LDL PD for `L=3,4`; `L=4` time-reflection block `[[2/3,8/15],[8/15,2/3]]` PD; `L=3` reflected scalar `+6/7>0`. These certify finite-volume positivity/RP reflections of the product kernel.
- `||z||_1 >= ||z||_2` on exact samples and exact decay ratio `C_Z(10,0,0,0)=1/1024=(1/32)^2=C_Z(5,0,0,0)^2`.

Part B (inherited constants and locks):
- `T1(beta)=beta(2+beta)`, `T2(beta)=beta(2+beta)/(1+beta)^2` at `beta=0,1/200,1/100,1/50,1/20,1/10,1/8,1/7`; positivity iff `beta>0`; `T1(1/7)=15/49`, `T2(1/7)=15/64`.
- Sharp boundary equalities: `D'=60/49, gamma=1/2, E=15/32, u_n=4` gives `u_m=256/49` with `u_m/u_n=64/49=(1+beta)^2`, and `u_m=49/16` with `u_n/u_m=64/49`. Identity `(1+beta)^2 t-(1+R1 t)=t-1` exact. `beta_B=0` fails on all 20 positive `(D',gamma)` samples. Explicit positive feasible `gamma^2` for `beta_B` from `1/7` down to `10^{-6}`. Band => (2.6) comparison samples exact.
- a prior report anisotropic symbol stabilizer in B4 has order 96; time-space swap changes the symbol.

Reproduce from the project root: `python3 research/W38_306_checks.py` (expect `64 PASS / 0 FAIL`, exit 0). No files are read; no floating point is used for assertions.

---

## 3. UV-OS existence chain: state map

| Node (source) | What it supplies | Status / exact residual |
|---|---|---|
| **Balaban RG inputs** (CRE=CMP 119, LF2=CMP 122, RG1=CMP 109, RG2=CMP 116, PBG=CMP 99, UV3/VAR=CMP 102) | comparisons (2.6), consequences (2.7)-(2.9), summation (2.44)-(2.46), two-sided (0.33)/(0.31), `beta_0>0` CRE p.255, `beta_0=1/7` LF2 p.389, `E_-,E_+` independent of `k,T_eta,U_k` LF2 p.356 | Primary OCR locators verified (prior reports). Full line-by-line source reading of Remark 4.7 remains `PROOF SKETCH WITH GAPS`; finite exponent list (2.7)-(2.9), (2.46), LF2 p.356 `k` need human page-image check. `QUOTE` |
| **Smith Prop. 4.30 / Thm 4.8(v)** (`sec03.tex:2673-2730`, `676-682`) | `beta_B in (0,1/7]`, band/increment -> (2.6) comparisons, power sum (2.46), upper (0.31) every step, lower (0.31) on windows `m>=n_0=ceil(8E/A_L)`, envelope | Algebra `PROVED` (here + prior reports); `PROVED-CONDITIONAL` on Remark 4.7 reading + Thm 4.8(ii)/smallness. Literal `(B4)` displayed hypothesis still cites (0.31); patch to Remark 4.7 form + `0<beta_B<=1/7`. Lean sites with `0<=betaB` need `0<betaB` (exact list in a prior report Sec. 3). |
| **Smith Thm 1.1 Existence** (`sec01.tex:79-183`) | E0', E2, E3, translations, B4 covariance, derivatives/contacts, local fields, OPE (needs `(I1)`), stress/Ward (needs `(I2)`), Hilbert space `H>=0`, nontriviality | `PROVED-CONDITIONAL` on Smith construction + `(I1)`,`(I2)`; **no E1/E4 stated**. |
| **E1 scalar** (Prop 11.2 -> `thm:euclidean(ii)` -> F3/Ward + annulus) | `SO(4)` covariance on scalar sector `D_0`, tests `S_{n,!=}` | `PROVED-CONDITIONAL` on **`E` + `(I2)`** (no alternative route in Smith). Both premises `OPEN`. |
| **E1 frame/all fields** (`thm:euclidean(iii)`) | `O(4)` on lists with frame insertions / unrestricted tests | Needs extra `(SD)` two-frame, Ward on frame+scalar lists, `(AN)` on frame lists: `OPEN`. |
| **E4 coordinate** (Prop 11.2 -> Thm 10.88(iii)) | exponential coordinate clustering rate `m` for coordinate directions | `PROVED-CONDITIONAL` on **`E`** only (no `(I2)`); `E` = Hypothesis 10.16 = positive mass gap by `thm:rate`; `OPEN` for actual Wilson. |
| **E4 all directions / arbitrary words** | non-coordinate clustering | Needs E1 hence `E+(I2)`; no qualitative E4/phase decomposition for existence half. Theorem 1 shows B4+E4 cannot replace O(4) input. `OPEN`. |
| **Wightman reconstruction** (Thm 11.5, `sec10.tex:447-471`) | operator-valued tempered distributions for `O in D_0` on `H_0` | `PROVED-CONDITIONAL` on `E+(I2)`, scalar sector only. No nonscalar/frame fields, no restriction across spatial coincidences, no individual sharp-time operator fields (`OPEN`; sharp-time `:phi^2:` counterexample in a prior report). |
| **Uniqueness / phases** | unique infinite-volume limit / clustering of full state | `OPEN` in Smith and in every audited external artifact. |

**Named missing analytic estimates (exact targets):**
- `E_seed`: Smith `sec09.tex:4352-4367`: `D_N(h;l_0) <= 2/137` for all `N>=K`, or continuum `D_inf < 2/137`, or one-cutoff `D_K <= 3/274` with `C_B e^{-dK} <= 1/274` (plus twist/neutral reductions). Equivalent to positive mass gap via `thm:rate`; `OPEN`.
- `(I2)`: increment-birth `(IB)` (Prop. 8.35, `sec07.tex:2098-2112`); needs `R_nu`-frame OPE with coincident subtractions `d_C<=5`; `OPEN`.
- `(I1)`: OPE joining-scale local norm; `OPEN`.

---

## 4. External constructions: verified scope and credits

Independent audit values below are from a prior report's tree/file and README scans, cross-checked against a prior report; builds not replayed here (`CLAIMED` where author-reported).

| Artifact (pin, licence) | Verified scope | Supplies UV-OS input? |
|---|---|---|
| the external public Oct package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0 | submission folder 9,477 Lean files / 9,508 blobs / 97.5 MB; README: Wightman QFT from Wilson lattice for simple compact G; **no unique infinite-volume limit, no mass gap** | No. No `E/(I1)/(I2)`/Remark 4.7/B4 theorem; existence comparison only |
| the external public Nov 15 informal note + Nov constructions (`the external public package-informal-20261115` etc.) | author-reported full constructions; unchanged Nov 25 | `CLAIMED`; no mass gap/uniqueness; no Smith input |
| Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` **(no licence; cite only, not copied)** | 12,591 Lean files; SU(2), subsequential, one observable, no gap | No; cite only |
| Goldstein-Guevara `marikgoldstein/qed3-mass-gap` commit `ae798153...`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0 | 396 Lean files / 194,254 lines; 28/28 `lean/Balaban` files byte-identical to Armstrong `balaban-lean`; 3D abelian Higgs/scalar QED3, not 4D pure YM; no sorry/standard axioms claimed | 3D template only; not 4D YM, no `E/(I1)/(I2)` |
| Armstrong `scottnarmstrong/balaban-lean` commit `493e9eb9...`, Apache-2.0 | 3,715 Lean files; 2 frozen `by sorry` roots; classical O(N) spin-model RG, unfinished | Reusable Lean RG/propagator infrastructure only |
| bharathsrivats `fisher-lorentz-formalization` commit `43ed0011...`, Apache-2.0 | strong-coupling Wilson area law + exponential clustering (`4n|beta_W|<1`), CI success; not mass gap/continuum | Strong-coupling Lean templates only |
| Shoal `shoal/yang-mills-mass-gap` | map 38/45 closed; issues #8 (V-2) and #11 (V-5) closed; open R-2/V-8/P-*/R-7 | Verification protocol/statement fidelity only |
| `humanise-yang-mills` CC-BY-4.0; `yang-mills-informalization` Apache-2.0; Cohen one-phase CC-BY-4.0 | free-field control / map of the external public package Lean / one-phase equivalences | Context only, no gap |

No audited external artifact supplies 4D weak-coupling `E`, `(I1)`, `(I2)`, Remark 4.7, or all-field E1/E4.

---

## 5. Top three concrete attacks

1. **Close the UV-transfer statement lock and source-reading residual (decidable, high certainty).** Apply the exact PL patches (a prior report Sec. 3): replace Smith Thm 4.1(B4) literal (0.31) by Remark 4.7 properties; add `0<beta_B<=1/7`; fix order (`beta_B` before `gamma`); `kappa_*>=7`; add `Bal85v`; narrow (B2); align Lean `0<=betaB` occurrences to `0<betaB`. Then page-image audit CRE pp.255-256 (2.7)-(2.9) and p.263 (2.46), LF2 p.356 `k,T_eta,U_k`. Kill test: any CRE/LF1/LF2 estimate using the lower half of (0.31) on the last `n_0` steps outside windows. This removes the only remaining *textual* uncertainty in UV stability; it does not touch `E/(I1)/(I2)`.
2. **Attack the exact missing analytic estimate `E_seed` (mass-gap seed).** Prove one cutoff inequality `D_K <= 3/274` with `C_B e^{-dK} <= 1/274` (or the all-`N` `D_N <= 2/137`), or produce a rigorous obstruction/benchmark showing why Smith's chain cannot reach it. Any computation should output interval-certified finite-volume bounds and map them to Smith's normalized `D_N(h;l_0)`; external the external public package/subseq results do not supply this.
3. **Attack `(I2)` from `(I1)` + OPE, not from symmetry shortcuts.** Prove increment-birth `(IB)` via `R_nu`-frame OPE and exact coincident subtraction `d_C<=5` (C19/the prior campaign OPE ledger), or build a counterexample to any proposed shortcut. Theorem 1 rules out deriving E1 from full B4 + mass gap + E4 alone, so the only Smith route remains `E+(I2)`; frame E1 still additionally needs `(SD)`, Ward-on-frame, and `(AN)`.

---

## 6. Claim ledger and limits

| Claim | Status |
|---|---|
| Product-kernel Gaussian `C_m` satisfies E0',E2,E3, translations, full B4, mass gap m, E4 rate m, fails E1 | `PROVED` analytic + exact certificates |
| Full-B4 E1 independence (a prior report L10/PL-10) | `PROVED` / `COUNTEREXAMPLE` |
| a prior report Lemma A family stabilizer 96 (`B_4^sp`), time-space swap breaks it | `PROVED` exact |
| `T1(1/7)=15/49`, `T2(1/7)=15/64`, sharp boundary, `beta_B=0` obstruction, feasible `gamma>0` | `PROVED` exact |
| UV transfer Prop. 4.30 / Thm 4.8(v) | `PROVED-CONDITIONAL` on Remark 4.7 reading; source reading `PROOF SKETCH WITH GAPS` |
| Smith E1_scalar under `E+(I2)`; E4_coord under `E` | `PROVED-CONDITIONAL`; premises `OPEN` |
| Frame E1, all-field Wightman, sharp-time operator fields, uniqueness | `OPEN` (sharp-time fields: counterexample) |
| Any external artifact closes 4D YM existence+gap | No; `RED FLAG` if claimed |

**Limits:** all Balaban text checks remain OCR/page-bracket level (not human page images); finite torus certificates certify finite-dimensional algebra and reflection positivity of the product-kernel construction, while the continuum theorem itself is proved analytically in Sec. 1. No Lean build/replay of external artifacts was performed here. No actual 4D SU(2) Wilson theorem is claimed.

**Credits/licences:** T. Balaban, Comm. Math. Phys. 98 (1985) 17-51; 99 (1985) 389-434; 102 (1985) 255-275 and 277-309; 109 (1987) 249-301; 116 (1988) 1-22; 119 (1988) 243-285; 122 (1989) 175-202 and 355-392 (publisher-PDF OCR extracts, via a prior report); Smith preprint TeX (`sec03.tex`, `sec07.tex`, `sec08.tex`, `sec09.tex`, `sec10.tex`); prior audits a prior report, a prior report, a prior report, a prior report, a prior report; a prior report external survey. the external public package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; assessment limits); Alpoge-Sussman (no licence, cite only); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` pin `ae798153b56caf21b5efdfac843fa8aeece07744` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0); Armstrong `scottnarmstrong/balaban-lean` pin `493e9eb97292ebf6070c1c217a09bcf1adc23857` (Apache-2.0); bharathsrivats `fisher-lorentz-formalization` pin `43ed001196379b1a9421e77cdb03144209210a5a` (Apache-2.0); Shoal `shoal/yang-mills-mass-gap`; Hairer `humanise-yang-mills` (CC-BY-4.0); Cohen one-phase (CC-BY-4.0). No unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
